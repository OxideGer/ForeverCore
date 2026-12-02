# Self-control testing

## Automated (Catch2)

File: `tests/game/ClassicSelfControl.cpp`, tag `[SelfControl]`. Run: `tests.exe "[SelfControl]"`.

| Area (spec §21) | Test cases |
| --- | --- |
| Feature manager: defaults | every feature on by default; fixed feature bits |
| Feature manager: single on/off, independence | each feature switches alone; movement off keeps combat, heal off keeps combat … |
| Feature manager: combinations | `only heal loot` then `combat on`; several pairs, last word wins |
| Feature manager: per-character state, reset, invalid bits | per-character choice kept, others untouched, unknown bits dropped |
| Controller: status | status line shows the real state (both key holders, masks) |
| Controller: reset, repeated on/off parse | what a command leaves (`on` without features keeps the choice, `off` keeps it, `reset` = all) |
| Commands | command words; bad command words refused with a reason |
| Gates | what a cast needs; what an intent needs (pull off lets fights go on, blocks new pulls); idle rules and their features |
| Regression | every idle-rule prefix still names a rule in the source; chat command and add-on both use the controller (no own attach / detach copy) |
| Manual override | who holds the movement keys (command keeps them, add-on only while the bot may move) |
| Phase 3: names | specification names without an effect yet are refused, not faked; every bit has one name row |
| Phase 3: roles | role words; the class table (spec section 7.3) agrees with Bot/ClassTables.cpp |
| Phase 3: gates | every friendly / harmful spell kind, defend vs engage vs pull, auto attack, taunt, pet |

Results (Phase 2, 2026-11-29, RelWithDebInfo build of `feature/selfcontrol`):

- `tests.exe "[SelfControl]"`: All tests passed (256 assertions in 18 test cases).
- `tests.exe` (whole suite): All tests passed (340572 assertions in 1232 test cases).
- `ClassicHumanLogin.cpp`: its two source checks ("self-bot is never saved", "the add-on's Self off clears the saved mark") now read
  `Session/SelfBotController.cpp`, where the attach / detach steps moved; the rule they guard is unchanged.

Results (Phase 3, 2026-11-29): `tests.exe` (whole suite): All tests passed (341010 assertions in 1234 test cases).

In-game run 1 (2026-11-29, worldserver 6e4d24d3bfd, by the user):

- Passed: 1, 2, 7, 8, 10, 11, 12, 13.
- Failed: 3. Every command of more than one word (`move off`, `only heal`, `role tank`, `status healer` ...) gave TrinityCore's
  usage text: `HandleSelf` took a `std::string`, which the command parser fills with one word only. Fixed by taking `Tail` (the
  rest of the line); a source test guards it. Items 3-6, 9 and 14-24 wait for the next build.
- After the fix: `tests.exe` (whole suite): All tests passed (341011 assertions in 1235 test cases).

In-game run 2 (2026-11-29, worldserver built from 09b60e01080, by the user): 3, 4, 5, 6, 9, 14-24 passed.
With run 1, all 24 in-game checks have passed.

Results (Phase 4, 2026-11-29): `tests.exe` (whole suite): All tests passed (341373 assertions in 1239 test cases).
New test cases: targeting / interrupts / cooldowns, cooldown ids checked against the Classic APL constants, modes, facing off also
stops the turn before a cast. Checks 25-32 below are not done yet.

Results (Phases 5-11, 2026-11-30): `tests.exe` (whole suite): All tests passed (341750 assertions in 1246 test cases).
New test cases: heals on itself / in a party / in a raid, damage over time, the role helpers read the snapshot switches, every role
has a Classic rotation, the RaidBot mode and presets, avoidance (incl. the open-world step-out of a self bot), profiles (parse,
names, encode / decode, damaged rows, a role the class cannot play). Checks 33-44 and the class check below are not done yet.

