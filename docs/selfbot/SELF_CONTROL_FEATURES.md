# Self-control features

State: Phase 12. 32 features exist; each has its own bit and is switched alone. Bits never change and are never reused.
All are on by default. The choice is per character and kept until the server restarts (profiles: Phase 11).

| Bit | Feature (aliases) | Group | While on, the bot … | While off | Gates |
| ---: | --- | --- | --- | --- | --- |
| 1 | `combat` (rotation, fight, dps) | combat | runs the damage rotation | attacks nothing, casts no harmful spell; heals and buffs go on | stance → NoFight; emit: attacks, harmful casts |
| 2 | `heal` (healing) | healer | casts heals (on anyone, also itself) | casts no heal; a healer's rotation goes on to its damage spells | emit: heal casts; idle `kind_heal`, `ooc_heal`, `dungeon_ooc_heal` |
| 4 | `pull` (pulling) | combat | starts fights: attacks a mob that is not in combat yet, also a fresh one while it fights | starts no new fight (no chain pulls) | stance → at least Passive; emit: attacks / casts with `FightStart::New`; idle grind, sight pull, duels |
| 8 | `move` (movement, walk, follow) | general | walks, follows, mounts, flies, hearths | never moves you; fights / heals where you stand | holding_position; emit: movement intents; idle walking / travel rules |
| 16 | `npc` (quests, interact) | general | quests, vendors, repairs, trainers, bank, mail, auction house, flight masters, objects, and the town life: roaming towns and hubs, wandering, gathering, crafting | talks to no NPC; those errands and the town life do not start | emit: NPC / quest / economy intents; idle errand, quest, `rpg_`, `town_linger`, `wander`, `gather`, `craft_` … rules |
| 32 | `loot` (autoloot, looting) | general | loots corpses, rolls on drops | leaves looting and rolls to you | emit: loot / roll intents; idle `loot_`, `skin_corpse` |
| 64 | `autoattack` (attack, melee) | general | starts the melee swing, Auto Shot and wand Shoot | no swing, no Auto Shot / Shoot; its spells go on | emit: StartAttack intents, auto-repeat spells |
| 128 | `engage` (assist) | combat | joins fights others are in (a mob that fights but does not attack the bot) | fights only what attacks the bot | emit: attacks / casts with `FightStart::Ongoing` |
| 256 | `aoe` (multitarget) | combat | uses spells that hit several enemies | single-target spells only | the owner's AoE gate (`BotIntentEmitter::aoe_denied`, `AoeDeny.h`) |
| 512 | `taunt` | tank | taunts (Taunt, Growl, Mocking Blow, Challenging Shout / Roar) | no taunt; the rest of the tank rotation goes on | emit: spells with effect Attack Me or a taunt aura |
| 1024 | `resurrect` (rez, res) | healer | resurrects the dead | resurrects nobody | emit: resurrection effects; idle `kind_rez`, `ooc_rez`, `dungeon_ooc_rez` |
| 2048 | `dispel` (decurse) | healer | removes magic and curses from friends | does not | emit: friendly spells with a magic / curse dispel effect |
| 4096 | `cleanse` (cure) | healer | removes poisons and diseases from friends | does not | emit: friendly spells with a poison / disease dispel effect (also Abolish via its triggered spell) |
| 8192 | `pet` (pets) | dps | the pet attacks and casts; calls, heals (Mend Pet), revives, feeds, stables, tames | none of that; the pet's own AI still defends it | emit: pet attack / pet casts / pet management intents, summon / revive pet, friendly spells on the pet; idle `pet*`, `assist_pet`, `bg_pet`, `tame_beast` |
| 16384 | `autobuff` (buff, buffs) | general | buffs others; runs the out-of-combat buff rounds | no buffs on others, no buff rounds | emit: friendly non-heal spells on another unit; idle `kind_buff`, `always_buff`, `self_buff`, `bg_self_buff`, `classic_blessings`, `classic_raid_buffs`, `classic_fear_ward` |
| 32768 | `autopotion` (potion) | general | drinks healing / mana potions, healthstones, mana gems and runes in need, the raid's resistance potions | uses none | `State_InCombat` `MaybeUseSurvivalItem`, `MaybeUseManaPotion`, `MaybeUseResistPotion`; idle `ic_potion`, `ooc_potion` |
| 65536 | `autorecovery` (recovery, rest) | general | eats, drinks, bandages after a fight | does not | idle `ooc_eat_food`, `ooc_bandage`, `cannibalize`, `bg_ooc_eat_drink`, `dungeon_healer_drink` |

