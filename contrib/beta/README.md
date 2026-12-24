# ForeverCore beta server

`dev-ForeverCore` is the branch the beta server runs. New features arrive here first; it can change at any time.
Maintained by Tempritscher (OxideGer).

It is ForeverCore plus these modules, all optional at build time:

| Module | CMake option | Needs |
|---|---|---|
| Playerbot V2 | `BUILD_PLAYERBOT_V2` | `BUILD_LAZY_KEY` |
| LazyKey | `BUILD_LAZY_KEY` | |
| SelfBot Remaster | `BUILD_SELFBOT_REMASTER` | `BUILD_LAZY_KEY` |
| Dungeon Ascension (5 to 40 players) | `BUILD_DUNGEON_ASCENSION` | |
| Dungeon Ascension: Loot, Level 60, Mounts | `BUILD_DUNGEON_ASCENSION_LOOT`, `_LEVEL60`, `_MOUNTS` | `BUILD_DUNGEON_ASCENSION` |
| Massive Battlegrounds | `BUILD_MASSIVE_BATTLEGROUNDS` | |
| Living Factions | `BUILD_LIVING_FACTIONS` | `BUILD_PLAYERBOT_V2` |
| Progress Together | `BUILD_PROGRESS_TOGETHER` | |
| Booty Bay Backroom - The Black Market | `BUILD_BLACK_MARKET` | |
| Undermine Exchange - The Auction House Bot | `BUILD_AUCTION_HOUSE_BOT` | |
| Trade Prince's Treasures - The In-Game Shop | `BUILD_INGAME_SHOP` | |
| Register Panel | `BUILD_REGISTER_PANEL` | |

## Install

RealmForge lists this server as **dev-ForeverCore** and does the steps below.

By hand, in addition to the normal ForeverCore setup:

1. Configure with the options above set to `1`.
2. Import `sql/playerbot_shared/playerbot_shared_schema.sql`, then `playerbot_shared_data.sql` (database `playerbot`)
   before the first start.
3. In `worldserver.conf.d`, copy each `*.conf.dist` to the same name without `.dist`.
4. Copy `contrib/beta/zz-8-beta.conf` to `worldserver.conf.d`. It switches the beta features on.

The client add-ons are in `src/modules/*/Addon`: copy the ones you want to the client's `Interface/AddOns` folder.

No accounts, characters, passwords, certificates or game client files are part of this branch.
