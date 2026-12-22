# SelfBot Remaster PBv2 - concept

Module: `src/modules/SelfBotRemaster` (CMake `BUILD_SELFBOT_REMASTER`, config `SelfBotRemaster.Enable`, both off by default).
Branch: `feature/selfbot-remaster-pbv2`, from `feature/region-hunter-pet` (76a10d02e2). Written 2026-12-22.
Status: module and panel 2.0.0 built; not tested in the client. What is done and what is open: [STATUS.md](STATUS.md).

## 1. Why a rewrite

The old self bot (`PlayerbotV2/Session/SelfBotController`, `Bot/SelfControl.h`) registers the player's character as a complete
PlayerbotV2 bot. The whole life simulation then runs (`State_Idle.cpp` alone has 23,000 lines), and switches take parts of it away
again at four gates (stance, position, idle rules, intents). Everything a bot learns to do reaches the player's character unless
somebody remembers to gate it; the module has more than 60 `self_bot` / `plays_as_human` special cases for that reason.

The remaster turns this round. The character is never registered, marked or owned as a bot. A session does nothing except what one
of its behaviours decides, and a switched-off feature is taken out of the choice **before** the decision, not refused after it.

## 2. What was looked at

| Source | Result |
| --- | --- |
| `src/modules/LazyKey` | Pure, unit-tested rotations for all nine classes, chosen by the talents a character really has. Runs on the live player in the world thread. **Reused as the combat routine.** |
| `PlayerbotV2/Combat/Apl` | Rotations on bot snapshots and intents. Good, but they need a registered bot. Not used. |
| Earlier module `CombatAssistant` (TortoiseBotsForever !1272) | Other code base, no local copy any more. Its wire protocol is known from the panel and is implemented here. |
| `CopilotBuddy-master.zip` | No licence file; the README says it is ported from decompiled Honorbuddy. **No code, data or tables taken.** Ideas only: activity / routine split, priority selector, routine phases, a registry of avoid shapes with a safe-point search, a visible goal text. |

## 3. Structure

```
 Scripts            .bot self / .playerbot self / .selfbot, add-on channel TBM, login/logout, world tick
   Session          one per player who switched it on: settings, plan, what it is doing
     Behaviour tree Rules/BehaviorTree.h: selector, sequence, guard. First branch that acts ends the tick
       Avoidance    Rules/Avoidance.h (geometry) + Game/Hazards (ground effects) + Game/Mover (navmesh)
       Survival     potion
       Support      dispel, cure, resurrect
       Routine      LazyKey engine through LazyKeyModule::PressOptions (role, target, filter, heal scope)
       Comfort      eat and drink, loot window, quest window
```

`Rules/` is pure (no game objects) and unit-tested in `tests/game/SelfBotRemaster*.cpp`. `Game/` touches the player. Everything runs
on the world thread in `WorldScript::OnUpdate`, after the maps were updated.

Tree order (first branch that acts wins): not in control > leave a hazard > potion > dispel / cure > requested pull > step to the
target > rotation or heal > resurrect > eat / drink > loot window > quest window > upkeep.

## 4. Rotations and builds

1. **Talents decide.** `LazyKeyModule::TalentPointsPerTree` counts the points per tree. Each class recognises its builds by the talents
   only that build has; the deepest tree is the fallback. A home-made build therefore always gets a list, and a spell the character
   does not know is skipped.
2. **An assigned build** (a spec stored for the character as companion or alt bot in PlayerbotV2) counts when the talents support it:
   at least 11 points in that tree, or no points spent. This tells a feral bear from a feral cat, which talents alone cannot.
   An assigned spec that no longer fits after a respec is ignored (`Rules/BuildProfile.h`).
3. **A role picked in the panel** beats both.
4. **Affliction plays damage over time only**: Bane, Curse, Corruption, Siphon Life, Immolate, then Wrack or Drain Life as the channel.
   No hard-cast Shadow Bolt; the free instant one of a Shadow Trance proc is used. `.bot self style standard` gives the guide's list
   with the Shadow Bolt filler back.
