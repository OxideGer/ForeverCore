# Self-control architecture

State: Phase 11 (all phases but the final test and optimisation pass). See IMPLEMENTATION_MATRIX.md for what each feature does today.

## Principle

The self bot is an ordinary PlayerbotV2 bot that drives the player's own character. Self control adds **no second behaviour
engine**: it decides *which parts* of the existing engine may act, at a few central choke points. Everything that decides runs on
the bot worker threads from the snapshot; everything that touches the player runs on the world thread.

```
 world thread                                   bot worker (snapshot only)
 ─────────────                                  ──────────────────────────
 .playerbot self ...  ─┐                         BotAI::self_features()  (atomic)
 add-on SELF|...      ─┼─> SelfBotController ──>   │
                       │   Activate / Deactivate    ├─> owner_stance(), holding_position()   (stance gate)
                       │   SetFeatures / Query      ├─> IdleRuleRegistry::tick               (idle-rule gate)
 SelfControl::Prefs <──┘                            └─> BotIntentEmitter::emit               (intent gate)
 (per character, memory)                                     │ refused emit → rotation falls through
                                                             ▼
                                                    IntentQueue → world thread executes
```

## Components

| Responsibility (spec §4) | Where | Notes |
| --- | --- | --- |
| SelfBot Controller | `Session/SelfBotController.h/.cpp` | `Activate`, `Deactivate`, `SetFeatures`, `Query`, `StatusLine`. The only place that registers / unregisters a self bot; used by the chat command and the add-on. |
| Configuration | `Bot/SelfControl.h` | Feature bits (stable numbers), names, aliases, `Sanitize`, `Warnings`. |
| Feature Manager | `Bot/SelfControl.h` `Prefs`, `Command`, `Parse`, `Apply` | Per character, memory only (server run). Profiles: Phase 11. |
| Behaviour Engine | existing: APLs (`Combat/ApRotation.h`), idle rules (`Bot/IdleRule.h`), states | Not duplicated. |
| Gates | `BotAI.h` (`self_features`, `owner_stance`, `holding_position`), `IdleRule.cpp`, `BotIntentEmitter.h/.cpp` (`self_denied`, `self_spell_need`, `starts_fight`) | Pure decisions in `SelfControl::SpellNeed` / `IntentNeed` / `IdleRuleSelfFeatures`. |
| Command | `Commands/cs_playerbot_v2.cpp` `HandleSelf` | Parses with `SelfControl::Parse`, acts through the controller. |
| Add-on wire | `Session/AddonControl.cpp` `HandleSelfToggle` | Existing PBC verb `SELF`; reply `SELF_RESP`. |
| Debug / logging | log category `playerbot.v2.self` | `INFO` on on/off, `DEBUG` on feature changes. Decision explain mode: later phase. |

Modes (`auto`, `combat` = CombatBot, `raid` = RaidBot, `custom`), presets (solo / dungeon / raid = the modes), roles, profiles and
avoidance are part of the same layer (SELF_CONTROL_FEATURES.md, SELF_CONTROL_COMMANDS.md).

## Gates in detail

1. **Stance** (`BotAI::owner_stance`): Combat off → `NoFight` (no attack, no harmful spell, heals go on); Pull off → at least
   `Passive` ("defensive": starts nothing, defends itself and the group). Every rule that reads the stance follows.
2. **Position** (`BotAI::holding_position`): Move off → true, as a Stay order; follow and rejoin logic stand still.
3. **Idle rules** (`IdleRuleRegistry::tick`): a rule whose `self_need` (from its name, `IdleRuleSelfFeatures`) is not fully
   allowed is skipped, so the bot does not try an errand over and over. A test checks every name prefix still exists in the source.
4. **Intents** (`BotIntentEmitter::emit` → `self_denied`): each intent kind maps to a family (`IntentKind`); casts are classified
   from `SpellInfo` and the snapshot (`SpellFacts` → `SpellNeed`). A denied intent counts as a refused emit. `move_to` returns
   before its dedup and refusal bookkeeping so a reachable spot is never marked refused.

Every other bot carries `kAll` and leaves each gate on its first comparison.

## Control hand-back

`Deactivate`: unregister (scheduler, snapshot, registry — the intent queue goes with the registry entry, so nothing queued runs
afterwards), release the mark as at logout (`HumanLogin.h`), clear the owner, `MotionMaster::Clear` + `StopMoving`, give the
client the movement keys. A swing or cast already running is left to the player.

