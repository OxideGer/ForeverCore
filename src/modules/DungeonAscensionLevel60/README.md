# Dungeon Ascension: level 60

An extension of the [Dungeon Ascension](../DungeonAscension/README.md) module: every dungeon can be played at level 60, with pre-raid
equipment from its bosses. It works with all six tiers and with the [extra loot](../DungeonAscensionLoot/README.md) extension, and
needs neither.

## Build and enable

1. `cmake -DBUILD_DUNGEON_ASCENSION=1 -DBUILD_DUNGEON_ASCENSION_LEVEL60=1 ...` (default 0; needs the base module)
2. Rename `worldserver.conf.d/dungeon_ascension_level60.conf.dist` to `.conf` and set `DungeonAscension.Level60.Enable = 1`

No database changes. The module only reads the loot tables.

## Use

| Command | Who | Effect |
|---|---|---|
| `.ascension 60` | group leader, solo player, GM | switches the dungeon copy to level 60 |
| `.ascension 60 off` | the same | switches it back |
| `.ascension60 [map id]` | debug permission, console | lists the dungeons, or the pre-raid items of one |

- Every member inside, bots too, must be level 60 (`MinLevel`), and nobody below it can enter afterwards.
- Not in a fight, and not after the first boss (game masters may). The mode stays on after a wipe or a finished run, until the server unloads the dungeon copy.

## Enemies

| Rank | Level |
|---|---|
| Ordinary | 58-60 |
| Elite | 60-61 |
| Boss (found by its loot) | 62 |

- A creature that is already higher keeps its level. Critters, triggers, pets and player summons are left alone.
- Health, mana and armor come from the core's tables for the new level.
- Hits, and the flat damage, healing and absorption of creature spells, grow like the vanilla creature damage of the two levels.
  Percentages do not.
- Vanilla creatures of low dungeons have lower multipliers than those of level 60 dungeons. That is made up for: damage up to x2.4, the
  health of bosses up to x1.6, both falling to x1 for creatures that are level 60 anyway, and never beyond what is usual at 60.
  Creatures that Forever added need no correction. `Level60.Health` and `Level60.Damage` go on top.

## Equipment

- Pre-raid equipment is what dungeon bosses leave anyway: rare or epic, item level 57-66.
- Dungeons with at least 20 such items of their own keep them. All other dungeons get a list of their own from all of these items, each
  item in two dungeons. The lists stay the same as long as the loot tables do.
- Weaker equipment on a boss is swapped one for one. The extra loot extension draws from the same list.

## Core hooks

- `AllCreatureScript::OverrideCreatureLevel`: another level for a creature, with the stats that go with it.
- `Creature::GetLevelBeforeOverride`: its own level meanwhile.

## Limits

- Not tested by players yet.
- The Fire Elemental of the Scarlet Monastery (575) is far too weak at 60: `pet_levelstats` has real values for it at 35 and 36 only.
- Ordinary enemies keep the loot of their original level.
- Damage from traps and other game objects, and amounts that a script computes itself, do not grow.
