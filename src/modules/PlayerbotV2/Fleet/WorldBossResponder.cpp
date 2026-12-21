// WorldBossResponder - see header and docs/playerbot/WORLD_BOSS_RESPONSE.md.

#include "WorldBossResponder.h"

#include "BotCoordinationBus.h"
#include "../Services.h"
#include "../Bot/BotAI.h"
#include "../Bot/BotArchetype.h"
#include "../Bot/BotRegistry.h"

#include "Config.h"
#include "Creature.h"
#include "CreatureData.h"
#include "DB2Stores.h"
#include "GameTime.h"
#include "Group.h"
#include "GroupMgr.h"
#include "Log.h"
#include "Map.h"
#include "MapManager.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "SharedDefines.h"
#include "StringFormat.h"
#include "Timer.h"

#include <algorithm>
#include <array>
#include <cmath>
#include <unordered_map>

namespace Playerbot::V2::Fleet {

namespace WB = ::Playerbot::V2::WorldBoss;

namespace {

constexpr uint32 kTickMs    = 1000;           // event steps and orders
constexpr uint32 kDetectMs  = 2000;           // spawn scan
constexpr uint32 kConfigMs  = 15000;          // conf re-read (like Playerbot.World.*)
constexpr uint32 kPruneMs   = 60000;

// The full guid of each boss an event runs for (the tracker keys on the counter).
std::unordered_map<uint64, ObjectGuid> g_boss_guids;   // world thread only

WB::MemberRole RoleOfBot(Player const* p, uint64 id)
{
    std::array<float, 3> aff{ 0.f, 0.f, 1.f };
    if (::Playerbot::BotAI* ai = Services::Registry().ai(id))
        aff = ai->archetype().role_affinity;
    if (aff[0] > aff[1] && aff[0] > aff[2]) return WB::MemberRole::Tank;
    if (aff[1] > aff[0] && aff[1] > aff[2]) return WB::MemberRole::Healer;
    switch (p ? p->GetClass() : 0)
    {
        case CLASS_WARRIOR: case CLASS_ROGUE: case CLASS_PALADIN: case CLASS_DEATH_KNIGHT:
        case CLASS_MONK: case CLASS_DEMON_HUNTER:
            return WB::MemberRole::Melee;
        default:
            return WB::MemberRole::Ranged;
    }
}

::Playerbot::BotAI::WorldBossRole ToAiRole(WB::MemberRole r)
{
    switch (r)
    {
        case WB::MemberRole::Tank:   return ::Playerbot::BotAI::WorldBossRole::Tank;
        case WB::MemberRole::Healer: return ::Playerbot::BotAI::WorldBossRole::Healer;
        case WB::MemberRole::Melee:  return ::Playerbot::BotAI::WorldBossRole::Melee;
        default:                     return ::Playerbot::BotAI::WorldBossRole::Ranged;
    }
}

Player* FindBot(uint64 id)
{
    return ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(id));
}

bool OpenWorldMap(uint32 map)
{
    MapEntry const* me = sMapStore.LookupEntry(map);
    return me && !me->Instanceable();
}

std::string FormatSecs(uint32 ms)
{
    uint32 const s = ms / 1000u;
    return fmt::format("{}:{:02}", s / 60u, s % 60u);
}

} // namespace

WorldBossResponder& WorldBossResponder::Get()
{
    static WorldBossResponder instance;
    return instance;
}

// ---- config -------------------------------------------------------------------------------------------------------------------

