# World-boss response (PlayerbotV2)

Branch `feature/world-boss-response`, on `forever-bots` at WoW Forever 0.1.41 (c34ff4b). It was first written and built on 0.1.40 (`feature/combined-raid40` of the OxideGer fork) and moved over unchanged: every file it builds on is the same in both.

Free world bots notice a world boss in the open world, form one raid group per faction, gather near the boss, fight it as a group and go back to their normal world life afterwards.

## Architecture

| Part | File | Thread | Job |
|---|---|---|---|
| Decisions | `src/modules/PlayerbotV2/Fleet/WorldBossResponse.h` | none (pure, no game types) | detection rules, standby, cooldown, events, sides, reservations, phase changes, end reasons, role mix, assembly point, draft check |
| Glue | `Fleet/WorldBossResponder.{h,cpp}` | world thread (`Module::OnWorldUpdate`, before the maps update) | scans the world-boss spawns, publishes `WorldBossSpotted`, steps the events, writes the bots' orders, releases and disbands |
| Event bus | `Fleet/BotCoordinationBus.h` | world thread | `CoordSignal::WorldBossSpotted` now has a publisher; `CoordEvent` gained `target_low`, `map_id`, `x/y/z` (entry in `content_id`, name in `content_name`) |
| Group | `Fleet/BotGroupBuilder.{h,cpp}` | world thread (bus async drain) | `OnWorldBossSpotted` drafts and forms the group through the existing `PickCandidates`/`BuildGroup`; new `GroupRequest` fields `min_required`, `world_boss`, `near_map/x/y/radius` |
| Eligibility | `Fleet/BotPool.{h,cpp}` | any | new fact `reserved` (Verdict `Reserved`, so every filler skips a reserved bot) and `CheckDraftableForWorldBoss` |
| Spawner guard | `Fleet/BotPopulationManager.cpp` `IsAmbientBot` | world thread | a reserved bot is not a resident while the event runs: no despawn, retire walk, crowd move, party, graduation or drain |
| Bot order | `Bot/BotAI.h` `WorldBossOrder` | written by the world thread, read by the bot worker (mutex) | boss guid and position, assembly point, phase, role, engage time |
| Behaviour | `Bot/States/Rules/WorldBossRules.cpp` `idle:world_boss` (priority 845) | bot worker | gather and hold, then open by role |
| Group layer | `Bot/States/State_InGroup.cpp` | bot worker | follow / assist stand down while an order is active and the bot is out of combat |
| Elite sharing | `Bot/ShareMobs.h` `OwnWorldBoss` | bot worker | the elite-sharing rule never makes a reserved bot leave its own boss |
| GM | `Commands/cs_playerbot_worldboss.cpp` | world thread | `.playerbot worldboss status / start / stop` (its own command script, merged into `.playerbot`) |

No new group system: the group is formed by `BotGroupBuilder::BuildGroup` (direct `Group::Create` + `AddMember`, raid conversion above 5) like every other premade. The bus keeps its threading: the publisher runs on the world thread, the builder subscribes `Async` and runs at the bus drain (`BotGuildMgr::Tick`, every 60 s).

## Flow

1. **Detection** (every 2 s). At the first tick the responder collects every creature spawn whose template carries the boss flag (`CREATURE_TYPE_FLAG_BOSS_MOB`, the flag `Creature::isWorldBoss` reads) on an open-world map (`!MapEntry::Instanceable`, so never a dungeon, raid, battleground, arena or scenario). Each pass looks those spawns up on their loaded maps (`Map::GetCreatureBySpawnIdStore`) and asks the tracker:
   - only a living `isWorldBoss()` creature on a non-instanced map counts;
   - in combat it is active at once; otherwise after it has been seen for `StandbySeconds`;
   - factions: those the boss is hostile to (the human and orc player faction templates stand for the sides); a boss hostile to neither is answered by both only with `AllowNeutralResponse = 1`;
   - a faction whose cooldown for this creature entry runs is left out;
   - an event already running for the boss: nothing new (no event per tick).
2. **Publish**. One `WorldBossSpotted` per faction (`faction_mask` has one bit). The cooldown for (entry, faction) starts now.
3. **Group** (next bus drain, at most 60 s). `BotGroupBuilder::OnWorldBossSpotted` asks for `MaxBots` with `RoleMixFor` (1 tank, 2 from 15 bots; a healer per five, at least two; the rest DPS) and at least `MinBots`. Candidates:
   - the shared rule `Pool::CheckDraftableForWorldBoss`: not a companion or a player's alt, alive, in the world, not grouped (so never in a player's group), not in combat, not in a dungeon, raid, battleground or arena, not committed to a battleground fill, not reserved for another boss. A resident the world spawner has placed may be drafted (`CheckFree` alone refuses those); one still being set up may not;
   - the builder's own filters (deserter, battleground queue, pool account, no owner);
   - `WorldBoss::Draftable`: level `>= MinLevel`, the event's faction, the boss's map, within `DetectionRadius`; nearest first.
   
   Fewer than `MinBots`: no group. Otherwise the group is formed and reported back with its members; the responder accepts it (and reserves every member) or refuses it (then the builder disbands it at once).
