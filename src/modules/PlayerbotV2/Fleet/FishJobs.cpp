// SPDX-License-Identifier: GPL-2.0-or-later
// FishJobs - see FishJobs.h.

#include "FishJobs.h"

#include "../Api/PlayerbotAPI.h"
#include "../Api/PlayerbotMovement.h"
#include "../Bot/BotAI.h"
#include "../Bot/BotRegistry.h"
#include "../Bot/FishRules.h"
#include "../Bot/Gear/BotGearGenerator.h"
#include "../Services.h"
#include "../Session/BotSessionMgr.h"
#include "../Util/ConfigReader.h"
#include "OwnerRegistry.h"

#include "Bag.h"
#include "Config.h"
#include "DB2Stores.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "Group.h"
#include "Item.h"
#include "Log.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "WorldSession.h"

#include <algorithm>
#include <fmt/format.h>
#include <fmt/ranges.h>
#include <set>
#include <mutex>
#include <optional>
#include <unordered_map>
#include <unordered_set>

namespace Playerbot::V2::FishJobs {
namespace {

namespace fr = ::Playerbot::V2::FishRules;

std::mutex g_mutex;                             // guards g_jobs
std::unordered_map<uint64, Job> g_jobs;

// ---- What the waters hold ----------------------------------------------------------------------------------------------------------
struct Catch
{
    std::unordered_map<uint32, std::vector<fr::Row>> waters;   // area or zone id -> rows
    std::unordered_set<uint32> items;
};

// fishing_loot_template, read once (about 2,500 rows). World thread.
Catch const& Catches()
{
    static Catch const all = []
    {
        Catch c;
        if (QueryResult r = WorldDatabase.Query("SELECT Entry, Item, Chance, GroupId FROM fishing_loot_template WHERE ItemType = 0 AND QuestRequired = 0"))
            do
            {
                Field* f = r->Fetch();
                c.waters[f[0].GetUInt32()].push_back({ f[1].GetUInt32(), f[2].GetFloat(), f[3].GetUInt8() });
                c.items.insert(f[1].GetUInt32());
            } while (r->NextRow());
        TC_LOG_INFO("playerbot.v2", "[fish_job] {} waters give {} items", c.waters.size(), c.items.size());
        return c;
    }();
    return all;
}

// The chance of `item` per catch in that area: its own list, else its parent's, as the bobber looks it up (GameObject::GetFishLoot).
float ChanceAt(uint32 area, uint32 item)
{
    Catch const& c = Catches();
    for (int up = 0; up < 5; ++up)
    {
        AreaTableEntry const* a = sAreaTableStore.LookupEntry(area);
        if (!a)
            return 0.f;
        if (auto const it = c.waters.find(area); it != c.waters.end())
            return fr::CatchChance(it->second, item);
        area = a->ParentAreaID;
    }
    return 0.f;
}

bool SkilledFor(Player const* bot, uint32 area_id)
{
    AreaTableEntry const* area = sAreaTableStore.LookupEntry(area_id);
    if (!area)
        return false;
    ContentTuningEntry const* ct = DB2Manager::GetContentTuningForArea(area);
    int32 const skill = bot->GetSkillValue(bot->GetProfessionSkillForExp(SKILL_FISHING, ct ? ct->ExpansionID : 0));
    return skill > 0 && skill >= sObjectMgr->GetFishingBaseSkillLevel(area);
}

bool EnemyLand(Player const* bot, uint32 area_id)
{
    AreaTableEntry const* a = sAreaTableStore.LookupEntry(area_id);
    uint8 const mask = a ? a->FactionGroupMask : 0;
    uint8 const mine = bot->GetTeam() == ALLIANCE ? 2 : 4;   // FactionGroup.db2: 2 Alliance, 4 Horde
    return (mask & 6) && !(mask & mine);
}

// The fishing pools' spawn points mark water with a shore; the area of each is looked up when first asked for.
struct Bank { float x, y, z; uint32 area; };   // dry ground at open water, and the area of that water
struct Pool { float x, y, z; std::optional<uint32> area; std::optional<std::vector<Bank>> banks; };
std::vector<Pool>& Pools(uint32 map)
{
    static std::unordered_map<uint32, std::vector<Pool>> const* built = nullptr;
    static std::unordered_map<uint32, std::vector<Pool>> pools;
    if (!built)
    {
        for (auto const& [low, d] : sObjectMgr->GetAllGameObjectData())
            if (GameObjectTemplate const* t = sObjectMgr->GetGameObjectTemplate(d.id); t && t->type == GAMEOBJECT_TYPE_FISHINGHOLE)
                pools[d.mapId].push_back({ d.spawnPoint.GetPositionX(), d.spawnPoint.GetPositionY(), d.spawnPoint.GetPositionZ(), {}, {} });
        built = &pools;
    }
    return pools[map];
}

// The banks along the water round a school of fish, up to 300 yards off. Schools often lie in a corner of the coast with a catch of its
// own; the fish of the whole zone bites a little farther on (Kalimdor: not one school in an area that gives Oily Blackmouth).
std::vector<Bank> const& BanksOf(Player const* bot, Pool& p)
{
    if (p.banks)
        return *p.banks;
    std::vector<Bank>& out = p.banks.emplace();
    Map* map = bot->GetMap();
    PhaseShift const& ps = bot->GetPhaseShift();
    for (float d : { 60.f, 120.f, 200.f, 300.f })
        for (int k = 0; k < 16; ++k)
        {
            float const a = float(k) * float(M_PI) / 8.f, x = p.x + std::cos(a) * d, y = p.y + std::sin(a) * d;
            float const ground = map->GetGridHeight(ps, x, y);
            if (ground < p.z + 0.3f || ground > p.z + 6.f)
                continue;
            for (int w = 0; w < 8; ++w)
            {
                float const b = float(w) * float(M_PI) / 4.f, wx = x + std::cos(b) * 14.f, wy = y + std::sin(b) * 14.f;
                if (map->GetGridHeight(ps, wx, wy) > p.z - 1.5f || std::fabs(map->GetWaterLevel(ps, wx, wy) - p.z) > 2.f)
                    continue;
                out.push_back({ x, y, ground, map->GetAreaId(ps, wx, wy, p.z) });
                break;
            }
        }
    return out;
}

// ---- "Fish here" ------------------------------------------------------------------------------------------------------------------
// Banks of open water within 600 y of the bot whose fish include `item`, nearest first, 80 y apart.
std::vector<Water> WatersRound(Player const* bot, uint32 item, std::size_t most)
{
    std::vector<Water> out;
    Map* map = bot->GetMap();
    PhaseShift const& ps = bot->GetPhaseShift();
    float const px = bot->GetPositionX(), py = bot->GetPositionY();
    for (float d = 20.f; d <= 600.f && out.size() < most; d += 20.f)
    {
        int const n = std::clamp(int(d / 5.f), 8, 48);
        for (int k = 0; k < n && out.size() < most; ++k)
        {
            float const a = float(k) * 2.f * float(M_PI) / float(n), dx = std::cos(a), dy = std::sin(a);
            float const wx = px + dx * d, wy = py + dy * d;
            float const level = map->GetWaterLevel(ps, wx, wy);
            if (level <= INVALID_HEIGHT || map->GetGridHeight(ps, wx, wy) > level - 1.5f || std::fabs(level - bot->GetPositionZ()) > 80.f)
                continue;
            bool close = false;
            for (Water const& w : out)
                close = close || std::hypot(w.x - wx, w.y - wy) < 80.f;
            uint32 const area = close ? 0 : map->GetAreaId(ps, wx, wy, level);
            if (close || ChanceAt(area, item) < fr::kWorthFishing || !SkilledFor(bot, area) || EnemyLand(bot, area))
                continue;
            for (float back = 3.f; back <= std::min(d, 45.f); back += 3.f)   // the bank on the bot's side
            {
                float const x = wx - dx * back, y = wy - dy * back, ground = map->GetGridHeight(ps, x, y);
                if (ground < level + 0.3f)
                    continue;
                if (ground <= level + 6.f)
                    out.push_back({ x, y, ground });
                break;
            }
        }
    }
    return out;
}

struct Party
{
    uint32 want = 0, caught = 0;
    uint32 start_ms = 0, last_catch_ms = 0;
    uint32 map = 0;
    float x = 0.f, y = 0.f;
    std::unordered_map<uint64, uint32> bots;   // bot -> the fish in its bags at the last look
};
std::unordered_map<ObjectGuid, Party> g_parties;   // world thread only
void (*g_over)(ObjectGuid, char const*, uint32, uint32) = nullptr;

// Everything in the bags that comes out of some water.
uint32 FishIn(Player const* bot)
{
    std::unordered_set<uint32> const& fish = Catches().items;
    uint32 n = 0;
    const_cast<Player*>(bot)->ForEachItem(ItemSearchLocation::Inventory, [&](Item* it)
    {
        if (fish.count(it->GetEntry()))
            n += it->GetCount();
        return ItemSearchCallbackResult::Continue;
    });
    return n;
}

// The bots `me` may send: headless bots of the group that are the player's, or that nobody owns while the player leads the group.
std::vector<Player*> Bots(Player* me)
{
    std::vector<Player*> out;
    Group const* g = me->GetGroup();
    if (!g || !me->GetSession())
        return out;
    uint32 const account = me->GetSession()->GetAccountId();
    for (GroupReference const& ref : g->GetMembers())
    {
        Player* m = ref.GetSource();
        if (!m || m == me || !m->IsInWorld() || !Services::SessionMgr().IsHeadless(m->GetGUID()) || !Services::Registry().has(m->GetGUID().GetCounter()))
            continue;
        uint32 const owner = Services::Owners().GetOwner(m->GetGUID().GetCounter()).account_id;
        bool const own_alt = m->GetSession() && m->GetSession()->GetAccountId() == account;
        if (owner ? owner == account : (own_alt || g->GetLeaderGUID() == me->GetGUID()))
            out.push_back(m);
    }
    return out;
}

void End(ObjectGuid player, Party const& p, char const* why)
{
    for (auto const& [bot, had] : p.bots)
        Clear(bot);
    TC_LOG_INFO("playerbot.v2", "[fish_job] fishing for {} is over ({}): {} fish of {}", player.ToString(), why, p.caught, p.want);
}

} // namespace

bool Get(uint64 bot_low, Job& out)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto const it = g_jobs.find(bot_low);
    if (it == g_jobs.end())
        return false;
    out = it->second;
    return true;
}

