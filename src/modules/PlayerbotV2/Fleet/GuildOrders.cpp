#include "GuildOrders.h"

#include "../Api/BotTradeShop.h"

#include "FishJobs.h"
#include "GuildBankStock.h"
#include "PlayerCraftOrders.h"
#include "../Session/BotSessionMgr.h"
#include "BotAccountMgr.h"
#include "BotPool.h"
#include "OrderCatalog.h"
#include "ProfessionTrainer.h"
#include "../Bot/BotIntent.h"
#include "../Bot/BotIntentEmitter.h"
#include "../Bot/BotRegistry.h"
#include "../Bot/CraftPlan.h"
#include "../Bot/GuildOrder.h"
#include "../Session/RemoteSupply.h"
#include "../Services.h"
#include "../Util/ConfigReader.h"
#include "../Threading/IntentQueue.h"
#include "OwnerRegistry.h"

#include "BotPopulationManager.h"
#include "../Bot/BotAI.h"

#include "AuctionHouseMgr.h"
#include "Config.h"
#include "Creature.h"
#include "GameObject.h"
#include "Mail.h"
#include "SpellHistory.h"
#include "Group.h"
#include "Guild.h"
#include "GuildMgr.h"
#include "GameTime.h"
#include "CharacterCache.h"
#include "DB2Stores.h"
#include "AsyncCallbackProcessor.h"
#include "DatabaseEnv.h"
#include "GameObjectData.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "PathGenerator.h"
#include "PoolMgr.h"
#include "Player.h"
#include "SharedDefines.h"
#include "CreatureData.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "World.h"
#include "WorldSession.h"

#include <algorithm>
#include <deque>
#include <fmt/format.h>
#include <map>
#include <memory>
#include <mutex>
#include <optional>
#include <shared_mutex>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

