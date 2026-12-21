# Self-control (self bot) — Phase 1 analysis

Status: Phase 1 (analysis only). No implementation code has been written for this project yet.
Date of analysis: 2026-11-29.

## 1. Repository, branch and game version

| Item | Verified value |
| --- | --- |
| Repository | `github.com/Karrz1/ForeverCore` (remote `upstream` / `origin`) |
| Branch analysed | `forever-bots` at `909a69a07dc` ("0.1.40: bots since 0.1.39.1 …") |
| Work branch | `feature/selfcontrol`, created from `upstream/forever-bots` (worktree `Projekte/LuaUnlocker/ForeverCore-selfbot`) |
| Bot module | `src/modules/PlayerbotV2` (≈ 280,000 lines of C++ in 799 files; built with `BUILD_PLAYERBOT_V2=1`) |
| Game | **WoW Forever, Classic 1.60 client** on a modern TrinityCore engine (retail-style DB2 data, `ChrSpecialization` ids, modern TC schema) with vanilla 1.12-style class mechanics. Not WotLK, not Retail gameplay. |
| Test framework | Catch2 (`tests/tc_catch2.h`, `tests/game/*.cpp`, ≈ 190 files, 153 of them `Classic*.cpp`), built as `tests.exe` with `BUILD_TESTING=1` |

Evidence for the game version: every Classic rotation starts with "Classic 1.60 (Forever) …" and uses vanilla rank-1 spell ids
(e.g. `Combat/Apl/Apl_Classic_Warrior.cpp`), registered as overrides over the retail rotations (`RegisterRotationOverride`).
The classic talent trees are mapped to `ChrSpecialization` ids through `Classic::EffectiveSpecId` (`Bot/ClassicUpkeep.h`).

Earlier own work: branch `feature/selfbot-features` (`7b376c4a701`, 2026-11-23) adds six self-bot features
(combat, heal, pull, move, npc, loot) with `.playerbot self set/only`. It is **not** merged upstream and is based on 0.1.39.1
(`7509ecbfcc1`); 3 of its 9 touched files changed upstream since. It is the natural starting point for Phase 2 (see §8).

## 2. How the self bot works today

### 2.1 Command
`Commands/cs_playerbot_v2.cpp`, `HandleSelf` (≈ line 8942), registered as `.playerbot self` with
`RBAC_PERM_JOIN_NORMAL_BG` (every player). Sub-commands: `on`, `off`, `status` (empty = status). Nothing else.

- `on`: `Lifecycle().mark_as_bot_transient(id)` (session-only mark), `Owners().SetOwner(id, account, 0)`, then
  `Registry().register_bot(id, personality, rng)` and `Scheduler().register_bot(id, ActivityTier::Idle)`.
- `off`: `Scheduler().unregister_bot`, `Snapshots().remove`, `Registry().unregister_bot`, the mark is released according to
  `HumanClientAction` (`Session/HumanLogin.h`), `Owners().ClearOwner`, then `GetMotionMaster()->Clear()`, `StopMoving()`,
  `SetClientControl(me, true)`.
- `status`: prints `marked=yes/no attached=yes/no`. No feature, mode or role information exists to print.

### 2.2 Add-on path
`Session/AddonControl.cpp`: verb `SELF` → `HandleSelfToggle` (same on/off logic) over the existing **PBC** add-on whisper
protocol (`1|seq|idx|tot|MTYPE|payload`). `SELF` is whitelisted for accounts that own no bots. This is the existing,
supported channel for a future GUI; no new protocol is needed.

### 2.3 Lifecycle safety that already exists
- `Session/HumanLogin.h` (tested in `tests/game/ClassicHumanLogin.cpp`): a person at the keyboard is never driven unless
  they turn self-bot on in that session; the check runs at login and logout. Self bot ends with the session.
- `Diagnostics/ScenarioHuman.h::PlaysAsHuman(Player*)`: true for a real client. Used across the module to keep human-only
  behaviour for a self bot (group lead kept: `States/State_InGroup.cpp`; loot: `BotSnapshotBuilder.cpp` ≈ 3910;
  heartbeat-ack guard and client-Z guard: `PlayerbotV2.cpp` ≈ 223 / 367).
- Client input interrupts the bot's move intents (message of `on`); `off` clears the motion master.
- Duplicate attachment: `on` returns early when `Registry().has(id)`.