bool Has(uint64 bot_low)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    return g_jobs.count(bot_low) != 0;
}

void Set(uint64 bot_low, Job const& job)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    g_jobs[bot_low] = job;
}

void Clear(uint64 bot_low)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    g_jobs.erase(bot_low);
}

bool IsFish(uint32 item)
{
    return Catches().items.count(item) != 0;
}

bool HasPole(Player const* p)
{
    if (Item const* mh = p->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_MAINHAND); mh && Gear::IsFishingPole(mh->GetEntry()))
        return true;
    bool found = false;
    const_cast<Player*>(p)->ForEachItem(ItemSearchLocation::Inventory, [&found](Item* it)
    {
        found = Gear::IsFishingPole(it->GetEntry());
        return found ? ItemSearchCallbackResult::Stop : ItemSearchCallbackResult::Continue;
    });
    return found;
}

std::vector<Job> Shores(Player* p, float x, float y, float z, float reach, std::size_t most, float apart)
{
    std::vector<Job> out;
    std::vector<fr::Point> taken;
    uint32 const cast = KnownFishingCast(p);
    Map* map = p->GetMap();
    if (!cast || !map || !map->IsGridLoaded(x, y))
        return out;
    uint32 probes = 0;
    for (float d = 0.f; d <= reach && out.size() < most; d += 2.5f)
    {
        int const n = d <= 0.f ? 1 : std::clamp(int(d * 2.0f), 8, 32);
        for (int k = 0; k < n && out.size() < most; ++k)
        {
            float const a = float(k) * 2.f * float(M_PI) / float(n);
            fr::Point const at{ x + std::cos(a) * d, y + std::sin(a) * d };
            if (!fr::FarEnough(taken, at, apart))
                continue;
            float const gz = map->GetHeight(p->GetPhaseShift(), at.x, at.y, z + 6.0f, true, 30.0f);
            if (gz <= INVALID_HEIGHT || std::fabs(gz - z) > 12.0f)
                continue;
            Position nav;
            if (!::Playerbot::BotMovement::NearestNavPoint(p, at.x, at.y, gz, 2.0f, 3.0f, nav))
                continue;
            fr::Point const real{ nav.GetPositionX(), nav.GetPositionY() };
            if (!fr::FarEnough(taken, real, apart))
                continue;
            if (++probes > 500)
                return out;   // a wide dry place: enough looked at
            float angle = 0.f;
            nav.SetOrientation(a);
            if (!FishingWaterAngleFrom(p, nav, cast, angle))
                continue;
            taken.push_back(real);
            out.push_back({ p->GetMapId(), real.x, real.y, nav.GetPositionZ() });
        }
    }
    return out;
}

