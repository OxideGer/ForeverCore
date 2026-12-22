# Dungeon Ascension: extra loot

An extension of the [Dungeon Ascension](../DungeonAscension/README.md) module: bigger groups and higher tiers find more loot in
dungeons. Without it the base module works as before.

## Build and enable

1. `cmake -DBUILD_DUNGEON_ASCENSION=1 -DBUILD_DUNGEON_ASCENSION_LOOT=1 ...` (default 0; needs the base module)
2. Rename `worldserver.conf.d/dungeon_ascension_loot.conf.dist` to `.conf` and set `DungeonAscension.Loot.Enable = 1`

No database changes.

## Rules

| Tier | Equipment on a boss | Second roll on ordinary enemies | Extra piece is the better of two |
|---|---|---:|---:|
| Casual | original loot | 0 % | - |
| Challenging | members x 0.4 | 15 % | 10 % |
| Hard | members x 0.4 + 1 | 30 % | 20 % |
| Heroic | members x 0.4 + 1 | 45 % | 30 % |
| Very Hard | members x 0.4 + 2 | 60 % | 45 % |
| Mythic | members x 0.4 + 2 | 80 % | 60 % |

- Rounded up; a corpse holds 18 items at most. What dropped anyway counts, and nothing is taken away.
- Extra pieces come from the boss's own table and from the other bosses of the same dungeon, but at most 2 item levels above the best
  piece of its own table. The same item comes again only when nothing new is found.
- Quest items and keys never come twice.
- `RequireLevel`: enemies that are grey for the highest member inside (players and bots, not GMs) give no extra loot.
- The group's loot method and rolls apply to extra items as to all others.

## What is a boss

Every creature whose loot table gives green or better equipment on at least half of all kills. The module tries each table 100 times
at the start of the server (`BossFinder.cpp` of the base module). Nearly no dungeon boss has the boss classification, and new dungeons need no list this way.

## Command

`.ascensionloot <creature entry> <tier 1-6> <members>` (needs the debug permission, also in the server console): shows an example and the
average of 200 simulated kills. Nobody receives anything.

## Core hook

`AllCreatureScript::OnCreatureLootRolled`: after a dead creature's loot was rolled, before access and group rolls.

## Limits

- Not tested in the game yet.
- Chests (for example those that hold a boss's loot) and bosses without a loot table give nothing extra.
- Needs `Loot.SharedEncounterLoot` for bosses; with personal boss loot the hook is not called.
