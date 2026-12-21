// WorldBossResponse - the pure part of the world-boss response (docs/playerbot/WORLD_BOSS_RESPONSE.md).
//
// A world boss (Creature::isWorldBoss) that is alive on an open-world map and either fights or has stood ready for StandbySeconds
// is "spotted" once: one WorldBossSpotted event per boss and faction within CooldownSeconds. BotGroupBuilder forms one raid group of
// free world bots per faction (MinBots..MaxBots); the bots are reserved for that boss until the event ends. They gather at an
// assembly point near the boss and attack only when at least MinBots of the group stand within AssembleRadius. The event ends on the
// boss's death, despawn, reset (evade), the timeout or a failed group; every reservation is released and the groups are handed back.
//
// This header holds the decisions only: no game types, no clock of its own (every call takes now_ms), no logging. The world-thread
// glue (Fleet/WorldBossResponder.cpp) observes the creatures and the bots, feeds the facts in and carries the decisions out.
// Tested in tests/game/ClassicWorldBossResponse.cpp.
//
// Threading: the Tracker is not locked. The glue owns one Tracker and guards it with its own mutex.

#pragma once

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace Playerbot::V2::WorldBoss {

// Faction bits, the same as CoordEvent::faction_mask / GroupRequest::faction_mask.
constexpr std::uint32_t kAlliance = 1u;
constexpr std::uint32_t kHorde    = 2u;
constexpr std::uint32_t kBothFactions = kAlliance | kHorde;

struct Settings
{
    bool          enable           = true;
    std::uint32_t min_bots         = 10;
    std::uint32_t max_bots         = 20;
    std::uint8_t  min_level        = 55;
    float         detection_radius = 500.f;   // bots this far from the boss may be drafted
    float         assemble_radius  = 80.f;    // a member this near the boss counts as assembled
    float         engage_radius    = 100.f;   // a member this near the boss counts as fighting
    std::uint32_t cooldown_ms      = 900u * 1000u;
    std::uint32_t standby_ms       = 60u * 1000u;
    std::uint32_t timeout_ms       = 1800u * 1000u;
    bool          allow_neutral    = false;   // answer a boss that is hostile to neither faction
    bool          debug            = false;

    // Fixed timings (not in the conf; documented in WORLD_BOSS_RESPONSE.md).
    std::uint32_t form_timeout_ms     = 180u * 1000u;  // spotted, no group formed: the bus drains every 60 s, three chances
    std::uint32_t assemble_timeout_ms = 600u * 1000u;  // formed, MinBots never in reach of the boss
    std::uint32_t reset_grace_ms      = 30u * 1000u;   // engaged, boss out of combat this long: it reset (evaded)

    // Keep the numbers sane whatever the conf says.
    void Clamp()
    {
        max_bots = std::clamp<std::uint32_t>(max_bots, 2u, 40u);
        min_bots = std::clamp<std::uint32_t>(min_bots, 2u, max_bots);
        detection_radius = std::max(detection_radius, 10.f);
        assemble_radius  = std::max(assemble_radius, 10.f);
        engage_radius    = std::max(engage_radius, assemble_radius);
    }
};

enum class Phase : std::uint8_t { Spotted = 0, Assembling = 1, Engaged = 2, Finished = 3 };
enum class EndReason : std::uint8_t { None = 0, Killed, Despawned, Reset, Timeout, Failed, Disabled, Manual };
enum class MemberRole : std::uint8_t { Tank = 0, Healer = 1, Melee = 2, Ranged = 3 };

inline char const* PhaseName(Phase p)
{
    switch (p)
    {
        case Phase::Spotted:    return "spotted";
        case Phase::Assembling: return "assembling";
        case Phase::Engaged:    return "engaged";
        case Phase::Finished:   return "finished";
    }
    return "?";
}

inline char const* EndReasonName(EndReason r)
{
    switch (r)
    {
        case EndReason::None:      return "none";
        case EndReason::Killed:    return "killed";
        case EndReason::Despawned: return "despawned";
        case EndReason::Reset:     return "reset";
        case EndReason::Timeout:   return "timeout";
        case EndReason::Failed:    return "failed";
        case EndReason::Disabled:  return "disabled";
        case EndReason::Manual:    return "manual";
    }
    return "?";
}

inline char const* FactionName(std::uint32_t bit)
{
    return bit == kAlliance ? "Alliance" : bit == kHorde ? "Horde" : "?";
}

// What the glue sees of one boss creature this pass.
struct BossFacts
{
    std::uint64_t guid  = 0;       // creature guid counter
    std::uint32_t entry = 0;
    std::string   name;
    std::uint32_t map   = 0;
    float x = 0.f, y = 0.f, z = 0.f;
    bool present    = true;        // the creature exists in the world (false: despawned / unloaded)
    bool alive      = true;
    bool in_combat  = false;
    bool world_boss = true;        // Creature::isWorldBoss
    bool open_world = true;        // not a dungeon, raid, battleground or arena map
    bool hostile_alliance = true;  // the boss is hostile to that faction
    bool hostile_horde    = true;
};

struct Member
{
    std::uint64_t bot  = 0;
    MemberRole    role = MemberRole::Melee;
};

// What the glue sees of one reserved bot this pass.
struct MemberView
{
    std::uint64_t bot     = 0;
    bool          present = true;   // online, in the world, on the boss's map and still in its event group
    bool          alive   = true;
    float         dist    = 0.f;    // 2D distance to the boss
};

struct RoleCount
{
    std::uint32_t tanks = 0, healers = 0, melee = 0, ranged = 0;
};

inline RoleCount CountRoles(std::vector<Member> const& members)
{
    RoleCount c;
    for (Member const& m : members)
        switch (m.role)
        {
            case MemberRole::Tank:   ++c.tanks;   break;
            case MemberRole::Healer: ++c.healers; break;
            case MemberRole::Melee:  ++c.melee;   break;
            case MemberRole::Ranged: ++c.ranged;  break;
        }
    return c;
}

// The world-boss part of the draft, after the shared free-bot rule (Pool::CheckDraftableForWorldBoss: no owner, no group, no
// instance or battleground, not in combat, not reserved): level, faction and distance to the boss.
struct Candidate
{
    std::uint8_t  level   = 0;
    std::uint32_t faction = 0;     // kAlliance or kHorde
    std::uint32_t map     = 0;
    float         dist    = 0.f;   // 2D distance to the boss
};

inline bool Draftable(Candidate const& c, std::uint8_t min_level, std::uint32_t faction_mask, std::uint32_t boss_map, float radius)
{
    if (c.level < min_level) return false;
    if (faction_mask && !(faction_mask & c.faction)) return false;
    if (c.map != boss_map) return false;
    return c.dist <= radius;
}

// The role mix asked of BotGroupBuilder for a group of n: one tank up to 14, two from 15; a healer per five, at least two.
struct RoleMix { std::uint8_t tanks = 0, healers = 0, dps = 0; };
inline RoleMix RoleMixFor(std::uint32_t n)
{
    RoleMix m;
    if (n < 2) { m.dps = std::uint8_t(n); return m; }
    m.tanks   = n >= 15 ? 2 : 1;
    m.healers = std::uint8_t(std::max<std::uint32_t>(2u, (n + 3u) / 5u));
    if (std::uint32_t(m.tanks) + m.healers > n) m.healers = std::uint8_t(n - m.tanks);
    m.dps = std::uint8_t(n - m.tanks - m.healers);
    return m;
}

// The assembly point: on the line from the boss toward `from` (where the group came from), `standoff` yards out from the boss.
struct Point { float x = 0.f, y = 0.f, z = 0.f; };
inline Point AssemblePoint(Point boss, Point from, float standoff)
{
    float dx = from.x - boss.x, dy = from.y - boss.y;
    float const len = std::hypot(dx, dy);
    if (len < 1.f) { dx = 1.f; dy = 0.f; }
    else { dx /= len; dy /= len; }
    float const d = (len > 1.f) ? std::min(standoff, len) : standoff;
    return Point{ boss.x + dx * d, boss.y + dy * d, from.z + (boss.z - from.z) * (len > 1.f ? (1.f - d / len) : 0.f) };
}

// How far out of the boss the group waits: half the assembly radius, at most 40 y (outside the aggro range of a world boss).
inline float StandoffFor(Settings const& s) { return std::min(s.assemble_radius * 0.5f, 40.f); }

struct Side
{
    std::uint32_t faction = 0;            // kAlliance or kHorde
    bool          formed  = false;        // the group exists and was accepted (>= MinBots)
    bool          failed  = false;        // no group, too small, scattered, wiped
    bool          engaged = false;        // this side was told to attack
    std::uint64_t leader  = 0;
    std::uint64_t group   = 0;            // group guid counter
    std::vector<Member> members;
    std::uint32_t formed_ms = 0;
    Point         assemble{};
};

struct Event
{
    std::uint64_t guid  = 0;
    std::uint32_t entry = 0;
    std::string   name;
    std::uint32_t map   = 0;
    float x = 0.f, y = 0.f, z = 0.f;
    std::uint32_t spotted_ms  = 0;
    std::uint32_t engaged_ms  = 0;
    std::uint32_t finished_ms = 0;
    std::uint32_t last_boss_combat_ms = 0;
    bool          in_combat = false;
    bool          forced    = false;      // started by a GM (.playerbot worldboss start)
    std::uint32_t factions  = 0;          // factions a WorldBossSpotted event was published for
    Phase         phase  = Phase::Spotted;
    EndReason     reason = EndReason::None;
    std::vector<Side> sides;

    Side*       SideOf(std::uint32_t faction)       { for (Side& s : sides) if (s.faction == faction) return &s; return nullptr; }
    Side const* SideOf(std::uint32_t faction) const { for (Side const& s : sides) if (s.faction == faction) return &s; return nullptr; }
    bool Active() const { return phase != Phase::Finished; }
    std::uint32_t BotCount() const { std::uint32_t n = 0; for (Side const& s : sides) if (s.formed) n += std::uint32_t(s.members.size()); return n; }
};

// One released side: the glue clears the bots' orders and hands the group back.
struct Release
{
    std::uint64_t boss    = 0;
    std::uint32_t faction = 0;
    std::uint64_t leader  = 0;
    std::uint64_t group   = 0;
    std::vector<std::uint64_t> bots;
};

struct StepResult
{
    bool                       changed = false;    // the phase changed this step
    std::vector<std::uint32_t> engage;             // factions whose side starts the attack now
    std::vector<std::uint32_t> side_failed;        // factions whose side failed this step (already released)
    std::vector<Release>       released;           // reservations ended this step
    EndReason                  finished = EndReason::None;
};

class Tracker
{
public:
    void Configure(Settings s) { s.Clamp(); settings_ = s; }
    Settings const& Config() const { return settings_; }

    // ---- detection ----------------------------------------------------------------------------------------------------------
    // One look at a boss. Returns the faction bits to publish a WorldBossSpotted for (0 = nothing): a new event starts with them.
    std::uint32_t Observe(BossFacts const& b, std::uint32_t now_ms)
    {
        if (!settings_.enable)
            return 0;
        if (!b.world_boss || !b.open_world || !b.present || !b.alive)
        {
            standby_.erase(b.guid);
            return 0;
        }
        if (Event* e = Find(b.guid))
        {
            Track(*e, b, now_ms);
            return 0;
        }
        std::uint32_t factions = FactionsFor(b);
        if (!factions)
            return 0;
        if (!b.in_combat)
        {
            auto it = standby_.find(b.guid);
            if (it == standby_.end())
            {
                standby_.emplace(b.guid, now_ms);
                return 0;
            }
            if (now_ms - it->second < settings_.standby_ms)
                return 0;
        }
        factions = WithoutCooldown(b.entry, factions, now_ms);
        if (!factions)
            return 0;
        Begin(b, factions, now_ms, /*forced*/ false);
        return factions;
    }

    // A GM start: no standby, no cooldown, still only a living world boss on an open-world map with no event running.
    // Returns the faction bits to publish for, 0 when refused (`why` names the reason).
    std::uint32_t Start(BossFacts const& b, std::uint32_t now_ms, std::string* why = nullptr)
    {
        auto refuse = [&](char const* r) { if (why) *why = r; return 0u; };
        if (!settings_.enable)                  return refuse("the world-boss response is disabled (Playerbot.WorldBoss.Enable = 0)");
        if (!b.present || !b.world_boss)        return refuse("the target is not a world boss");
        if (!b.open_world)                      return refuse("the target is not in the open world");
        if (!b.alive)                           return refuse("the target is dead");
        if (Event const* e = Find(b.guid))      return refuse(e->phase == Phase::Spotted ? "an event for it is already forming" : "an event for it is already running");
        std::uint32_t const factions = FactionsFor(b);
        if (!factions)                          return refuse("the boss is hostile to neither faction (Playerbot.WorldBoss.AllowNeutralResponse = 0)");
        Begin(b, factions, now_ms, /*forced*/ true);
        return factions;
    }

    // ---- group formation (BotGroupBuilder reports back) ---------------------------------------------------------------------
    // The group for (boss, faction) exists. Accepted (and its members reserved) when it has at least MinBots members none of
    // which is reserved elsewhere; false = refused, the caller disbands the group. `from` is where the group starts out.
    bool OnGroupFormed(std::uint64_t boss, std::uint32_t faction, std::uint64_t leader, std::uint64_t group,
                       std::vector<Member> members, Point from, std::uint32_t now_ms)
    {
        Event* e = Find(boss);
        if (!e || !e->Active())
            return false;
        Side* s = e->SideOf(faction);
        if (!s || s->formed || s->failed)
            return false;
        members.erase(std::remove_if(members.begin(), members.end(),
            [&](Member const& m) { return m.bot == 0 || reserved_.count(m.bot) != 0; }), members.end());
        if (members.size() < settings_.min_bots)
        {
            s->failed = true;
            return false;
        }
        if (members.size() > settings_.max_bots)
            members.resize(settings_.max_bots);
        s->formed = true;
        s->leader = leader;
        s->group = group;
        s->members = std::move(members);
        s->formed_ms = now_ms;
        s->assemble = AssemblePoint(Point{ e->x, e->y, e->z }, from, StandoffFor(settings_));
        for (Member const& m : s->members)
            reserved_[m.bot] = boss;
        if (e->phase == Phase::Spotted)
            e->phase = Phase::Assembling;
        return true;
    }

    // No group could be formed for (boss, faction): too few free bots.
    void OnFormFailed(std::uint64_t boss, std::uint32_t faction)
    {
        if (Event* e = Find(boss))
            if (Side* s = e->SideOf(faction))
                if (!s->formed)
                    s->failed = true;
    }

    // ---- the running event --------------------------------------------------------------------------------------------------
    // One step of an event: the boss as seen now and the reserved bots. Ends the event or a side, or starts a side's attack.
    StepResult Step(std::uint64_t boss, BossFacts const& b, std::vector<MemberView> const& views, std::uint32_t now_ms)
    {
        StepResult r;
        Event* e = Find(boss);
        if (!e || !e->Active())
            return r;

        if (!settings_.enable)                   return Finish(*e, EndReason::Disabled, now_ms, r);
        if (!b.present)                          return Finish(*e, EndReason::Despawned, now_ms, r);
        if (!b.alive)                            return Finish(*e, EndReason::Killed, now_ms, r);
        Track(*e, b, now_ms);
        if (now_ms - e->spotted_ms >= settings_.timeout_ms)
            return Finish(*e, EndReason::Timeout, now_ms, r);

        auto view_of = [&](std::uint64_t bot) -> MemberView const* {
            for (MemberView const& v : views) if (v.bot == bot) return &v;
            return nullptr;
        };
        auto count_within = [&](Side const& s, float radius) {
            std::uint32_t n = 0;
            for (Member const& m : s.members)
                if (MemberView const* v = view_of(m.bot))
                    if (v->present && v->alive && v->dist <= radius)
                        ++n;
            return n;
        };
        auto count_able = [&](Side const& s) {
            std::uint32_t n = 0;
            for (Member const& m : s.members)
                if (MemberView const* v = view_of(m.bot))
                    if (v->present && v->alive)
                        ++n;
            return n;
        };

        for (Side& s : e->sides)
        {
            if (!s.formed && !s.failed && now_ms - e->spotted_ms >= settings_.form_timeout_ms)
            {
                s.failed = true;                           // no group came for this faction in time
                r.side_failed.push_back(s.faction);
            }
            if (!s.formed || s.failed)
                continue;
            if (!s.engaged)
            {
                // Gathering: attack once MinBots stand in reach; give up when the group can no longer reach MinBots or never gathers.
                if (count_within(s, settings_.assemble_radius) >= settings_.min_bots)
                {
                    s.engaged = true;
                    r.engage.push_back(s.faction);
                    if (e->phase != Phase::Engaged)
                    {
                        e->phase = Phase::Engaged;
                        e->engaged_ms = now_ms;
                        e->last_boss_combat_ms = now_ms;   // the reset grace starts when the attack is ordered
                        r.changed = true;
                    }
                }
                else if (count_able(s) < settings_.min_bots || now_ms - s.formed_ms >= settings_.assemble_timeout_ms)
                    FailSide(*e, s, r);
            }
            else if (count_within(s, settings_.engage_radius) == 0)
                FailSide(*e, s, r);                        // wiped or scattered: nobody of the side is left at the boss
        }

        if (e->phase == Phase::Engaged && !e->in_combat && now_ms - e->last_boss_combat_ms >= settings_.reset_grace_ms)
            return Finish(*e, EndReason::Reset, now_ms, r);

        bool any_open = false;   // a side still forming, gathering or fighting
        for (Side const& s : e->sides)
            if (!s.failed)
                any_open = true;
        if (!any_open)
            return Finish(*e, EndReason::Failed, now_ms, r);
        if (e->phase == Phase::Spotted && now_ms - e->spotted_ms >= settings_.form_timeout_ms)
            return Finish(*e, EndReason::Failed, now_ms, r);
        return r;
    }

    // End an event from outside (GM stop, module shutdown, disabled). Returns the releases.
    std::vector<Release> Abort(std::uint64_t boss, EndReason why, std::uint32_t now_ms)
    {
        StepResult r;
        if (Event* e = Find(boss); e && e->Active())
            Finish(*e, why, now_ms, r);
        return std::move(r.released);
    }

    // Drop finished events after `keep_ms` (kept for the status command) and expired cooldowns / stale standby marks.
    void Prune(std::uint32_t now_ms, std::uint32_t keep_ms = 10u * 60u * 1000u)
    {
        events_.erase(std::remove_if(events_.begin(), events_.end(), [&](Event const& e) {
            return e.phase == Phase::Finished && now_ms - e.finished_ms >= keep_ms; }), events_.end());
        for (auto it = cooldown_.begin(); it != cooldown_.end();)
            it = (std::int32_t(it->second - now_ms) <= 0) ? cooldown_.erase(it) : std::next(it);
        for (auto it = standby_.begin(); it != standby_.end();)
            it = (now_ms - it->second > settings_.standby_ms + 10u * 60u * 1000u) ? standby_.erase(it) : std::next(it);
    }

    // ---- queries ------------------------------------------------------------------------------------------------------------
    bool          IsReserved(std::uint64_t bot) const { return reserved_.count(bot) != 0; }
    std::uint64_t ReservedFor(std::uint64_t bot) const { auto it = reserved_.find(bot); return it == reserved_.end() ? 0 : it->second; }
    std::size_t   ReservedCount() const { return reserved_.size(); }
    bool          IsActiveBoss(std::uint64_t guid) const { Event const* e = Find(guid); return e && e->Active(); }
    std::vector<Event> const& Events() const { return events_; }
    Event*        Find(std::uint64_t guid)       { for (Event& e : events_) if (e.guid == guid && e.Active()) return &e; return nullptr; }
    Event const*  Find(std::uint64_t guid) const { for (Event const& e : events_) if (e.guid == guid && e.Active()) return &e; return nullptr; }
    std::uint32_t CooldownLeftMs(std::uint32_t entry, std::uint32_t faction, std::uint32_t now_ms) const
    {
        auto it = cooldown_.find(CooldownKey(entry, faction));
        if (it == cooldown_.end()) return 0;
        std::int32_t const left = std::int32_t(it->second - now_ms);
        return left > 0 ? std::uint32_t(left) : 0;
    }
    std::uint32_t StandbyLeftMs(std::uint64_t guid, std::uint32_t now_ms) const
    {
        auto it = standby_.find(guid);
        if (it == standby_.end()) return settings_.standby_ms;
        std::uint32_t const waited = now_ms - it->second;
        return waited >= settings_.standby_ms ? 0 : settings_.standby_ms - waited;
    }

private:
    static std::uint64_t CooldownKey(std::uint32_t entry, std::uint32_t faction) { return (std::uint64_t(entry) << 8) | faction; }

    std::uint32_t FactionsFor(BossFacts const& b) const
    {
        std::uint32_t f = (b.hostile_alliance ? kAlliance : 0u) | (b.hostile_horde ? kHorde : 0u);
        if (!f && settings_.allow_neutral)
            f = kBothFactions;
        return f;
    }

    std::uint32_t WithoutCooldown(std::uint32_t entry, std::uint32_t factions, std::uint32_t now_ms) const
    {
        std::uint32_t out = 0;
        for (std::uint32_t bit : { kAlliance, kHorde })
            if ((factions & bit) && CooldownLeftMs(entry, bit, now_ms) == 0)
                out |= bit;
        return out;
    }

    void SetCooldown(std::uint32_t entry, std::uint32_t factions, std::uint32_t now_ms)
    {
        for (std::uint32_t bit : { kAlliance, kHorde })
            if (factions & bit)
            {
                std::uint32_t& until = cooldown_[CooldownKey(entry, bit)];
                std::uint32_t const next = now_ms + settings_.cooldown_ms;
                if (until == 0 || std::int32_t(next - until) > 0)
                    until = next;
            }
    }

    void Begin(BossFacts const& b, std::uint32_t factions, std::uint32_t now_ms, bool forced)
    {
        standby_.erase(b.guid);
        Event e;
        e.guid = b.guid; e.entry = b.entry; e.name = b.name; e.map = b.map;
        e.x = b.x; e.y = b.y; e.z = b.z;
        e.spotted_ms = now_ms;
        e.in_combat = b.in_combat;
        e.last_boss_combat_ms = now_ms;
        e.forced = forced;
        e.factions = factions;
        for (std::uint32_t bit : { kAlliance, kHorde })
            if (factions & bit)
            {
                Side s;
                s.faction = bit;
                e.sides.push_back(s);
            }
        events_.push_back(std::move(e));
        SetCooldown(b.entry, factions, now_ms);   // once per boss and faction within the cooldown
    }

    void Track(Event& e, BossFacts const& b, std::uint32_t now_ms)
    {
        e.x = b.x; e.y = b.y; e.z = b.z;
        e.in_combat = b.in_combat;
        if (b.in_combat)
            e.last_boss_combat_ms = now_ms;
    }

    void ReleaseSide(Event const& e, Side& s, StepResult& r)
    {
        if (!s.formed)
            return;
        Release rel;
        rel.boss = e.guid; rel.faction = s.faction; rel.leader = s.leader; rel.group = s.group;
        for (Member const& m : s.members)
        {
            auto it = reserved_.find(m.bot);
            if (it != reserved_.end() && it->second == e.guid)
                reserved_.erase(it);
            rel.bots.push_back(m.bot);
        }
        r.released.push_back(std::move(rel));
        s.formed = false;   // released: never released twice
    }

    void FailSide(Event& e, Side& s, StepResult& r)
    {
        ReleaseSide(e, s, r);
        s.failed = true;
        r.side_failed.push_back(s.faction);
    }

    StepResult& Finish(Event& e, EndReason why, std::uint32_t now_ms, StepResult& r)
    {
        for (Side& s : e.sides)
            ReleaseSide(e, s, r);
        e.phase = Phase::Finished;
        e.reason = why;
        e.finished_ms = now_ms;
        SetCooldown(e.entry, e.factions, now_ms);   // the cooldown also runs from the end: a reset boss is not answered at once
        r.changed = true;
        r.finished = why;
        return r;
    }

    Settings settings_;
    std::vector<Event> events_;
    std::unordered_map<std::uint64_t, std::uint64_t> reserved_;   // bot guid counter -> boss guid counter
    std::unordered_map<std::uint64_t, std::uint32_t> cooldown_;   // (entry, faction) -> until ms
    std::unordered_map<std::uint64_t, std::uint32_t> standby_;    // boss guid counter -> first seen ready-but-idle ms
};

} // namespace Playerbot::V2::WorldBoss
