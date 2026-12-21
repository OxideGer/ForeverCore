// idle:world_boss - a bot reserved for a world-boss response (Fleet/WorldBossResponder, docs/playerbot/WORLD_BOSS_RESPONSE.md).
//
// The responder writes the bot's BotAI::WorldBossOrder every second; this rule carries it out while the bot is out of combat:
//   Assemble: walk to the group's assembly point (half the AssembleRadius out of the boss, at most 40 y, on the side the group
//             came from) and hold there. Never toward the boss: no bot walks into it alone.
//   Engage:   the group has gathered. Tanks walk in and open. Melee follow once the boss fights (or 4 s after the order, when the
//             boss is still idle the tanks are on it by then); ranged and healers take their place at 25 y. Healers never open.
// In combat the bot's fight runs in the InCombat state as usual (the group fight mode pulls the rest of the raid in); the rule
// only runs out of combat. The InGroup follow / assist layer stands down while an order is active (State_InGroup.cpp).
// Worker thread: reads the snapshot and the order (BotAI's mutex), emits intents.

#include "Bot/IdleRule.h"
#include "Bot/BotAI.h"
#include "Bot/BotIntentEmitter.h"
#include "Bot/BotSnapshotView.h"
#include "Bot/States/MaintainHelpers.h"   // States::ChunkedWalkToward
#include "Group/GroupSnapshot.h"

#include <cmath>

namespace Playerbot {

namespace {

constexpr float kAssembleArrive = 6.f;    // at the assembly point
constexpr float kRangedStand    = 25.f;   // ranged and healers fight from here
constexpr float kMeleeReach     = 4.f;
constexpr uint32 kMeleeDelayMs  = 4000;   // melee wait for the tanks unless the boss fights already

bool WalkTo(BotSnapshotView const& s, BotAI& ai, BotIntentEmitter& emit, float x, float y, float z, char const* tag, uint32 now)
{
    if (emit.move_already_emitted(x, y, z))
        return true;
    if (States::ChunkedWalkToward(s, ai, emit, x, y, z, tag, now))
        return true;
    return emit.move_to(x, y, z);
}

bool WorldBossGate(BotSnapshotView const& s, BotAI& ai, GroupSnapshotView const&, uint32)
{
    if (!ai.world_boss_active())
        return false;
    if (!s.is_alive() || s.in_combat() || s.is_casting())
        return false;
    return ai.world_boss_order().map == s.map_id();
}

bool WorldBossFire(BotSnapshotView const& s, BotAI& ai, GroupSnapshotView const&, BotIntentEmitter& emit, uint32 now)
{
    BotAI::WorldBossOrder const o = ai.world_boss_order();
    if (!o.active || o.map != s.map_id())
        return false;
    float bx, by, bz;
    s.position(bx, by, bz);

    if (o.phase == BotAI::WorldBossPhase::Assemble)
    {
        if (std::hypot(o.ax - bx, o.ay - by) > kAssembleArrive)
        {
            if (WalkTo(s, ai, emit, o.ax, o.ay, o.az, "idle:world_boss_gather", now))
            {
                ai.set_last_rule_fired("idle:world_boss_gather");
                return true;
            }
            return false;
        }
        if (s.raw().movement.is_mounted)
            emit.dismount();
        ai.set_last_rule_fired("idle:world_boss_hold");   // hold: nothing else may walk the bot off while its group gathers
        return true;
    }

    // Engage.
    float const to_boss = std::hypot(o.bx - bx, o.by - by);
    bool const melee_go = o.boss_in_combat || (now - o.engage_ms) >= kMeleeDelayMs;
    switch (o.role)
    {
        case BotAI::WorldBossRole::Tank:
        {
            if (s.raw().movement.is_mounted)
                emit.dismount();
            emit.start_attack(o.boss);
            if (to_boss > kMeleeReach)
                WalkTo(s, ai, emit, o.bx, o.by, o.bz, "idle:world_boss_tank", now);
            ai.set_last_rule_fired("idle:world_boss_tank");
            return true;
        }
        case BotAI::WorldBossRole::Melee:
        {
            if (!melee_go)
            {
                ai.set_last_rule_fired("idle:world_boss_wait");   // the tanks open first
                return true;
            }
            if (s.raw().movement.is_mounted)
                emit.dismount();
            emit.start_attack(o.boss);
            if (to_boss > kMeleeReach)
                WalkTo(s, ai, emit, o.bx, o.by, o.bz, "idle:world_boss_melee", now);
            ai.set_last_rule_fired("idle:world_boss_melee");
            return true;
        }
        case BotAI::WorldBossRole::Ranged:
        case BotAI::WorldBossRole::Healer:
        {
            if (to_boss > kRangedStand)
            {
                // To 25 y of the boss, on the line from where the bot stands.
                float const k = (to_boss - kRangedStand + 1.f) / to_boss;
                float const tx = bx + (o.bx - bx) * k, ty = by + (o.by - by) * k, tz = bz + (o.bz - bz) * k;
                if (WalkTo(s, ai, emit, tx, ty, tz, "idle:world_boss_range", now))
                {
                    ai.set_last_rule_fired("idle:world_boss_range");
                    return true;
                }
                return false;
            }
            if (s.raw().movement.is_mounted)
                emit.dismount();
            if (o.role == BotAI::WorldBossRole::Ranged && melee_go)
                emit.start_attack(o.boss);   // the ranged rotation takes it from here once the bot is in combat
            ai.set_last_rule_fired(o.role == BotAI::WorldBossRole::Healer ? "idle:world_boss_heal_wait" : "idle:world_boss_ranged");
            return true;
        }
    }
    return false;
}

} // namespace

void RegisterWorldBossRules(IdleRuleRegistry& r)
{
    IdleRule rule;
    rule.name     = "idle:world_boss";
    rule.priority = 845;   // under the survival and water rules (870+), over the queue, dungeon and every errand rule
    rule.gate     = &WorldBossGate;
    rule.fire     = &WorldBossFire;
    r.register_rule(std::move(rule));
}

} // namespace Playerbot
