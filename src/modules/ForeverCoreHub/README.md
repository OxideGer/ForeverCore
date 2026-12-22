# ForeverCore Hub

One client add-on with a tab for every server module: state, commands and choices in one window. It starts with Dungeon Ascension; more
modules get their tab one at a time.

- `Addon/ForeverCoreHub/`: the add-on. Copy the folder to `Interface/AddOns` of the client. Open it with `/hub`, the minimap button or a
  key binding. All 11 client languages.
- `HubProtocol.h`: how a server module answers. Header only: there is nothing to build or to switch on here.

A module that is not built or not enabled does not answer, and its tab says so.

## Messages

Add-on prefix `FCHUB`, whispered by the player to themself.

| Direction | Text |
|---|---|
| to the server | `<id> <module> <words>`, or `<id> * hello` to ask every module |
| from the server | `<module>\|<kind>\|<id>\|<body>`, id 0 when nobody asked |

`hello` is answered with the version of the protocol (`1`). The other kinds belong to the module. A message has at most 255 bytes.

## A new module

1. Server: include `"../ForeverCoreHub/HubProtocol.h"`, listen in `PlayerScript::OnAddonMessageSent` (receiver = the player), take the request
   with `Hub::ParseRequest`, answer with `Hub::Answer` and `Player::WhisperAddon`. The add-on is no guard: check permissions on the server.
   Example: `dungeon_ascension_hub` in `DungeonAscensionScripts.cpp`.
2. Add-on: a file `Module_<Name>.lua` with `ns.AddModule{ key, title, icon, label, build, onMessage }`, listed in the `.toc` before
   `Page_Settings.lua`. While the tab is open it asks for `state` every three seconds.
3. The texts in all files of `Locales/`.

## Limits

- Not tested in the game client yet.
- The game can keep add-ons from sending during some fights. The window then says so, and the chat command still works.