### 2.4 What the self bot runs
Once registered, the character is a full PlayerbotV2 bot: **the whole life simulation runs**, not only combat — questing,
vendor/trainer/bank/mail/auction trips, wandering, grinding, gathering, hearthstone, battleground and LFG logic
(`States/State_Idle.cpp`, 23,000 lines, and `States/Rules/*`). There is no "combat only" mode today. This is the most
important gap for a CombatBot.

## 3. Relevant PlayerbotV2 architecture

### 3.1 Threading and data flow (must be respected)
`Threading/`: the world thread builds an immutable **snapshot** per bot (`Bot/BotSnapshotBuilder.cpp`, `Group/GroupSnapshotBuilder.cpp`,
`SnapshotBuildPool`, `SnapshotPublisher`); **AI worker threads** (`AiWorkerPool`, `TickScheduler`) run the bot logic on the
snapshot only; the logic emits **intents** (`Bot/BotIntent.h`, `BotIntentEmitter`, `IntentQueue`) which the world thread
executes (`Bot/BotIntentExecutor.cpp`). Bot logic never touches `Player*`. Any new self-control code that decides must run on
the snapshot; anything that acts must be an intent. Command handlers run on the world thread and may only set state that the
snapshot/AI reads (atomics or snapshot fields), as existing owner orders do.

### 3.2 Behaviour engine (state machine + rule registries)
- Top level: `BotAI` (`Bot/BotAI.h/.cpp`) with states `Idle`, `InCombat`, `InGroup`, `Dead` (`Bot/States/State_*.cpp`).
- Idle: `IdleRuleRegistry` (`Bot/IdleRule.h/.cpp`) — named rules with predicate and priority (`idle:vendor_visit`, `idle:loot_…`,
  `idle:grind_roam`, …). This is the existing priority/condition system for non-combat behaviour.
- Combat: **Action Priority Lists** (`Combat/ApRotation.h`): `ApRule { predicate, action, name }`, evaluated top-to-bottom,
  first match emits. A refused emit falls through to the next rule. Registry `Combat/ApRegistry.h` maps (class, spec) →
  rotation. This is functionally the same as a Honorbuddy `PrioritySelector` of `Decorator(condition, action)` nodes, minus
  the tree nesting. **No second behaviour framework is needed.**
- Central gate: `BotIntentEmitter::emit` already drops intents that an owner order forbids (`fight_denied` for full Passive and
  ignore lists, `keep_out_denied` for raid keep-out circles, AoE deny). This is the right place for feature toggles: a
  denied intent makes the rotation fall through to its next rule.

### 3.3 Class routines (all nine classes exist)
`Combat/Apl/Apl_Classic_<Class>.cpp`, ported from Karrz's ike3 vanilla strategies:

| Class | Registered rotations (spec id → rotation) | Roles |
| --- | --- | --- |
| Warrior | 0/71/Fury → dps, Protection → tank | Tank, DPS |
| Paladin | 0/Ret → ret, Holy → healer, Prot → tank | Tank, Healer, DPS |
| Hunter | 0/253/254/255 → hunter | DPS (+ pet, `States/Rules/HunterPetRules.cpp`) |
| Rogue | 0/259/260/261 → rogue | DPS |
| Priest | 0/256/257 → healer, 258 → shadow | Healer, DPS |
| Shaman | 0/Enh → enh, Ele → ele, Resto → resto | Healer, DPS |
| Mage | 0/62/63/64 → mage | DPS |
| Warlock | 0/265/266/267 → warlock (+ pet throttle `AplPetThrottle.h`) | DPS |
| Druid | 0/102 → balance, 103 → cat, 104 → bear, 105 → healer | Tank, Healer, DPS |

Shared building blocks: `ApInterrupt.h` (interrupts), `ApTankThreat.h` (taunt, threat, loose mobs), `ApClassicHeal.h`
(heal target scoring with tank weight, incoming melee "preheal", heal claims to avoid stacking, rank down-scaling against
overheal, mana tiers, AoE heals, dispel target), `ApCrowdControl.h`, `ApDispelHelpers.h`, `HealClaimStore.h`,
`PriestRenewRules.h`, `Bot/ThreatDiscipline.h`, `Bot/ThreatLimits.h`, `Bot/ClassicBuffLedger.h`, `Bot/AlwaysBuffs.h`.
Spell ids are vanilla rank 1 and resolve to the highest **known** rank (`BotSnapshotView::resolve_rank`); unknown spells are
not cast. Talent-gated abilities are tested on the snapshot.

Role selection: `Classic::EffectiveSpecId` — from talents, or from the owner's `setrole` / `setspec` order.