namespace Playerbot::V2::GuildOrders {

bool Enabled()
{
    return sConfigMgr->GetBoolDefault("Playerbot.GuildOrders.Enable", false, true);
}

std::uint32_t MaxCount()
{
    return std::uint32_t(std::clamp(sConfigMgr->GetIntDefault("Playerbot.GuildOrders.MaxCount", 100, true), 1, 1000));
}

bool GuildBank()
{
    return sConfigMgr->GetBoolDefault("Playerbot.GuildOrders.GuildBank", false, true);
}

namespace {

// An order also starts again after a restart, and its bot waits for the player afterwards, while the player is offline.
bool WhileOffline()
{
    return sConfigMgr->GetBoolDefault("Playerbot.GuildOrders.WhileOffline", false, true);
}

bool WhileOfflineAlts()
{
    return sConfigMgr->GetBoolDefault("Playerbot.GuildOrders.WhileOfflineAlts", false, true);
}

bool KnowSpawns()
{
    return sConfigMgr->GetBoolDefault("Playerbot.GuildOrders.KnowSpawns", false, true);
}

namespace go = ::Playerbot::V2::GuildOrder;

constexpr std::uint32_t kMailWaitMs = 15000;
constexpr std::uint32_t kMaxRange = 3000;   // yards: a farm spot further than this on the bot's map is not planned

namespace cp = ::Playerbot::V2::CraftPlan;
struct Sources;                                // what the loot tables say about the item and its parts

struct Order
{
    std::uint64_t bot = 0;
    ObjectGuid player;
    std::string player_name;
    std::uint32_t item = 0;
    std::uint32_t want = 0;
    std::uint32_t map = 0;
    std::vector<go::Spot> spots;
    std::unordered_set<std::uint32_t> nodes;   // node entries that give the item
    std::unordered_set<std::uint32_t> mobs;    // creature entries that drop it (a hunt order: no node gives it, or none the bot can pick)
    // KnowSpawns: every spawn of those nodes or mobs in range, and the one that is up and that it goes for (target 0 = none).
    std::shared_ptr<std::vector<go::Known> const> known;
    std::uint64_t target = 0;
    float tx = 0.f, ty = 0.f, tz = 0.f;
    std::uint32_t seek_ms = 0, look_ms = 0;            // last step; last look at what is up (0 = look now)
    std::uint32_t target_ms = 0, near_ms = 0;          // set out for it; beside it since (0 = not yet)
    float target_way = 0.f;                            // how far it was
    std::unordered_map<std::uint64_t, std::uint32_t> skip;   // spawn -> left alone until
    std::size_t spot = 0;
    std::uint32_t started_ms = 0;
    std::uint32_t last_gain_ms = 0;
    std::uint32_t spot_since_ms = 0;
    std::uint32_t way_ms = 0;          // when it set out for the spot at way_x, way_y
    float way_x = 0.f, way_y = 0.f;
    std::uint32_t shore_n = 0, shore_ms = 0;   // fishing: the places at this water it could not get to, and when it set out for the present one
    std::uint32_t offline_since_ms = 0;
    std::uint32_t last_have = 0;
    std::uint32_t mail_ms = 0;
    std::uint32_t sent = 0;            // of the count, really mailed (OnMailSent)
    bool mailing = false;
    // The count is there: the mailboxes it walks to, nearest first (empty = not on its way). The farm spots stay as they are.
    std::vector<go::Spot> boxes;
    std::size_t box = 0;
    std::uint32_t box_map = 0;
    std::uint32_t box_since_ms = 0;
    bool away = false;                 // left the player's group for it, comes back when it ends
    std::uint32_t quarter = 0;         // of the count, for the log
    std::uint32_t resumed_ms = 0;      // taken up again after a login (0 = no)
    // An order worked from a plan (Playerbot.GuildOrders.CraftParts): `goal` is the step it is at; the spots, nodes and mobs above are
    // that step's. Planned again from the bags after every step.
    std::shared_ptr<Sources> sources;  // nullptr = a plain order: the item itself is farmed at the spots
    cp::Step goal;
    std::uint32_t goal_want = 0;       // stock of goal.item that ends the step
    std::uint32_t goal_have = 0;
    std::vector<std::uint32_t> npcs;   // the vendor or auctioneer entry at each spot
    float stand = 0.f;                 // the step is done standing this close to the spot (0 = it roams there)
    std::uint32_t focus = 0;           // the anvil, forge or fire the recipe needs
    std::uint32_t acted_ms = 0;        // last buy or cast
    std::uint32_t tries = 0;           // of those, without a new item
    std::uint32_t stuck = 0;           // steps given up in a row
    std::uint64_t auction_spent = 0;   // copper, of this order
    std::uint64_t auction_pending = 0;
    // Into the guild bank instead of the mail: it walks to a vault (`boxes`), then puts it in.
    bool to_bank = false;
    bool banking = false;              // standing at the vault, putting it in
    std::uint32_t bank_have = 0;       // what it had when it began
    std::uint32_t bank_ms = 0;
    std::uint32_t bank_tries = 0;
};

struct Inbox { ObjectGuid player, bot; std::string text; };

std::mutex g_mutex;                                 // guards g_orders (read by rules and the API on other threads) and g_inbox
std::unordered_map<std::uint64_t, Order> g_orders;  // bot guid counter -> its order (one per bot)
std::vector<Inbox> g_inbox;

// A bot on its way back to the player's group. Guarded by g_mutex (IsAway reads it on any thread).
struct Homing { ObjectGuid player; std::uint32_t since_ms = 0; std::uint32_t next_ms = 0; std::string last_no; };
std::unordered_map<std::uint64_t, Homing> g_home;
constexpr std::uint32_t kHomeRetryMs = 5000;
constexpr std::uint32_t kHomeGiveUpMs = 60u * 60u * 1000u;   // a player in a battleground cannot be reached for a while

// Orders of the database whose bot or player is not here (after a restart or a logout). World thread only.
struct Saved { std::uint64_t bot = 0; ObjectGuid player; std::uint32_t item = 0, want = 0; bool away = false; std::uint32_t ready_ms = 0; bool to_bank = false; std::uint32_t login_ms = 0; bool needs_player = false; };
std::vector<Saved> g_saved;
std::unordered_map<std::uint64_t, std::uint32_t> g_self_login;   // own characters that logged in for their order -> done since (0 = at work)
constexpr std::uint32_t kSelfLogoutMs = 60000;                   // the last mail and the last save go out first
bool g_loaded = false;
constexpr std::uint32_t kSavedDays = 7;
constexpr std::uint32_t kLoginAfterStartMs = 90000, kLoginRetryMs = 5u * 60u * 1000u;
constexpr std::uint32_t kResumeWaitMs = 20000;    // after both are here: the login puts companions into the group first
constexpr std::uint32_t kLoginGroupMs = 120000;   // a regroup this soon after that is the login's, not the player calling it back

std::vector<std::pair<std::uint64_t, std::uint32_t>> g_accept;   // bot -> since: takes the guild invite that is coming
constexpr std::uint32_t kAcceptMs = 10000;

// The order log. World thread only.
constexpr std::size_t kLogKeep = 100;
std::unordered_map<ObjectGuid, std::deque<LogRow>> g_log;   // newest first
void (*g_log_sink)(ObjectGuid, LogRow const&) = nullptr;

std::uint64_t Low(ObjectGuid g) { return g.GetCounter(); }
ObjectGuid PlayerGuid(std::uint64_t low) { return ObjectGuid::Create<HighGuid::Player>(low); }

std::deque<LogRow>& LogDeque(ObjectGuid player)
{
    auto [it, fresh] = g_log.try_emplace(player);
    if (fresh)
        if (QueryResult q = CharacterDatabase.PQuery("SELECT at, bot_guid, bot_name, event, item_entry, have, want, detail "
                "FROM playerbot_v2_guild_order_log WHERE player_guid = {} ORDER BY id DESC LIMIT {}", Low(player), kLogKeep))
            do
            {
                Field* f = q->Fetch();
                it->second.push_back({ f[0].GetUInt64(), f[1].GetUInt64(), f[2].GetString(), f[3].GetString(), f[4].GetUInt32(),
                                       f[5].GetUInt32(), f[6].GetUInt32(), f[7].GetString() });
            } while (q->NextRow());
    return it->second;
}

void LogOrder(Order const& o, char const* event, std::uint32_t have, std::string const& detail = {})
{
    std::string name;
    if (Player const* bot = ObjectAccessor::FindConnectedPlayer(PlayerGuid(o.bot)))
        name = bot->GetName();
    else
        sCharacterCache->GetCharacterNameByGuid(PlayerGuid(o.bot), name);
    AddLog(o.player, o.bot, name, event, o.item, std::min(have, o.want), o.want, detail);
}

constexpr std::uint32_t kSavedAway = 1, kSavedToBank = 2;   // the bits of playerbot_v2_guild_order.away

void SaveOrder(Order const& o)
{
    CharacterDatabase.PExecute("REPLACE INTO playerbot_v2_guild_order (bot_guid, player_guid, item_entry, want, away, taken_at) "
        "VALUES ({}, {}, {}, {}, {}, {})", o.bot, Low(o.player), o.item, o.want, (o.away ? kSavedAway : 0) | (o.to_bank ? kSavedToBank : 0),
        std::uint64_t(GameTime::GetGameTime()));
}

void ForgetSaved(std::uint64_t bot)
{
    CharacterDatabase.PExecute("DELETE FROM playerbot_v2_guild_order WHERE bot_guid = {}", bot);
}

// The order is over (g_mutex held, the caller erases it): one log line, the row goes, and a bot that went off comes back.
void Ended(Order const& o, char const* event, std::uint32_t have, std::uint32_t now_ms, std::string const& detail = {})
{
    LogOrder(o, event, have, detail);
    ForgetSaved(o.bot);
    FishJobs::Clear(o.bot);
    if (o.away)
        g_home[o.bot] = Homing{ o.player, now_ms, now_ms + 2000, {} };   // its words and its mail go out first
}

bool SameGroup(Player const* a, Player const* b)
{
    Group const* g = a && b ? a->GetGroup() : nullptr;
    return g && !g->isBGGroup() && g == b->GetGroup();
}
// The loot lookup of an order runs on the world database's async worker, not on the world thread (creature_loot_template has no index
// on Item: a full table walk). World thread only, like Handle and Plan.
QueryCallbackProcessor g_queries;
std::unordered_set<std::uint64_t> g_planning;      // bots whose order waits for its loot lookup (guarded by g_mutex)

bool Push(Player const* bot, auto body)
{
    BotId const id = bot->GetGUID().GetCounter();
    IntentQueue* q = Services::Registry().intents(id);
    IntentId* next = Services::Registry().next_intent_id(id);
    if (!q || !next)
        return false;
    BotIntentEmitter emit(q, id, /*source*/ 0, next);
    return emit.emit(WrapForIntentBody(std::move(body)));
}

void Say(Player const* bot, std::string const& to, std::string text)
{
    TC_LOG_INFO("playerbot.v2", "[guild_order] {} tells {}: {}", bot->GetName(), to, text);
    Push(bot, WhisperIntent{ to, std::move(text) });
}

std::string Link(std::uint32_t entry)
{
    ItemTemplate const* t = sObjectMgr->GetItemTemplate(entry);
    return t ? fmt::format("[{}]", t->GetName(sWorld->GetDefaultDbcLocale())) : fmt::format("item {}", entry);
}

std::string LowerName(ItemTemplate const& t)
{
    std::string s = t.GetName(sWorld->GetDefaultDbcLocale());
    for (char& c : s)
        if (c >= 'A' && c <= 'Z')
            c = char(c - 'A' + 'a');
    return s;
}

// The item a name stands for: an exact name first, then the shortest name that starts with it, then the shortest that holds it.
std::uint32_t FindItemByName(std::string const& name)
{
    std::uint32_t best = 0;
    int best_rank = 4;
    std::size_t best_len = 0;
    for (auto const& [entry, t] : sObjectMgr->GetItemTemplateStore())
    {
        std::string const n = LowerName(t);
        int const rank = n == name ? 1 : n.rfind(name, 0) == 0 ? 2 : n.find(name) != std::string::npos ? 3 : 4;
        if (rank == 4)
            continue;
        if (rank < best_rank || (rank == best_rank && (n.size() < best_len || (n.size() == best_len && entry < best))))
        {
            best = entry;
            best_rank = rank;
            best_len = n.size();
        }
    }
    return best;
}

std::string ZoneName(Player const* bot, go::Spot const& s)
{
    if (!bot->GetMap())
        return "the wild";
    std::uint32_t const zone = bot->GetMap()->GetZoneId(bot->GetPhaseShift(), s.x, s.y, s.z);
    if (AreaTableEntry const* a = sAreaTableStore.LookupEntry(zone))
        return a->AreaName[sWorld->GetDefaultDbcLocale()];
    return "the wild";
}

// The herb and ore nodes (a chest locked by Herbalism or Mining) whose loot holds the item, with the skill each asks for.
struct NodeKind { std::uint32_t entry = 0; std::uint16_t skill = 0; std::uint32_t req = 0; };

std::vector<NodeKind> NodeKindsForLoot(std::unordered_set<std::uint32_t> const& loot_ids)
{
    std::vector<NodeKind> out;
    if (loot_ids.empty())
        return out;
    for (auto const& [entry, gt] : sObjectMgr->GetGameObjectTemplates())
    {
        if (gt.type != GAMEOBJECT_TYPE_CHEST || !loot_ids.count(gt.GetLootId()))
            continue;
        LockEntry const* lock = sLockStore.LookupEntry(gt.GetLockId());
        if (!lock)
            continue;
        for (std::uint8_t li = 0; li < MAX_LOCK_CASE; ++li)
        {
            if (lock->Type[li] != LOCK_KEY_SKILL)
                continue;
            SkillType const sk = SkillByLockType(LockType(lock->Index[li]));
            if (sk != SKILL_HERBALISM && sk != SKILL_MINING)
                continue;
            out.push_back({ entry, std::uint16_t(sk), std::uint32_t(lock->Skill[li]) });
            break;
        }
    }
    return out;
}

// The same for one item, read straight from the database: the dev command's (PickTestPair) synchronous path.
std::vector<NodeKind> NodeKindsFor(std::uint32_t item)
{
    std::unordered_set<std::uint32_t> loot_ids;
    if (QueryResult r = WorldDatabase.PQuery(
            "SELECT CAST(Entry AS UNSIGNED) FROM gameobject_loot_template WHERE ItemType = 0 AND Item = {}", item))
        do loot_ids.insert(std::uint32_t(r->Fetch()[0].GetUInt64()));
        while (r->NextRow());
    return NodeKindsForLoot(loot_ids);
}

// Of those, the ones the bot can pick now. `skill_low` is set when such nodes exist but all of them ask for more skill than the bot
// has (the lowest skill they ask for).
struct Nodes { std::unordered_set<std::uint32_t> entries; std::uint32_t skill_low = 0; std::uint16_t skill = 0; };

Nodes UsableNodes(Player const* bot, std::vector<NodeKind> const& kinds)
{
    Nodes out;
    std::uint32_t lowest_missing = 0;
    for (NodeKind const& k : kinds)
    {
        std::uint16_t const have = bot->GetSkillValue(k.skill);
        out.skill = k.skill;
        if (have > 0 && have >= k.req)
            out.entries.insert(k.entry);
        else if (lowest_missing == 0 || k.req < lowest_missing)
            lowest_missing = std::max<std::uint32_t>(k.req, 1u);
    }
    if (out.entries.empty())
        out.skill_low = lowest_missing;
    return out;
}

using KnownSpawns = std::shared_ptr<std::vector<go::Known> const>;

std::vector<go::Spot> FarmSpots(Player const* bot, std::unordered_set<std::uint32_t> const& entries, KnownSpawns* known = nullptr)
{
    std::vector<go::Spawn> spawns;
    std::vector<go::Known> all;
    for (auto const& [low, d] : sObjectMgr->GetAllGameObjectData())
        if (d.mapId == bot->GetMapId() && entries.count(d.id))
        {
            spawns.push_back({ d.spawnPoint.GetPositionX(), d.spawnPoint.GetPositionY(), d.spawnPoint.GetPositionZ() });
            if (known && bot->GetExactDist2d(spawns.back().x, spawns.back().y) <= float(kMaxRange))
                all.push_back({ low, spawns.back().x, spawns.back().y, spawns.back().z });
        }
    if (known)
        *known = std::make_shared<std::vector<go::Known> const>(std::move(all));
    return go::PickSpots(spawns, bot->GetPositionX(), bot->GetPositionY(), float(kMaxRange));
}

// ---- Hunting: the creatures that drop the item ----------------------------------------------------------------------------------
// A drop counts when it comes at least kMinDropChance of kills, and only the creatures giving at least a quarter of the best one's
// chance are hunted (a bot asked for Linen Cloth hunts the humanoids that drop it often, not every creature with a rare reference roll).
constexpr float kMinDropChance = 0.03f;
constexpr std::uint32_t kHuntOverLevel = 2;   // creatures more than this above the bot are too strong to farm alone

// The Skinning skill a creature of this level asks for, 0 = any (Spell::EffectSkinning's rule).
std::uint32_t SkinningFor(std::uint32_t level)
{
    return level < 10 ? 1u : level < 20 ? (level - 10) * 10u : level * 5u;
}

// Drop chance (0..1) from a loot row: Chance 0 in a group is an equal share of the group, unknown here: a conservative 0.3.
float DropChance(float chance, std::uint32_t group)
{
    if (chance > 0.f)
        return std::min(chance, 100.f) / 100.f;
    return group ? 0.3f : 1.0f;
}

// The level a creature spawns at, read as Creature::ApplyLevelScaling does (the Classic range of the spawn, then of the entry, then
// ContentTuning), the way Bot/World/ZonePicker.cpp reads it. 0 when unknown.
std::uint32_t SpawnLevel(ObjectGuid::LowType spawn_id, CreatureData const& data, CreatureTemplate const& t)
{
    std::pair<std::uint8_t, std::uint8_t> const* classic = sObjectMgr->GetCreatureClassicSpawnLevel(spawn_id);
    if (!classic)
        classic = sObjectMgr->GetCreatureClassicLevel(data.id);
    if (classic)
        return std::max<std::uint32_t>(classic->first, classic->second);
    if (CreatureDifficulty const* cd = t.GetDifficulty(DIFFICULTY_NONE))
        if (Optional<ContentTuningLevels> lv = sDB2Manager.GetContentTuningData(cd->ContentTuningID, {}); lv && lv->MinLevel > 0)
            return std::uint32_t(std::max<int>(lv->MinLevel, lv->MaxLevel));
    return 0;
}

struct Hunt
{
    std::unordered_set<std::uint32_t> mobs;   // the creature entries hunted
    std::vector<go::Spot> spots;
    KnownSpawns known;
    std::string mob_name;                     // the best dropper, for the reply
    bool too_strong = false;                  // droppers exist on the bot's map, all above its level
};

// `drops` is creature loot id -> chance of the item per kill, `skins` the same for skinning loot (only for a bot with Skinning).
Hunt PlanHunt(Player const* bot, std::unordered_map<std::uint32_t, float> const& drops,
              std::unordered_map<std::uint32_t, float> const& skins = {})
{
    Hunt h;
    std::uint32_t const skinning = skins.empty() ? 0u : bot->GetSkillValue(SKILL_SKINNING);
    if (drops.empty() && !skinning)
        return h;
    std::unordered_set<std::uint32_t> only_skin;   // creature entries that give it by skinning alone
    // creature entry -> chance, through every difficulty's loot id
    std::unordered_map<std::uint32_t, float> by_entry;
    float best = 0.f;
    for (auto const& [entry, ct] : sObjectMgr->GetCreatureTemplates())
        for (auto const& [diff, cd] : ct.difficultyStore)
        {
            auto const d = cd.LootID ? drops.find(cd.LootID) : drops.end();
            auto const k = skinning && cd.SkinLootID ? skins.find(cd.SkinLootID) : skins.end();
            float const drop = d == drops.end() ? 0.f : d->second;
            float const chance = std::max(drop, k == skins.end() ? 0.f : k->second);
            if (chance < kMinDropChance)
                continue;
            if (drop < kMinDropChance)
                only_skin.insert(entry);
            else
                only_skin.erase(entry);
            float& c = by_entry[entry];
            c = std::max(c, chance);
            best = std::max(best, c);
        }
    if (by_entry.empty())
        return h;
    FactionTemplateEntry const* mine = bot->GetFactionTemplateEntry();
    std::uint32_t const max_level = bot->GetLevel() + kHuntOverLevel;
    std::vector<go::Spawn> spawns;
    std::vector<go::Known> known;
    std::unordered_map<std::uint32_t, std::uint32_t> spawns_of;
    for (auto const& [spawn_id, data] : sObjectMgr->GetAllCreatureData())
    {
        if (data.mapId != bot->GetMapId())
            continue;
        auto const e = by_entry.find(data.id);
        if (e == by_entry.end() || e->second < best * 0.25f)
            continue;
        CreatureTemplate const* t = sObjectMgr->GetCreatureTemplate(data.id);
        if (!t || t->Classification != CreatureClassifications::Normal || t->type == CREATURE_TYPE_CRITTER)
            continue;
        FactionTemplateEntry const* ft = sFactionTemplateStore.LookupEntry(t->faction);
        if (!ft || !mine || !(ft->IsHostileTo(mine) || mine->IsHostileTo(ft)))
            continue;
        std::uint32_t const level = SpawnLevel(spawn_id, data, *t);
        if (!level)
            continue;
        if (level > max_level)
        {
            h.too_strong = true;
            continue;
        }
        if (only_skin.count(data.id) && skinning < SkinningFor(level))
            continue;
        spawns.push_back({ data.spawnPoint.GetPositionX(), data.spawnPoint.GetPositionY(), data.spawnPoint.GetPositionZ() });
        if (bot->GetExactDist2d(spawns.back().x, spawns.back().y) <= float(kMaxRange))
            known.push_back({ spawn_id, spawns.back().x, spawns.back().y, spawns.back().z });
        h.mobs.insert(data.id);
        ++spawns_of[data.id];
    }
    h.known = std::make_shared<std::vector<go::Known> const>(std::move(known));
    h.spots = go::PickSpots(spawns, bot->GetPositionX(), bot->GetPositionY(), float(kMaxRange));
    if (h.spots.empty())
    {
        h.mobs.clear();
        return h;
    }
    // the reply names the creature with the most spawns among the hunted
    std::uint32_t top = 0, top_n = 0;
    for (auto const& [entry, n] : spawns_of)
        if (n > top_n || (n == top_n && entry < top))
        {
            top = entry;
            top_n = n;
        }
    if (CreatureTemplate const* t = sObjectMgr->GetCreatureTemplate(top))
        h.mob_name = t->Name;
    return h;
}

bool KnowsRecipeFor(Player const* bot, std::uint32_t item)
{
    for (auto const& [spell, state] : bot->GetSpellMap())
    {
        if (state.state == PLAYERSPELL_REMOVED || state.disabled)
            continue;
        SpellInfo const* si = sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE);
        if (!si)
            continue;
        for (SpellEffectInfo const& eff : si->GetEffects())
            if (eff.Effect == SPELL_EFFECT_CREATE_ITEM && eff.ItemType == item)
                return true;
    }
    return false;
}

// ---- Making the item from parts (Bot/CraftPlan.h) --------------------------------------------------------------------------------
bool CraftParts()
{
    return sConfigMgr->GetBoolDefault("Playerbot.GuildOrders.CraftParts", false, true);
}

// Orders for what comes out of the water: the bot fishes for it (and, as a part of a recipe, cooks it then).
bool GoesFishing()
{
    return sConfigMgr->GetBoolDefault("Playerbot.GuildOrders.Fish", false, true);
}

// The most one order may spend at the auction house, in copper. 0 = never there.
std::uint64_t AuctionMaxCopper()
{
    return std::uint64_t(std::clamp(sConfigMgr->GetIntDefault("Playerbot.GuildOrders.AuctionMaxGold", 0, true), 0, 100000)) * 10000u;
}

struct ItemSource
{
    std::unordered_set<std::uint32_t> go_loot;            // gameobject loot ids
    std::unordered_map<std::uint32_t, float> drops;       // creature loot id -> chance per kill
    std::unordered_map<std::uint32_t, float> skins;       // skinning loot id -> chance
    // worked out when first asked for, kept for the order
    std::optional<std::vector<NodeKind>> kinds;
    std::optional<Hunt> hunt;
    std::optional<bool> fish;                             // some water on the bot's continent gives it
    std::unordered_map<std::uint32_t, bool> patch;        // number of usable node kinds -> the bot's continent has a patch
};

struct Sources
{
    std::unordered_map<std::uint32_t, ItemSource> items;
    std::unordered_set<std::uint32_t> keep;               // the parts: not sold while the order runs
    bool no_bank = false;                                 // the guild bank did not give what it should: not asked again
    std::optional<std::uint32_t> auction_faction;         // of the nearest auctioneer, 0 = none on this continent
};

constexpr std::size_t kStandSpots = 4;
constexpr float kNpcReach = 3.5f;
constexpr float kFocusReach = 6.0f;
constexpr float kFishReach = 45.0f;          // this close to the water the exact place at the shore is looked for
constexpr std::uint32_t kFishingPole = 6256;
constexpr std::uint32_t kActGapMs = 3000;
constexpr std::uint32_t kAuctionGapMs = 15000;   // a buy is only sent again when the first one surely brought nothing
constexpr std::uint32_t kMaxTries = 6;       // buys or casts in a row that brought nothing
constexpr std::uint32_t kMaxStuck = 4;       // steps in a row that had to be given up
constexpr std::uint32_t kSpareSlots = 4;     // bag slots a plan leaves free

using Book = std::unordered_map<std::uint32_t, std::vector<cp::Recipe>>;

// The tool items by the totem category they stand for: the lowest item level first.
std::uint32_t ToolFor(std::uint32_t category)
{
    static std::unordered_map<std::uint32_t, std::uint32_t> known;   // world thread only
    auto [it, fresh] = known.try_emplace(category, 0u);
    if (fresh)
    {
        std::uint32_t best_level = 0;
        for (auto const& [entry, t] : sObjectMgr->GetItemTemplateStore())
            if (t.GetTotemCategory() && DB2Manager::IsTotemCategoryCompatibleWith(t.GetTotemCategory(), category)
                && (!it->second || t.GetBaseItemLevel() < best_level || (t.GetBaseItemLevel() == best_level && entry < it->second)))
            {
                it->second = entry;
                best_level = t.GetBaseItemLevel();
            }
    }
    return it->second;
}

// Every recipe the bot knows and can cast now, by what it makes.
Book BookOf(Player const* bot)
{
    Book out;
    for (auto const& [spell, state] : bot->GetSpellMap())
    {
        if (state.state == PLAYERSPELL_REMOVED || state.disabled)
            continue;
        SpellInfo const* si = sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE);
        if (!si || bot->GetSpellHistory()->HasCooldown(spell))
            continue;
        for (SpellEffectInfo const& eff : si->GetEffects())
        {
            if (eff.Effect != SPELL_EFFECT_CREATE_ITEM || !eff.ItemType)
                continue;
            cp::Recipe r;
            r.spell = spell;
            r.item = eff.ItemType;
            r.yield = std::uint32_t(std::max(eff.CalcValueAsInt(bot), 1));
            for (std::size_t i = 0; i < si->Reagent.size(); ++i)
                if (si->Reagent[i] > 0 && si->ReagentCount[i] > 0)
                    r.parts.push_back({ std::uint32_t(si->Reagent[i]), std::uint32_t(si->ReagentCount[i]), false });
            if (r.parts.empty())
                break;   // made from nothing: no trade recipe
            for (std::uint16_t const category : si->TotemCategory)
                if (category && !bot->HasItemTotemCategory(category))
                    if (std::uint32_t const tool = ToolFor(category))
                        r.parts.push_back({ tool, 1, true });
            out[r.item].push_back(std::move(r));
            break;
        }
    }
    return out;
}