| 131072 | `targeting` (target, autotarget) | general | picks its own targets | attacks and casts harmful spells only at the target **you** selected (none selected: attacks nothing); heals go on; ground spells are not gated | emit: attacks / pet attacks / harmful casts at a unit that is not `combat.current_target` |
| 262144 | `facing` (face) | general | turns you to the target, also right before a cast | never turns you; a spell that needs the target in front works only if you face it | emit: FaceTarget intents; API `FaceUnitForCast` (the turn before a cast) |
| 524288 | `autodefense` (defense, defensive) | general | uses defensive cooldowns | does not | spells on `kDefensiveCooldowns`: Shield Wall, Last Stand, Evasion, Ice Block, Ice Barrier, Divine Shield, Divine Protection, Barkskin, Frenzied Regeneration, Desperate Prayer |
| 1048576 | `interrupt` (kick) | general | interrupts / silences casting enemies | does not; the same spell at a mob that is not casting (Earth Shock as damage) goes on | emit: a spell with an interrupt effect or silence aura at a target that is casting |
| 2097152 | `cooldowns` (cds, burst) | combat | uses offensive and healing cooldowns | does not | spells on `kOffensiveCooldowns`: Recklessness, Death Wish, Arcane Power, Presence of Mind, Combustion, Cold Snap, Adrenaline Rush, Blade Flurry, Cold Blood, Rapid Fire, Bestial Wrath, Power Infusion, Inner Focus, Elemental Mastery, Nature's Swiftness, Innervate, Tranquility |

| 4194304 | `healself` | healer | heals itself | heals nobody on itself (needs `heal`) | emit: heal spells on itself / without a target |
| 8388608 | `healgroup` (healparty) | healer | heals others in a party | does not | emit: heal spells on another unit while not in a raid group |
| 16777216 | `healraid` | healer | heals others in a raid group | does not | emit: heal spells on another unit while in a raid group |
| 33554432 | `manamanagement` (mana) | healer | saves mana: smaller ranks, no top-ups when low, raid low-mana hold | heals as with full mana | `ApClassicHeal` `PlanManaPct` (heal planning, raid low-mana rules) |
| 67108864 | `threat` | combat | holds back while the tank builds threat / stays under the tank's threat | ignores threat | `BotSnapshotView::threat_hold` |
| 134217728 | `aggro` | tank | picks up mobs on other members, spreads threat | does not | `BotSnapshotView::loose_attacker(s_within)`, `ApTankThreat` `SpreadTarget`, `UnclaimedLooseWithin` |
| 268435456 | `aoeaggro` | tank | area threat (Thunder Clap, Consecration, Swipe) and area taunts | as a tank: no area spells, no Challenging Shout / Roar | emit: AoE gate for a tank spec; `ApTankThreat::AreaTauntWorth` |
| 536870912 | `dotmanagement` (dot) | dps | casts damage-over-time spells | does not; direct damage goes on | emit: harmful spells with a periodic damage / leech aura |
| 1073741824 | `avoidance` | general | steps out of hostile damaging ground zones (also in the open world) | stays where it is | `RaidHazardStepOut`, `AreaAttackStepOut`; idle `flee_hazard`, `dungeon_step_out_dangerous_aura`, `dungeon_spread_on_self_aura`, `phase_aware_spread`, `arena_avoid_hazard` |