### 3.4 Group, raid and encounters
- `Group/GroupSnapshot.h`: per member role (`Role`), HP, map, `lowest_hp(role)`, dead-member picker (Tank > Healer > DPS).
- `Bot/Raid/*`: `RaidBrain`, `RaidCombat`, `RaidRoster`, `RaidHealSlots`, `RaidHealGroups`, `RaidManaLedger`, `RaidIncoming`,
  `KickRules`, `RaidOrder` (incl. `keep_out` circles), boss data and mechanics for **MC, BWL, Onyxia, ZG, AQ20, AQ40, Naxx**
  (`RaidEncounterData_*.cpp`, `RaidMechanics_*.cpp`, `RaidFightScript`).
- `Bot/Dungeon/*`: `DungeonScript`, `PveGroupCoordinator`, `PrePullCc`, `MarkCc`, `TankStill`, dungeon `Scripts/` and `Tactics/`,
  routes in DB table `playerbot_dungeon_routes`.
- Pull safety: `Bot/PackPullGate.h`, `Bot/PullDelay.h`, `Bot/MarkGate.h`, owner stances (`BotAI::OwnerStance`: Auto,
  Passive = "defensive", Aggressive, NoFight = "passive").

### 3.5 Movement, navigation, avoidance
- Movement intents executed by TC `MotionMaster` with MMAP pathfinding; `Bot/Formation.*`, `Bot/Placement.h`,
  `Bot/PositioningGates.h`, `Bot/MeleeReach.h`, `Bot/CompanionLeash.h`, `Bot/RunToTankRules.h`, `Bot/WalkOrder.h`.
- Travel: `Travel/UnifiedTravelGraph`, `ElevatorIndex`, `PortalIndex`, `ReachMemory` (unreachable memory), DB
  `playerbot_nav_links`.