std::vector<Water> WatersFor(Player* bot, uint32 item, std::size_t most)
{
    std::vector<Water> out;
    if (!IsFish(item) || !KnownFishingCast(bot))
        return out;
    Map* map = bot->GetMap();
    // The lakes and rivers round the bot first: only a few waters have schools of fish, and beside Crystal Lake a bot set off for the one
    // in Elwynn that has, up in the mountains where nobody gets to.
    for (Water const& w : WatersRound(bot, item, most))
        out.push_back(w);
    if (out.size() >= most)
        return out;
    std::vector<std::pair<float, Pool*>> near;
    for (Pool& p : Pools(bot->GetMapId()))
        near.emplace_back(bot->GetExactDist2d(p.x, p.y), &p);
    std::sort(near.begin(), near.end(), [](auto const& a, auto const& b) { return a.first < b.first; });
    float best = 0.f;
    std::vector<std::pair<float, Water>> found;
    uint32 rare = 0, hard = 0, enemy = 0, banks = 0;
    std::set<uint32> areas;
    for (auto const& [dist, p] : near)
    {
        if (found.size() >= most * 3 || (dist > 4000.f && !found.empty()))
            break;
        bool close = false;   // one place per piece of water: its pools lie together
        for (auto const& [c, w] : found)
            close = close || std::hypot(w.x - p->x, w.y - p->y) < 80.f;
        if (close)
            continue;
        if (!p->area)
            p->area = map->GetAreaId(bot->GetPhaseShift(), p->x, p->y, p->z);
        float const chance = ChanceAt(*p->area, item);
        if (chance < fr::kWorthFishing || !SkilledFor(bot, *p->area) || EnemyLand(bot, *p->area))
        {
            ++(chance < fr::kWorthFishing ? rare : !SkilledFor(bot, *p->area) ? hard : enemy);
            if (chance < fr::kWorthFishing && areas.size() < 60)
                areas.insert(*p->area);
            continue;
        }
        best = std::max(best, chance);
        found.push_back({ chance, { p->x, p->y, p->z } });
    }
    if (found.empty())
        for (auto const& [dist, p] : near)
        {
            if (found.size() >= most * 3)
                break;
            for (Bank const& b : BanksOf(bot, *p))
            {
                ++banks;
                float const chance = ChanceAt(b.area, item);
                if (chance < fr::kWorthFishing || !SkilledFor(bot, b.area) || EnemyLand(bot, b.area))
                {
                    if (areas.size() < 60)
                        areas.insert(b.area);
                    continue;
                }
                bool close = false;
                for (auto const& [c, w] : found)
                    close = close || std::hypot(w.x - b.x, w.y - b.y) < 80.f;
                if (close)
                    continue;
                best = std::max(best, chance);
                found.push_back({ chance, { b.x, b.y, b.z } });
            }
        }
    if (found.empty())
        TC_LOG_INFO("playerbot.v2", "[fish_job] {} finds no water for item {} on map {}: {} schools of fish, {} in areas that hardly give it ({}), {} too hard "
                    "for Fishing {}, {} in enemy land; {} banks near them", bot->GetName(), item, bot->GetMapId(), near.size(), rare, fmt::format("{}", fmt::join(areas, " ")),
                    hard, bot->GetSkillValue(SKILL_FISHING), enemy, banks);
    // nearest first, but not a water that gives far less than another one in reach
    for (auto const& [chance, w] : found)
        if (chance >= best * 0.4f && out.size() < most)
            out.push_back(w);
    return out;
}

