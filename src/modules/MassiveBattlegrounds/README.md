# Massive Battlegrounds

Up to 40 players per team in Warsong Gulch and Arathi Basin. Alterac Valley already takes 40 a side; its minimum can be set too.

The module stands alone: it needs no other module, no client add-on and no database change. Without it every battleground keeps its
original size.

## Build and enable

1. `cmake -DBUILD_MASSIVE_BATTLEGROUNDS=1 ...` (default 0)
2. Rename `worldserver.conf.d/massive_battlegrounds.conf.dist` to `.conf` and set `MassiveBattlegrounds.Enable = 1`

Then Warsong Gulch and Arathi Basin take 40 a side and start with their original minimum. The sizes are in the same file, one pair for
each battleground. `.reload config` is enough after a change.

## With PlayerbotV2

The bots read the same team size and fill a match up to it. A 40 against 40 match can bring in about 80 bots at once.

## Core hook

`WorldScript::OnGetBattlegroundTeamSize`: minimum and maximum of a team.

## Limits

- Tested with bots, not in the game client yet.
- Warsong Gulch with 40 bots a side hardly ends: nobody led after 23 minutes.
- When about 80 bots log in at once, the server can pause for 0.5 to 2 seconds.