void WorldBossResponder::ReloadConfig(uint32 now_ms)
{
    if (config_loaded_ && now_ms - last_config_ms_ < kConfigMs)
        return;
    last_config_ms_ = now_ms;
    config_loaded_ = true;

    WB::Settings s;
    s.enable           = sConfigMgr->GetBoolDefault("Playerbot.WorldBoss.Enable", true, true);
    s.min_bots         = uint32(std::max(0, sConfigMgr->GetIntDefault("Playerbot.WorldBoss.MinBots", 10, true)));
    s.max_bots         = uint32(std::max(0, sConfigMgr->GetIntDefault("Playerbot.WorldBoss.MaxBots", 20, true)));
    s.min_level        = uint8(std::clamp(sConfigMgr->GetIntDefault("Playerbot.WorldBoss.MinLevel", 55, true), 1, 255));
    s.detection_radius = sConfigMgr->GetFloatDefault("Playerbot.WorldBoss.DetectionRadius", 500.f, true);
    s.assemble_radius  = sConfigMgr->GetFloatDefault("Playerbot.WorldBoss.AssembleRadius", 80.f, true);
    s.engage_radius    = sConfigMgr->GetFloatDefault("Playerbot.WorldBoss.EngageRadius", 100.f, true);
    s.cooldown_ms      = uint32(std::max(0, sConfigMgr->GetIntDefault("Playerbot.WorldBoss.CooldownSeconds", 900, true))) * 1000u;
    s.standby_ms       = uint32(std::max(0, sConfigMgr->GetIntDefault("Playerbot.WorldBoss.StandbySeconds", 60, true))) * 1000u;
    s.timeout_ms       = uint32(std::max(60, sConfigMgr->GetIntDefault("Playerbot.WorldBoss.EventTimeoutSeconds", 1800, true))) * 1000u;
    s.allow_neutral    = sConfigMgr->GetBoolDefault("Playerbot.WorldBoss.AllowNeutralResponse", false, true);
    s.debug            = sConfigMgr->GetBoolDefault("Playerbot.WorldBoss.Debug", false, true);

    std::lock_guard<std::mutex> lk(mu_);
    bool const was = tracker_.Config().enable;
    tracker_.Configure(s);
    if (was != tracker_.Config().enable)
        TC_LOG_INFO("playerbot.v2", "[world_boss] response {}", tracker_.Config().enable ? "enabled" : "disabled");
}

WB::Settings WorldBossResponder::SettingsNow() const
{
    std::lock_guard<std::mutex> lk(mu_);
    return tracker_.Config();
}

// ---- detection ----------------------------------------------------------------------------------------------------------------

void WorldBossResponder::CollectSpawns()
{
    spawns_collected_ = true;
    spawns_.clear();
    for (auto const& [spawn_id, data] : sObjectMgr->GetAllCreatureData())
    {
        if (!OpenWorldMap(data.mapId))
            continue;
        CreatureTemplate const* ct = sObjectMgr->GetCreatureTemplate(data.id);
        if (!ct)
            continue;
        CreatureDifficulty const* cd = ct->GetDifficulty(DIFFICULTY_NONE);
        if (!cd || !(cd->TypeFlags & CREATURE_TYPE_FLAG_BOSS_MOB))
            continue;
        spawns_.push_back(Spawn{ spawn_id, data.mapId, data.id });
    }
    TC_LOG_INFO("playerbot.v2", "[world_boss] {} world-boss spawns in the open world", spawns_.size());
}

WB::BossFacts WorldBossResponder::FactsOf(Creature const* c, uint64 guid_low, uint32 entry, uint32 map)
{
    WB::BossFacts b;
    b.guid = guid_low;
    b.entry = entry;
    b.map = map;
    if (!c || !c->IsInWorld())
    {
        b.present = false;
        return b;
    }
    b.entry = c->GetEntry();
    b.name = c->GetName();
    b.map = c->GetMapId();
    b.x = c->GetPositionX(); b.y = c->GetPositionY(); b.z = c->GetPositionZ();
    b.alive = c->IsAlive();
    b.in_combat = c->IsInCombat();
    b.world_boss = c->isWorldBoss();
    b.open_world = c->GetMap() && !c->GetMap()->Instanceable();
    b.hostile_alliance = b.hostile_horde = false;
    if (FactionTemplateEntry const* ft = c->GetFactionTemplateEntry())
    {
        // The player faction templates of a human and an orc stand for the two sides.
        if (FactionTemplateEntry const* alli = sFactionTemplateStore.LookupEntry(1))
            b.hostile_alliance = ft->IsHostileTo(alli);
        if (FactionTemplateEntry const* horde = sFactionTemplateStore.LookupEntry(2))
            b.hostile_horde = ft->IsHostileTo(horde);
    }
    return b;
}

Creature* WorldBossResponder::FindBoss(uint32 map, uint32 /*entry*/, uint64 guid_low)
{
    auto it = g_boss_guids.find(guid_low);
    if (it == g_boss_guids.end())
        return nullptr;
    Map* m = sMapMgr->FindMap(map, 0);
    return m ? m->GetCreature(it->second) : nullptr;
}

