# CopilotBuddy / Honorbuddy reference analysis

Source inspected: `github.com/Likon69/CopilotBuddy`, default branch, shallow clone of 2026-11-29 (930 files, C# / .NET, WPF).

## 0. Licence and provenance — read first

- The repository contains **no licence file** (no `LICENSE`, `COPYING`). Without a licence nothing may be copied.
- Its README states that the API surface and architecture are **ported from decompiled Honorbuddy** 4.3.4 / 3.3.5a / 6.2.3.
  Honorbuddy is proprietary. Code derived from it must not enter ForeverCore (GPL-2.0).
- It is a **client-side** bot: it reads and writes the WoW 3.3.5a client's memory (`Offsets335.txt`, `GreenMagic/` memory
  library, `Styx/WoWInternals/`), injects Lua, and ships binaries (`data.bin`, `Spells.bin`, `output.zip`).

**Rule for this project: no code, data, offsets, spell tables or binaries are taken. Only general design ideas are studied, and
every idea below is re-expressed in the existing PlayerbotV2 design.** Spell data and rotations are WotLK and must not be used
for Classic 1.60 in any case.

## 1. Concept map

| # | Concept | CopilotBuddy files | Idea | PlayerbotV2 equivalent | Adapt | Do not copy | Native implementation |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Botbase | `Styx/BotBase.cs`, `Bots/Grind`, `Bots/DungeonBuddy`, `Bots/BGBuddy`, `Bots/Quest`, `Bots/Gatherbuddy` | One top-level "bot base" per activity (grind, dungeon, BG…), with `Root` composite, `Start/Stop`, `PulseFlags` saying which shared services run | `BotAI` states + idle rule registry run *everything* at once; no notion of an activity mode | The *mode* idea: CombatBot / RaidBot decide which rule families may run | The class hierarchy, the pulse loop | Mode enum in `SelfControl`; mode → allowed feature mask and idle-rule filter. No new top-level loop. |
| 2 | Combat routine | `Styx/Combat/CombatRoutine/CombatRoutine.cs`, `Styx/Logic/Combat/RoutineManager.cs` | Routine is separate from the botbase and exposes phases: `Rest`, `PreCombatBuff`, `PullBuff`, `Pull`, `CombatBuff`, `Heal`, `Combat`, `MoveToTarget` (each a condition + behaviour) | APL per (class, spec) in `Combat/Apl/Apl_Classic_*.cpp`; rest/buff/pull live in idle rules and `State_InCombat` | The *phase* vocabulary maps cleanly onto feature toggles (rest = recovery, pre-combat buff = autobuff, pull = pull, heal = heal) | Interface, reflection-based routine loading | Classify existing APL rules / idle rules into those phases via the feature map; no new interface. |
| 3 | Behaviour tree | `TreeSharp/*.cs` (`PrioritySelector`, `Sequence`, `Decorator`, `Wait`, `Action`, `Switch`), `Styx/Logic/BehaviorTree/TreeRoot.cs` | Priority selector of guarded actions, re-evaluated every pulse; sequences with waits | `ApRotation` (first matching predicate wins, refused emit falls through) and `IdleRuleRegistry` (priority + predicate) | Nothing structural; PlayerbotV2's flat lists are the selector. Sequences exist as multi-tick state on `BotAI` | TreeSharp itself (second framework, coroutine/wait semantics conflict with snapshot-tick model) | Keep APLs. Emergency > interrupt > heal > rotation order is already expressed by rule order. |
| 4 | Class logic | Routines are not in the repo (`Routines/` lives in the prebuilt package; Singular etc. under their own licences) | — | All nine classes present | — | Any WotLK rotation | Existing Classic APLs. |
| 5 | Role handling | `Bots/DungeonBuddy/DungeonTargeting.cs`, LFG role from client | Role from the group finder; tank/healer/dps target filters | `Group/GroupSnapshot.h` `Role`, `Classic::EffectiveSpecId`, `setrole` / `setspec` | Manual role override must be first-class for a self bot | — | `.playerbot self role …` sets the existing role order on the self bot. |
| 6 | Dungeon behaviour | `Bots/DungeonBuddy/*` (`DungeonManager`, `BossManager`, `Dungeon.cs`, `Profiles/`, `DynamicBlackspotManager`) | Per-dungeon profile + boss list + scripted handlers; blackspots for bad ground | `Bot/Dungeon/*` (scripts, tactics, routes, coordinator) | Dynamic blackspots → generic avoidance | Profiles (XML for 3.3.5a maps) | Existing dungeon scripts; avoidance in Phase 9. |
| 7 | Raid behaviour | Not a separate botbase (DungeonBuddy covers instances) | — | `Bot/Raid/*` is far larger (MC…Naxx data, heal slots, mana ledger) | — | — | Existing raid layer; RaidBot mode only gates and respects assignments. |
| 8 | Navigation | `Tripper/Navigation/*`, `Styx/Logic/Pathing/*`, external `Navigation.dll` (Detour) | Client-side Detour queries on 4x4 tiles | Server MMAP via `MotionMaster` + `Travel/*` | — | All of it (server already has the navmesh) | Existing movement intents. |
| 9 | Avoidance | `Bots/DungeonBuddy/Avoidance/*` (`AvoidanceManager.cs`, `AvoidInfo`, `AvoidLocation`, `AvoidObject`, `AvoidCluster`, `LineCircleTangentPoints`) | A registry of avoid shapes (circles around objects/locations, with priority); `IsInAvoidance(point)`, `GetSafePoint(from, minDist)`; paths routed around clusters by tangent points | `RaidOrder::keep_out` circles, `RaidGeometry.h`, `TankHazardHold.h` — scripted per boss only | The *generic registry* idea: any hostile persistent area effect becomes a circle; safe-point search; avoidance priority | Implementation, tangent-path code | New pure header (`Bot/SelfAvoid.h` or an extension of the keep-out circles): snapshot lists hostile dynamic objects / area auras with radius; rule "inside → move to nearest safe point"; reuse keep-out emit gating. |
| 10 | Encounter scripts | `Bots/DungeonBuddy/Profiles/Handlers`, `BossManager.cs`, attribute-tagged handlers (`Attributes/`) | Handlers registered per boss entry via attributes | `RaidEncounters`, `RaidFightScript`, `DungeonScript` registries keyed by creature entry | Document the extension point; no new mechanism | Attribute reflection | Existing registries; Phase 10 writes the how-to and fills gaps. |
| 11 | Profiles / settings | `Bots/DungeonBuddy/DungeonBuddySettings.cs`, `Styx/Helpers/*Settings*`, `Styx/Logic/Profiles/*` | Per-bot settings objects persisted as XML; named profiles | Owner orders (memory), `playerbot_v2_squad_preset` (JSON per account) | Named settings snapshots | XML format | `self:<name>` rows in `playerbot_v2_squad_preset` (JSON). |
| 12 | Plugins | `Styx/Plugins` (`HBPlugin`), loaded by reflection | Third-party code hooks the pulse | Not needed; server module, no untrusted code | — | Everything | None. |
| 13 | Debugging | `Styx/Logic/BehaviorTree/StatusTextChangedEventArgs.cs`, `GoalText`, `Logging` | A visible "status text / goal text" saying what the bot does now | Log categories `playerbot.v2.*`, `Diagnostics/` | The *current goal* line is useful for a player | — | `status` shows the last fired rule name (APL rules already have names like `classic_war:execute`); optional explain mode. |

## 2. What is useful for this project

1. The split between **operating mode** (botbase) and **combat routine** — PlayerbotV2 already separates the routine (APL);
   the mode is what is missing.
2. Routine **phases** (rest, pre-combat buff, pull, heal, combat) as a vocabulary for feature toggles.
3. A **generic avoidance registry** with safe-point search, independent of boss scripts.
4. A **goal/status text** for the player.

Everything else (tree library, navigation, memory access, plugin loader, profiles format) is either already better covered by
the server or must not be used.