Results (Phase 12 review, 2026-11-30): `tests.exe` (whole suite): All tests passed (341782 assertions in 1249 test cases).
Review fixes: a logout with the self bot on now drops its key policy and a pinned role's spec override; the targeting gate checks the
unit a harmful spell really goes at (the victim when none is named; not ground or self-centred area spells). New: `doing=` in the
status line. Final acceptance against specification section 25: ACCEPTANCE.md.

In-game run 3 (2026-11-30, worldserver built from 8b49ea7d409, by the user): checks 25-44 passed. With runs 1 and 2, all 44 in-game
checks have passed. The class check below passed for all nine classes and their roles (user, 2026-11-30).

Merged with feature/localization-0.1.40 on branch feature/selfcontrol-localized (829b5100056, no conflicts): `tests.exe` (whole
suite): All tests passed (469909 assertions in 1278 test cases).

Self-bot replies translated (2026-11-30): 74 entries in each of the nine catalogs (Util/BotLocale<Xx>.cpp, block "self bot"): the
messages, the frames of the status / raid / warning lines, every parser error and the help feature list. The command and switch words
and the key=value part of the status line stay English (typed by the player, read by the add-on). A captured word the catalog knows is
translated too ("pull is on ..." -> "Pullen ist an ..."). `tests.exe` (whole suite): All tests passed (475196 assertions in 1280 test
cases), incl. "the self bot answers in the player's language" and "every feature label of help has its translations".