void WorldBossResponder::Detect(uint32 now_ms)
{
    if (!spawns_collected_)
        CollectSpawns();
    for (Spawn const& sp : spawns_)
    {
        Map* m = sMapMgr->FindMap(sp.map, 0);
        if (!m)
            continue;   // continent not loaded: nobody near it
        auto range = m->GetCreatureBySpawnIdStore().equal_range(sp.spawn_id);
        for (auto it = range.first; it != range.second; ++it)
        {
            Creature* c = it->second;
            if (!c || !c->IsInWorld())
                continue;
            WB::BossFacts const b = FactsOf(c, c->GetGUID().GetCounter(), sp.entry, sp.map);
            uint32 factions = 0;
            {
                std::lock_guard<std::mutex> lk(mu_);
                factions = tracker_.Observe(b, now_ms);
            }
            if (!factions)
                continue;
            g_boss_guids[b.guid] = c->GetGUID();
            TC_LOG_INFO("playerbot.v2", "[world_boss] spotted {} (entry {}, guid {}) map {} at ({:.0f},{:.0f},{:.0f}) in_combat={} factions={}",
                b.name, b.entry, c->GetGUID().ToString(), b.map, b.x, b.y, b.z, int(b.in_combat), factions);
            Publish(b, factions);
        }
    }
}

void WorldBossResponder::Publish(WB::BossFacts const& b, uint32 factions)
{
    if (!Services::Initialized())
        return;
    WB::Settings const s = SettingsNow();
    for (uint32 bit : { WB::kAlliance, WB::kHorde })
    {
        if (!(factions & bit))
            continue;
        CoordEvent ev;
        ev.kind         = CoordSignal::WorldBossSpotted;
        ev.content_id   = b.entry;
        ev.content_name = b.name;
        ev.faction_mask = bit;
        ev.level_min    = s.min_level;
        ev.target_low   = b.guid;
        ev.map_id       = b.map;
        ev.x = b.x; ev.y = b.y; ev.z = b.z;
        Services::Coordination().Publish(ev);
    }
}

// ---- group formation ----------------------------------------------------------------------------------------------------------

bool WorldBossResponder::OnGroupFormed(uint64 boss, uint32 faction, uint64 leader, uint64 group_low, std::vector<uint64> const& members)
{
    std::vector<WB::Member> ms;
    ms.reserve(members.size());
    WB::Point from{};
    float fx = 0.f, fy = 0.f, fz = 0.f;
    uint32 n = 0;
    for (uint64 id : members)
    {
        Player* p = FindBot(id);
        ms.push_back(WB::Member{ id, RoleOfBot(p, id) });
        if (p)
        {
            fx += p->GetPositionX(); fy += p->GetPositionY(); fz += p->GetPositionZ();
            ++n;
        }
    }
    if (n)
        from = WB::Point{ fx / float(n), fy / float(n), fz / float(n) };

    bool ok = false;
    WB::RoleCount rc{};
    std::string name;
    {
        std::lock_guard<std::mutex> lk(mu_);
        ok = tracker_.OnGroupFormed(boss, faction, leader, group_low, ms, from, GameTime::GetGameTimeMS());
        if (WB::Event const* e = tracker_.Find(boss))
        {
            name = e->name;
            if (WB::Side const* side = e->SideOf(faction))
                rc = WB::CountRoles(side->members);
        }
    }
    if (ok)
        TC_LOG_INFO("playerbot.v2", "[world_boss] {} group for {}: {} bots (tanks {}, healers {}, melee {}, ranged {}), leader {}",
            WB::FactionName(faction), name, members.size(), rc.tanks, rc.healers, rc.melee, rc.ranged, leader);
    else
        TC_LOG_INFO("playerbot.v2", "[world_boss] {} group for boss {} refused: {} bots, under Playerbot.WorldBoss.MinBots or event over",
            WB::FactionName(faction), boss, members.size());
    return ok;
}