// Everything the recipes for `item` are made of, down to kMaxDepth.
std::vector<std::uint32_t> PartsOf(Book const& book, std::uint32_t item)
{
    std::vector<std::uint32_t> all{ item };
    std::size_t from = 0;
    for (std::uint32_t depth = 0; depth < cp::kMaxDepth; ++depth)
    {
        std::size_t const to = all.size();
        for (; from < to; ++from)
            if (auto const it = book.find(all[from]); it != book.end())
                for (cp::Recipe const& r : it->second)
                    for (cp::Part const& p : r.parts)
                        if (std::find(all.begin(), all.end(), p.item) == all.end())
                            all.push_back(p.item);
    }
    all.erase(all.begin());
    return all;
}

struct Place { go::Spot spot; std::uint32_t npc = 0; std::uint32_t faction = 0; };

void KeepNearest(Player const* bot, std::vector<Place>& places)
{
    auto const far = [bot](Place const& p) { return bot->GetExactDist(p.spot.x, p.spot.y, p.spot.z); };
    std::sort(places.begin(), places.end(), [&](Place const& a, Place const& b) { return far(a) < far(b); });
    if (places.size() > kStandSpots)
        places.resize(kStandSpots);
}

// The land of the other faction (its cities and camps): the guards there kill the bot.
bool EnemyLand(Player const* bot, float x, float y, float z)
{
    AreaTableEntry const* a = sAreaTableStore.LookupEntry(bot->GetMap()->GetAreaId(bot->GetPhaseShift(), x, y, z));
    std::uint8_t const mask = a ? a->FactionGroupMask : 0;
    std::uint8_t const mine = bot->GetTeam() == ALLIANCE ? 2 : 4;   // FactionGroup.db2: 2 Alliance, 4 Horde
    return (mask & 6) && !(mask & mine);
}

// The gameobjects of the bot's continent that `wanted` picks, nearest first.
std::vector<Place> ObjectPlaces(Player const* bot, auto wanted)
{
    std::unordered_set<std::uint32_t> entries;
    for (auto const& [entry, gt] : sObjectMgr->GetGameObjectTemplates())
        if (wanted(gt))
            entries.insert(entry);
    std::vector<Place> all;
    for (auto const& [low, d] : sObjectMgr->GetAllGameObjectData())
        if (d.mapId == bot->GetMapId() && entries.count(d.id))
            all.push_back({ { d.spawnPoint.GetPositionX(), d.spawnPoint.GetPositionY(), d.spawnPoint.GetPositionZ(), 1 }, 0, 0 });
    auto const far = [bot](Place const& p) { return bot->GetExactDist(p.spot.x, p.spot.y, p.spot.z); };
    std::sort(all.begin(), all.end(), [&](Place const& a, Place const& b) { return far(a) < far(b); });
    std::vector<Place> out;
    for (Place const& p : all)
    {
        if (out.size() >= kStandSpots)
            break;
        if (!EnemyLand(bot, p.spot.x, p.spot.y, p.spot.z))
            out.push_back(p);
    }
    return out;
}

std::vector<Place> Vaults(Player const* bot)
{
    return ObjectPlaces(bot, [](GameObjectTemplate const& t) { return t.type == GAMEOBJECT_TYPE_GUILD_BANK; });
}

std::vector<Place> FocusPlaces(Player const* bot, std::uint32_t focus)
{
    return ObjectPlaces(bot, [focus](GameObjectTemplate const& t)
    {
        return t.type == GAMEOBJECT_TYPE_SPELL_FOCUS && (t.spellFocus.spellFocusType == focus || t.spellFocus.spellFocusType2 == focus
            || t.spellFocus.spellFocusType3 == focus || t.spellFocus.spellFocusType4 == focus);
    });
}

std::vector<Place> Auctioneers(Player const* bot)
{
    std::vector<Place> out;
    FactionTemplateEntry const* mine = bot->GetFactionTemplateEntry();
    for (auto const& [spawn, d] : sObjectMgr->GetAllCreatureData())
    {
        if (d.mapId != bot->GetMapId())
            continue;
        CreatureTemplate const* t = sObjectMgr->GetCreatureTemplate(d.id);
        if (!t || !((d.npcflag ? *d.npcflag : t->npcflag) & UNIT_NPC_FLAG_AUCTIONEER))
            continue;
        FactionTemplateEntry const* theirs = sFactionTemplateStore.LookupEntry(t->faction);
        if (!mine || !theirs || theirs->IsHostileTo(mine))
            continue;
        out.push_back({ { d.spawnPoint.GetPositionX(), d.spawnPoint.GetPositionY(), d.spawnPoint.GetPositionZ(), 1 }, d.id, t->faction });
    }
    KeepNearest(bot, out);
    return out;
}

// What `count` of a stackable item costs at that auction house now; 0 = too few listed, or more than the bot has.
std::uint64_t AuctionPrice(Player const* bot, std::uint32_t faction, std::uint32_t item, std::uint32_t count)
{
    ItemTemplate const* t = sObjectMgr->GetItemTemplate(item);
    AuctionHouseObject* house = t && t->GetMaxStackSize() > 1 ? sAuctionMgr->GetAuctionsMap(faction) : nullptr;
    CommodityQuote const* quote = house ? house->CreateCommodityQuote(bot, item, count) : nullptr;
    if (!quote)
        return 0;
    std::uint64_t const price = quote->TotalPrice;
    house->CancelCommodityQuote(bot->GetGUID());
    return price;
}

// The item in the bot's mail, free of charge, delivered or still on its way (it is not bought a second time meanwhile).
std::uint32_t InMail(Player const* bot, std::uint32_t item)
{
    std::uint32_t n = 0;
    for (Mail const* m : bot->GetMails())
        if (m && m->state != MAIL_STATE_DELETED && !m->COD)
            for (MailItemInfo const& i : m->items)
                if (i.item_template == item)
                    if (Item const* it = const_cast<Player*>(bot)->GetMItem(i.item_guid))
                        n += it->GetCount();
    return n;
}

std::uint64_t VendorPrice(std::uint32_t item, std::uint32_t count)
{
    ItemTemplate const* t = sObjectMgr->GetItemTemplate(item);
    std::uint32_t const per = t ? std::max<std::uint32_t>(t->GetBuyCount(), 1) : 1;
    return t ? (std::uint64_t(t->GetBuyPrice()) * count + per - 1) / per : 0;
}

bool HasSource(Player* bot, Order const& o, std::uint32_t item, std::uint32_t count, cp::Source source)
{
    ItemSource& of = o.sources->items[item];
    switch (source)
    {
        case cp::Source::Mail:
            return InMail(bot, item) >= count;
        case cp::Source::Bank:
            // not the ordered item of an order that puts it there
            return GuildBank() && !o.sources->no_bank && !(o.to_bank && item == o.item) && GuildBankStock::CountOf(bot, item) >= count
                && !Vaults(bot).empty();
        case cp::Source::Fish:
            if (!GoesFishing() || !FishJobs::IsFish(item))
                return false;
            if (!FishJobs::HasPole(bot) && (!bot->HasEnoughMoney(VendorPrice(kFishingPole, 1)) || RemoteSupply::SellerSpots(bot, kFishingPole, 1).empty()))
            {
                TC_LOG_INFO("playerbot.v2", "[guild_order] {} has no fishing pole and gets none on map {}", bot->GetName(), bot->GetMapId());
                return false;
            }
            if (!of.fish)
            {
                of.fish = !FishJobs::WatersFor(bot, item, 1).empty();
                if (!*of.fish)
                    TC_LOG_INFO("playerbot.v2", "[guild_order] {} knows no water with item {} (Fishing {}, map {})", bot->GetName(), item,
                                bot->GetSkillValue(SKILL_FISHING), bot->GetMapId());
            }
            return *of.fish;
        case cp::Source::Gather:
        {
            if (!of.kinds)
                of.kinds = NodeKindsForLoot(of.go_loot);
            Nodes const n = UsableNodes(bot, *of.kinds);
            if (n.entries.empty())
                return false;
            auto [it, fresh] = of.patch.try_emplace(std::uint32_t(n.entries.size()), false);   // more kinds in reach with more skill
            if (fresh)
                it->second = !FarmSpots(bot, n.entries).empty();
            return it->second;
        }
        case cp::Source::Vendor:
            return bot->HasEnoughMoney(VendorPrice(item, count)) && !RemoteSupply::SellerSpots(bot, item, 1).empty();
        case cp::Source::Hunt:
            if (!of.hunt)
                of.hunt = PlanHunt(bot, of.drops, of.skins);
            return !of.hunt->spots.empty();
        case cp::Source::Auction:
        {
            std::uint64_t const most = AuctionMaxCopper();
            if (!most || o.auction_spent >= most)
                return false;
            if (!o.sources->auction_faction)
            {
                std::vector<Place> const at = Auctioneers(bot);
                o.sources->auction_faction = at.empty() ? 0u : at.front().faction;
            }
            std::uint32_t const faction = *o.sources->auction_faction;
            std::uint64_t const price = faction ? AuctionPrice(bot, faction, item, count) : 0;
            return price && price <= most - o.auction_spent;
        }
        default:
            return false;
    }
}

char const* GoalEvent(cp::Source s)
{
    switch (s)
    {
        case cp::Source::Mail:    return "pickup";
        case cp::Source::Bank:    return "frombank";
        case cp::Source::Fish:    return "fish";
        case cp::Source::Vendor:  return "buy";
        case cp::Source::Auction: return "auction";
        case cp::Source::Craft:   return "make";
        default:                  return "fetch";
    }
}

void LogGoal(Order const& o)
{
    Player const* bot = ObjectAccessor::FindConnectedPlayer(PlayerGuid(o.bot));
    if (!bot)
        return;
    AddLog(o.player, o.bot, bot->GetName(), GoalEvent(o.goal.source), o.goal.item, 0, o.goal.count,
           o.spot < o.spots.size() ? ZoneName(bot, o.spots[o.spot]) : std::string());
}

void SetPlaces(Order& o, std::vector<Place> const& places, float stand)
{
    for (Place const& p : places)
    {
        o.spots.push_back(p.spot);
        if (p.npc)
            o.npcs.push_back(p.npc);
    }
    o.stand = stand;
}

// Plans what is missing from the bags and takes up the first step. False: there is no way (`missing`: the parts nothing gives).
bool NextGoal(Player* bot, Order& o, std::uint32_t now_ms, std::vector<std::uint32_t>* missing)
{
    std::uint32_t const have = bot->GetItemCount(o.item, false);
    if (have >= o.want)
        return true;
    Book const book = BookOf(bot);
    o.sources->keep.clear();
    for (std::uint32_t const part : PartsOf(book, o.item))
        o.sources->keep.insert(part);
    cp::World w;
    w.have = [bot](std::uint32_t item) { return bot->GetItemCount(item, false); };
    w.recipes = [&book](std::uint32_t item) { auto const it = book.find(item); return it == book.end() ? nullptr : &it->second; };
    w.can = [bot, &o](std::uint32_t item, std::uint32_t count, cp::Source s) { return HasSource(bot, o, item, count, s); };
    // Parts for all of it may not fit into the bags: then a part of the count is made first.
    cp::Plan plan;
    for (std::uint32_t batch = o.want - have; batch; batch /= 2)
    {
        plan = cp::Make(w, o.item, batch);
        std::uint32_t slots = 0;
        for (cp::Step const& s : plan.steps)
            if (s.source != cp::Source::Craft && s.item != o.item)
            {
                ItemTemplate const* t = sObjectMgr->GetItemTemplate(s.item);
                std::uint32_t const stack = t ? std::max<std::uint32_t>(t->GetMaxStackSize(), 1) : 1;
                slots += (s.count + stack - 1) / stack;
            }
        if (plan.ok && (!slots || slots + kSpareSlots <= bot->GetFreeInventorySlotCount()))
            break;
    }
    if (!plan.ok)
    {
        if (missing)
            *missing = plan.missing;
        return false;
    }

    o.goal = plan.steps.front();
    if (o.goal.source == cp::Source::Fish && !FishJobs::HasPole(bot))
        o.goal = { cp::Source::Vendor, kFishingPole, 1, 0 };   // first the pole, then it plans again
    FishJobs::Clear(o.bot);
    o.goal_have = bot->GetItemCount(o.goal.item, false);
    o.goal_want = o.goal_have + o.goal.count;
    o.spots.clear();
    o.nodes.clear();
    o.mobs.clear();
    o.known.reset();
    o.target = 0;
    o.look_ms = 0;
    o.npcs.clear();
    o.spot = 0;
    o.stand = 0.f;
    o.focus = 0;
    o.tries = 0;
    o.acted_ms = 0;
    o.auction_pending = 0;
    o.last_gain_ms = o.spot_since_ms = now_ms;
    ItemSource& of = o.sources->items[o.goal.item];
    switch (o.goal.source)
    {
        case cp::Source::Gather:
            o.nodes = UsableNodes(bot, *of.kinds).entries;
            o.spots = FarmSpots(bot, o.nodes, &o.known);
            break;
        case cp::Source::Hunt:
            of.hunt = PlanHunt(bot, of.drops, of.skins);   // again, from where the bot is now
            o.mobs = of.hunt->mobs;
            o.spots = of.hunt->spots;
            o.known = of.hunt->known;
            break;
        case cp::Source::Vendor:
        {
            std::vector<Place> places;
            for (RemoteSupply::Stop const& s : RemoteSupply::SellerSpots(bot, o.goal.item, kStandSpots))
                places.push_back({ { s.x, s.y, s.z, 1 }, s.creature, 0 });
            SetPlaces(o, places, kNpcReach);
            break;
        }
        case cp::Source::Auction:
            SetPlaces(o, Auctioneers(bot), kNpcReach);
            break;
        case cp::Source::Bank:
            SetPlaces(o, Vaults(bot), kNpcReach);
            break;
        case cp::Source::Fish:
        {
            std::vector<Place> places;
            for (FishJobs::Water const& w : FishJobs::WatersFor(bot, o.goal.item, kStandSpots))
                places.push_back({ { w.x, w.y, w.z, 1 }, 0, 0 });
            SetPlaces(o, places, kFishReach);
            break;
        }
        case cp::Source::Mail:
            SetPlaces(o, ObjectPlaces(bot, [](GameObjectTemplate const& t) { return t.type == GAMEOBJECT_TYPE_MAILBOX; }), kNpcReach);
            break;
        case cp::Source::Craft:
            if (SpellInfo const* si = sSpellMgr->GetSpellInfo(o.goal.spell, DIFFICULTY_NONE))
                o.focus = si->RequiresSpellFocus;
            if (o.focus)
                SetPlaces(o, FocusPlaces(bot, o.focus), kFocusReach);
            else
                SetPlaces(o, { { { bot->GetPositionX(), bot->GetPositionY(), bot->GetPositionZ(), 1 }, 0, 0 } }, kFocusReach);
            break;
    }
    if (o.spots.empty())
    {
        if (missing)
            *missing = { o.goal.item };
        return false;
    }
    TC_LOG_INFO("playerbot.v2", "[guild_order] {} item {}: step {} of {} ({} item {} x{}, {} spots)", bot->GetName(), o.item, 1,
                plan.steps.size(), GoalEvent(o.goal.source), o.goal.item, o.goal.count, o.spots.size());
    return true;
}