| 2147483648 | `autoequip` (equip, gear) | general | changes your gear: item-level upgrades from your bags, bigger bags, the raid's resistance gear and Onyxia cloak | **off by default for a self bot**: your gear stays as you put it | idle `auto_equip`, `equip_upgrade`, `equip_bag_upgrade`, `dungeon_auto_equip`, `classic_resist_gear`, `classic_onyxia_cloak`; emit: every equip intent of the bot logic |

All bits = 4294967295 (ordinary bots). A self bot starts with every feature but `autoequip` (2147483647, `kSelfDefault`); `reset` and
the modes give that too. Talents are never changed on a player's own character, whatever the switches say
(`MaintainContextTalents` / `MaintainStarterTalents*` skip `players_own_character`). The cooldown ids are the constants of the Classic rotations (`Combat/Apl/Apl_Classic_*.cpp`); a test checks each one.
`single target` is refused for good: every rotation needs its single-target spells (`aoe off` gives single-target play).

## Modes (`.playerbot self mode …`)

| Mode | Features |
| --- | --- |
| `auto` | all on but `autoequip` (the whole bot life) |
| `combat` | the CombatBot: all on except `npc` (no quests, NPCs or town life); it fights, moves, pulls, loots and recovers |
| `custom` | your own mix; every feature change sets it |
| `raid` | the RaidBot: as `combat`, and `pull` off: it starts no fight of its own, joins the group's fights and follows the raid layer (marks, interrupt and heal slots, boss tactics) |

Presets (`.playerbot self preset …`): `solo` = `auto`, `dungeon` = `combat`, `raid` = `raid`.

## What stays whatever the features say

Survival rules (fleeing hazards, surfacing to breathe), friendly spells the bot casts on itself (forms, stances, auras, self buffs
during the rotation, weapon coatings), harmful spells on itself or its own pet (Life Tap, Bloodrage, Dark Pact), group invites.

## Combinations

Switching one feature never changes another's bit (tested). Effects can still combine: `pull`, `engage`, `autoattack`, `aoe` and
`taunt` are attacks, so they do nothing while `combat` is off; the status reply warns about each.

## Spell classification (`SelfControl::SpellNeed`, facts from `SpellInfo` in `BotIntentEmitter::self_spell_need`)

| Spell | Needs |
| --- | --- |
| friendly, cast by the pet | pet |
| friendly with a resurrection effect | resurrect |
| friendly on its own pet, or calling / summoning / reviving the pet | pet |
| friendly with a heal effect or periodic heal | heal |
| friendly removing magic or a curse (also one that removes both kinds, e.g. Cleanse) | dispel |
| friendly removing a poison or a disease | cleanse |
| any other friendly spell on another unit | autobuff |
| friendly on itself, or without a target | — |
| harmful on itself or its pet | — |
| harmful on a mob | combat, + pull (new fight) / engage (others' fight), + autoattack (Auto Shot, Shoot), + taunt (taunts), + pet (pet's spell) |
| unknown spell id | — |

Also: a spell on a cooldown list needs `autodefense` / `cooldowns` on top; a harmful interrupt or silence at a casting target needs
`interrupt`; a harmful spell at a unit you have not selected needs `targeting`.

How a target stands to the fight (`BotIntentEmitter::fight_start`): one of the bot's attackers or a unit whose victim is the bot →
defending itself; a unit in combat with someone else → engage; a unit not in combat → pull (also while the bot fights another).

## Roles (`.playerbot self role …`)

| Class | auto | tank | healer | dps |
| --- | --- | --- | --- | --- |
| Warrior | ✓ | ✓ | – | ✓ |
| Paladin | ✓ | ✓ | ✓ | ✓ |
| Hunter, Rogue, Mage, Warlock | ✓ | – | – | ✓ |
| Priest, Shaman | ✓ | – | ✓ | ✓ |
| Druid | ✓ | ✓ | ✓ | ✓ |

`auto` = the role the talents give. A pinned role sets the bot logic's role override and the Classic spec override (as the owner's
`setrole` for a bot), memory only, without the database write `setrole` does for companions; `off` clears the spec override.
`hybrid` is refused: no Classic rotation mixes roles.