void WorldBossResponder::OnFormFailed(uint64 boss, uint32 faction)
{
    std::lock_guard<std::mutex> lk(mu_);
    tracker_.OnFormFailed(boss, faction);
    if (tracker_.Config().debug)
        TC_LOG_INFO("playerbot.v2", "[world_boss] no {} group could be formed for boss {}", WB::FactionName(faction), boss);
}

bool WorldBossResponder::IsReserved(uint64 bot) const
{
    std::lock_guard<std::mutex> lk(mu_);
    return tracker_.IsReserved(bot);
}

bool WorldBossResponder::IsResponseTarget(uint64 creature_low) const
{
    std::lock_guard<std::mutex> lk(mu_);
    return tracker_.IsActiveBoss(creature_low);
}

// ---- running events -----------------------------------------------------------------------------------------------------------

void WorldBossResponder::ApplyOrders(WB::Event const& e, uint32 now_ms)
{
    auto git = g_boss_guids.find(e.guid);
    if (git == g_boss_guids.end())
        return;
    for (WB::Side const& s : e.sides)
    {
        if (!s.formed || s.failed)
            continue;
        for (WB::Member const& m : s.members)
        {
            ::Playerbot::BotAI* ai = Services::Registry().ai(m.bot);
            if (!ai)
                continue;
            ::Playerbot::BotAI::WorldBossOrder o = ai->world_boss_order();
            bool const fresh = !ai->world_boss_active() || o.boss != git->second;
            o.boss = git->second;
            o.map = e.map;
            o.bx = e.x; o.by = e.y; o.bz = e.z;
            o.ax = s.assemble.x; o.ay = s.assemble.y; o.az = s.assemble.z;
            o.boss_in_combat = e.in_combat;
            o.role = ToAiRole(m.role);
            if (s.engaged && o.phase != ::Playerbot::BotAI::WorldBossPhase::Engage)
            {
                o.phase = ::Playerbot::BotAI::WorldBossPhase::Engage;
                o.engage_ms = now_ms;
            }
            else if (fresh)
                o.phase = s.engaged ? ::Playerbot::BotAI::WorldBossPhase::Engage : ::Playerbot::BotAI::WorldBossPhase::Assemble;
            ai->set_world_boss_order(o);
        }
    }
}

void WorldBossResponder::ApplyRelease(std::vector<WB::Release> const& rel, WB::EndReason why)
{
    for (WB::Release const& r : rel)
    {
        for (uint64 id : r.bots)
            if (::Playerbot::BotAI* ai = Services::Registry().ai(id))
                ai->end_world_boss_order();

        // Hand the group back: the raid group this event formed is disbanded, so its bots are free world bots again. A group a real
        // player (or anybody who is not one of the released bots) has joined since is not ours to change: it is left as it is.
        bool disbanded = false;
        if (Group* g = sGroupMgr->GetGroupByGUID(ObjectGuid::Create<HighGuid::Party>(r.group)))
        {
            bool only_ours = !g->isBGGroup() && !g->isBFGroup();
            for (auto const& slot : g->GetMemberSlots())
                if (std::find(r.bots.begin(), r.bots.end(), slot.guid.GetCounter()) == r.bots.end())
                    { only_ours = false; break; }
            if (only_ours)
            {
                g->Disband();
                disbanded = true;
            }
            else
                TC_LOG_INFO("playerbot.v2", "[world_boss] {} group {} has members outside the event: left as it is", WB::FactionName(r.faction), r.group);
        }
        TC_LOG_INFO("playerbot.v2", "[world_boss] released {} {} bots ({}), group {}", r.bots.size(), WB::FactionName(r.faction),
            WB::EndReasonName(why), disbanded ? "disbanded" : "kept");
    }
}