// Does what the step asks for at its spot. True when something was sent off (it counts as a try until the item comes in).
bool Act(Player* bot, Order& o)
{
    std::uint32_t const have = bot->GetItemCount(o.goal.item, false);
    std::uint32_t const left = o.goal_want > have ? o.goal_want - have : 0;
    if (o.goal.source == cp::Source::Craft)
    {
        if (bot->IsMounted())
            Push(bot, DismountIntent{});
        else
            Push(bot, CastSpellIntent{ o.goal.spell, ObjectGuid::Empty, true });
        return true;
    }
    if (o.goal.source == cp::Source::Fish)
    {
        if (FishJobs::Has(o.bot))
            return false;   // it is at it (idle:fish_job)
        go::Spot const& s = o.spots[o.spot];
        std::vector<FishJobs::Job> const shores = FishJobs::Shores(bot, s.x, s.y, s.z, 40.0f, 6);
        if (shores.empty())
            return true;    // no dry place here: after a few looks the next water
        if (o.shore_n >= shores.size())
        {
            o.shore_n = 0;
            o.tries = kMaxTries;
            return true;    // no way to any of them: the next water
        }
        FishJobs::Set(o.bot, shores[(o.bot + o.shore_n) % shores.size()]);
        o.shore_ms = GameTime::GetGameTimeMS();
        return false;
    }
    if (o.goal.source == cp::Source::Bank)
    {
        GameObject const* vault = bot->FindNearestGameObjectOfType(GAMEOBJECT_TYPE_GUILD_BANK, 10.0f);
        if (!vault)
            return true;
        std::uint32_t rest = left;
        for (GuildBankStock::Stack const& s : GuildBankStock::Takeable(bot, o.goal.item))
        {
            if (!rest)
                break;
            std::uint32_t const n = std::min(rest, s.count);
            Push(bot, GuildBankWithdrawItemIntent{ vault->GetGUID(), s.tab, s.slot, INVENTORY_SLOT_BAG_0, NULL_SLOT, n });
            rest -= n;
        }
        GuildBankStock::Refresh(bot, true);
        return true;
    }
    if (o.goal.source == cp::Source::Mail)
    {
        GameObject const* box = bot->FindNearestGameObjectOfType(GAMEOBJECT_TYPE_MAILBOX, 10.0f);
        if (!box)
            return true;
        std::uint32_t taken = 0;
        for (Mail const* m : bot->GetMails())
            if (m && m->state != MAIL_STATE_DELETED && !m->COD && m->deliver_time <= GameTime::GetGameTime())
                for (MailItemInfo const& i : m->items)
                    if (i.item_template == o.goal.item && taken < 5)
                    {
                        Push(bot, MailTakeItemIntent{ box->GetGUID(), m->messageID, i.item_guid });
                        ++taken;
                    }
        return taken > 0;   // nothing there yet: it waits
    }
    // a vendor or auctioneer: where it stands now, not where its spawn is
    Creature* npc = o.spot < o.npcs.size() ? bot->FindNearestCreature(o.npcs[o.spot], 30.0f, true) : nullptr;
    if (!npc)
        return true;
    if (!bot->IsWithinDistInMap(npc, INTERACTION_DISTANCE))
    {
        go::Spot& s = o.spots[o.spot];
        s.x = npc->GetPositionX();
        s.y = npc->GetPositionY();
        s.z = npc->GetPositionZ();
        return true;
    }
    if (bot->IsMounted())
        Push(bot, DismountIntent{});
    if (o.goal.source == cp::Source::Vendor)
    {
        ItemTemplate const* t = sObjectMgr->GetItemTemplate(o.goal.item);
        std::uint32_t const stack = t ? std::max<std::uint32_t>(t->GetMaxStackSize(), 1) : 1;
        std::uint32_t rest = left;
        for (std::uint32_t i = 0; i < 5 && rest; ++i)
        {
            std::uint32_t const n = std::min(rest, stack);
            Push(bot, VendorBuyByEntryIntent{ npc->GetGUID(), o.goal.item, n });
            rest -= n;
        }
        return true;
    }
    std::uint64_t const most = AuctionMaxCopper();
    std::uint64_t const price = AuctionPrice(bot, npc->GetFaction(), o.goal.item, o.goal.count);
    if (price && o.auction_spent + price <= most)
    {
        o.auction_pending = price;
        Push(bot, EconomyIntent{ EconomyOp::AhBuyCommodity{ npc->GetGUID(), o.goal.item, o.goal.count, price } });
        TC_LOG_INFO("playerbot.v2", "[guild_order] {} buys item {} x{} at the auction house for {} copper", bot->GetName(), o.goal.item,
                    o.goal.count, price);
    }
    return true;
}

// One look at the present step (once a second). False: the order cannot be finished.
bool WorkGoal(Player* bot, Order& o, std::uint32_t now_ms, std::vector<std::uint32_t>& missing)
{
    std::uint32_t const have = bot->GetItemCount(o.goal.item, false);
    bool done = have >= o.goal_want;
    if (!done && o.goal.source == cp::Source::Auction && InMail(bot, o.goal.item) >= o.goal.count)
    {
        o.auction_spent += o.auction_pending;   // it is paid for and waits in the mailbox: the next plan fetches it
        done = true;
    }
    auto next = [&]
    {
        if (!NextGoal(bot, o, now_ms, &missing))
            return false;
        LogGoal(o);
        return true;
    };
    if (done)
    {
        o.stuck = 0;
        return next();
    }
    if (have > o.goal_have)
    {
        o.last_gain_ms = now_ms;
        o.tries = 0;
    }
    o.goal_have = have;
    if (o.stand <= 0.f || o.spot >= o.spots.size())
        return true;   // gathering and hunting: the farm rule works the spots, Next() changes them

    go::Spot const& s = o.spots[o.spot];
    // A place at the water it does not get to (across the lake, under a cliff): another one after a minute.
    if (FishJobs::Job job; o.goal.source == cp::Source::Fish && FishJobs::Get(o.bot, job))
    {
        if (bot->IsInCombat() || bot->GetExactDist2d(job.x, job.y) <= 4.0f)
            o.shore_ms = now_ms;
        else if (now_ms - o.shore_ms > 60000u)
        {
            TC_LOG_INFO("playerbot.v2", "[fish_job] {} does not get to its place at ({:.0f},{:.0f}), takes another", bot->GetName(), job.x, job.y);
            FishJobs::Clear(o.bot);
            ++o.shore_n;
        }
        return true;
    }
    if (bot->GetExactDist(s.x, s.y, s.z) > o.stand + 2.0f
        || (bot->isMoving() && o.goal.source != cp::Source::Fish)   // to the bank from here: the walk would end in the middle of the lake
        || bot->IsInCombat() || bot->IsNonMeleeSpellCast(false)
        || now_ms - o.acted_ms < (o.goal.source == cp::Source::Auction ? kAuctionGapMs : kActGapMs))
        return true;
    if (o.tries >= kMaxTries)
    {
        o.tries = 0;
        if (o.spot + 1 < o.spots.size())
        {
            FishJobs::Clear(o.bot);
            ++o.spot;   // another vendor, forge or mailbox
            o.spot_since_ms = now_ms;
            return true;
        }
        TC_LOG_INFO("playerbot.v2", "[guild_order] {} item {}: {} of item {} brought nothing", bot->GetName(), o.item, GoalEvent(o.goal.source),
                    o.goal.item);
        if (o.goal.source == cp::Source::Bank)
            o.sources->no_bank = true;   // no right to take it, or someone was faster: another way
        if (o.goal.source == cp::Source::Fish)
            o.sources->items[o.goal.item].fish = false;
        return ++o.stuck < kMaxStuck && next();
    }
    o.acted_ms = now_ms;
    if (Act(bot, o))
        ++o.tries;
    return true;
}

void Plan(ObjectGuid player_guid, ObjectGuid bot_guid, std::uint32_t item, std::uint32_t want, QueryResult rows, bool to_bank, bool resume = false,
          bool was_away = false);
void Lookup(ObjectGuid player_guid, ObjectGuid bot_guid, std::uint32_t item, std::uint32_t want, bool to_bank, bool resume, bool was_away);
// Out of the player's group, off to work. World thread, g_mutex not held (the group hooks ask IsAway).
void LeaveGroup(Player* bot)
{
    if (BotAI* ai = Services::Registry().ai(BotId(bot->GetGUID().GetCounter())))
        ai->exit_manual();   // a Stay order of the group does not hold it here
    if (Group* g = bot->GetGroup())
        g->RemoveMember(bot->GetGUID());
}

// An order whose items are all in the bags: nothing to get, only the way to a mailbox (Tick). World thread, g_mutex not held.
void TakeReady(Player* bot, ObjectGuid player, std::string const& player_name, std::uint32_t item, std::uint32_t want, std::uint32_t have,
               bool away, char const* event, std::string const& detail, bool to_bank = false)
{
    std::uint32_t const now_ms = GameTime::GetGameTimeMS();
    Order o;
    o.bot = bot->GetGUID().GetCounter();
    o.player = player;
    o.player_name = player_name;
    o.item = item;
    o.want = want;
    o.map = bot->GetMapId();
    o.started_ms = o.last_gain_ms = o.spot_since_ms = now_ms;
    o.last_have = have;
    o.quarter = go::Quarter(have, want);
    o.to_bank = to_bank;
    o.away = away;
    if (std::string_view(event) == "resumed")
        o.resumed_ms = std::max(now_ms, 1u);
    {
        std::lock_guard<std::mutex> lock(g_mutex);
        if (auto old = g_orders.find(o.bot); old != g_orders.end())
            o.away = o.away || old->second.away;   // still off for the order this one replaces
        g_orders[o.bot] = o;
    }
    SaveOrder(o);
    LogOrder(o, event, have, detail);
}

void Handle(Inbox const& in, std::uint32_t now_ms)
{
    Player* player = ObjectAccessor::FindConnectedPlayer(in.player);
    Player* bot = ObjectAccessor::FindConnectedPlayer(in.bot);
    if (!player || !bot)
        return;
    std::string const to = player->GetName();
    go::Request const req = go::ParseRequest(in.text, MaxCount());
    if (req.type == go::Kind::None)
        return;
    std::uint64_t const id = bot->GetGUID().GetCounter();

    go::Who who;
    who.enabled = Enabled();
    std::uint32_t const owner = Services::Owners().GetOwner(id).account_id;
    who.bot_owned = owner != 0 && (!player->GetSession() || owner != player->GetSession()->GetAccountId());
    who.same_group = SameGroup(player, bot);
    who.bot_in_group = bot->GetGroup() != nullptr;
    who.bot_guild = bot->GetGuildId();
    who.player_guild = player->GetGuildId();
    {
        std::lock_guard<std::mutex> lock(g_mutex);
        auto it = g_orders.find(id);
        who.same_group = who.same_group || (it != g_orders.end() && it->second.away && it->second.player == in.player);
        who.busy_for_other = it != g_orders.end() && it->second.player != in.player;
        if (req.type == go::Kind::List && go::Refusal(who) == nullptr)
        {
            if (it == g_orders.end())
                Say(bot, to, "I'm not working on an order.");
            else
                Say(bot, to, fmt::format("Working on {} for you: {} of {} so far.", Link(it->second.item),
                                         std::min(bot->GetItemCount(it->second.item, false), it->second.want), it->second.want));
            return;
        }
        if (req.type == go::Kind::Cancel && go::Refusal(who) == nullptr)
        {
            if (it == g_orders.end())
                Say(bot, to, "I'm not working on an order.");
            else
            {
                Say(bot, to, it->second.away ? "Ok, I stopped your order. I'm coming back." : "Ok, I stopped your order.");
                Ended(it->second, "cancelled", bot->GetItemCount(it->second.item, false), now_ms);
                g_orders.erase(it);
            }
            return;
        }
    }
    if (char const* why = go::Refusal(who))
    {
        std::string_view const w = why;
        if (w == "disabled")
            return;   // a server without guild orders: the bot ignores the word like any other chatter
        if (req.type == go::Kind::Get)
            AddLog(in.player, id, bot->GetName(), "refused", req.item_entry, 0, req.count, why);
        Say(bot, to, w == "owned"     ? "Sorry, I only take orders from the player I belong to."
                   : w == "not_guild" ? "I only take orders from my own guild or my group."
                   : w == "in_group"  ? "I'm busy with my group right now, ask me later."
                                      : "I'm already working on an order for someone else.");
        return;
    }

    std::uint32_t const item = req.item_entry ? req.item_entry : FindItemByName(req.name);
    ItemTemplate const* t = item ? sObjectMgr->GetItemTemplate(item) : nullptr;
    if (!t)
    {
        AddLog(in.player, id, bot->GetName(), "refused", 0, 0, req.count, "unknown");
        Say(bot, to, "I don't know that item. Send me a link to it.");
        return;
    }
    if (t->GetBonding() == BIND_ON_ACQUIRE || t->GetBonding() == BIND_QUEST)
    {
        AddLog(in.player, id, bot->GetName(), "refused", item, 0, req.count, "bound");
        Say(bot, to, fmt::format("{} binds when picked up, I can't give it to you.", Link(item)));
        return;
    }

    if (req.to_bank)
    {
        if (!GuildBank())
        {
            AddLog(in.player, id, bot->GetName(), "refused", item, 0, req.count, "bankoff");
            Say(bot, to, "I can't use the guild bank on this realm. Ask me without \"bank\" and I'll mail it to you.");
            return;
        }
        if (!bot->GetGuildId() || bot->GetGuildId() != player->GetGuildId())
        {
            AddLog(in.player, id, bot->GetName(), "refused", item, 0, req.count, "bankguild");
            Say(bot, to, "I'm not in your guild, so I can't put anything into its bank.");
            return;
        }
    }
    std::uint32_t const want = req.count;
    if (std::uint32_t const have = bot->GetItemCount(item, false); have >= want)
    {
        GuildBankStock::Refresh(bot, true);
        TakeReady(bot, in.player, to, item, want, have, false, "taken", "bags", req.to_bank);
        return;
    }

    Lookup(in.player, in.bot, item, want, req.to_bank, false, false);
}

