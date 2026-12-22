# Dungeon Ascension: rare mounts

An extension of the [Dungeon Ascension](../DungeonAscension/README.md) module: a finished run on a high tier has a small chance of a
rare mount for one of the players.

## Build and enable

1. `cmake -DBUILD_DUNGEON_ASCENSION=1 -DBUILD_DUNGEON_ASCENSION_MOUNTS=1 ...` (default 0; needs the base module)
2. Rename `worldserver.conf.d/dungeon_ascension_mounts.conf.dist` to `.conf` and set `DungeonAscension.Mounts.Enable = 1`

No database changes.

## Rules

| Tier | Chance per finished run |
|---|---|
| Casual, Challenging, Hard | none |
| Heroic | 0.5% |
| Very Hard | 1% |
| Mythic | 2% |

- One draw when the last boss dies, for the whole group. A bigger group does not find more mounts.
- Every player inside has the same chance to be the winner. Bots, alts run as bots and game masters do not take part.
- The winner gets a mount for their race that they do not have yet, straight into the bags or by mail if those are full. It is not part
  of the boss's loot, where bots would roll for it.
- Nothing if the last boss is gray for the highest member (`RequireLevel`).
- `.ascension` shows the chance. `.ascensionmounts` (debug permission, console) lists chances and mounts.

## Mounts

The default list has mounts the client knows and nothing on the server gives. Mounts from the shop and from promotions are left out.
Change it with `DungeonAscension.Mounts.Items`.

| Side | Mounts |
|---|---|
| Alliance | Primal Leopard, Tawny Sabercat, Golden Sabercat, Swift Dawnsaber |
| Horde | green, dark and purple Skeletal Horse, Lavender Kodo |
| Both | Fluorescent Green Mechanostrider, Skeletal Steed, Swift Regal Galestrider |

## Limits

- Not tested by players yet, and nobody has looked at the mounts in the client.
- They keep their own level requirement of 40 or 60.
- The letter for full bags is the core's own and in English. The chat line about it is translated.