void WorldBossResponder::StepEvents(uint32 now_ms)
{
    std::vector<uint64> bosses;
    {
        std::lock_guard<std::mutex> lk(mu_);
        for (WB::Event const& e : tracker_.Events())
            if (e.Active())
                bosses.push_back(e.guid);
    }
    for (uint64 guid : bosses)
    {
        uint32 map = 0, entry = 0;
        std::vector<uint64> bots;
        std::vector<uint64> groups;
        {
            std::lock_guard<std::mutex> lk(mu_);
            WB::Event const* e = tracker_.Find(guid);
            if (!e) continue;
            map = e->map; entry = e->entry;
            for (WB::Side const& s : e->sides)
                if (s.formed)
                    for (WB::Member const& m : s.members) { bots.push_back(m.bot); groups.push_back(s.group); }
        }
        Creature* c = FindBoss(map, entry, guid);
        WB::BossFacts const b = FactsOf(c, guid, entry, map);

        std::vector<WB::MemberView> views;
        views.reserve(bots.size());
        for (size_t i = 0; i < bots.size(); ++i)
        {
            WB::MemberView v;
            v.bot = bots[i];
            Player* p = FindBot(bots[i]);
            Group const* g = p ? p->GetGroup() : nullptr;
            v.present = p && p->IsInWorld() && !p->IsBeingTeleported() && p->GetMapId() == map && g && g->GetGUID().GetCounter() == groups[i];
            v.alive = p && p->IsAlive();
            v.dist = p ? std::hypot(p->GetPositionX() - b.x, p->GetPositionY() - b.y) : 1e9f;
            views.push_back(v);
        }

        WB::StepResult r;
        WB::Event snapshot;
        bool have_snapshot = false;
        {
            std::lock_guard<std::mutex> lk(mu_);
            r = tracker_.Step(guid, b, views, now_ms);
            if (WB::Event const* e = tracker_.Find(guid))
            {
                snapshot = *e;
                have_snapshot = true;
            }
            else
                for (WB::Event const& fe : tracker_.Events())
                    if (fe.guid == guid) snapshot = fe;
        }

        for (uint32 f : r.engage)
            TC_LOG_INFO("playerbot.v2", "[world_boss] {} group engages {} (entry {})", WB::FactionName(f), snapshot.name, snapshot.entry);
        for (uint32 f : r.side_failed)
            TC_LOG_INFO("playerbot.v2", "[world_boss] {} side for {} failed (no group, under MinBots, never gathered or wiped)", WB::FactionName(f), snapshot.name);
        if (!r.released.empty())
            ApplyRelease(r.released, r.finished != WB::EndReason::None ? r.finished : WB::EndReason::Failed);
        if (r.finished != WB::EndReason::None)
        {
            TC_LOG_INFO("playerbot.v2", "[world_boss] {} (entry {}) event ended: {} after {}", snapshot.name, snapshot.entry,
                WB::EndReasonName(r.finished), FormatSecs(now_ms - snapshot.spotted_ms));
            g_boss_guids.erase(guid);
            continue;
        }
        if (have_snapshot)
        {
            ApplyOrders(snapshot, now_ms);
            if (SettingsNow().debug)
                TC_LOG_INFO("playerbot.v2", "[world_boss] {} {} bots={} boss_in_combat={}", snapshot.name, WB::PhaseName(snapshot.phase),
                    snapshot.BotCount(), int(snapshot.in_combat));
        }
    }
}

void WorldBossResponder::Tick(uint32 now_ms)
{
    if (last_tick_ms_ != 0 && now_ms - last_tick_ms_ < kTickMs)
        return;
    last_tick_ms_ = now_ms;
    if (!Services::Initialized())
        return;
    uint32 const game_ms = GameTime::GetGameTimeMS();   // the tracker's clock (the same the orders carry)
    ReloadConfig(now_ms);

    bool enabled = false;
    bool any_active = false;
    {
        std::lock_guard<std::mutex> lk(mu_);
        enabled = tracker_.Config().enable;
        for (WB::Event const& e : tracker_.Events())
            if (e.Active()) { any_active = true; break; }
    }
    if (enabled && (last_detect_ms_ == 0 || now_ms - last_detect_ms_ >= kDetectMs))
    {
        last_detect_ms_ = now_ms;
        Detect(game_ms);
    }
    if (any_active)
        StepEvents(game_ms);   // a disabled response ends its events here (EndReason::Disabled)
    if (now_ms - last_prune_ms_ >= kPruneMs)
    {
        last_prune_ms_ = now_ms;
        std::lock_guard<std::mutex> lk(mu_);
        tracker_.Prune(game_ms);
    }
}

// ---- GM -----------------------------------------------------------------------------------------------------------------------