void Lookup(ObjectGuid player_guid, ObjectGuid bot_guid, std::uint32_t item, std::uint32_t want, bool to_bank, bool resume, bool was_away)
{
    if (GuildBank())
        GuildBankStock::Refresh(ObjectAccessor::FindConnectedPlayer(bot_guid), true);   // read by the time the loot rows are in
    std::uint64_t const id = bot_guid.GetCounter();

    // Where the item comes from: a herb or ore node (gameobject loot), a creature's drop (its own loot or one reference level down).
    // The first SELECT names every column: the result set refuses two columns with the same name (Chance twice crashed dev 12-08).
    // Read on the database's async worker; Plan finishes the order on the world thread when the rows are in.
    {
        std::lock_guard<std::mutex> lock(g_mutex);
        if (!g_planning.insert(id).second)
            return;   // the bot is still looking up its last order word
    }
    // With parts on: the item and everything its recipes are made of, in one query.
    std::string items = std::to_string(item);
    if (Player* bot = CraftParts() ? ObjectAccessor::FindConnectedPlayer(bot_guid) : nullptr)
    {
        if (ProfessionTrainer::Enabled())
            ProfessionTrainer::Teach(bot);   // so a recipe that is due is known now
        for (std::uint32_t const part : PartsOf(BookOf(bot), item))
            items += "," + std::to_string(part);
    }
    std::string const sql = fmt::format(
        "SELECT 0 AS src, CAST(Entry AS UNSIGNED) AS entry, Chance AS chance, CAST(GroupId AS UNSIGNED) AS grp, Chance AS ref_chance, CAST(GroupId AS UNSIGNED) AS ref_grp, CAST(Item AS UNSIGNED) AS item "
        "FROM gameobject_loot_template WHERE ItemType = 0 AND Item IN ({0}) "
        "UNION ALL SELECT 1, CAST(Entry AS UNSIGNED), Chance, CAST(GroupId AS UNSIGNED), Chance, CAST(GroupId AS UNSIGNED), CAST(Item AS UNSIGNED) "
        "FROM creature_loot_template WHERE ItemType = 0 AND Item IN ({0}) "
        "UNION ALL SELECT 2, CAST(l.Entry AS UNSIGNED), l.Chance, CAST(l.GroupId AS UNSIGNED), rl.Chance, CAST(rl.GroupId AS UNSIGNED), CAST(rl.Item AS UNSIGNED) "
        "FROM creature_loot_template l JOIN reference_loot_template rl ON rl.Entry = l.Item AND rl.ItemType = 0 "
        "WHERE l.ItemType = 1 AND rl.Item IN ({0}) "
        "UNION ALL SELECT 3, CAST(Entry AS UNSIGNED), Chance, CAST(GroupId AS UNSIGNED), Chance, CAST(GroupId AS UNSIGNED), CAST(Item AS UNSIGNED) "
        "FROM skinning_loot_template WHERE ItemType = 0 AND Item IN ({0})", items);
    g_queries.AddCallback(WorldDatabase.AsyncQuery(sql.c_str()).WithCallback(
        [=](QueryResult r) { Plan(player_guid, bot_guid, item, want, r, to_bank, resume, was_away); }));
}

// The second half of an order word: the loot rows are in. Gather, make, hunt, or say why not.
void Plan(ObjectGuid player_guid, ObjectGuid bot_guid, std::uint32_t item, std::uint32_t want, QueryResult rows, bool to_bank, bool resume, bool was_away)
{
    std::uint64_t const id = bot_guid.GetCounter();
    {
        std::lock_guard<std::mutex> lock(g_mutex);
        g_planning.erase(id);
    }
    Player* player = ObjectAccessor::FindConnectedPlayer(player_guid);
    Player* bot = ObjectAccessor::FindConnectedPlayer(bot_guid);
    if (!bot || (!player && !(resume && WhileOffline())))
        return;
    if (bot->GetGroup() && player && !SameGroup(player, bot))
        return;
    std::string to;
    if (player)
        to = player->GetName();
    else
        sCharacterCache->GetCharacterNameByGuid(player_guid, to);
    if (to.empty())
        return;
    bool const grouped = bot->GetGroup() != nullptr;
    // An order taken up again that cannot go on (another map, a lost skill) ends here with a line in the log.
    auto refuse = [&](std::string const& why)
    {
        if (player)
            Say(bot, to, why);
        AddLog(player_guid, id, bot->GetName(), "failed", item, std::min(bot->GetItemCount(item, false), want), want, why);
        if (resume)
        {
            ForgetSaved(id);
            if (was_away && !grouped)
            {
                std::lock_guard<std::mutex> lock(g_mutex);
                g_home[id] = Homing{ player_guid, GameTime::GetGameTimeMS(), 0, {} };
            }
        }
    };
    std::uint32_t const now_ms = GameTime::GetGameTimeMS();
    std::uint32_t const have = bot->GetItemCount(item, false);
    if (have >= want)   // taken up again with everything in the bags: only the mail is left
    {
        TakeReady(bot, player_guid, to, item, want, have, was_away, resume ? "resumed" : "taken", "bags", to_bank);
        return;
    }

    auto sources = std::make_shared<Sources>();
    if (rows)
        do
        {
            Field* f = rows->Fetch();
            ItemSource& of = sources->items[std::uint32_t(f[6].GetUInt64())];
            std::uint32_t const kind = std::uint32_t(f[0].GetUInt64());
            std::uint32_t const loot = std::uint32_t(f[1].GetUInt64());
            // a reference row: the reference's own roll (0 = always) times the item's chance inside the reference
            float const ref_roll = f[2].GetFloat() > 0.f ? std::min(f[2].GetFloat(), 100.f) / 100.f : 1.f;
            float const chance = kind == 2 ? ref_roll * DropChance(f[4].GetFloat(), std::uint32_t(f[5].GetUInt64()))
                                           : DropChance(f[2].GetFloat(), std::uint32_t(f[3].GetUInt64()));
            if (kind == 0)
                of.go_loot.insert(loot);
            else
            {
                float& c = (kind == 3 ? of.skins : of.drops)[loot];
                c = std::min(1.f, c + chance);   // a direct row and a reference roll of one table add up
            }
        } while (rows->NextRow());

    Order o;
    o.bot = id;
    o.player = player_guid;
    o.player_name = to;
    o.item = item;
    o.want = want;
    o.to_bank = to_bank;
    o.map = bot->GetMapId();
    o.started_ms = o.last_gain_ms = o.spot_since_ms = now_ms;
    o.last_have = have;
    ItemSource& own = sources->items[item];
    std::unordered_set<std::uint32_t> const& go_loot = own.go_loot;
    std::unordered_map<std::uint32_t, float> const& creature_loot = own.drops;

    Nodes const n = UsableNodes(bot, NodeKindsForLoot(go_loot));
    ItemTemplate const* const tmpl = sObjectMgr->GetItemTemplate(item);
    if (CraftParts() && tmpl && !tmpl->HasFlag(ITEM_FLAG_CONJURED))
    {
        o.sources = sources;
        std::vector<std::uint32_t> missing;
        if (!NextGoal(bot, o, now_ms, &missing))
        {
            std::string names;
            for (std::uint32_t const m : missing)
                if (m != item)
                    names += (names.empty() ? "" : ", ") + Link(m);
            Hunt const h = own.hunt.value_or(Hunt{});
            refuse(!names.empty() ? fmt::format("I can't get everything for {}. Missing: {}.", Link(item), names)
                 : n.skill_low    ? fmt::format("I need {} {} skill to gather {}, I'm not there yet.", n.skill_low,
                                                n.skill == SKILL_MINING ? "Mining" : "Herbalism", Link(item))
                 : h.too_strong   ? fmt::format("What drops {} around here is too strong for me to farm alone.", Link(item))
                 : GoesFishing() && FishJobs::IsFish(item) ? fmt::format("I can't get {}: I know no water around here where it bites and that I have the skill for.", Link(item))
                                  : fmt::format("I can't get {}: I know no recipe for it and nothing here gives it.", Link(item)));
            return;
        }
        // Everything is in the bags and it can be made on the spot: the craft order code does it, without leaving the group.
        if (player && !to_bank && o.goal.source == cp::Source::Craft && o.goal.item == item && o.stand > 0.f && o.npcs.empty() && !o.focus
            && want - have <= PlayerCraftOrders::MaxItems())
        {
            AddLog(player_guid, id, bot->GetName(), "taken", item, have, want, "craft");
            if (resume)
                ForgetSaved(id);
            PlayerCraftOrders::Order(player, bot, fmt::format("craft |hitem:{}|h[x]|h x{}", item, want - have));
            return;
        }
        Say(bot, to, fmt::format("On it: {} x{}. I have {}, I'll get what is missing and mail them to you.", Link(item), want, have));
    }
    else if (!n.entries.empty())
    {
        o.nodes = n.entries;
        o.spots = FarmSpots(bot, n.entries, &o.known);
        if (o.spots.empty())
        {
            refuse(fmt::format("There's nowhere on this continent near me where I can gather {}.", Link(item)));
            return;
        }
        Say(bot, to, fmt::format("On it: {} x{}. I have {}, I'll gather the rest in {} and mail them to you.", Link(item), want, have,
                                 ZoneName(bot, o.spots.front())));
    }
    else if (KnowsRecipeFor(bot, item))
    {
        // made, not gathered: the craft order code does it with what the bot carries and mails it (it needs the player here)
        if (!player)
        {
            g_saved.push_back({ id, player_guid, item, want, was_away, 0, to_bank, 0, true });
            return;
        }
        AddLog(player_guid, id, bot->GetName(), "taken", item, have, want, "craft");
        if (resume)
            ForgetSaved(id);
        PlayerCraftOrders::Order(player, bot, fmt::format("craft |hitem:{}|h[x]|h x{}", item, want - have));
        return;
    }
    else
    {
        Hunt h = PlanHunt(bot, creature_loot);
        if (h.spots.empty())
        {
            if (n.skill_low)
                refuse(fmt::format("I need {} {} skill to gather {}, I'm not there yet.", n.skill_low,
                                         n.skill == SKILL_MINING ? "Mining" : "Herbalism", Link(item)));
            else if (h.too_strong)
                refuse(fmt::format("What drops {} around here is too strong for me to farm alone.", Link(item)));
            else
                refuse(fmt::format("I can't get {} yet. I can gather herbs and ore, hunt for drops, or make things I know the "
                                         "recipe for.", Link(item)));
            return;
        }
        o.mobs = std::move(h.mobs);
        o.spots = std::move(h.spots);
        o.known = std::move(h.known);
        Say(bot, to, fmt::format("On it: {} x{}. I have {}, I'll hunt {} in {} for the rest and mail them to you.", Link(item), want, have,
                                 h.mob_name.empty() ? std::string("for it") : h.mob_name, ZoneName(bot, o.spots.front())));
    }

    TC_LOG_INFO("playerbot.v2", "[guild_order] {} takes {} x{} for {} (has {}, {} spots, {} node kinds, {} creature kinds)", bot->GetName(),
                item, want, to, have, o.spots.size(), o.nodes.size(), o.mobs.size());
    o.away = was_away;
    o.quarter = go::Quarter(have, want);
    o.resumed_ms = resume ? std::max(now_ms, 1u) : 0u;
    std::string const zone = ZoneName(bot, o.spots.front());
    {
        // away before it leaves: the group hooks let a companion go that is just removed
        std::lock_guard<std::mutex> lock(g_mutex);
        if (auto old = g_orders.find(id); old != g_orders.end())
            o.away = o.away || old->second.away;
        o.away = o.away || grouped;
        g_home.erase(id);
        g_orders[id] = o;
    }
    SaveOrder(o);
    LogOrder(o, resume ? "resumed" : "taken", have, zone);
    if (grouped)
    {
        LeaveGroup(bot);
        LogOrder(o, "left", have, zone);
    }
    else if (BotAI* ai = Services::Registry().ai(BotId(id)))
        ai->exit_manual();   // an old Follow or Stay order would hold it here
    if (o.sources)
        LogGoal(o);
}


// Pushes the mails for `o.want` of the item. False: nothing could be sent.
bool MailOut(Player* bot, Order& o, std::uint32_t now_ms)
{
    std::uint32_t left = o.want;
    std::uint32_t sent = 0;
    o.sent = 0;
    for (Item* it : bot->GetItemListByEntry(o.item, false))
    {
        if (!left)
            break;
        if (it->IsSoulBound())
            continue;
        std::uint32_t const n = std::min(left, it->GetCount());
        if (Push(bot, MailSendItemIntent{ o.player_name, it->GetGUID(), n, 0, 0, "Your guild order", "Gathered for you." }))
        {
            left -= n;
            sent += n;
        }
    }
    o.mailing = sent > 0;
    o.mail_ms = now_ms;
    return sent > 0;
}

