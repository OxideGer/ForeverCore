// SPDX-License-Identifier: GPL-2.0-or-later
// GoLoot - see GoLoot.h.

#include "GoLoot.h"

#include "../Bot/BotAI.h"
#include "../Bot/BotRegistry.h"
#include "../Bot/GoLootRules.h"
#include "../Bot/QuestLoot.h"
#include "../Services.h"
#include "../Session/BotSessionMgr.h"
#include "../Util/ConfigReader.h"
#include "OwnerRegistry.h"

#include "Creature.h"
#include "GameTime.h"
#include "Group.h"
#include "Log.h"
#include "Loot.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "WorldSession.h"

#include <algorithm>
#include <list>
#include <mutex>
#include <set>
#include <unordered_map>
#include <vector>

namespace Playerbot::V2::GoLoot {
namespace {

namespace gl = ::Playerbot::V2::GoLootRules;

struct Claim { ObjectGuid player, corpse; uint32 since_ms = 0; };

struct Run
{
    bool on = false;
    uint32 started_ms = 0;
    uint32 corpses = 0;
    std::set<std::pair<uint64, ObjectGuid>> seen;   // (bot, corpse) it looked into already
};

std::mutex g_mutex;                              // guards both maps
std::unordered_map<ObjectGuid, Run> g_runs;      // player -> run
std::unordered_map<uint64, Claim> g_claims;      // bot -> its corpse

// The bots `me` may send: headless bots of his group that are his, or that nobody owns while he leads the group.
std::vector<Player*> Bots(Player* me)
{
    std::vector<Player*> out;
    Group const* g = me->GetGroup();
    if (!g || !me->GetSession())
        return out;
    for (GroupReference const& ref : g->GetMembers())
    {
        Player* m = ref.GetSource();
        if (!m || m == me || !m->IsInWorld() || !Services::SessionMgr().IsHeadless(m->GetGUID()) ||
            !Services::Registry().has(m->GetGUID().GetCounter()))
            continue;
        uint32 const owner = Services::Owners().GetOwner(m->GetGUID().GetCounter()).account_id;
        bool const own_alt = m->GetSession() && m->GetSession()->GetAccountId() == me->GetSession()->GetAccountId();
        if (owner ? owner == me->GetSession()->GetAccountId() : (own_alt || g->GetLeaderGUID() == me->GetGUID()))
            out.push_back(m);
    }
    return out;
}

bool GroupFights(Player const* me)
{
    if (me->IsInCombat())
        return true;
    if (Group const* g = me->GetGroup())
        for (GroupReference const& ref : g->GetMembers())
            if (Player const* m = ref.GetSource(); m && m->IsInWorld() && m->GetMap() == me->GetMap() && m->IsInCombat())
                return true;
    return false;
}

// Something on the corpse is the bot's to take, by the group's loot rules. A roll nobody started yet counts (opening the corpse starts it)
// until the first bot of the run has looked.
bool HasLootFor(Player* bot, Creature* c, bool looked_into)
{
    if (!bot->isAllowedToLoot(c))
        return false;
    Loot* loot = c->GetLootForPlayer(bot);
    if (!loot)
        return false;
    if (loot->gold && (loot->GetLootMethod() == FREE_FOR_ALL || loot->roundRobinPlayer.IsEmpty() || loot->roundRobinPlayer == bot->GetGUID()))
        return true;
    for (LootItem const& it : loot->items)
    {
        if (it.is_looted || !it.HasAllowedLooter(bot->GetGUID()))
            continue;
        if (it.is_blocked)
        {
            if (!looked_into)
                return true;
            continue;
        }
        if (it.needs_quest && QuestLootIsAPlayers(bot, loot, it))
            continue;
        Optional<LootSlotType> const ui = it.GetUiTypeForPlayer(bot, *loot);
        if (!ui || (*ui != LOOT_SLOT_TYPE_ALLOW_LOOT && *ui != LOOT_SLOT_TYPE_OWNER))
            continue;
        ItemPosCountVec dest;
        if (it.type == LootItemType::Item && bot->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, it.itemid, it.count) != EQUIP_ERR_OK)
            continue;
        return true;
    }
    return false;
}

// While a player is near, the round-robin turn for a corpse is always a player's, never a bot's (BotGroupRules::NextRoundRobinLooter): until
// he opens and closes it no bot may take its gold and common items. "Go Loot" is his word that the bots may, so his turn is given up as
// WorldSession::DoLootRelease does it. Another player's turn stays his.
void GiveUpTurn(Player* me, std::vector<Player*> const& bots, Creature* c)
{
    Loot* loot = c->GetLootForPlayer(me);
    if (!loot || loot->isLooted() || loot->roundRobinPlayer != me->GetGUID() || me->GetAELootView().contains(loot->GetGUID()))
        return;     // his loot window is open: closing it gives the turn up
    if (std::none_of(bots.begin(), bots.end(), [&](Player* b) { return loot->HasAllowedLooter(b->GetGUID()); }))
        return;
    loot->roundRobinPlayer.Clear();
    loot->NotifyLootList(c->GetMap());
    c->ForceUpdateFieldChange(c->m_values.ModifyValue(&Object::m_objectData).ModifyValue(&UF::ObjectData::DynamicFlags));
    TC_LOG_INFO("playerbot.v2", "[go_loot] {} leaves corpse {} entry {} to the bots", me->GetName(), c->GetGUID().GetCounter(), c->GetEntry());
}

// The turn for this corpse is another player's (not the asking one's, not a bot's of the run).
bool AnotherPlayersTurn(Player* me, std::vector<Player*> const& bots, Creature* c)
{
    Loot const* loot = c->GetLootForPlayer(me);
    return loot && !loot->isLooted() && !loot->roundRobinPlayer.IsEmpty() && loot->roundRobinPlayer != me->GetGUID() &&
        std::none_of(bots.begin(), bots.end(), [&](Player* b) { return b->GetGUID() == loot->roundRobinPlayer; });
}

gl::Point At(WorldObject const* o) { return { o->GetPositionX(), o->GetPositionY(), o->GetPositionZ() }; }

// One look around the player: free bots get free corpses. Returns the corpses with something left for a bot.
uint32 Look(Player* me, ObjectGuid me_guid, Run& run, uint32 now)
{
    std::vector<Player*> const bots = Bots(me);
    std::list<Creature*> dead;
    FindCreatureOptions opt;
    opt.IsAlive = FindCreatureAliveState::Dead;
    me->GetCreatureListWithOptionsInGrid(dead, gl::kReachYd, opt);

    std::set<ObjectGuid> taken;
    std::set<uint64> busy;
    for (auto const& [low, claim] : g_claims)
        if (claim.player == me_guid)
        {
            taken.insert(claim.corpse);
            busy.insert(low);
        }

    std::vector<gl::Runner> runners;
    for (Player* b : bots)
    {
        uint64 const low = b->GetGUID().GetCounter();
        if (busy.count(low) || !b->IsAlive() || b->IsInCombat() || b->GetMap() != me->GetMap() || b->IsInFlight() || b->GetTradeData())
            continue;
        BotAI const* ai = Services::Registry().ai(low);
        if (!ai || (ai->is_manual_mode(now) && ai->owner_command() == BotAI::OwnerCommand::Stay))
            continue;
        runners.push_back({ low, At(b) });
    }

    std::vector<gl::Body> bodies;
    std::unordered_map<uint64, ObjectGuid> guid_of;
    uint32 left = 0;
    for (Creature* c : dead)
    {
        GiveUpTurn(me, bots, c);
        bool looked = false;
        for (auto const& [bot, corpse] : run.seen)
            looked |= corpse == c->GetGUID();
        gl::Body body;
        body.id = c->GetGUID().GetCounter();
        body.at = At(c);
        for (Player* b : bots)
            if (b->GetMap() == c->GetMap() && !run.seen.count({ b->GetGUID().GetCounter(), c->GetGUID() }) && HasLootFor(b, c, looked))
                body.takers.push_back(b->GetGUID().GetCounter());
        if (body.takers.empty())
            continue;
        ++left;
        if (taken.count(c->GetGUID()))
            continue;
        guid_of[body.id] = c->GetGUID();
        bodies.push_back(std::move(body));
    }

    for (auto const& [bot, corpse] : gl::Assign(runners, bodies))
    {
        g_claims[bot] = { me_guid, guid_of[corpse], now };
        TC_LOG_DEBUG("playerbot.v2", "[go_loot] bot {} runs to corpse {} for {}", bot, corpse, me->GetName());
    }
    return left;
}

void DropClaims(ObjectGuid player)
{
    std::erase_if(g_claims, [&](auto const& e) { return e.second.player == player; });
}

} // namespace