- Avoidance: raid keep-out circles (`RaidOrder::keep_out`, `RaidGeometry.h`), `Bot/TankHazardHold.h`, boss movement data
  (`RaidEncounterData_*_Movement.cpp`). There is **no generic, encounter-independent ground-AoE avoidance** (e.g. "stand in any
  hostile persistent area aura → leave").

### 3.6 Owner orders already available to every bot (and therefore to a self bot)
`Bot/BotCommandParser.cpp` (whisper/party words) and the add-on: `passive` / `defensive` / `aggressive`, `stay` / `follow`,
`aoe on|off`, `focus heal …`, CC / fear permissions, ignore target, `loot all`, marks and tank assignment, formations and
spacing, raid orders, `setrole`, `setspec`. Most are memory-only per bot (relog clears them).

### 3.7 Configuration, persistence, logging
- Config: `Util/ConfigReader.h`, `conf/*.conf.dist` (`Playerbot.*` keys).
- DB migrations: `sql/playerbot_v2/NNNN_*.sql` via `Persistence/PlayerbotMigrationMgr`. Candidate stores without a new table:
  `playerbot_v2_squad_preset (owner_account_id, preset_name, payload_json)` and `playerbot_v2_preferences` (per character).
- Logging: TC `Log` with `playerbot.v2.*` categories (≈ 350 call sites in combat/state code), plus `Diagnostics/`.

## 4. Reusable systems (summary)

Everything combat-related in the specification has a working PlayerbotV2 counterpart: rotations for all nine classes and all
their roles, interrupts, taunts, threat, healing priority, dispels, resurrection (`Bot/RezRule.h`, `RezClaims.h`), buffs,
emergency potions/healthstones (`State_InCombat.cpp` ≈ 160), out-of-combat recovery (`States/Rules/SurvivalRules.cpp`,
`OocConsumableRules.cpp`, `Bot/RecoverRules.h`), loot (`LootDrainRules.cpp`), hunter pets, group/raid awareness, encounter data.
The task is therefore **not** to write a new combat AI but to give the player fine-grained control over the existing one when
it drives their own character.

## 5. Limitations

1. **Real-client movement**: the server moves a player with splines; the client may override at any time (that is the manual
   override). Facing a real client from the server is a server-side orientation change; it works for casting but the client
   may turn back. Needs in-game validation per feature.
2. **No visual information**: the server knows spells, auras, area triggers, dynamic objects and creature positions, but
   not client-only visual cues. Avoidance can only use dynamic objects / area auras / scripted data.
3. **Incoming damage**: only what the server tracks (`RaidIncoming`, melee swings on members); no prediction of scripted
   boss casts without encounter data.
4. **Role of other humans**: a real player in the group has no bot role; roles come from talents/spec or manual assignment.
5. **Selfbot is all-or-nothing today**: the idle life simulation runs too. CombatBot needs a filter for idle rules.
6. **Order state is memory-only** for most owner orders; profiles need a persistence layer.
7. **Testing**: decision code that reads snapshots can be unit tested only where it is pure (headers with pure functions,
   as the existing `Classic*.cpp` tests do). Rotation behaviour against live mobs needs in-game validation.

## 6. Potential conflicts and risks

- **Size and upstream churn**: `State_Idle.cpp` (23k lines) and `BotAI.h` change in almost every upstream release. Feature
  gates must be small and placed at few, central points (emitter, idle registry, stance) to keep rebases cheap — the earlier
  branch proved this works with 9 files.
- **Duplicate frameworks**: a TreeSharp-style behaviour tree next to APLs + idle rules would duplicate the engine. Rejected.
- **Command name clash**: the spec's `.playerbot self single target on` has a space inside a feature name; parsing must
  accept it but the canonical name should be `singletarget`.
- **Spec features with no meaning on a self bot** (`npc`, questing) are needed anyway to stop the life simulation.
- **Threading**: toggles must be atomics read by the worker or fields copied into the snapshot; never read `Player*` in rules.
- **Licence**: CopilotBuddy is decompiled Honorbuddy code with no licence file (see COPILOTBUDDY_REFERENCE.md). Only
  concepts may be taken, no code.
- **Auto-takeover**: profiles must never turn the self bot on at login (HumanLogin rule stays).

## 7. Recommended implementation structure

Keep the existing engine; add one thin self-control layer:

- `Bot/SelfControl.h` (pure, testable): feature enum (bit set, ≈ 40 features grouped General / Combat / Tank / Healer / DPS),
  name table and aliases, mode (`Combat`, `Raid`, `Auto`, `Custom`), role (`Auto`, `Tank`, `Healer`, `Dps`, `Hybrid`),
  presets (solo/dungeon/raid), validation of unsafe combinations, `Describe()` for status, and the idle-rule → feature map.
- State on `BotAI` (atomic, like `orders_.stance`) mirrored into the snapshot (`BotSnapshot::self_features`).
- Gates at existing choke points only:
  1. `BotIntentEmitter::emit` — drop intents of a disabled feature (spells classified by `SpellInfo`: heal, dispel, rez,
     buff, taunt, interrupt, AoE, cooldown; movement intents; loot; pet).
  2. `IdleRuleRegistry::tick` — skip rules of disabled features; CombatBot mode skips the life-simulation rules.
  3. Stance / position (`owner_stance`, `holding_position`) — pull/engage/movement map onto the existing stances.
  4. Rotation selection — role override through the existing `setrole` path (`Classic::EffectiveSpecId`).
- `Commands/cs_playerbot_v2.cpp::HandleSelf` — extend with sub-commands; structured one-line replies (`key=value`).
- `Session/AddonControl.cpp` — extend `SELF` verb (`SELF|set|…`, `SELF_RESP …`) for the future add-on.
- Profiles: JSON payload in `playerbot_v2_squad_preset` (name prefix `self:`), or a documented new migration if review
  prefers a separate table.
- Debug: a per-character "explain" switch that logs decisions under `playerbot.v2.self` and optionally to the player's chat.
- Generic avoidance (new, Phase 9): leave hostile persistent area auras / dynamic objects, built on the existing keep-out
  circle machinery.

## 8. Dependencies between features and phases

```
Phase 2 core (SelfControl.h, BotAI state, snapshot mirror, emitter + idle gates, on/off/status/reset)
  └─ Phase 3 commands (all toggles, mode, role, status views)  ── needs feature table from 2
       └─ Phase 4 CombatBot gates (movement, targeting, facing, pull, engage, recovery, buff, loot)
            └─ Phase 5/6 rotation integration + role behaviour (mostly existing; role override, spell classes)
                 └─ Phase 7 per-class verification (in game, nine classes × roles)
                      └─ Phase 8 RaidBot (mode flag on existing raid/dungeon logic, assignment respect)
                           └─ Phase 9 generic avoidance (new)
                                └─ Phase 10 encounter extension (existing data; document the extension point)
Phase 11 profiles/presets  ── needs only the feature table (2) and commands (3); can run in parallel with 4–10
Phase 12 tests/build       ── unit tests are written with every phase; in-game checklist at the end
```