5. Trees: every class has a list for each of its three trees. Holy, Discipline and Restoration heal and fight with their class's
   damage list when nobody is hurt; Protection and bear are the tank lists.

## 4a. Own rotations: editor and sharing

A rotation is a priority list a player writes: lines of *spell + conditions*, tried from top to bottom. It belongs to a class and, if
wanted, to one talent tree.

- **Text.** One format for the panel, the server, the database and sharing: `1;<class>;<tree 0-3>;<fill 0|1>;<line>;...`, a line is
  `<spell>@<t|s|h>[,<fact><op><number>]...` (target, self, most hurt of the group). At most 24 lines, 4 conditions a line, 1400
  characters. `Rules/Rotation.h` describes and reads it; 25 facts (health, power, combo points, time left, stacks, enemies, distance,
  moving, boss, effects by spell id ...).
- **Defaults without a condition**: a heal waits until somebody is below 90 %, a buff or form is cast only when it is not up, a damage
  over time only when it has run out, an interrupt only while the target casts.
- **Editor**: panel page "My Rotation" (`Rotation.lua`, `Page_Rotation.lua`). The library is in the saved variables of the add-on, up to
  20 rotations for a class. The server keeps only the one that plays, one for each character (`selfbot_rotation`).
- **Ready-made** (`Examples.lua`): 36, at least one for every talent tree, named after known builds and jokes. The page always lists them, the
  played tree first; they can be played as they are, and the first change makes a copy. The same texts to share: [EXAMPLES.md](EXAMPLES.md).
- **Sharing** as a text to copy and paste: `FCR1:<name>:<rotation>:<checksum>`. An add-on cannot write files into its own folder, so
  this text is the thing to post on Discord. Class and checksum are checked and every line is shown before an import is stored.
- **Server decides.** The panel sends the text in pieces (`rotation put <n>/<count> <name> <piece>`); the module checks every line and
  evaluates it as data. Nothing in a shared text is ever run as code, neither Lua nor SQL. The switches, avoidance, healing scope and all
  cast checks apply to own rotations too. When no line fits, the standard rotation fills in (a switch of each rotation).
- **Option for later: an external app** (web page or program) to write rotations, if the panel turns out too cumbersome (idea of the
  user, 2026-12-22). The text does not depend on the add-on, so an app only has to write an `FCR1:` text for the import window.

## 5. Avoidance

`Game/Hazards` lists hostile, damaging ground effects as circles: dynamic objects, area triggers, trigger creatures pulsing damage,
trap objects. `Rules/Avoidance.h` answers three questions: am I inside one, where is the nearest exit outside **all** of them, does a
straight path cross one. The exit is checked on the navmesh before the character moves. Not covered: effects only the client can see
and frontal cones.

## 6. Movement: who steers

`steer assist` (default, what the panel describes): the player steers. The module moves only while the character stands still: up
to 3 yards to a melee target, up to 5 yards out of a ring. `steer drive`: walks to the target from up to 40 yards, leaves hazards up to 20 yards.
Walks are split into short segments, because the server ignores movement keys while a segment runs; a key pressed takes over after it and the module keeps still for 1.5 s.

## 7. Feature matrix

Bits are the panel's and never change. *Session only* = asks for confirmation, off again when the bot stops, never saved in a profile.

