# ForeverCore Hub

One client add-on for the server modules: state, commands and choices in one window. More modules get their place one at a time.

| Tab | Module | What it offers |
|---|---|---|
| Dungeon Ascension | `DungeonAscension` and its extensions | difficulty, level 60 mode, state of the dungeon |
| Living Factions | `LivingFactions` | the war, the four towers, bounties; join and leave |
| Economy | `IngameShop` | points, how to earn them, history, vouchers, gifts. Buying stays in the client's Store window |
| Economy | `BlackMarket` | the auctions with time and lowest bid, bidding. Only next to an auctioneer, as with the chat command |

- `Addon/ForeverCoreHub/`: the add-on. Copy the folder to `Interface/AddOns` of the client. Open it with `/hub`, the minimap button or a
  key binding. All 11 client languages.
- `HubProtocol.h`: how a server module answers. Header only: there is nothing to build or to switch on here.
- `HubCommand.h`: for modules: sends an answer, or runs a chat command for a tab and sends its text back as `done` or `refused`.

A module that is not built or not enabled does not answer, and its tab says so. The same goes for the shop and the Black Market when their
chat commands are closed to players (`IngameShop.PlayerCommands = 0`, `BlackMarket.ChatCommands = 0`).

## Messages

Add-on prefix `FCHUB`, whispered by the player to themself.

| Direction | Text |
|---|---|
| to the server | `<id> <module> <words>`, or `<id> * hello` to ask every module |
| from the server | `<module>\|<kind>\|<id>\|<body>`, id 0 when nobody asked |

`hello` is answered with the version of the protocol (`1`). The other kinds belong to the module. A message has at most 255 bytes.

## A new module

1. Server: include `"../ForeverCoreHub/HubCommand.h"`, listen in `PlayerScript::OnAddonMessageSent` (receiver = the player), take the request
   with `Hub::ParseRequest`, answer with `Hub::Tell`. The add-on is no guard: check permissions on the server and allow only the commands the tab
   needs. Example: `IngameShop/ShopHub.cpp`.
2. Add-on: a file `Module_<Name>.lua` with `ns.AddModule{ key, title, icon, label, build, onMessage }`, listed in the `.toc` before
   `Page_Settings.lua`. While the tab is open it asks for `state` every three seconds, or as `poll` says. Modules that belong together share a
   tab: `page` names it, see `Page_Economy.lua`.
3. The texts in all files of `Locales/`.

## Limits

- Not tested in the game client yet.
- The game can keep add-ons from sending during some fights. The window then says so, and the chat command still works.
