# Final acceptance (specification section 25)

State: 2026-11-30, branch `feature/selfcontrol`. All in-game checks (1-44) and the class check have passed. "Done" needs both: the code (unit tested) and the in-game check of
SELF_CONTROL_TESTING.md. Anything not checked in game is listed as open, never as done.

| Criterion | Code | In game | Status |
| --- | --- | --- | --- |
| **Core** | | | |
| Selfbot can be activated and deactivated reliably | `SelfBotController` (one path for command and add-on) | checks 1, 2, 7, 8 passed | DONE |
| Manual control can always be restored | `Deactivate`, key policy, `move off` stop | checks 3, 7, 9 passed | DONE |
| Every feature has an independent state | 31 bits, `Prefs`, tests "each feature switches alone" | checks 3-6, 14-44 passed | DONE |
| Status accurately reports actual configuration | `StatusLine` from live state | checks 1, 9, 10 passed | DONE |
| **CombatBot** | | | |
| Autonomous target selection | existing target pick + `targeting` | check 25 passed | DONE |
| Autonomous combat | existing APLs + `combat` | checks 4, 15-17 passed | DONE |
| Movement works independently | `move` gates | check 3 passed | DONE |
| Class-specific combat routines work | Classic APLs, all 9 classes | class check passed | DONE |
| Recovery works | `autorecovery` | check 22 passed | DONE |
| Pull behaviour configurable and safe | `pull`, `FightStart` (no chain pulls) | check 5, 14 passed | DONE |
| **RaidBot** | | | |
| Group awareness | `status raid` | check 42 passed | DONE |
| Role awareness | `role`, class table, rotation registry | checks 23, 24 passed | DONE |
| Tank behaviour | existing tank APLs + `taunt`, `aggro`, `aoeaggro`, `autodefense` | checks 16, 28, 37, 38 and class check passed | DONE |
| Healer behaviour | existing heal logic + heal switches | checks 18, 19, 33-35 and class check passed | DONE |
| DPS behaviour | existing DPS APLs + `cooldowns`, `dotmanagement`, `threat` | checks 15, 17, 29, 36, 39 and class check passed | DONE |
| Group combat decisions | `engage`, `mode raid`, raid layer | checks 14, 41 passed | DONE |
| **Class support** | | | |
| All nine Classic classes verified | APLs exist and are registered for every role (test) | class check passed (all roles) | DONE |
| Available roles supported | `ClassCanRole` = ClassTables (test) | checks 23, 24 passed | DONE |
| Learned spells respected | existing rank resolution / known-spell checks | class check passed | DONE |
| Talent-dependent decisions respected | `Classic::EffectiveSpecId`, talent spells checked on the snapshot | class check passed | DONE |
| Resource management | existing APL resource gates + `manamanagement`, `autopotion` | checks 21, 35 passed | DONE |
| **Advanced systems** | | | |
| Navigation works | existing MMAP movement | (all movement checks) | DONE |
| Avoidance works for supported hazards | generic ground-zone step-out, now also open world for the self bot | check 40 passed | DONE |
| Encounter extension system works | existing raid / dungeon registries, documented | — | EXISTING (documented) |
| Profiles work | `profile …`, encode / decode tested | checks 43, 44 passed | DONE |
| Debugging works | `playerbot.v2.self` log lines, status line with `doing=<last rule>` (the named APL / idle rule) | — | PARTLY: no per-decision explain mode (see below) |
| **Quality** | | | |
| The project builds | worldserver + tests, RelWithDebInfo, VS 2026 | — | DONE |
| Relevant tests pass | whole suite (see SELF_CONTROL_TESTING.md) | — | DONE |
| Existing PlayerbotV2 functionality intact | whole suite green; ordinary bots keep every feature | check 13 passed | DONE |
| Documentation complete | `docs/selfbot/*`, BOT_COMMANDS.md | — | DONE |
| No misleading placeholder | names without effect are refused with their reason (only `single target`, `role hybrid` remain) | — | DONE |

## Known gaps (not hidden)

- **Explain mode for decisions** (spec section 18): the status line shows what the bot did last (`doing=classic_war:execute`,
  `doing=idle:loot_corpse`), the self bot logs on / off / changes (`playerbot.v2.self`) and the module logs its rule names; there is no
  per-player switch that explains every target / heal / pull decision in chat.
- **Localization**: this branch is based on 0.1.40 without the localization branch (PR 442); merging the two is a separate step.
- **Debug info**: the test builds are linked without debug info (notebook RAM); a release build should link with it.
