// SelfControl - which parts of a self bot's play the bot logic may take over.
//
// `.playerbot self on` hands a player's own character to the bot logic whole. With the features below the player keeps some of it
// for himself: the bot can heal while he moves and fights, or fight and heal while he steers, or pull as a tank while he picks the
// targets. A feature that is off is gated in two places, so the bot does not try again and again what it may not do:
//   - at the decision: BotAI::owner_stance() / holding_position() read the features (Combat off = the panel's full Passive, Pull off =
//     Defensive, Move off = Stay), and IdleRuleRegistry::tick skips the errands of a feature that is off (IdleRuleSelfFeatures);
//   - at the emit: BotIntentEmitter::emit drops an intent of a feature that is off (SelfFeaturesOf), as it drops any refused emit, so a
//     rotation falls through to its next rule (a healer with Heal off goes on to its damage spells).
//
// Only self bots carry a mask other than All: every other bot keeps All and runs exactly as before.
// The mask is kept per character for the server's run (Prefs), so `off` then `on` keeps the player's choice; a restart resets it.

#pragma once

#include "BotTypes.h"
#include <cstdint>
#include <mutex>
#include <string>
#include <string_view>
#include <unordered_map>

namespace Playerbot::SelfControl {

enum Feature : uint8_t
{
    Combat = 1u << 0,   // damage rotation: auto attack, harmful spells, the pet's attack
    Heal   = 1u << 1,   // heals on anyone, and buffs, dispels and other friendly spells on others
    Pull   = 1u << 2,   // starting a fight: attacking a mob that is not in combat while the bot is not either (tank pull, grind)
    Move   = 1u << 3,   // walking, following, jumping, mounting, flight paths, hearthstone and the bot's unstuck teleports
    Npc    = 1u << 4,   // talking to NPCs and using objects: quests, vendors, trainers, bank, mail, auction house, flight masters
    Loot   = 1u << 5,   // looting corpses and rolling on drops
};

constexpr uint8_t kAll = Combat | Heal | Pull | Move | Npc | Loot;

struct FeatureName { Feature bit; char const* name; char const* label; };
inline constexpr FeatureName kFeatures[] = {
    { Combat, "combat", "combat rotation" },
    { Heal,   "heal",   "heals and buffs" },
    { Pull,   "pull",   "pulling"         },
    { Move,   "move",   "movement"        },
    { Npc,    "npc",    "NPCs and quests" },
    { Loot,   "loot",   "looting"         },
};

// A feature by its name or a common alias; 0 = unknown. "all" gives every feature.
inline uint8_t ParseFeature(std::string_view w)
{
    if (w == "all")                                                    return kAll;
    if (w == "combat" || w == "fight" || w == "dps" || w == "rotation") return Combat;
    if (w == "heal" || w == "heals" || w == "healing" || w == "support" || w == "buff" || w == "buffs") return Heal;
    if (w == "pull" || w == "pulling" || w == "tank")                  return Pull;
    if (w == "move" || w == "movement" || w == "walk" || w == "follow") return Move;
    if (w == "npc" || w == "npcs" || w == "quest" || w == "quests" || w == "interact") return Npc;
    if (w == "loot" || w == "looting")                                 return Loot;
    return 0;
}

// "combat=on heal=off ..." for the status line and the add-on.
inline std::string Describe(uint8_t mask)
{
    std::string out;
    for (FeatureName const& f : kFeatures)
    {
        if (!out.empty()) out += ' ';
        out += f.name;
        out += (mask & f.bit) ? "=on" : "=off";
    }
    return out;
}

// The player's choice per character, kept across `off` / `on` (and relogs) until the server restarts.
class Prefs
{
public:
    static Prefs& Instance() { static Prefs p; return p; }

    uint8_t Get(BotId id) const
    {
        std::lock_guard lk(mtx_);
        auto it = masks_.find(id);
        return it == masks_.end() ? kAll : it->second;
    }
    void Set(BotId id, uint8_t mask)
    {
        std::lock_guard lk(mtx_);
        if ((mask & kAll) == kAll) masks_.erase(id);
        else masks_[id] = uint8_t(mask & kAll);
    }

private:
    mutable std::mutex mtx_;
    std::unordered_map<BotId, uint8_t> masks_;
};

// The features an idle rule needs, by its name (IdleRuleRegistry::tick skips the rule while one of them is off). 0 = the rule runs
// whatever the mask (survival, rest, group invites, upkeep the bot does where it stands).
inline uint8_t IdleRuleSelfFeatures(std::string_view name)
{
    auto const starts = [&name](std::string_view p) { return name.starts_with(p); };
    uint8_t need = 0;
    // Talking to an NPC or using an object.
    if (starts("idle:vendor_visit") || starts("idle:legacy_vendor_dispatch") || starts("idle:critical_repair") ||
        starts("idle:walk_to_known_vendor") || starts("idle:walk_vendor_") || starts("idle:trainer") ||
        starts("idle:quest_accept") || starts("idle:quest_auto_accept") || starts("idle:quest_turnin") ||
        starts("idle:walk_to_quest_ender") || starts("idle:wq_") || starts("idle:bank_") || starts("idle:guild_bank_") ||
        starts("idle:mail") || starts("idle:walk_to_known_mailbox") || starts("idle:walk_mailbox_") || starts("idle:ah_") ||
        starts("idle:rpg_ah_trip") || starts("idle:rpg_talk") || starts("idle:homebind") || starts("idle:walk_to_innkeeper") ||
        starts("idle:walk_innkeeper_") || starts("idle:taxi_discover") || starts("idle:look_at_npc") || starts("idle:capital_bag_run") ||
        starts("idle:town_errand") || starts("idle:loot_chest") || starts("idle:craft_order_") || starts("idle:pet_swap_from_stable"))
        need |= Npc;
    // Looting and skinning.
    if (starts("idle:loot_") || starts("idle:skin_corpse"))
        need |= Loot;
    // Healing, buffing and resurrecting others out of combat.
    if (starts("idle:kind_heal") || starts("idle:kind_buff") || starts("idle:kind_rez"))
        need |= Heal;
    // Seeking out a fight.
    if (starts("idle:grind_roam") || starts("idle:pursue_quest_pull_threat") || starts("idle:world_pvp_ambush") ||
        starts("idle:town_duel") || starts("idle:gate_duel") || starts("idle:gate_challenge"))
        need |= Pull;
    // Every rule that walks the bot somewhere. Most errands above walk too, so with Move off they stop as well.
    if (starts("idle:walk_") || starts("idle:wander") || starts("idle:pursue_quest_") || starts("idle:far_same_map_travel") ||
        starts("idle:rejoin_") || starts("idle:ride_with_owner") || starts("idle:transport_ride") || starts("idle:soak_") ||
        starts("idle:party_follow") || starts("idle:move_to_corpse") || starts("idle:rpg_") || starts("idle:town_linger") ||
        starts("idle:bag_hearth") || starts("idle:swim_stuck") || starts("idle:leave_") || starts("idle:water_escape") ||
        starts("idle:dungeon_quest_approach") || starts("idle:bg_jit_staging") || starts("idle:gathering") || starts("idle:gather") ||
        starts("idle:inn_rest") || starts("idle:vendor_visit") || starts("idle:quest_accept_approach") ||
        starts("idle:quest_auto_accept_approach") || starts("idle:critical_repair_approach") || starts("idle:critical_repair_walk") ||
        starts("idle:capital_bag_run") || starts("idle:town_errand"))
        need |= Move;
    return need;
}

} // namespace Playerbot::SelfControl