bool Enabled()
{
    return Services::Initialized() && Services::Config().remote_enable() && Services::Config().remote_goloot_enable();
}

char const* Start(Player* player, bool stay_on)
{
    if (!player || Bots(player).empty())
        return "nogroup";
    uint32 const now = GameTime::GetGameTimeMS();
    std::lock_guard<std::mutex> lock(g_mutex);
    bool const fights = GroupFights(player);
    if (!stay_on && fights)
        return "combat";
    auto const it = g_runs.find(player->GetGUID());
    bool const was_on = it != g_runs.end() && it->second.on;
    Run run;
    run.on = stay_on || was_on;     // a single press does not end "Go Loot on"
    run.started_ms = now;
    if (!fights)
        run.corpses = Look(player, player->GetGUID(), run, now);
    uint32 const found = run.corpses;
    std::list<Creature*> dead;
    FindCreatureOptions opt;
    opt.IsAlive = FindCreatureAliveState::Dead;
    player->GetCreatureListWithOptionsInGrid(dead, gl::kReachYd, opt);
    std::vector<Player*> const bots = Bots(player);
    auto const others = std::count_if(dead.begin(), dead.end(), [&](Creature* c) { return AnotherPlayersTurn(player, bots, c); });
    TC_LOG_INFO("playerbot.v2", "[go_loot] {}: {} ({} corpses for the bots; {} bots, {} dead creatures around, {} on another player's turn)",
                player->GetName(), stay_on ? "on" : "once", found, bots.size(), dead.size(), others);
    if (!run.on && !found)
    {
        DropClaims(player->GetGUID());
        g_runs.erase(player->GetGUID());
        return "nothing";
    }
    g_runs[player->GetGUID()] = std::move(run);
    return "";
}