Key policy (`KeyPolicy`): `.playerbot self on` keeps the keys with the client (key presses interrupt the bot's moves, as before);
the add-on toggle takes them while the bot may move (as before). Both behaviours were kept; they now live in one function
(`ClientKeepsKeys`). Turning Move off stops a bot move that is still running, once, at that change.

Lifecycle: no takeover at login (`HumanLogin.h`, unchanged); logout ends the self bot; `on` while attached is refused, so there is
never a second attachment. Death, resurrection, teleport and map change are handled by the bot's own states (unchanged).

## Threading

`SelfControl::Prefs` and the controller's key-policy map are mutex-guarded; `BotAI::self_features_` is an atomic read by the
worker. The controller runs only on the world thread (command and add-on handlers).


## Combat routine system (Phase 5)

The routine layer is PlayerbotV2's Action Priority List system, unchanged:

- `Combat/ApRotation.h`: an `ApRotation` is an ordered list of `ApRule { predicate, action, name }`; the first rule whose predicate holds
  acts. An action that emits nothing (because a gate refused it) lets the next rule run. This is the priority selector of the
  specification (emergency > interrupt > heal > rotation is the rule order of each list).
- `Combat/ApRegistry.h`: (class, spec) → rotation. The Classic 1.60 rotations (`Combat/Apl/Apl_Classic_<Class>.cpp`) register over the
  retail ones with `RegisterRotationOverride`; spec 0 (no talents) has a rotation for every class.
- Rotation choice: `State_InCombat` asks `Classic::EffectiveSpecId` (talents, or the role / spec override). `.playerbot self role`
  sets that override (`SelfBotController::ApplyRole`), so a role always lands on a registered rotation (test "every role a class can
  pick has a Classic rotation").
- Shared helpers the rotations call: `ApInterrupt.h`, `ApTankThreat.h`, `ApClassicHeal.h`, `ApCrowdControl.h`, `ApDispelHelpers.h`.
- Learned spells and ranks: rules name rank-1 ids; `BotSnapshotView::resolve_rank` / the cast API use the highest rank the character
  knows, and a spell it does not know is not cast. Talent spells are tested on the snapshot before use.

Self control reaches the routines in two ways, never by editing a rotation:

1. the intent gate (`BotIntentEmitter::self_denied`): a refused cast makes the rule fall through;
2. the snapshot (`BotSnapshot::self_features`, `BotSnapshotView::self_allows`) for helpers that decide without an intent: threat hold,
   loose-mob pickup, area taunt, the healer's mana planning, the hazard step-outs.

## Encounter extension (Phase 10)

Generic behaviour runs without any encounter data: target choice, threat, heal priority, the generic ground-hazard step-out
(`State_Idle RaidHazardStepOut`: any hostile damaging DynamicObject / AreaTrigger / trigger creature / trap; a self bot also in the open
world). Encounter knowledge is added as data, in the two existing registries:

| Content | Where | How to add one |
| --- | --- | --- |
| Raids (MC, BWL, Onyxia, ZG, AQ20, AQ40, Naxx) | `Bot/Raid/RaidEncounters.h` (rule types), `RaidEncounterData_<Raid>.cpp` (data only), `RaidMechanics_<Raid>.cpp` / `RaidFightScript.cpp` (scripted parts), read by `RaidBrain.cpp` | add the rule rows for the boss / adds by creature entry and spell id to the raid's data file: avoid zones (`AvoidEnemyAura`, `AvoidGroundEffect`, `AvoidFrontal`, `AvoidCarrier`, `KeepOut`), positions (`Stand`, `Spread`, `DragOut`), `Priority` (kill order), `Dispel`, `PurgeEnemy`, `CrowdControl`, `NoControl`, `ThreatDrop`, `NoAoe`, `Spare` |
| Dungeons | `Bot/Dungeon/DungeonScript.h` (`DungeonScript`, `DungeonAdvice`), one file per dungeon in `Bot/Dungeon/Scripts/`, registered with `DungeonScriptMgr::Register` | subclass `DungeonScript` for the map and return `DungeonAdvice` (priorities, interrupts, positions, keep-clear) |

The self bot uses these like any bot; its switches still apply (e.g. `avoidance off` stops the step-outs, `interrupt off` the
interrupt assignments, `move off` every move an encounter rule asks for). Universal boss-mechanic support is **not** claimed: a boss
without data is fought with the generic behaviour only.

## Profiles (Phase 11)

`playerbot_v2_squad_preset` (existing table, no migration), one row per account and profile: `preset_name = "self:<name>"`,
`payload_json = "self1;features=<mask>;role=<role>;mode=<mode>"`. `SelfControl::DecodeProfile` validates the whole row (version, every
field, role against the character's class) before anything is applied. Names: 1-24 of `a-z 0-9 _ -` (nothing to escape). Profiles
are never loaded automatically: a login does not start the self bot (HumanLogin.h).

## Performance (Phase 12)

What the self-control layer costs a server with hundreds of ordinary bots:

- Every ordinary bot carries all features (`kAll`): `BotIntentEmitter::self_denied` returns on its first comparison, before any
  `SpellInfo` lookup; the idle-rule need is computed once per rule at `IdleRuleRegistry::finalize`, the tick compares two masks.
- `BotSnapshot::self_features` is one integer copied per build; `self_allows` is a mask test.
- `SelfKeepsFacing` (the turn before a cast) leaves headless bot sessions on the first check; only a real client looks up `Prefs`.
- The open-world ground-hazard scan runs only for a self bot in combat (other bots keep the instance-only scan).
- Profiles and `status raid` touch the database / the group only when the player types the command (world thread, small queries).
- No new per-tick database query, no new thread, no shared state without a lock (`Prefs` and the key-policy map are mutex-guarded;
  `BotAI::self_features_` is atomic).
