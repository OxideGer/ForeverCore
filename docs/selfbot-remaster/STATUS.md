# SelfBot Remaster PBv2 - status (2026-12-22)

Concept: [CONCEPT.md](CONCEPT.md). Deployed on the beta server on 2026-12-22 (switched on there), not started yet. Nothing here was played in the client yet: "built" means compiled and, where named, tested as a rule.

## Try it

1. Configure with `-DBUILD_LAZY_KEY=1 -DBUILD_SELFBOT_REMASTER=1` and build `worldserver`.
2. The updater creates the tables `selfbot_profile` and `selfbot_rotation`
   (`sql/custom/characters/2026_12_22_10_characters_selfbot_profile.sql`, `..._11_characters_selfbot_rotation.sql`).
3. Set `SelfBotRemaster.Enable = 1` in `selfbot_remaster.conf` (and `LazyKey.Enable = 1` for the panel's Lazy Key page).
4. Copy `src/modules/SelfBotRemaster/Addon/ForeverCoreSelfbotPanel` (2.0.0) into the client's `Interface/AddOns`.
   The version was set to 2.0.0 on 2026-12-22 (user); the builds before it called themselves 3.0.0 to 3.1.0.
   Delete the old folder `TortoiseForeverSelfbotPanel` first: both would answer the same commands. To keep the old settings, rename `TortoiseForeverSelfbotPanel.lua` in `WTF/Account/<account>/SavedVariables` to `ForeverCoreSelfbotPanel.lua`. New pictures load only after a full restart of the client, not /reload.

Commands: `.selfbot <words>`, `.bot self <words>` or `.playerbot self <words>`:
`on`, `off`, `status [raid]`, `build`, `mode auto|combat|raid|custom`, `role auto|tank|healer|dps`, `steer assist|drive`,
`style auto|dots|standard`, `plan on|off`, `<switch> on|off`, `set <mask>`, `pull on`, `profile list|save|load|delete <name>`, `rotation show|clear`, `help`.

## Built

| Part | How it was checked |
| --- | --- |
| Switches, modes, roles, profile text, panel messages (`Rules/Features.h`, `Commands.h`) | `tests/game/SelfBotRemasterRules.cpp` |
| Build recognition for the 9 classes with 3 trees each, own builds, assigned builds (`BuildProfile.h`) | same |
| Damage-over-time-only Affliction (`LazyLockRules.h`, `AfflictionDotsDps`) | same, and the LazyKey / LazyLock rule tests |
| Rotations: the LazyKey lists, now with a chosen tree, target, role and per-spell permission | the 11 LazyKey / LazyLock rule tests |
| Avoidance geometry, order of the behaviour tree | same as the first row |
| Hazard scan, movement, target choice, potions, food, curing, resurrection, loot and quest window, trinkets, raid heal groups and interrupts | compiled only |
| Profiles in the database | compiled only |
| ForeverCore Selfbot Panel 2.0.0, rebuilt from scratch: own window, pages Overview, My Rotation, Abilities, Profiles, Group & Raid, Lazy Key, Settings; 12 languages | `luac` syntax, a mock client that plays the protocol, checks the layout and renders every page as a picture; not seen in the game |
| Own rotations, text and conditions (`Rules/Rotation.h`) | `tests/game/SelfBotRemasterRules.cpp` |
| 36 ready-made rotations, at least one for every talent tree, always listed on the page My Rotation; a change makes a copy ([EXAMPLES.md](EXAMPLES.md)) | every spell id looked up in the server's spell data, every text read by the server's parser; not played |
| Mana: Life Tap in every warlock list (below 60 % mana while above 80 % health, below 40 % from half health, between fights below 80 %), Seal of Wisdom for paladins below 20 % until half is back, Mana Tide Totem, Water Shield and Innervate for healers and casters, wand for a healer who saves mana | the LazyKey / LazyLock rule tests; not played |
| Life Tap and Evocation between fights (`Session::Upkeep`, only while standing) | compiled only |
| Own rotations, playing and storing them (`Game/OwnRotation`, table `selfbot_rotation`) | compiled only |
| Own rotations, editor, import and sharing in the panel | the mock client: import, edit, send in pieces, refusal, stop, share; not seen in the game |
| Who steers (`Rules/Steering.h`): after a movement key no step and no turn for 1.5 s, a gap for the keys after every step, `off` ends a step at once on every map | `tests/game/SelfBotRemasterRules.cpp`; `Mover::Halt` compiled only |

## Open

- **Client test** of everything marked "compiled only". First the three complaints about the old self bot (2026-12-22):
  1. Run on while a mob attacks: the character must keep running where you steer it, with "Short Steps" and "Facing" off and on.
  2. A group member is attacked: no turning round and no running there. Only a tank with "Pick Up Mobs" picks such an enemy as target,
     and not while you run.
  3. Battleground: `off` and the panel's Stop must work there, and by default (`AllowInBattlegrounds = 0`) the self bot does nothing.
- **Add-ons may not send in a battleground or boss fight** (the client refuses it, seen by the user 2026-12-22 as "send failed"). Panel 2.0.0 has
  a quick bar with secure Start and Stop buttons for that, also as key bindings; all other switches must be set before the match. To be tested.
- **The old self bot is still in PlayerbotV2.** While the module is enabled it answers the self commands instead. Removal waits only
  for the client test.
- **Questing on its own** (`go`, `stop`, `quest`, `guide`, `say`, `announce`; panel `/fbself`): dropped by the user on 2026-12-22, no
  replacement. Until the old self bot is removed these words still reach it; a running session of the module ends in that moment.
- **Dungeon mode and farming mode**: ideas for later, not started.
- **Raid Plan, boss tactics**: not built (`rule=-`). Heal groups and interrupts are.
- **Own rotations in the client**: spell names, icons and the spell book list, a rotation that plays in a fight, and one shared from
  one account to another. Not built: an external app for writing them (CONCEPT.md, section 4a).
- Avoidance knows ground effects that exist in the world. It does not see frontal cones, cleaves or a spell still being cast.
- `build` reads the assigned spec from PlayerbotV2 as a spec, not talent by talent: an assigned build plays the rotation of its tree.
- The PlayerbotV2 rotation lists (`Combat/Apl`) are not used: they need a bot snapshot, which exists only for registered bots.
