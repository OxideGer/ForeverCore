// idle:war_* - carries out the orders of Fleet/WarBoard.h (module src/modules/LivingFactions). Never fires while the board is empty.
// Out of combat the idle rules walk, hold and open the attack; in combat WarCombatTick (top of DispatchInCombat) breaks off a fight
// on Flee and gives a bot without a living victim its next one. The fight itself is the bot's own rotation.
// Worker thread: reads the snapshot and the board, emits intents.

#include "Bot/IdleRule.h"
#include "Bot/BotAI.h"
#include "Bot/BotIntentEmitter.h"
#include "Bot/BotSnapshotView.h"
#include "Bot/States/MaintainHelpers.h"   // States::ChunkedWalkToward
#include "Fleet/WarBoard.h"

#include <cmath>

namespace Playerbot {

namespace {

namespace W = ::Playerbot::V2::War;

constexpr float kHealerStand = 25.f;

bool WalkTo(BotSnapshotView const& s, BotAI& ai, BotIntentEmitter& emit, W::Order const& o, char const* tag, uint32 now)
{
    return emit.move_already_emitted(o.x, o.y, o.z)
        || States::ChunkedWalkToward(s, ai, emit, o.x, o.y, o.z, tag, now)
        || emit.move_to(o.x, o.y, o.z);
}

float DistTo(BotSnapshotView const& s, W::Order const& o)
{
    float x, y, z;
    s.position(x, y, z);
    return std::hypot(o.x - x, o.y - y);
}

bool WarGate(BotSnapshotView const& s, BotAI&, GroupSnapshotView const&, uint32)
{
    if (!s.is_alive() || s.is_casting() || s.in_battleground() || s.is_in_instance())
        return false;
    return W::Board::Get().Busy(uint64(s.bot_id()));
}

bool WarFire(BotSnapshotView const& s, BotAI& ai, GroupSnapshotView const&, BotIntentEmitter& emit, uint32 now)
{
    std::optional<W::Order> const o = W::Board::Get().Find(uint64(s.bot_id()));
    if (!o || o->map != s.map_id())
        return false;

    switch (o->act)
    {
        case W::Act::Go:
        case W::Act::Flee:
            if (DistTo(s, *o) > o->arrive)
            {
                if (!WalkTo(s, ai, emit, *o, "idle:war_go", now))
                    return false;
                ai.set_last_rule_fired("idle:war_go");
                return true;
            }
            if (o->act == W::Act::Go && s.raw().movement.is_mounted)
                emit.dismount();
            ai.set_last_rule_fired("idle:war_hold");
            return true;
        case W::Act::Fight:
            if (!o->target.IsEmpty())
            {
                if (!emit.start_attack(o->target))
                    WalkTo(s, ai, emit, *o, "idle:war_close", now);   // refused or just emitted: close in
                ai.set_last_rule_fired("idle:war_fight");
                return true;
            }
            if (DistTo(s, *o) > kHealerStand)
                WalkTo(s, ai, emit, *o, "idle:war_support", now);
            ai.set_last_rule_fired("idle:war_support");
            return true;
        default:
            return false;
    }
}

bool WarFlagGate(BotSnapshotView const& s, BotAI&, GroupSnapshotView const&, uint32)
{
    if (!s.is_alive() || s.in_battleground() || s.pvp_wanted())
        return false;
    std::optional<W::Order> const o = W::Board::Get().Find(uint64(s.bot_id()));
    return o && o->pvp;
}

bool WarFlagFire(BotSnapshotView const&, BotAI& ai, GroupSnapshotView const&, BotIntentEmitter& emit, uint32)
{
    if (!emit.set_pvp(true))
        return false;
    ai.set_last_rule_fired("idle:war_flag");
    return true;
}

} // namespace

namespace States {

bool WarCombatTick(BotSnapshotView const& s, BotAI& ai, BotIntentEmitter& emit, uint32 now)
{
    if (!s.is_alive())
        return false;
    std::optional<W::Order> const o = W::Board::Get().Find(uint64(s.bot_id()));
    if (!o || o->map != s.map_id())
        return false;

    if (o->act == W::Act::Flee)
    {
        if (DistTo(s, *o) <= o->arrive)
            return false;   // cornered: fight on
        emit.stop_attack();
        if (!WalkTo(s, ai, emit, *o, "combat:war_flee", now))
            return false;
        ai.set_last_rule_fired("combat:war_flee");
        return true;
    }
    if (o->act == W::Act::Fight && !o->target.IsEmpty() && s.victim() != o->target)
    {
        bool busy = false;   // a living enemy player in reach stays the target: no flipping
        for (auto const& u : s.nearby_enemies())
            if (u.guid == s.victim() && u.is_player && u.hp > 0 && !u.untargetable)
                busy = true;
        if (!busy)
            emit.start_attack(o->target);
    }
    return false;   // the rotation goes on
}

} // namespace States

void RegisterWarRules(IdleRuleRegistry& r)
{
    {
        IdleRule rule;
        rule.name     = "idle:war_flag";
        rule.priority = 847;
        rule.min_interval_ms = 3000;
        rule.gate     = &WarFlagGate;
        rule.fire     = &WarFlagFire;
        r.register_rule(std::move(rule));
    }
    {
        IdleRule rule;
        rule.name     = "idle:war";
        rule.priority = 846;   // like idle:world_boss (845): under survival and water, over every errand
        rule.gate     = &WarGate;
        rule.fire     = &WarFire;
        r.register_rule(std::move(rule));
    }
}

} // namespace Playerbot