// Puts what is left of the order into the guild bank. False: no tab takes it.
bool BankIn(Player* bot, Order const& o, std::uint32_t left)
{
    GameObject const* vault = bot->FindNearestGameObjectOfType(GAMEOBJECT_TYPE_GUILD_BANK, 10.0f);
    std::vector<Item*> const stacks = bot->GetItemListByEntry(o.item, false);
    int const tab = GuildBankStock::TabFor(bot, std::uint32_t(stacks.size()));
    if (!vault || tab < 0)
        return false;
    for (Item* it : stacks)
    {
        if (!left)
            break;
        std::uint32_t const n = std::min(left, it->GetCount());
        if (Push(bot, GuildBankDepositItemIntent{ vault->GetGUID(), std::uint8_t(tab), NULL_SLOT, it->GetBagSlot(), it->GetSlot(), n }))
            left -= n;
    }
    GuildBankStock::Refresh(bot, true);
    return true;
}

std::vector<Place> Mailboxes(Player const* bot)
{
    return ObjectPlaces(bot, [](GameObjectTemplate const& t) { return t.type == GAMEOBJECT_TYPE_MAILBOX; });
}

// May this bot log in by itself for its order? A companion always. A player's own character only with the switch, within the realm's
// limit of alts played as bots, and never while its player stands at the character list: the same character would load twice.
bool MayLoginAlone(std::uint64_t low, bool& own)
{
    std::uint32_t const account = sCharacterCache->GetCharacterAccountIdByGuid(PlayerGuid(low));
    own = account && !Services::Accounts().is_pool_account(account);
    if (!own)
        return account != 0;
    if (!WhileOfflineAlts() || Services::SessionMgr().HeadlessCountOnAccount(account) >= Services::Config().max_alts_as_bots())
        return false;
    WorldSession const* person = sWorld->FindSession(account);
    return !person || (person->GetPlayer() && person->GetPlayer()->IsInWorld());
}

// An own character that logged in for its order logs out again when the order is over and nobody of its account plays.
void SendSelfLoginsHome(std::uint32_t now_ms)
{
    for (auto it = g_self_login.begin(); it != g_self_login.end();)
    {
        std::uint64_t const low = it->first;
        bool busy = std::any_of(g_saved.begin(), g_saved.end(), [&](Saved const& w) { return w.bot == low; });
        Player* bot = ObjectAccessor::FindConnectedPlayer(PlayerGuid(low));
        WorldSession const* person = sWorld->FindSession(sCharacterCache->GetCharacterAccountIdByGuid(PlayerGuid(low)));
        if ((person && person->GetPlayer()) || (!bot && !busy))
        {
            it = g_self_login.erase(it);   // its player is here and decides, or it is gone already
            continue;
        }
        {
            std::lock_guard<std::mutex> lock(g_mutex);
            busy = busy || g_orders.count(low) || g_planning.count(low);
        }
        if (busy || !bot)
        {
            it->second = 0;
            ++it;
            continue;
        }
        if (!it->second)
            it->second = std::max(now_ms, 1u);
        // a fight only puts it off: a bot that wanders about fights again and again
        if (now_ms - it->second < kSelfLogoutMs || bot->IsInCombat())
        {
            ++it;
            continue;
        }
        {
            std::lock_guard<std::mutex> lock(g_mutex);
            g_home.erase(low);
        }
        TC_LOG_INFO("playerbot.v2", "[guild_order] {} logs out again: its order is over and its player is offline", bot->GetName());
        Services::SessionMgr().LogoutBot(PlayerGuid(low));
        it = g_self_login.erase(it);
    }
}

// Orders of the database: read once, taken up again when the bot and the player are both here.
void ResumeSaved(std::uint32_t now_ms)
{
    if (!Enabled())
        return;
    if (!g_loaded)
    {
        g_loaded = true;
        OrderCatalog::Load();
        std::uint64_t const now = std::uint64_t(GameTime::GetGameTime());
        CharacterDatabase.PExecute("DELETE FROM playerbot_v2_guild_order_log WHERE at < {}", now - 30u * 86400u);
        if (QueryResult q = CharacterDatabase.PQuery("SELECT bot_guid, player_guid, item_entry, want, away FROM playerbot_v2_guild_order "
                "WHERE taken_at >= {}", now - std::uint64_t(kSavedDays) * 86400u))
            do
            {
                Field* f = q->Fetch();
                g_saved.push_back({ f[0].GetUInt64(), PlayerGuid(f[1].GetUInt64()), f[2].GetUInt32(), f[3].GetUInt32(),
                                    (f[4].GetUInt8() & kSavedAway) != 0, 0, (f[4].GetUInt8() & kSavedToBank) != 0, 0, false });
            } while (q->NextRow());
        if (!g_saved.empty())
            TC_LOG_INFO("playerbot.v2", "[guild_order] {} orders wait for their bot and player", g_saved.size());
    }
    for (auto it = g_saved.begin(); it != g_saved.end();)
    {
        Player* bot = ObjectAccessor::FindConnectedPlayer(PlayerGuid(it->bot));
        Player* player = ObjectAccessor::FindConnectedPlayer(it->player);
        bool const alone = !player && !it->needs_player && WhileOffline();   // the player is not needed for it
        if (!bot || (!player && !alone) || !bot->IsInWorld() || (player && !player->IsInWorld()) || !Services::Registry().has(it->bot))
        {
            it->ready_ms = 0;
            // After a restart nobody calls the bot while its player is away: it logs in by itself.
            bool own = false;
            if (!bot && alone && now_ms > kLoginAfterStartMs && (!it->login_ms || now_ms - it->login_ms >= kLoginRetryMs)
                && MayLoginAlone(it->bot, own))
            {
                it->login_ms = now_ms;
                auto const r = Services::SessionMgr().LoginBot(PlayerGuid(it->bot));
                if (own && r.ok)
                    g_self_login[it->bot] = 0;
                TC_LOG_INFO("playerbot.v2", "[guild_order] bot {} logs in for its order while the player is offline{}{}", it->bot,
                            r.ok ? "" : ": ", r.reason);
            }
            ++it;
            continue;
        }
        if (!it->ready_ms)
            it->ready_ms = std::max(now_ms, 1u);
        if (now_ms - it->ready_ms < kResumeWaitMs || !bot->IsAlive())
        {
            ++it;
            continue;
        }
        Saved const w = *it;
        it = g_saved.erase(it);
        {
            std::lock_guard<std::mutex> lock(g_mutex);
            if (g_orders.count(w.bot))
                continue;   // it took a new one meanwhile
        }
        Lookup(w.player, bot->GetGUID(), w.item, w.want, w.to_bank, true, w.away);
    }
}

// Bots whose order is over and that left the player's group for it: back into the group and to the player.
void BringHome(std::uint32_t now_ms)
{
    std::vector<std::pair<std::uint64_t, Homing>> due;
    {
        std::lock_guard<std::mutex> lock(g_mutex);
        for (auto& [low, h] : g_home)
            if (std::int32_t(now_ms - h.next_ms) >= 0)
            {
                h.next_ms = now_ms + kHomeRetryMs;
                due.emplace_back(low, h);
            }
    }
    for (auto& [low, h] : due)
    {
        Player* bot = ObjectAccessor::FindConnectedPlayer(PlayerGuid(low));
        Player* player = ObjectAccessor::FindConnectedPlayer(h.player);
        bool const owned = Services::Owners().GetOwner(low).account_id != 0;
        char const* over = nullptr;
        std::string no;
        if (bot && !player && WhileOffline())
        {
            // its player is away: it waits, and goes back to the group when the player is there again
            std::lock_guard<std::mutex> lock(g_mutex);
            if (auto it = g_home.find(low); it != g_home.end())
                it->second.since_ms = now_ms;
            continue;
        }
        if (!bot || !player || now_ms - h.since_ms > kHomeGiveUpMs)
        {
            over = "lost";
            no = !bot ? "offline" : !player ? "player offline" : h.last_no;
        }
        else if (bot->GetGroup() && !SameGroup(player, bot))
        {
            over = "lost";
            no = "another group";
        }
        else
        {
            if (!bot->IsAlive() && bot->GetMapId() == player->GetMapId())
            {
                bot->ResurrectPlayer(1.0f);
                bot->SpawnCorpseBones();
            }
            no = Services::Population().BringToOwner(player, bot, "order over");
            if (no.empty())
                over = "returned";
        }
        {
            std::lock_guard<std::mutex> lock(g_mutex);
            auto it = g_home.find(low);
            if (it == g_home.end())
                continue;
            if (!over)
            {
                it->second.last_no = no;
                continue;
            }
            g_home.erase(it);
        }
        std::string name;
        sCharacterCache->GetCharacterNameByGuid(PlayerGuid(low), name);
        AddLog(h.player, low, name, over, 0, 0, 0, no);
        // a companion without its player is let go as after an uninvite; the player calls it again
        if (bot && owned && !SameGroup(player, bot) && std::string_view(over) == "lost")
            Services::Population().QueueCompanionRelease(BotId(low));
    }
}

void AcceptInvites(std::uint32_t now_ms)
{
    std::erase_if(g_accept, [now_ms](auto const& a)
    {
        Player* bot = ObjectAccessor::FindConnectedPlayer(PlayerGuid(a.first));
        if (!bot || bot->GetGuildId() || now_ms - a.second > kAcceptMs)
            return true;
        Guild* guild = bot->GetGuildIdInvited() ? sGuildMgr->GetGuildById(bot->GetGuildIdInvited()) : nullptr;
        if (!guild)
            return false;
        bot->SetGuildIdInvited(UI64LIT(0));
        guild->HandleAcceptMember(bot->GetSession());
        return true;
    });
}

} // namespace

bool IsOrderText(std::string const& text)
{
    if (!Enabled())
        return false;
    std::size_t i = text.find_first_not_of(" \t");
    if (i == std::string::npos || text.size() - i < 5)
        return false;
    std::string w = text.substr(i, 6);
    for (char& c : w)
        if (c >= 'A' && c <= 'Z')
            c = char(c - 'A' + 'a');
    return w.rfind("order", 0) == 0 && (w.size() == 5 || w[5] == ' ');
}

void Submit(ObjectGuid player, ObjectGuid bot, std::string const& text)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    if (g_inbox.size() < 256)
        g_inbox.push_back({ player, bot, text });
}

namespace {

// Is this spawn there now? The server knows it for the whole continent, also where nobody is: when it comes back and which of a pool is
// out. Where the ground is loaded the object itself is asked, and `k` moves to where a creature stands now.
bool IsUp(Map* map, go::Known& k, bool node)
{
    SpawnObjectType const type = node ? SPAWN_TYPE_GAMEOBJECT : SPAWN_TYPE_CREATURE;
    SpawnData const* d = node ? static_cast<SpawnData const*>(sObjectMgr->GetGameObjectData(k.id)) : sObjectMgr->GetCreatureData(k.id);
    if (!d || map->GetRespawnTime(type, k.id) > GameTime::GetGameTime())
        return false;
    if (node)
    {
        auto const [from, to] = map->GetGameObjectBySpawnIdStore().equal_range(k.id);
        for (auto it = from; it != to; ++it)
            return it->second->isSpawned() && it->second->getLootState() == GO_READY;
    }
    else
    {
        auto const [from, to] = map->GetCreatureBySpawnIdStore().equal_range(k.id);
        for (auto it = from; it != to; ++it)
        {
            it->second->GetPosition(k.x, k.y, k.z);
            return it->second->IsAlive();
        }
    }
    if (d->poolId && !map->GetPoolData().IsSpawnedObject(type, k.id))
        return false;
    if (d->spawnGroupData && !map->IsSpawnGroupActive(d->spawnGroupData->groupId))
        return false;
    return !map->IsGridLoaded(k.x, k.y);   // loaded and not there: an event's, or gone
}

// KnowSpawns: which spawn the bot goes for. Looks every minute what is up, at once when its target is gone. `g_mutex` is held.
void Seek(Player* bot, Order& o, std::uint32_t now_ms)
{
    if (o.seek_ms && now_ms - o.seek_ms < 1000)
        return;
    std::uint32_t const step = o.seek_ms ? now_ms - o.seek_ms : 0;
    o.seek_ms = std::max(now_ms, 1u);
    if (!KnowSpawns() || !o.known || o.known->empty() || o.stand > 0.f || !o.boxes.empty() || o.mailing || bot->GetMapId() != o.map
        || !bot->IsInWorld() || !bot->IsAlive())
    {
        o.target = 0;
        return;
    }
    bool const node = !o.nodes.empty();
    Map* map = bot->GetMap();
    if (o.target)
    {
        if (bot->IsInCombat() || bot->IsSitState() || bot->IsNonMeleeSpellCast(false) || bot->IsInFlight())
        {
            o.target_ms += step;   // that time does not count
            if (o.near_ms)
                o.near_ms += step;
        }
        go::Known k{ o.target, o.tx, o.ty, o.tz };
        if (!IsUp(map, k, node))
        {
            o.target = 0;
            o.look_ms = 0;
        }
        else
        {
            o.tx = k.x;
            o.ty = k.y;
            o.tz = k.z;
            if (bot->GetExactDist2d(k.x, k.y) > go::kSeekNear)
                o.near_ms = 0;
            else if (!o.near_ms)
                o.near_ms = std::max(now_ms, 1u);
            if ((o.near_ms && std::int32_t(now_ms - o.near_ms) > std::int32_t(go::kSeekNearMs))
                || std::int32_t(now_ms - o.target_ms) > std::int32_t(go::SeekWayMs(o.target_way)))
            {
                TC_LOG_INFO("playerbot.v2", "[guild_order] {} can't get at spawn {} ({:.0f},{:.0f},{:.0f}), {:.0f} yards off: leaves it alone",
                            bot->GetName(), o.target, k.x, k.y, k.z, bot->GetExactDist(k.x, k.y, k.z));
                o.skip[o.target] = now_ms + go::kSeekSkipMs;
                o.target = 0;
                o.look_ms = 0;
            }
        }
    }
    if (o.look_ms && now_ms - o.look_ms < go::kSeekEveryMs)
        return;
    o.look_ms = std::max(now_ms, 1u);
    std::erase_if(o.skip, [&](auto const& s) { return std::int32_t(now_ms - s.second) >= 0; });
    std::unordered_set<std::uint64_t> taken;   // another bot is on its way there
    for (auto const& [low, other] : g_orders)
        if (low != o.bot && other.target && other.map == o.map && !other.nodes.empty() == node)
            taken.insert(other.target);
    std::vector<go::Known> up;
    for (go::Known k : *o.known)
        if (!o.skip.count(k.id) && !taken.count(k.id) && bot->GetExactDist2d(k.x, k.y) <= float(kMaxRange) && IsUp(map, k, node))
            up.push_back(k);
    std::size_t i = go::kNoTarget;
    for (std::uint32_t paths = 0;; ++paths)
    {
        i = go::PickTarget(up, bot->GetPositionX(), bot->GetPositionY(), bot->GetPositionZ(), o.target);
        if (i == go::kNoTarget || up[i].measured || paths >= go::kSeekPaths)
            break;
        go::Known& k = up[i];
        float const straight = bot->GetExactDist2d(k.x, k.y);
        if (straight > go::kSeekMeasure)
            break;
        PathGenerator path(bot);
        bool const way = path.CalculatePath(k.x, k.y, k.z)
            && !(path.GetPathType() & (PATHFIND_NOPATH | PATHFIND_INCOMPLETE | PATHFIND_SHORT | PATHFIND_SHORTCUT));
        k.extra = way ? std::max(0.f, path.GetPathLength() - straight) : go::kSeekNoWay;
        k.measured = true;
    }
    if (i == go::kNoTarget)
    {
        o.target = 0;   // nothing is up: the spots, as without this
        return;
    }
    if (up[i].id == o.target)
        return;
    o.target = up[i].id;
    o.tx = up[i].x;
    o.ty = up[i].y;
    o.tz = up[i].z;
    o.target_ms = now_ms;
    o.near_ms = 0;
    o.target_way = bot->GetExactDist2d(o.tx, o.ty);
    TC_LOG_INFO("playerbot.v2", "[guild_order] {} heads for {} spawn {} at ({:.0f},{:.0f},{:.0f}), {:.0f} yards, {} of {} up", bot->GetName(),
                node ? "node" : "creature", o.target, o.tx, o.ty, o.tz, o.target_way, up.size(), o.known->size());
}

} // namespace

