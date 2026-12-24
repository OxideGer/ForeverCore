# Dungeon Ascension

Six difficulty tiers for dungeons, made for groups of 5 to 40: Casual, Challenging, Hard, Heroic, Very Hard, Mythic. The number of members inside (players and
bots, not GMs) sets the lowest tier. The group leader may raise it, never lower it below that.
Fewer than five may enter too, but the enemies are never made for fewer than five.

## Build and enable

1. `cmake -DBUILD_DUNGEON_ASCENSION=1 ...` (default 0)
2. Rename `worldserver.conf.d/dungeon_ascension.conf.dist` to `.conf` and set `DungeonAscension.Enable = 1`
3. Set `DungeonAscension.MaxPlayers.Dungeon` above 5 (up to 40), or bigger groups cannot enter. `DungeonAscension.MaxPlayers.Raid`
   does the same for raids, which have no tiers

Both replace the server options `Instance.MaxPlayers.Dungeon` and `Instance.MaxPlayers.Raid`: move your values over when you update.
Quest credit in a group of more than 5 needs `Quests.IgnoreRaid = 1` in `worldserver.conf`.

No database changes.

## A run

- Until the first boss dies the leader may change the tier between the fights, and the tier rises with everyone who arrives.
- The first dead boss locks it: whatever leaves the loot of a boss counts. The lock also holds after a wipe. Only a game master can
  change it then. The last boss frees it, and the tier falls back to the lowest one for the group.
- Nobody new can enter during a boss fight, except in the first 60 seconds after the first fight. Once locked, only as many as the tier
  allows can enter. The enemies grow with every late member and never shrink when somebody leaves.
- Creatures in a fight keep their stats until the fight is over.

## Commands

| Command | Who | Effect |
|---|---|---|
| `.ascension` | everyone in a dungeon | shows tier, members and factors |
| `.ascension <tier>` | group leader, solo player, GM | sets the tier (name in English or the client's language, or 1-6) |

The add-on [`ForeverCoreHub`](../ForeverCoreHub/README.md) shows the state and does the same with a click.

## Server rates

In dungeons the module's factors **replace** `Rate.Creature.HP.*`, `Rate.Creature.Damage.*`, `Rate.Creature.SpellDamage.*` and
`Classic.CreatureHealth.RaiseAt60Pct`. They are never multiplied with them. The open world, raids, pets and player summons keep the
server's rates.

Factor = tier x (members / 5) ^ exponent, with the exponents 0.8 (health) and 0.15 (damage) and the limits `MaxHealth` and `MaxDamage`.

## Extensions

Each has its own folder, build switch and configuration, and talks to this module through `DungeonAscension.h` (`Ascension::Extension`):

- [`DungeonAscensionLoot`](../DungeonAscensionLoot/README.md): more loot for bigger groups and higher tiers
- [`DungeonAscensionLevel60`](../DungeonAscensionLevel60/README.md): every dungeon at level 60, with pre-raid equipment
- [`DungeonAscensionMounts`](../DungeonAscensionMounts/README.md): a small chance of a rare mount on high tiers

## Core hooks

- `AllCreatureScript::OverrideCreatureRates`: own rates for a creature. It also reaches the hits from `creature_classic_melee`, which
  the server's damage rate does not.
- `WorldScript::CanEnterInstance`: refuse a player at the entrance.
- `WorldScript::OnGetInstancePlayerCapacity`: raise how many players an instance lets in. The bots read the same number.

## Limits

- Not tested in the game yet.
- Spells with "ignore caster modifiers" keep their damage, as with the server's spell rate.
- A maximum health that a script sets by hand is replaced when the tier changes.
- Dungeons whose last boss is not in the list (new Forever dungeons) stay locked until the server unloads
  the dungeon copy. Add the
  creature entry to `DungeonAscension.ExtraFinalBosses`.
- When the server unloads the instance or restarts, the tier and its lock are forgotten.
