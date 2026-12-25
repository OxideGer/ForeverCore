# Living Factions

Optional module. World bots roam alone, in groups of 5 and in raids of 10, fight the other faction in the contested zones and wage raid wars at level 60. It needs PlayerbotV2 with the world bots switched on.

Build with `-DBUILD_LIVING_FACTIONS=1` (off by default). Switch on with `LivingFactions.Enable = 1` in `worldserver.conf.d/living_factions.conf`. `.reload config` applies changes. There are no database changes: grudges, bounties, towers and guild records live in memory and end with a restart.

## What it does

| Part | Behaviour |
|---|---|
| Groups | A share of the bots forms real groups all over the world (tank, healer, damage; guild mates first), every other one near a player. They break up after about 45 minutes. When the bot limit is reached, groups far from every player make room first. |
| World PvP | In `Pvp.Zones` lone hunters and groups attack enemies they meet. A duel grows to 5 and then 10 a side, a fight of 8 a side in a war zone becomes a war. A side that is losing badly runs. |
| Real players | Attacked only with the PvP flag on, never far below the bot's level, and not again for two minutes after a death. Groups hunt a flagged player in a contested zone. |
| Faction wars | One at a time: recruit, gather, march, battle, aftermath. The size follows the bot limit, up to 40 a side. Fallen bots are out for the rest of the war (not in a war over the four towers). |
| Eastern Plaguelands | The war goes over all four towers: an army takes one after the other and leaves guards behind. A beaten army gathers at its camp and strikes back at another tower; its fallen bots come back from the graveyard and join in again. It ends when one side holds all four, is beaten back three times or after 35 minutes (most towers win). The banners show the owner. While a player is in the zone there is a war every few minutes. Players there get Echoes of Lordaeron for the towers of their faction. `Towers.Rolling = 0` brings back wars about a single tower. |
| Taunts | Emotes at enemies, at the own faction and at players, chosen by race and occasion. |
| Arch-enemies, bounties | A bot remembers its killer and attacks on sight. Ten kills without dying put a price on a head. |
| Reports | In chat (English, German) and, with a webhook address, on Discord. |

## Commands

| Command | Who | Effect |
|---|---|---|
| `.war` | everybody | war, groups, towers, bounties, load |
| `.war join` / `.war leave` | everybody | fight along in the raid of the own faction |
| `.war start [theatre]` | GM | `crownguard`, `eastwall`, `northpass`, `plaguewood`, `silithus`, `winterspring`, `burningsteppes` |
| `.war stop` | GM | ends the war |

The add-on ForeverCore Hub (`src/modules/ForeverCoreHub`) shows the war, the towers and the bounties in a window and has buttons to join and leave.

## The bot limit and the load guard

The module never raises the bot limit. With `Guard.StrictLimit = 1` bots in any group, instance or battleground queue count toward it too, which PlayerbotV2 alone does not do; companions of players still do not. The spawner does not count bots in ordinary groups and would refill their places. Bots the module owns are entered in `Fleet/WarBoard.h` and stay part of the population. Places of bots still logging in for a war are held the same way.

The guard watches the memory of the process and the mean world tick. Yellow (85% of a limit): no new war. Orange (95%): no new group, raids of 10 break up. Red (105%): the war ends and free bots log out, two a second, never one a player can see and never a player's own bot. Bots above the limit (it was lowered while they were online) log out the same way. The level rises at once and falls only after `Guard.HoldSec`.

## Files

| File | Content |
|---|---|
| `WarRules.h` | the rules without the server, tested in `tests/game/LivingFactionsRules.cpp` |
| `WarDirector.*` | the director: one pass a second on the world thread |
| `WarDiscord.cpp` | Discord posts in a thread of their own |
| `PlayerbotV2/Fleet/WarBoard.h` | orders from the director to the bots |
| `PlayerbotV2/Bot/States/Rules/WarRules.cpp` | how a bot carries out its order |