void Tick(std::uint32_t now_ms)
{
    std::vector<Inbox> inbox;
    {
        std::lock_guard<std::mutex> lock(g_mutex);
        inbox.swap(g_inbox);
    }
    for (Inbox const& in : inbox)
        Handle(in, now_ms);
    g_queries.ProcessReadyCallbacks();
    GuildBankStock::Tick();
    ResumeSaved(now_ms);
    SendSelfLoginsHome(now_ms);
    BringHome(now_ms);
    AcceptInvites(now_ms);

    std::vector<ObjectGuid> leave;   // done after the lock is gone
    {
    std::lock_guard<std::mutex> lock(g_mutex);
    for (auto it = g_orders.begin(); it != g_orders.end();)
    {
        Order& o = it->second;
        Player* bot = ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(o.bot));
        Player* player = ObjectAccessor::FindConnectedPlayer(o.player);
        auto tell = [&](std::string const& text) {
            if (bot && player)
                Say(bot, o.player_name, text);
            TC_LOG_INFO("playerbot.v2", "[guild_order] bot {} for {}: {}", o.bot, o.player_name, text);
        };

        if (o.mailing)
        {
            std::uint32_t const have = bot ? bot->GetItemCount(o.item, false) : 0;
            if (o.sent >= o.want)
            {
                tell(fmt::format("Done: mailed you {} x{}.", Link(o.item), o.want));
                Ended(o, "mailed", o.want, now_ms);
                it = g_orders.erase(it);
                continue;
            }
            if (now_ms - o.mail_ms > kMailWaitMs)
            {
                tell(o.sent ? fmt::format("I mailed you {} of {} {}, the rest did not go out. Ask me with \"order\" again, or trade me.",
                                          o.sent, o.want, Link(o.item))
                            : fmt::format("I have your {} but the mail failed. Ask me with \"order\" again, or trade me.", Link(o.item)));
                Ended(o, "failed", o.sent ? o.sent : have, now_ms, "mail");
                it = g_orders.erase(it);
                continue;
            }
            ++it;
            continue;
        }

        // At the vault: the bank says nothing back, the bags tell what went in.
        if (o.banking)
        {
            std::uint32_t const have = bot ? bot->GetItemCount(o.item, false) : 0;
            std::uint32_t const put = bot && o.bank_have > have ? o.bank_have - have : 0;
            if (bot && put >= o.want)
            {
                tell(fmt::format("Done: {} x{} lies in the guild bank.", Link(o.item), o.want));
                Ended(o, "banked", o.want, now_ms);
                it = g_orders.erase(it);
                continue;
            }
            if (now_ms - o.bank_ms < kActGapMs || !bot || bot->IsInCombat())
            {
                ++it;
                continue;
            }
            o.bank_ms = now_ms;
            if (o.bank_tries++ < 5 && BankIn(bot, o, o.want - put))
            {
                ++it;
                continue;
            }
            // no room, no right or no tab: the rest goes by mail
            o.want -= put;
            o.banking = o.to_bank = false;
            o.boxes.clear();
            tell(fmt::format("The guild bank doesn't take my {} x{}. I'm mailing it to you.", Link(o.item), o.want));
            LogOrder(o, "nobank", o.want);
            SaveOrder(o);
        }

        if (o.away && bot && !bot->IsAlive())
        {
            std::uint32_t const have = bot->GetItemCount(o.item, false);
            tell(fmt::format("I died on the way for {} ({} of {}). I'm coming back.", Link(o.item), std::min(have, o.want), o.want));
            Ended(o, "died", have, now_ms, ZoneName(bot, go::Spot{ bot->GetPositionX(), bot->GetPositionY(), bot->GetPositionZ(), 0 }));
            it = g_orders.erase(it);
            continue;
        }
        if (o.away && bot && bot->GetGroup())
        {
            if (o.resumed_ms && now_ms - o.resumed_ms < kLoginGroupMs)
                leave.push_back(bot->GetGUID());   // the login put it into the group again
            else
            {
                tell(fmt::format("I'm back with a group, so I stopped your order for {}.", Link(o.item)));
                o.away = false;   // nothing to come back to
                Ended(o, "called", bot->GetItemCount(o.item, false), now_ms);
                it = g_orders.erase(it);
                continue;
            }
        }

        go::State s;
        s.patient = o.away || !player;   // nobody waits beside it: no time limit
        s.want = o.want;
        s.online = bot != nullptr;
        s.now_ms = now_ms;
        s.started_ms = o.started_ms;
        s.spot = o.spot;
        s.spots = o.spots.size();
        if (bot)
        {
            o.offline_since_ms = 0;
            s.have = bot->GetItemCount(o.item, false);
            if (s.have > o.last_have)
                o.last_gain_ms = now_ms;
            o.last_have = s.have;
            if (std::uint32_t const q = go::Quarter(s.have, o.want); q > o.quarter && q < 4)
            {
                o.quarter = q;
                LogOrder(o, "progress", s.have);
            }
            // The step of the plan: worked, and the next one planned when it is done or cannot be done.
            if (o.sources && s.have < o.want && bot->GetMapId() == o.map && bot->IsAlive())
            {
                std::vector<std::uint32_t> missing;
                if (!WorkGoal(bot, o, now_ms, missing))
                {
                    std::string names;
                    for (std::uint32_t const m : missing)
                        names += (names.empty() ? "" : ", ") + Link(m);
                    tell(names.empty() ? fmt::format("I'm stuck making {} ({} of {}). Order ended.", Link(o.item), s.have, o.want)
                                       : fmt::format("I can't get everything for {} any more ({} of {}). Missing: {}.", Link(o.item), s.have,
                                                     o.want, names));
                    Ended(o, "failed", s.have, now_ms, names.empty() ? "stuck" : names);
                    it = g_orders.erase(it);
                    continue;
                }
                s.spot = o.spot;
                s.spots = o.spots.size();
            }
            Seek(bot, o, now_ms);
            // On its way the time at the spot does not run yet.
            if (o.spot < o.spots.size())
            {
                go::Spot const& at = o.spots[o.spot];
                if (at.x != o.way_x || at.y != o.way_y)
                {
                    o.way_x = at.x;
                    o.way_y = at.y;
                    o.way_ms = now_ms;
                }
                bool const there = bot->GetMapId() == o.map && bot->GetExactDist2d(at.x, at.y) < 2.f * go::kSpotRadius;
                if (!there && now_ms - o.way_ms < go::kWayMs)
                    o.spot_since_ms = now_ms;
            }
            // the order is for this continent: a bot that left it (a boat, a hearth to another capital) and does not get back gives up
            if (bot->GetMapId() != o.map && !o.spots.empty() && s.have < o.want && now_ms - o.way_ms >= go::kWayMs)
            {
                tell(fmt::format("I had to leave for another continent, so I stopped gathering {} ({} of {}).", Link(o.item),
                                 s.have, o.want));
                Ended(o, "failed", s.have, now_ms, "map");
                it = g_orders.erase(it);
                continue;
            }
        }
        else if (o.offline_since_ms == 0)
            o.offline_since_ms = now_ms ? now_ms : 1u;
        s.last_gain_ms = o.last_gain_ms;
        s.spot_since_ms = o.spot_since_ms;
        s.offline_since_ms = o.offline_since_ms;
        go::Step const step = go::Next(s);
        if (bot && !o.boxes.empty() && (step != go::Step::Deliver || bot->GetMapId() != o.box_map))
            o.boxes.clear();   // some of it is gone again, or it is on another map: from the start
        switch (step)
        {
            case go::Step::Deliver:
            {
                go::Post post = go::Post::GiveUp;
                if (o.boxes.empty())
                {
                    if (bot->GetGroup() && !SameGroup(player, bot))
                        break;   // busy with others: it goes when it is free
                    if (o.to_bank)
                    {
                        GuildBankStock::Refresh(bot, true);
                        for (Place const& p : Vaults(bot))
                            o.boxes.push_back(p.spot);
                        if (o.boxes.empty() || (GuildBankStock::Known(bot) && !GuildBankStock::HasTab(bot)))
                        {
                            tell(o.boxes.empty() ? std::string("There is no guild bank on this continent. I'm mailing it to you.")
                                                 : std::string("Our guild has no bank tab yet. I'm mailing it to you."));
                            LogOrder(o, "nobank", s.have);
                            o.boxes.clear();
                            o.to_bank = false;
                            SaveOrder(o);
                        }
                    }
                    if (!o.to_bank)
                        for (Place const& p : Mailboxes(bot))
                            o.boxes.push_back(p.spot);
                    o.box = 0;
                    o.box_map = bot->GetMapId();
                    o.box_since_ms = now_ms;
                    if (!o.boxes.empty())
                    {
                        std::string const zone = ZoneName(bot, o.boxes.front());
                        tell(o.to_bank ? fmt::format("I have your {} x{}. I'm taking it to the guild bank in {}.", Link(o.item), o.want, zone)
                                       : fmt::format("I have your {} x{}. I'm going to the mailbox in {} and mail it there.", Link(o.item), o.want, zone));
                        LogOrder(o, o.to_bank ? "tobank" : "tomail", s.have, zone);
                        if (bot->GetGroup())   // in your group it would stay at your side: it goes and comes back, as for a farm order
                        {
                            o.away = true;
                            SaveOrder(o);
                            leave.push_back(bot->GetGUID());
                        }
                        break;
                    }
                }
                else
                {
                    go::Spot const& b = o.boxes[o.box];
                    go::PostState p;
                    p.box = o.box;
                    p.boxes = o.boxes.size();
                    p.dist = bot->GetExactDist(b.x, b.y, b.z);
                    p.box_there = p.dist <= go::kBoxReach && bot->FindNearestGameObjectOfType(o.to_bank ? GAMEOBJECT_TYPE_GUILD_BANK : GAMEOBJECT_TYPE_MAILBOX, 10.0f);
                    p.busy = bot->isMoving() || bot->IsInCombat() || bot->IsNonMeleeSpellCast(false) || !bot->IsAlive();
                    p.since_ms = o.box_since_ms;
                    p.now_ms = now_ms;
                    post = go::NextPost(p);
                }
                if (post == go::Post::Walk)
                    break;
                if (post == go::Post::NextBox)
                {
                    ++o.box;
                    o.box_since_ms = now_ms;
                    LogOrder(o, o.to_bank ? "tobank" : "tomail", s.have, ZoneName(bot, o.boxes[o.box]));
                    break;
                }
                if (o.to_bank && post == go::Post::Send)
                {
                    o.banking = true;
                    o.bank_have = s.have;
                    o.bank_ms = now_ms - kActGapMs;
                    o.bank_tries = 0;
                    break;
                }
                if (o.to_bank)
                {
                    tell(fmt::format("I can't get to the guild bank with your {}. I'm mailing it to you.", Link(o.item)));
                    LogOrder(o, "nobank", s.have);
                    o.to_bank = false;
                    o.boxes.clear();
                    SaveOrder(o);
                    break;
                }
                if (post == go::Post::GiveUp || !MailOut(bot, o, now_ms))
                {
                    TradeShop::StoreDelivery(bot, o.player, o.item);
                    tell(post == go::Post::GiveUp
                        ? fmt::format("I have your {} x{} but can't get to a mailbox. Trade me and I'll hand it over.", Link(o.item), o.want)
                        : fmt::format("I have your {} x{} but couldn't mail it. Trade me and I'll hand it over.", Link(o.item), o.want));
                    Ended(o, "failed", s.have, now_ms, post == go::Post::GiveUp ? "nobox" : "mail");
                    it = g_orders.erase(it);
                    continue;
                }
                break;
            }
            case go::Step::NextSpot:
                FishJobs::Clear(o.bot);   // another water
                o.spot = go::SpotAfter(o.spot, o.spots.size());
                o.spot_since_ms = now_ms;
                if (bot && o.spots.size() > 1)
                    LogOrder(o, "spot", s.have, ZoneName(bot, o.spots[o.spot]));
                TC_LOG_INFO("playerbot.v2", "[guild_order] bot {} item {}: spot {} gave nothing for a while, next spot", o.bot, o.item, o.spot);
                break;
            case go::Step::EndNoSource:
                tell(fmt::format("I couldn't find more {} ({} of {}). Order ended, I keep what I have for you: ask me again later.",
                                 Link(o.item), s.have, o.want));
                Ended(o, "failed", s.have, now_ms, "source");
                it = g_orders.erase(it);
                continue;
            case go::Step::EndTimeout:
                tell(fmt::format("I'm giving up on {} for now ({} of {}).", Link(o.item), s.have, o.want));
                Ended(o, "failed", s.have, now_ms, "time");
                it = g_orders.erase(it);
                continue;
            case go::Step::EndGone:
                TC_LOG_INFO("playerbot.v2", "[guild_order] bot {} stayed offline, order for {} waits for its next login", o.bot, o.player_name);
                FishJobs::Clear(o.bot);
                g_saved.push_back({ o.bot, o.player, o.item, o.want, o.away, 0, o.to_bank, 0, false });
                it = g_orders.erase(it);
                continue;
            case go::Step::Farm:
                break;
        }
        ++it;
    }
    }
    for (ObjectGuid const g : leave)
        if (Player* bot = ObjectAccessor::FindConnectedPlayer(g))
            LeaveGroup(bot);
}