autoequip (2026-11-30, after Discord feedback: the self bot changed the player's gear): new switch, off by default for a self bot;
talents were already never touched. `tests.exe` (whole suite): All tests passed (341826 assertions in 1250 test cases). In game: open.

## Manual in-game checks (cannot be automated: they need a live client)

| # | Step | Expected |
| --- | --- | --- |
| 1 | `.playerbot self on` | ON message + status `attached=1 … keys=client`; character starts acting |
| 2 | `.playerbot self on` again | `already attached`; no second bot |
| 3 | `.playerbot self move off` while the bot walks | movement stops at once; you can walk; the bot still fights / heals where you stand |
| 4 | `.playerbot self combat off` in a fight | no more attacks or damage spells; a healer still heals |
| 5 | `.playerbot self pull off` out of combat near mobs | the bot attacks nothing new; when a mob attacks you, it fights back |
| 6 | `.playerbot self only heal` with a priest in a group | heals and buffs others, no damage, no walking errands |
| 7 | `.playerbot self off` while the bot runs to a quest giver | the run stops at once, movement keys work, status `attached=0` |
| 8 | `.playerbot self off` again | `not attached` |
| 9 | add-on self toggle on, then `.playerbot self status` | `keys=server`; with `move off` → `keys=client` |
| 10 | `.playerbot self reset` | all features on |
| 11 | log out with the self bot on, log in again | the bot does not take over (`attached=0`) |
| 12 | die, resurrect, teleport, change map with the self bot on | no crash; the bot carries on or waits as a bot does |
| 13 | normal bots in your group while you use the self bot | they behave as before (their features are all on) |
| 14 | `.playerbot self engage off pull off` next to a group fight | the bot attacks only a mob that attacks you |
| 15 | `.playerbot self autoattack off` as a warrior / hunter | no melee swing / Auto Shot; abilities still go out |
| 16 | `.playerbot self taunt off` as a tank | no Taunt / Growl / Mocking Blow; the rest of the rotation goes on |
| 17 | `.playerbot self aoe off` in a pack | no Whirlwind / Blizzard / Consecration; single-target spells go on |
| 18 | `.playerbot self heal off` as a priest in a group | no heals; Power Word: Fortitude (autobuff), Dispel Magic (dispel), Resurrection (resurrect) still go out |
| 19 | `.playerbot self dispel off` / `cleanse off` | magic and curses / poisons and diseases stay on the group |
| 20 | `.playerbot self pet off` as a hunter | the pet gets no attack order, no Mend Pet, no Call / Revive Pet |
| 21 | `.playerbot self autopotion off` at low health | no healing potion, no healthstone |
| 22 | `.playerbot self autorecovery off` after a fight | the bot does not eat or drink |
| 23 | `.playerbot self role tank` as a mage | refused: your class cannot play the role tank |
| 24 | `.playerbot self role healer` as a druid, then `off` | the healer rotation runs; after `off` the spec override is gone |
| 25 | `.playerbot self targeting off`, select a mob yourself, then another one | the bot attacks only your selection and follows your switch; with nothing selected it attacks nothing, but still heals |
| 26 | `.playerbot self facing off` as a caster, turn your back to the mob | the bot does not turn you; its frontal spells fail until you face the mob yourself |
| 27 | `.playerbot self interrupt off` as warrior / rogue / mage / shaman next to a casting mob | no Pummel / Kick / Counterspell; a shaman still uses Earth Shock as damage on a mob that is not casting |
| 28 | `.playerbot self autodefense off` at low health (warrior Shield Wall / rogue Evasion / mage Ice Block / paladin Divine Shield) | the defensive cooldown is not used |
| 29 | `.playerbot self cooldowns off` in a boss or elite fight (Recklessness, Arcane Power, Rapid Fire …) | no offensive cooldowns; the normal rotation goes on |
| 30 | `.playerbot self mode combat` | status `mode=combat`, `npc=off`; the bot fights, pulls and loots but takes no quests, visits no vendors, does not wander through towns |
| 31 | `.playerbot self loot off` after `mode combat` | status `mode=custom` |
| 32 | `.playerbot self mode auto`, then `mode raid` | all features on, `mode=auto`; `mode raid` is refused as not available yet |
| 33 | `.playerbot self healself off` as a healer, take damage | heals the group, not itself |
| 34 | `.playerbot self healgroup off` in a party / `healraid off` in a raid | no heals on others in that setting; healing itself goes on |
| 35 | `.playerbot self manamanagement off` as a healer at low mana | keeps casting its normal / big heals instead of saving mana |
| 36 | `.playerbot self threat off` as DPS next to a bot tank on a fresh pull | does not wait for the tank's threat |
| 37 | `.playerbot self aggro off` as a tank while a mob hits the healer | does not run to pick it up (taunt is a separate switch) |
| 38 | `.playerbot self aoeaggro off` as a tank in a pack | no Thunder Clap / Consecration / Swipe / Challenging Shout |
| 39 | `.playerbot self dotmanagement off` as warlock / priest / hunter | no Corruption / Shadow Word: Pain / Serpent Sting; direct damage goes on |
| 40 | stand in a mob's Rain of Fire / poison cloud in the open world with the self bot on | it steps out; with `avoidance off` it stays |
| 41 | `.playerbot self mode raid` (or `preset raid`) | status `mode=raid`, `npc=off pull=off`; joins the group's fights, starts none |
| 42 | `.playerbot self status raid` in a party / raid | real numbers: members, online, alive, dead, subgroup (raid), main tank / assist |
| 43 | `.playerbot self profile save test`, change switches, `profile load test`, `profile list`, `profile delete test` | the saved switches, role and mode come back; list shows `test`; after delete `no profile 'test'` |
| 44 | `profile save healer` on a druid with `role healer`, then `profile load healer` on a mage | refused: invalid for this character, nothing changed |

## Class check (Phase 7, in game)

For each class and role: `.playerbot self role <role>`, fight a few mobs (a group for tank / healer), and note anything wrong
(a spell it never uses, one it spams, one it should not have yet, running out of resources). The rotations are the existing Classic
APLs; this checks them with a self bot.

| Class | Roles to check | Result |
| --- | --- | --- |
| Warrior | tank, dps | passed (2026-11-30) |
| Paladin | tank, healer, dps | passed (2026-11-30) |
| Hunter | dps (with pet) | passed (2026-11-30) |
| Rogue | dps | passed (2026-11-30) |
| Priest | healer, dps | passed (2026-11-30) |
| Shaman | healer, dps | passed (2026-11-30) |
| Mage | dps | passed (2026-11-30) |
| Warlock | dps (with pet) | passed (2026-11-30) |
| Druid | tank, healer, dps | passed (2026-11-30) |
