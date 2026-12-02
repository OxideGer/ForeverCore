# Self-control commands

State: Phase 11. Every command below has a real effect. Command names of the specification without an effect yet are refused with
a reason (`'<name>' is not available yet (comes with the … phase)`); no placeholder is registered.

Permission: every player (`RBAC_PERM_JOIN_NORMAL_BG`), in game only. Words are case-insensitive; space, comma or tab separate them.

Replies come in the player's client language (all ten; Util/BotLocale<Xx>.cpp). Command words, switch names and the key=value part
of the status line stay English in every language.

## Commands

| Command | Effect | Reply |
| --- | --- | --- |
| `.playerbot self` / `status` | none | status line |
| `.playerbot self status general\|combat\|tank\|healer\|dps` | none | status line with that group's features |
| `.playerbot self help` | none | usage and feature list |
| `.playerbot self on [<feature> ...]` | attach (with features named: only those on) | `Self-bot: ON …` / `already attached`, status line |
| `.playerbot self off` | detach, hand control back | `Self-bot: OFF …` / `not attached`, status line |
| `.playerbot self reset` | every feature on except `autoequip` (the role stays) | status line |
| `.playerbot self set <feature> on\|off [...]` | switch features (last word per feature wins) | status line |
| `.playerbot self <feature> on\|off [...]` | short form of `set` | status line |
| `.playerbot self only <feature> [...]` | those on, every other off | status line |
| `.playerbot self role auto\|tank\|healer\|dps` | pin the role (refused for a role the class cannot play) | `Self-bot role: …`, status line |
| `.playerbot self mode auto\|combat\|raid\|custom` | switch the features to the mode (custom keeps them) | `Self-bot mode: …`, status line |
| `.playerbot self preset solo\|dungeon\|raid` | the modes auto / combat / raid | as `mode` |
| `.playerbot self status raid` | none | `Self-bot raid: group=raid members=… online=… alive=… dead=… subgroup=… maintank=… mainassist=… mode=… role=…` |
| `.playerbot self profile list` | none | `Self-bot profiles: <names>` or `none` |
| `.playerbot self profile save\|load\|delete <name>` | save the switches, role and mode under a name (per account) / apply / remove them | `Self-bot profile <name>: saved\|loaded\|deleted.`; load also the status line; `no profile` / `invalid for this character` |

Feature and role changes work while the self bot is off too; they apply at the next `on`.

## The specification's command list (section 15) and where it stands

| Specification | Here | |
| --- | --- | --- |
| `on`, `off`, `status`, `help`, `reset` | same | ✓ |
| `mode combat\|raid\|auto\|custom` | `mode …` | ✓ |
| `role auto\|tank\|healer\|dps` | `role …` | ✓ |
| `role hybrid` | refused | no Classic rotation mixes roles |
| `movement on\|off` | alias of `move` | ✓ |
| `targeting`, `facing`, `autodefense`, `interrupt` | features | ✓ |
| `autobuff`, `autoattack`, `autopotion`, `autoloot`, `autorecovery` | features | ✓ |
| `pull`, `engage`, `aoe` | features | ✓ |
| `rotation` | alias of `combat` | ✓ |
| `cooldowns` | feature | ✓ |
| `threat` | feature | ✓ |
| `avoidance` | feature | ✓ |
| `defensive` | alias of `autodefense` | ✓ |
| `aggro`, `aoeaggro` | features | ✓ |
| `taunt` | feature | ✓ |
| `heal`, `resurrect`, `cleanse`, `dispel` | features | ✓ |
| `healself`, `healgroup`, `healraid`, `manamanagement` | features | ✓ |
| `dotmanagement` | feature | ✓ |
| `single target` | refused for good | every rotation needs single-target spells; `aoe off` gives single-target play |
| `pet` | feature | ✓ |
| `status general\|combat\|tank\|healer\|dps` | same | ✓ |
| `status raid` | same | ✓ |
| `profile list\|save\|load\|delete`, `preset solo\|dungeon\|raid` | same | ✓ |

## Status line (stable, key=value)

```
Self-bot status: attached=1 marked=1 keys=client mode=custom role=auto features=4194295 move=off autoattack=on ... pet=on
Self-bot warning: pull is on but combat is off: it does nothing
```

| Key | Values |
| --- | --- |
| `attached` | 1 = bot logic drives the character |
| `marked` | 1 = in the bot table (session mark or bot pool character) |
| `keys` | `client` = you hold the movement keys, `server` = the bot holds them |
| `mode` | `auto`, `combat`, `raid`, `custom` |
| `role` | `auto`, `tank`, `healer`, `dps` |
| `features` | decimal mask (bits: SELF_CONTROL_FEATURES.md; 2147483647 = the self bot default, everything but `autoequip`; 4294967295 = all), always the whole mask, also with a group |
| `<feature>` | `on` / `off` (with a group: only that group's) |

## Add-on (PBC protocol, existing)

```
SELF|on[|<mask>]   SELF|off   SELF|set|<mask>   SELF|role|<auto|tank|healer|dps>   SELF|mode|<auto|combat|raid|custom>   SELF|status
-> SELF_RESP|attached=<0|1>|marked=<0|1>|features=<mask>|keys=<client|server>|role=<role>|mode=<mode>
   a refused role / mode: EVENT_PUSH warn|0|self_role|<role>, warn|0|self_mode|<mode>
   SELF|set|<mask> makes the mode custom
```