std::string WorldBossResponder::Start(Creature* c)
{
    if (!c)
        return "select a creature first";
    if (!Services::Initialized())
        return "the bot module is not running";
    ReloadConfig(getMSTime());
    WB::BossFacts const b = FactsOf(c, c->GetGUID().GetCounter(), c->GetEntry(), c->GetMapId());
    std::string why;
    uint32 factions = 0;
    {
        std::lock_guard<std::mutex> lk(mu_);
        factions = tracker_.Start(b, GameTime::GetGameTimeMS(), &why);
    }
    if (!factions)
        return why;
    g_boss_guids[b.guid] = c->GetGUID();
    TC_LOG_INFO("playerbot.v2", "[world_boss] GM start: {} (entry {}, guid {}) map {} factions={}", b.name, b.entry, c->GetGUID().ToString(),
        b.map, factions);
    Publish(b, factions);
    return {};
}

uint32 WorldBossResponder::StopAll()
{
    std::vector<WB::Release> rel;
    uint32 n = 0;
    {
        std::lock_guard<std::mutex> lk(mu_);
        std::vector<uint64> active;
        for (WB::Event const& e : tracker_.Events())
            if (e.Active()) active.push_back(e.guid);
        for (uint64 g : active)
        {
            auto r = tracker_.Abort(g, WB::EndReason::Manual, GameTime::GetGameTimeMS());
            rel.insert(rel.end(), r.begin(), r.end());
            ++n;
        }
    }
    ApplyRelease(rel, WB::EndReason::Manual);
    return n;
}

void WorldBossResponder::Shutdown()
{
    StopAll();
    g_boss_guids.clear();
}

std::vector<std::string> WorldBossResponder::Status() const
{
    std::vector<std::string> out;
    uint32 const now = GameTime::GetGameTimeMS();
    std::lock_guard<std::mutex> lk(mu_);
    WB::Settings const& s = tracker_.Config();
    out.push_back(fmt::format("[world_boss] response {} | MinBots {} MaxBots {} MinLevel {} | radius detect {:.0f} assemble {:.0f} engage {:.0f} | "
        "cooldown {} standby {} timeout {} | neutral {} | reserved bots {}", s.enable ? "on" : "off", s.min_bots, s.max_bots, uint32(s.min_level),
        s.detection_radius, s.assemble_radius, s.engage_radius, FormatSecs(s.cooldown_ms), FormatSecs(s.standby_ms), FormatSecs(s.timeout_ms),
        s.allow_neutral ? "yes" : "no", tracker_.ReservedCount()));
    out.push_back(fmt::format("world-boss spawns watched: {}", spawns_.size()));
    if (tracker_.Events().empty())
    {
        out.push_back("no world-boss event (running or ended in the last 10 minutes)");
        return out;
    }
    for (WB::Event const& e : tracker_.Events())
    {
        std::string guid_text = std::to_string(e.guid);
        if (auto it = g_boss_guids.find(e.guid); it != g_boss_guids.end())
            guid_text = it->second.ToString();
        uint32 const run = (e.Active() ? now : e.finished_ms) - e.spotted_ms;
        uint32 const left = e.Active() && run < s.timeout_ms ? s.timeout_ms - run : 0;
        out.push_back(fmt::format("{} (entry {}, guid {}) map {} - {}{}{} | running {} | timeout in {}{}", e.name, e.entry, guid_text, e.map,
            WB::PhaseName(e.phase), e.phase == WB::Phase::Finished ? ": " : "", e.phase == WB::Phase::Finished ? WB::EndReasonName(e.reason) : "",
            FormatSecs(run), FormatSecs(left), e.forced ? " | GM start" : ""));
        for (WB::Side const& side : e.sides)
        {
            WB::RoleCount const rc = WB::CountRoles(side.members);
            char const* state = side.failed ? "failed" : side.engaged ? "fighting" : side.formed ? "gathering" : "forming";
            if (!side.formed && !side.failed && e.phase == WB::Phase::Finished) state = "released";
            out.push_back(fmt::format("  {}: {} | {} bots (tanks {}, healers {}, melee {}, ranged {}) | cooldown {}", WB::FactionName(side.faction),
                state, side.members.size(), rc.tanks, rc.healers, rc.melee, rc.ranged,
                FormatSecs(tracker_.CooldownLeftMs(e.entry, side.faction, now))));
        }
    }
    return out;
}

} // namespace Playerbot::V2::Fleet