void Stop(ObjectGuid player)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    DropClaims(player);
    g_runs.erase(player);
}

Info Get(ObjectGuid player)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    Info i;
    if (auto it = g_runs.find(player); it != g_runs.end())
    {
        i.on = it->second.on;
        i.corpses = it->second.corpses;
    }
    for (auto const& [bot, claim] : g_claims)
        i.running += claim.player == player ? 1u : 0u;
    return i;
}

void Tick(uint32 now_ms)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    if (g_runs.empty())
        return;
    if (!Enabled())
    {
        g_runs.clear();
        g_claims.clear();
        return;
    }
    for (auto it = g_runs.begin(); it != g_runs.end();)
    {
        Player* me = ObjectAccessor::FindConnectedPlayer(it->first);
        Run& run = it->second;
        if (!me)
        {
            DropClaims(it->first);
            it = g_runs.erase(it);
            continue;
        }
        // between two maps (a loading screen) or in a fight: nobody is sent, what runs is looked at again later
        if (!me->IsInWorld() || !me->IsAlive() || GroupFights(me))
        {
            DropClaims(it->first);
            ++it;
            continue;
        }
        size_t running = 0;
        for (auto c = g_claims.begin(); c != g_claims.end();)
        {
            if (c->second.player != it->first)
            {
                ++c;
                continue;
            }
            Player* bot = ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(c->first));
            Creature* corpse = bot && bot->IsInWorld() ? ObjectAccessor::GetCreature(*bot, c->second.corpse) : nullptr;
            bool const late = now_ms - c->second.since_ms >= gl::kWalkMs;
            if (!corpse || !bot->IsAlive() || corpse->IsAlive() || late)
            {
                if (late)
                    TC_LOG_INFO("playerbot.v2", "[go_loot] bot {} did not reach corpse {} in time", c->first, c->second.corpse.GetCounter());
                run.seen.insert({ c->first, c->second.corpse });
                c = g_claims.erase(c);
                continue;
            }
            ++running;
            ++c;
        }
        run.corpses = Look(me, it->first, run, now_ms);
        if (run.seen.size() > 4096)
            run.seen.clear();
        if (gl::Over(run.on, now_ms - run.started_ms, running, run.corpses))
        {
            DropClaims(it->first);
            it = g_runs.erase(it);
            continue;
        }
        ++it;
    }
}

ObjectGuid Target(uint64 bot_low)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_claims.find(bot_low);
    return it == g_claims.end() ? ObjectGuid::Empty : it->second.corpse;
}

void Done(uint64 bot_low, ObjectGuid corpse, char const* how)
{
    std::lock_guard<std::mutex> lock(g_mutex);
    auto it = g_claims.find(bot_low);
    if (it == g_claims.end() || it->second.corpse != corpse)
        return;
    if (auto r = g_runs.find(it->second.player); r != g_runs.end())
        r->second.seen.insert({ bot_low, corpse });
    TC_LOG_DEBUG("playerbot.v2", "[go_loot] bot {} is done with corpse {} ({})", bot_low, corpse.GetCounter(), how);
    g_claims.erase(it);
}

} // namespace Playerbot::V2::GoLoot