bool IsAway(std::uint64_t bot_low)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    if (g_home.count(bot_low))
        return true;
    auto it = g_orders.find(bot_low);
    return it != g_orders.end() && it->second.away;
}

std::vector<View> OrdersOf(ObjectGuid player)
{
    std::vector<View> out;
    std::uint32_t const now_ms = GameTime::GetGameTimeMS();
    auto name_of = [](std::uint64_t low)
    {
        std::string n;
        sCharacterCache->GetCharacterNameByGuid(PlayerGuid(low), n);
        return n;
    };
    std::lock_guard<std::mutex> lock(g_mutex);
    for (auto const& [low, o] : g_orders)
    {
        if (o.player != player)
            continue;
        Player* bot = ObjectAccessor::FindConnectedPlayer(PlayerGuid(low));
        View v;
        v.bot = low;
        v.bot_name = name_of(low);
        v.item = o.item;
        v.have = std::min(bot ? bot->GetItemCount(o.item, false) : o.last_have, o.want);
        v.want = o.want;
        v.state = !bot ? "wait" : o.mailing ? "mail" : !o.boxes.empty() ? (o.to_bank ? "tobank" : "tomail") : "work";
        v.away = o.away;
        v.spot = std::uint32_t(o.spots.empty() ? 0 : o.spot + 1);
        v.spots = std::uint32_t(o.spots.size());
        v.seconds = (now_ms - o.started_ms) / 1000u;
        if (bot && o.box < o.boxes.size())
            v.zone = ZoneName(bot, o.boxes[o.box]);
        else if (bot && o.target)
            v.zone = ZoneName(bot, go::Spot{ o.tx, o.ty, o.tz, 1 });
        else if (bot && o.spot < o.spots.size())
            v.zone = ZoneName(bot, o.spots[o.spot]);
        out.push_back(std::move(v));
    }
    for (Saved const& w : g_saved)
        if (w.player == player)
        {
            View v;
            v.bot = w.bot; v.bot_name = name_of(w.bot); v.item = w.item; v.want = w.want; v.state = "wait"; v.away = w.away;
            out.push_back(std::move(v));
        }
    for (auto const& [low, h] : g_home)
        if (h.player == player)
        {
            View v;
            v.bot = low; v.bot_name = name_of(low); v.state = "back"; v.away = true;
            out.push_back(std::move(v));
        }
    std::sort(out.begin(), out.end(), [](View const& a, View const& b) { return a.bot < b.bot; });
    return out;
}

bool Cancel(ObjectGuid player, std::uint64_t bot_low)
{
    for (auto it = g_saved.begin(); it != g_saved.end(); ++it)
        if (it->bot == bot_low && it->player == player)
        {
            Order o;
            o.bot = it->bot; o.player = it->player; o.item = it->item; o.want = it->want;
            LogOrder(o, "cancelled", 0);
            ForgetSaved(o.bot);
            g_saved.erase(it);
            return true;
        }
    Player const* bot = ObjectAccessor::FindConnectedPlayer(PlayerGuid(bot_low));
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    if (it == g_orders.end() || it->second.player != player)
        return false;
    if (it->second.mailing || it->second.banking)
        return false;   // the mail is already going out
    Ended(it->second, "cancelled", bot ? bot->GetItemCount(it->second.item, false) : 0, GameTime::GetGameTimeMS());
    g_orders.erase(it);
    return true;
}

std::vector<LogRow> LogOf(ObjectGuid player)
{
    std::deque<LogRow> const& d = LogDeque(player);
    return { d.begin(), d.end() };
}

void AddLog(ObjectGuid player, std::uint64_t bot, std::string const& bot_name, std::string const& event, std::uint32_t item,
            std::uint32_t have, std::uint32_t want, std::string const& detail)
{
    LogRow row{ std::uint64_t(GameTime::GetGameTime()), bot, bot_name, event, item, have, want, detail.substr(0, 150) };
    std::deque<LogRow>& d = LogDeque(player);
    d.push_front(row);
    if (d.size() > kLogKeep)
        d.pop_back();
    std::string n = row.bot_name, e = row.event, t = row.detail;
    CharacterDatabase.EscapeString(n);
    CharacterDatabase.EscapeString(e);
    CharacterDatabase.EscapeString(t);
    CharacterDatabase.PExecute("INSERT INTO playerbot_v2_guild_order_log (at, player_guid, bot_guid, bot_name, event, item_entry, have, "
        "want, detail) VALUES ({}, {}, {}, '{}', '{}', {}, {}, {}, '{}')", row.at, Low(player), bot, n, e, item, have, want, t);
    TC_LOG_INFO("playerbot.v2", "[guild_order] log {}: {} {} item {} {}/{} {}", player.ToString(), bot_name, event, item, have, want, detail);
    if (g_log_sink)
        g_log_sink(player, row);
}

void OnLog(void (*sink)(ObjectGuid, LogRow const&)) { g_log_sink = sink; }

char const* TakeIntoGuild(Player* player, Player* bot, bool answer_invite)
{
    if (!player || !bot || !player->GetSession() || !bot->GetSession())
        return "nobot";
    Guild* mine = player->GetGuild();
    Guild* theirs = bot->GetGuild();
    std::uint64_t const id = bot->GetGUID().GetCounter();
    std::uint32_t const owner = Services::Owners().GetOwner(id).account_id;
    go::Recruit r;
    r.is_bot = Services::Registry().has(id) && bot->GetSession()->IsBot();
    r.has_guild = mine != nullptr;
    if (mine)
        if (Guild::Member const* m = std::as_const(*mine).GetMember(player->GetGUID()))
            r.may_invite = mine->HasAnyRankRight(m->GetRankId(), GR_RIGHT_INVITE);
    r.same_faction = bot->GetTeam() == player->GetTeam();
    r.same_guild = mine && mine == theirs;
    r.others_bot = owner != 0 && owner != player->GetSession()->GetAccountId();
    r.guild_master = theirs && theirs->GetLeaderGUID() == bot->GetGUID();
    if (char const* why = go::RecruitRefusal(r))
    {
        if (std::string_view(why) == "master")
            Say(bot, player->GetName(), fmt::format("Thanks, but I'm the guild master of {}. I can't leave my guild.", theirs->GetName()));
        return why;
    }
    std::string const old = theirs ? theirs->GetName() : std::string();
    if (theirs)
        theirs->HandleLeaveMember(bot->GetSession());
    if (bot->GetGuildId())
        return "stuck";
    if (answer_invite)
        g_accept.emplace_back(id, GameTime::GetGameTimeMS());
    else
    {
        bot->SetGuildIdInvited(UI64LIT(0));
        mine->HandleAcceptMember(bot->GetSession());
        if (bot->GetGuildId() != mine->GetId())
            return "full";
    }
    AddLog(player->GetGUID(), id, bot->GetName(), "joined", 0, 0, 0, old);
    return nullptr;
}

bool Holds(std::uint64_t bot_low, std::uint32_t item_entry)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    return it != g_orders.end() && (it->second.item == item_entry || (it->second.sources && it->second.sources->keep.count(item_entry)));
}

bool FarmSpot(std::uint64_t bot_low, std::uint32_t map_id, float& x, float& y, float& z)
{
    std::uint32_t map = 0;
    return Goal(bot_low, map, x, y, z) && map == map_id;
}

bool Goal(std::uint64_t bot_low, std::uint32_t& map, float& x, float& y, float& z)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    if (it == g_orders.end() || it->second.mailing)
        return false;
    Order const& o = it->second;
    bool const to_box = o.box < o.boxes.size();
    if (!to_box && o.spot >= o.spots.size())
        return false;
    map = to_box ? o.box_map : o.map;
    if (!to_box && o.target)
    {
        x = o.tx;
        y = o.ty;
        z = o.tz;
        return true;
    }
    go::Spot const& s = to_box ? o.boxes[o.box] : o.spots[o.spot];
    x = s.x;
    y = s.y;
    z = s.z;
    return true;
}

bool HasOrder(std::uint64_t bot_low)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    return g_orders.count(bot_low) != 0;
}

bool Seeking(std::uint64_t bot_low)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    return it != g_orders.end() && it->second.target != 0 && !it->second.mailing && it->second.boxes.empty();
}

float StandWithin(std::uint64_t bot_low)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    return it == g_orders.end() || it->second.mailing ? 0.f : it->second.boxes.empty() ? it->second.stand : kNpcReach;
}

bool ToMailbox(std::uint64_t bot_low)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    return it != g_orders.end() && !it->second.boxes.empty();
}

void OnMailSent(std::uint64_t bot_low, ObjectGuid receiver, std::uint32_t item_entry, std::uint32_t count)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    if (it != g_orders.end() && it->second.mailing && it->second.item == item_entry && it->second.player == receiver)
        it->second.sent += count;
}

bool Deliver(Player* bot, ObjectGuid player, std::string const& player_name, std::uint32_t item, std::uint32_t count)
{
    if (!Enabled() || !bot || !count || bot->GetItemCount(item, false) < count || Mailboxes(bot).empty())
        return false;
    if (bot->GetGroup() && !SameGroup(ObjectAccessor::FindConnectedPlayer(player), bot))
        return false;
    {
        std::lock_guard<std::mutex> lock(g_mutex);
        if (g_orders.count(bot->GetGUID().GetCounter()))
            return false;
    }
    TakeReady(bot, player, player_name, item, count, bot->GetItemCount(item, false), false, "taken", "bags");
    return true;
}

bool IsOrderNode(std::uint64_t bot_low, std::uint32_t go_entry)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    return it != g_orders.end() && it->second.nodes.count(go_entry) != 0;
}

bool IsOrderMob(std::uint64_t bot_low, std::uint32_t creature_entry)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    return it != g_orders.end() && !it->second.mailing && it->second.mobs.count(creature_entry) != 0;
}

std::string Describe(std::uint64_t bot_low)
{
    Player* bot = ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(bot_low));
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_orders.find(bot_low);
    if (it == g_orders.end())
        return "no order";
    Order const& o = it->second;
    std::string where = "bags/craft";
    if (o.spot < o.spots.size())
        where = fmt::format("spot {}/{} ({:.0f},{:.0f},{:.0f}) map {}", o.spot + 1, o.spots.size(), o.spots[o.spot].x, o.spots[o.spot].y,
                            o.spots[o.spot].z, o.map);
    float dist = -1.0f;
    if (bot && o.spot < o.spots.size() && bot->GetMapId() == o.map)
        dist = bot->GetExactDist2d(o.spots[o.spot].x, o.spots[o.spot].y);
    return fmt::format("item {} {} of {} for {}, {}, bot {:.0f} y from it, {}, running {} s, last new item {} s ago",
                       o.item, bot ? std::min(bot->GetItemCount(o.item, false), o.want) : 0u, o.want, o.player_name, where, dist,
                       o.mailing ? "mailing" : "working", (GameTime::GetGameTimeMS() - o.started_ms) / 1000u,
                       (GameTime::GetGameTimeMS() - o.last_gain_ms) / 1000u);
}

std::vector<std::uint64_t> OrderBots()
{
    std::lock_guard<std::mutex> lock(g_mutex);
    std::vector<std::uint64_t> out;
    for (auto const& [bot, o] : g_orders)
        out.push_back(bot);
    return out;
}

bool PickTestPair(std::uint32_t item, std::string& bot_name, std::string& requester_name, std::string& why)
{
    // No herb or ore node gives the item: any free guild bot will do, its order word plans the hunt (or says why it can't).
    std::vector<NodeKind> const kinds = NodeKindsFor(item);
    bool const hunt = kinds.empty();
    std::vector<Player*> online;
    {
        std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
        for (auto const& [guid, p] : ObjectAccessor::GetPlayers())
            if (p && p->IsInWorld())
                online.push_back(p);
    }
    std::uint32_t gatherers = 0, in_guild = 0;
    for (Player* b : online)
    {
        std::uint64_t const id = b->GetGUID().GetCounter();
        if (!Services::Registry().has(id) || Services::Owners().GetOwner(id).account_id != 0 || b->GetGroup() || !b->IsAlive()
            || !b->GetMap() || b->GetMap()->Instanceable())
            continue;
        Nodes const n = hunt ? Nodes{} : UsableNodes(b, kinds);
        if (!hunt && n.entries.empty())
            continue;
        ++gatherers;
        if (!b->GetGuildId())
            continue;
        ++in_guild;
        Player* mate = nullptr;
        for (Player* m : online)
            if (m != b && m->GetGuildId() == b->GetGuildId())
            {
                mate = m;
                break;
            }
        if (!mate || (!hunt && FarmSpots(b, n.entries).empty()))
            continue;
        bot_name = b->GetName();
        requester_name = mate->GetName();
        return true;
    }
    why = hunt ? fmt::format("{} free world bots, {} of them in a guild, none with an online guild mate", gatherers, in_guild)
               : fmt::format("{} free world bots can gather it, {} of them in a guild, none with an online guild mate and a patch on its continent",
                             gatherers, in_guild);
    return false;
}

std::uint32_t Pending()
{
    std::lock_guard<std::mutex> lock(g_mutex);
    return std::uint32_t(g_orders.size());
}

} // namespace Playerbot::V2::GuildOrders