4. **Gathering**. Every second each member gets a `WorldBossOrder` (Assemble). `idle:world_boss` walks it to the assembly point: on the line from the boss toward where the group started, half of `AssembleRadius` (at most 40 y) out of the boss, and holds it there. Nobody walks toward the boss. The InGroup follow / assist layer stands down, so the bot leader does not pull anybody in.
5. **Attack**. When `MinBots` members of a side stand alive within `AssembleRadius` of the boss, that side attacks (Engage): tanks walk in and open; melee follow once the boss fights or 4 s after the order; ranged go to 25 y and open with the melee; healers go to 25 y and never open. Once a bot fights, the normal InCombat state and the group fight mode run the fight.
6. **End**. The event ends when:
   - the boss dies (`killed`) or is gone (`despawned`);
   - after the attack the boss has been out of combat for 30 s (`reset`, an evade);
   - `EventTimeoutSeconds` have passed (`timeout`);
   - every side failed (`failed`): no group within 3 min, the group could never reach `MinBots` alive and present, it did not gather within 10 min, or after the attack nobody of it was left within `EngageRadius` (wiped or scattered);
   - `Enable` was set to 0 (`disabled`) or a GM ran `.playerbot worldboss stop` (`manual`).
7. **Release**. Every member's order is cleared and its reservation ends; the raid group the event formed is disbanded, so the bots are free world bots again and the world spawner, the parties and their own idle rules take them back where they stand. A group someone else (a real player) has joined since is left exactly as it is. The cooldown runs again from the end, so a reset boss is not answered at once.

## Configuration (`conf/playerbot.conf.dist`, after `Playerbot.World.ScourgeInvasion`)

| Key | Default | Meaning |
|---|---|---|
| `Playerbot.WorldBoss.Enable` | 1 | master switch; 0 ends a running event at the next re-read |
| `Playerbot.WorldBoss.MinBots` | 10 | smallest group that may answer (clamped 2..MaxBots) |
| `Playerbot.WorldBoss.MaxBots` | 20 | largest group per faction (clamped 2..40) |
| `Playerbot.WorldBoss.MinLevel` | 55 | lowest bot level drafted |
| `Playerbot.WorldBoss.DetectionRadius` | 500 | yards from the boss a bot may be drafted from |
| `Playerbot.WorldBoss.AssembleRadius` | 80 | yards that count as gathered; assembly point at half of it, at most 40 y |
| `Playerbot.WorldBoss.EngageRadius` | 100 | yards that count as fighting (at least AssembleRadius) |
| `Playerbot.WorldBoss.CooldownSeconds` | 900 | one response per creature entry and faction within this time |
| `Playerbot.WorldBoss.StandbySeconds` | 60 | an idle boss counts as active after this long |
| `Playerbot.WorldBoss.EventTimeoutSeconds` | 1800 | an event ends after this long (at least 60) |
| `Playerbot.WorldBoss.AllowNeutralResponse` | 0 | 1 = answer a boss hostile to neither faction (both factions, they pull it) |
| `Playerbot.WorldBoss.Debug` | 0 | 1 = one `[world_boss]` line per running event and second |

The names and units are the ones asked for; they match the module's style (`Playerbot.<Area>.<Key>`, seconds as `...Seconds`, yards without suffix like `Playerbot.World.ActivityRadius`). The keys are re-read every 15 s (like `Playerbot.World.*`), so `.reload config` takes effect without a restart. Fixed timings that are not keys: scan 2 s, step 1 s, group formation 3 min, gathering 10 min, reset grace 30 s, finished events stay in the status for 10 min.

`MaxBots` is per faction: a boss hostile to both factions can draw up to twice as many bots, in two separate groups (Alliance and Horde cannot share a group).

## GM commands

- `.playerbot worldboss status`: the settings line (switch, sizes, radii, cooldown, standby, timeout, reserved bots), the number of watched spawns, and for every running or recently ended event: boss name, entry and guid, map, phase (`spotted`, `assembling`, `engaged`, `finished: <reason>`), running time and time to the timeout; per faction its state (`forming`, `gathering`, `fighting`, `failed`, `released`), bots with tanks/healers/melee/ranged, and the cooldown left.
- `.playerbot worldboss start [entry]`: starts an event for the selected creature, or for a living spawn of that creature entry on a loaded open-world map (console). Refused unless the target is a living world boss in the open world with no event running; standby and cooldown do not apply. The group forms at the next bus drain (up to 60 s).
- `.playerbot worldboss stop`: ends every running event (`manual`), releases the bots and disbands the event groups.

## Logs

Logger `playerbot.v2` (needs `Logger.playerbot.v2=3` for INFO), every line starts with `[world_boss]`. Without `Debug` only a handful of lines per event are written:

- `[world_boss] N world-boss spawns in the open world` (once, at the first tick)
- `[world_boss] spotted <name> (entry, guid) map at (x,y,z) in_combat= factions=`
- `[world_boss] GM start: ...`
- `[world_boss] <Faction> group for <name>: N bots (tanks, healers, melee, ranged), leader`
- `[world_boss] <Faction> group for boss ... refused` / `no <Faction> group could be formed` (the latter with Debug only)
- `[world_boss] <Faction> group engages <name>`
- `[world_boss] <Faction> side for <name> failed (...)`
- `[world_boss] released N <Faction> bots (<reason>), group disbanded|kept`
- `[world_boss] <name> (entry) event ended: <reason> after m:ss`
- `[world_boss] response enabled|disabled` (when the switch changes)

With `Debug = 1` also one line per running event and second: phase, bots, whether the boss fights. The bot side shows up as `last_rule_fired` values `idle:world_boss_gather`, `_hold`, `_tank`, `_melee`, `_wait`, `_range`, `_ranged`, `_heal_wait` in the usual diagnostics (`/whyidle`).

## Tests

Unit tests: `tests/game/ClassicWorldBossResponse.cpp` (tag `[ClassicWorldBoss]`, built with and without the module: it includes only pure headers):

- spotted once, not on every tick; standby for an idle boss
- the factions answering, neutral bosses only when allowed
- the cooldown per creature entry and faction, from the start and again from the end
- no response to bosses in instances, raids or battlegrounds (not open world), to dead creatures or to ordinary elites; a GM start is refused for them too
- `Enable = 0` ends a running event and spots nothing
- GM start skips standby and cooldown but not a running event
- the draft leaves out companions and alts, grouped bots, instanced bots, battleground-committed bots, bots in a fight, bots reserved for another boss, bots still being set up, too low a level, the other faction, another map and too far
- the role mix; a group below `MinBots` is refused and reserves nobody
- reservation: members are held for one boss, a second boss cannot take them, release frees exactly them and never twice
- no attack before `MinBots` stand in reach
- boss death, despawn, reset, timeout, and failure (no group, under the minimum, wiped, never gathered) end the event and release everyone
- the assembly point; pruning of ended events and cooldowns

Run: `ctest -C RelWithDebInfo -R ClassicWorldBoss` in the build folder, or `bin\RelWithDebInfo\tests.exe "[ClassicWorldBoss]"`.

In game (not done yet, see below), with `Logger.playerbot.v2=3`, `Playerbot.World.Enable=1` and enough level 55+ bots around:

1. `.go creature` to a world boss in the open world (Azuregos in Azshara, Lord Kazzak in the Blasted Lands; whatever 0.1.40 spawns), select it, `.playerbot worldboss start`.
2. Within 60 s: the `group for` line; `.playerbot worldboss status` shows `assembling` with the role counts. The bots run to the assembly point and wait there; none walks into the boss.
3. When `MinBots` are in reach: `engages`; tanks open, the rest follow. `status` shows `engaged`.
4. Kill the boss (or `.die` it): `event ended: killed`, `released ... group disbanded`; the bots are ungrouped and go back to their own life. `status` shows the cooldown.
5. Repeat with `.npc despawn` / leaving the boss alone until the timeout / `Playerbot.WorldBoss.Enable = 0` + `.reload config`, and check that no bot stays grouped or reserved (`reserved bots 0` in `status`).
6. Check that a real player's group and a player's companions are never drafted (group with a bot, stand next to the boss, start the event).

## Known technical limits

- **Not run in game yet.** Built and unit-tested only; the gathering, the opening and the fight are unverified on the live server.
- **Detection covers the creature spawn table.** A world boss summoned by a script (a temporary summon with no spawn row) is not spotted by the scan; `.playerbot worldboss start` works for it when selected.
- **No boss tactics.** The bots fight with their normal class rotations and the group fight mode; there is no script for a boss's specials (Azuregos' teleport, Kazzak's Mark of Kazzak, the dragons' sleep clouds). Expect wipes against the hard ones; a wipe ends the event (`failed`).
- **Group formation waits for the bus drain** (`BotGuildMgr::Tick`, 60 s). Kept on purpose: the bus is the existing coordination path and the 60 s fit the standby time.
- **Neutral bosses**: hostility is taken from the creature's faction template against the human and orc player templates. A boss that is neutral until attacked is answered only once somebody fights it, or with `AllowNeutralResponse = 1`.
- **Released bots stay where the fight was.** They are free world bots again: the world spawner's normal rules (despawn far from players, parties, crowd caps, their idle rules) take them back; dead ones release and resurrect by the normal death rules. There is no extra walk back.
- **Loot** follows the raid group's default loot method; nothing is distributed on purpose.
- **Shaper mode** (`Playerbot.Population.TotalTarget > 0`): works the same, the bots are drawn from wherever the shaper placed them within `DetectionRadius`.