// A bot told to fish that lacks the profession or the pole gets both: the lesson is free, the pole costs what a vendor asks.
static void Outfit(Player* bot)
{
    constexpr uint32 kFishing = 7620, kPole = 6256;
    if (!KnownFishingCast(bot) && sSpellMgr->GetSpellInfo(kFishing, DIFFICULTY_NONE))
    {
        bot->LearnSpell(kFishing, false);
        if (!bot->GetPureSkillValue(SKILL_FISHING))
            bot->SetSkill(SKILL_FISHING, 1, 1, 75);
        TC_LOG_INFO("playerbot.v2", "[fish_job] {} learns Fishing ({}/{})", bot->GetName(), bot->GetPureSkillValue(SKILL_FISHING), bot->GetPureMaxSkillValue(SKILL_FISHING));
    }
    if (HasPole(bot))
        return;
    ItemTemplate const* t = sObjectMgr->GetItemTemplate(kPole);
    uint64 const price = t ? t->GetBuyPrice() : 0;
    ItemPosCountVec dest;
    char const* got = !t || !bot->HasEnoughMoney(price) ? "no money for it"
        : bot->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, kPole, 1) != EQUIP_ERR_OK ? "bags full" : nullptr;
    if (!got && bot->StoreNewItem(dest, kPole, true))
        bot->ModifyMoney(-int64(price));
    TC_LOG_INFO("playerbot.v2", "[fish_job] {} gets a fishing pole for {} copper: {}", bot->GetName(), price, got ? got : "ok");
}