| Bit | Feature | Old self bot | Old panel | Remaster |
| ---: | --- | --- | --- | --- |
| 1 | combat | rotation | yes | routine |
| 2 | heal | yes | yes | routine |
| 4 | pull | starts fights on its own | once, solo, outside instances (session only) | as panel |
| 8 | move | whole travel AI | short steps (session only) | as panel; `steer drive` for more |
| 16 | npc | quests, vendors, town life | opens the selected quest giver (session only) | as panel |
| 32 | loot | loots, rolls | opens the selected corpse (session only) | as panel |
| 64 | autoattack | yes | yes | yes |
| 128 | engage | yes | yes | yes |
| 256 | aoe | yes | yes | filter |
| 512 | taunt | yes | yes | filter |
| 1024 | resurrect | yes | selected dead member, standing | as panel |
| 2048 | dispel | yes | yes | yes |
| 4096 | cleanse | yes | yes | yes |
| 8192 | pet | yes | yes | yes |
| 16384 | autobuff | yes | yes | filter |
| 32768 | autopotion | yes | below 25 % health / 12 % mana (session only) | as panel |
| 65536 | autorecovery | yes | eat and drink (session only) | as panel |
| 131072 | targeting | yes | assists against victim / attackers | as panel |
| 262144 | facing | yes | yes (session only) | as panel |
| 524288 | autodefense | yes | yes | filter |
| 1048576 | interrupt | yes | yes; backup waits for the last 700 ms | yes |
| 2097152 | cooldowns | yes | yes | filter |
| 4194304 / 8388608 / 16777216 | healself / healgroup / healraid | yes | yes | heal scope |
| 33554432 | manamanagement | yes | rank fitted to the missing health | yes |
| 67108864 | threat | holds damage back | allows threat abilities (Sunder, Righteous Fury) | as panel |
| 134217728 | aggro | yes | tank assists group members | as panel |
| 268435456 | aoeaggro | yes | tank area threat | filter |
| 536870912 | dotmanagement | yes | yes | filter |
| 1073741824 | avoidance | yes | leaves rings (session only) | yes |
| 2147483648 | autoequip (old) / trinkets (panel) | gear changes | self-buff trinkets | trinkets |

| Other panel functions | Remaster |
| --- | --- |
| on / off / status / help, all on, all off (`set <mask>`) | yes |
| modes auto, combat, raid, custom; presets solo, dungeon, raid | yes |
| roles auto, tank, healer, dps | yes |
| profiles list / save / load / delete, up to eight per account | yes, own table `selfbot_profile` |
| group status with lead interrupt and heal groups | yes |
| Raid Plan: heal groups, interrupts | yes |
| Raid Plan: boss tactics | open; `rule=-` is reported |
| Lazy Key page (`.bot lazy`) | yes, passed on to the LazyKey module (needs `LazyKey.Enable = 1`) |
| ForeverBots `/fbself`: GO, Stop, questing, Polestar guide, announcements | dropped (user, 2026-12-22), section 9 |

New in the remaster: `steer assist|drive`, `style auto|dots|standard`, `build` (what was recognised and why).

## 8. Panel interface

Request: add-on prefix `TBM`, whisper to oneself, `selfpanel <id> <words>`. Answer: `TBM:SELF|<id>|state|attached=1 marked=0 keys=client
mode=auto role=auto plan=0 steer=assist style=auto ... features=<mask>`, `|group|...`, `|profiles|...` or `|error|<code>`. `features`
stays last because the old TortoiseForever panel checks for it at the end. The same words work as `.bot self <words>`; there the state is the line `Self-bot status: ...`.

Some client builds do not raise the add-on event for whispers to oneself; the panel then falls back to chat commands by itself.

## 9. Phases

| Phase | Content | Old self bot |
| --- | --- | --- |
| 1 | Rules, build recognition, avoidance geometry, tests | untouched |
| 2 | LazyKey options, sessions, commands, panel protocol, profiles | module takes the self commands only while enabled |
| 3 | Panel 2.0.0 with the new functions | untouched |
| 4 | Test in the client by the user | untouched |
| 5 | Own rotations: condition engine, storage, editor, export and import (section 4a); built before phase 4 on the wish of the user | untouched |
| 6 | Remove the old self bot from PlayerbotV2 | after the test in the client; questing goes with it |

**Decision on questing (user, 2026-12-22): dropped without a replacement.** The module is no levelling bot, so `go`, `quest`, `guide`, `say` and
`announce` leave with the old self bot, and with them the page `/fbself` of ForeverBots.

Possible later modes, not planned in detail: a **dungeon mode** (follow the group, know the boss tactics) and a **farming mode** (herbs, ore,
chosen creatures in a chosen area). Both would be own branches of the behaviour tree, off by default.
