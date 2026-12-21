# SelfBot Remaster PBv2 - status (2026-12-22)

Concept: [CONCEPT.md](CONCEPT.md). Nothing here was played in the client yet: "built" means compiled and, where named, tested as a rule.

## Try it

1. Configure with `-DBUILD_LAZY_KEY=1 -DBUILD_SELFBOT_REMASTER=1` and build `worldserver`.
2. The updater creates the table `selfbot_profile` (`sql/custom/characters/2026_12_22_10_characters_selfbot_profile.sql`).
3. Set `SelfBotRemaster.Enable = 1` in `selfbot_remaster.conf` (and `LazyKey.Enable = 1` for the panel's Lazy Key page).
4. Copy `src/modules/SelfBotRemaster/Addon/TortoiseForeverSelfbotPanel` (3.0.0) into the client's `Interface/AddOns`.

Commands: `.selfbot <words>`, `.bot self <words>` or `.playerbot self <words>`:
`on`, `off`, `status [raid]`, `build`, `mode auto|combat|raid|custom`, `role auto|tank|healer|dps`, `steer assist|drive`,
`style auto|dots|standard`, `plan on|off`, `<switch> on|off`, `set <mask>`, `pull on`, `profile list|save|load|delete <name>`, `help`.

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
| Panel 3.0.0 with the page "Playstyle" | `luac` syntax, and a mock client that plays the protocol; not seen in the game |

## Open

- **Client test** of everything marked "compiled only".
- **The old self bot is still in PlayerbotV2.** While the module is enabled it answers the self commands instead. Removal waits for the
  decision on questing and for the client test.
- **Questing on its own** (`go`, `stop`, `quest`, `guide`, `say`, `announce`; panel `/fbself`): not in the module. These words still reach
  the old self bot, which then registers the character as a bot; a running session of the module ends in that moment.
- **Raid Plan, boss tactics**: not built (`rule=-`). Heal groups and interrupts are.
- **Own rotations with an editor and sharing**: concept only (CONCEPT.md, section 4a).
- Avoidance knows ground effects that exist in the world. It does not see frontal cones, cleaves or a spell still being cast.
- `build` reads the assigned spec from PlayerbotV2 as a spec, not talent by talent: an assigned build plays the rotation of its tree.
- The PlayerbotV2 rotation lists (`Combat/Apl`) are not used: they need a bot snapshot, which exists only for registered bots.