bool HereEnabled()
{
    return Services::Initialized() && Services::Config().remote_enable() && Services::Config().remote_fishhere_enable();
}

char const* Start(Player* player, uint32 want)
{
    if (!player || !player->IsInWorld())
        return "nogroup";
    std::vector<Player*> const bots = Bots(player);
    if (bots.empty())
        return "nogroup";
    if (player->IsInCombat())
        return "combat";
    std::vector<Player*> able;
    bool skill = false;
    std::string out;   // who stays out of it and why, for the log
    for (Player* b : bots)
    {
        char const* why = nullptr;
        if (b->GetMap() != player->GetMap() || !b->IsAlive() || b->IsInFlight())
            why = "not here";
        else
        {
            if (Services::Config().remote_fishhere_outfit())
                Outfit(b);
            if (!KnownFishingCast(b))
                why = "cannot fish";
            else if (!SkilledFor(b, player->GetAreaId()))
                why = "skill too low";
            else
            {
                skill = true;
                if (!HasPole(b))
                    why = "no pole";
            }
        }
        if (why)
            out += fmt::format("{}{} ({})", out.empty() ? "" : ", ", b->GetName(), why);
        else
            able.push_back(b);
    }
    if (!out.empty())
        TC_LOG_INFO("playerbot.v2", "[fish_job] {}: these bots do not fish: {}", player->GetName(), out);
    if (able.empty())
        return skill ? "nopole" : "noskill";
    auto const shores = [&](float apart)
    { return Shores(able.front(), player->GetPositionX(), player->GetPositionY(), player->GetPositionZ(), 40.0f, able.size(), apart); };
    std::vector<Job> places = shores(fr::kApart);
    if (!places.empty() && places.size() < able.size())   // a short bank: they move closer together
        if (std::vector<Job> tight = shores(fr::kApartTight); tight.size() > places.size())
            places = std::move(tight);
    if (places.empty())
        return "nowater";
    Stop(player->GetGUID(), "again");
    uint32 const now = std::max(GameTime::GetGameTimeMS(), 1u);
    Party p;
    p.want = std::min(want, fr::kMaxWant);
    p.start_ms = p.last_catch_ms = now;
    p.map = player->GetMapId();
    p.x = player->GetPositionX();
    p.y = player->GetPositionY();
    for (std::size_t i = 0; i < able.size(); ++i)
    {
        uint64 const low = able[i]->GetGUID().GetCounter();
        if (BotAI* ai = Services::Registry().ai(low))
            ai->exit_manual();   // an old Stay would hold it away from the water
        p.bots[low] = FishIn(able[i]);
        Set(low, places[i % places.size()]);   // still too few places: two bots share one
    }
    TC_LOG_INFO("playerbot.v2", "[fish_job] {}: {} of {} bots fish at ({:.0f},{:.0f}), {} places, want {}", player->GetName(), p.bots.size(),
                bots.size(), p.x, p.y, places.size(), p.want);
    g_parties[player->GetGUID()] = std::move(p);
    return "";
}

void Stop(ObjectGuid player, char const* why)
{
    auto const it = g_parties.find(player);
    if (it == g_parties.end())
        return;
    End(player, it->second, why);
    g_parties.erase(it);
}

Info State(ObjectGuid player)
{
    Info i;
    if (auto const it = g_parties.find(player); it != g_parties.end())
    {
        i.on = true;
        i.bots = uint32(it->second.bots.size());
        i.caught = it->second.caught;
        i.want = it->second.want;
    }
    return i;
}

void OnOver(void (*sink)(ObjectGuid, char const*, uint32, uint32))
{
    g_over = sink;
}

void Tick(uint32 now_ms)
{
    for (auto it = g_parties.begin(); it != g_parties.end();)
    {
        Party& p = it->second;
        Player* me = ObjectAccessor::FindConnectedPlayer(it->first);
        if (me && !me->IsInWorld())
        {
            ++it;   // between two maps: looked at when it is there
            continue;
        }
        for (auto b = p.bots.begin(); b != p.bots.end();)
        {
            Player* bot = ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(b->first));
            fr::Angler a;
            a.here = bot && bot->IsInWorld() && bot->IsAlive() && bot->GetMapId() == p.map;
            a.in_party = me && bot && me->GetGroup() && me->GetGroup() == bot->GetGroup();
            a.free_slots = a.here ? bot->GetFreeInventorySlotCount() : 0;
            a.start_ms = p.start_ms;
            if (BotAI const* ai = Services::Registry().ai(b->first))
                a.order_ms = ai->last_owner_command_ms();
            if (a.here)
                if (uint32 const has = FishIn(bot); has != b->second)
                {
                    if (has > b->second)
                    {
                        p.caught += has - b->second;
                        p.last_catch_ms = now_ms;
                    }
                    b->second = has;
                }
            if (char const* why = fr::Stops(a))
            {
                TC_LOG_INFO("playerbot.v2", "[fish_job] bot {} stops fishing ({})", b->first, why);
                Clear(b->first);
                b = p.bots.erase(b);
                continue;
            }
            ++b;
        }
        fr::Party s;
        s.want = p.want;
        s.caught = p.caught;
        s.fishing = uint32(p.bots.size());
        s.same_map = me && me->GetMapId() == p.map;
        s.player_moved = s.same_map ? me->GetExactDist2d(p.x, p.y) : 0.f;
        s.since_catch_ms = now_ms - p.last_catch_ms;
        if (char const* why = HereEnabled() ? fr::Over(s) : "off")
        {
            End(it->first, p, why);
            if (g_over && me)
                g_over(it->first, why, p.caught, p.want);
            it = g_parties.erase(it);
            continue;
        }
        ++it;
    }
}

} // namespace Playerbot::V2::FishJobs
