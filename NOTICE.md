# Notice and credits: WoW Forever Bots (this repository)

"WoW Forever Bots" by Karrz is the name of this bot system. Every upstream credit and license below stays in force.

This module is part of a TrinityCore-based tree and is distributed under the GNU General
Public License version 2 (`COPYING`), the same terms as TrinityCore.

- **PlayerbotV2** was written by agatho (https://github.com/agatho/TrinityCore, branch
  `playerbot-v2`), whose README states "GPL-2.0, same as TrinityCore". The core API, the
  module layout and most of the bot brain, travel and fleet code come from there.
- **Classic (1.12) adaptation, raid, battleground, world-population and auction house work**
  was added for WoW Forever by Karrz (Karrz1).
- **ike3 / cmangos playerbots** (ike3's mangosbot, https://github.com/ike3/mangosbot-bots, for cMaNGOS; GPL-2.0): several behaviours
  (raid brain, speech lines, rpg, battleground paths and objectives, travel) were ported from a
  VMaNGOS-based bot tree that derives from ike3 bots, VMaNGOS and cMaNGOS (all GPL-2.0).
  Source comments name the routines they follow.
- **mod-playerbots** (AzerothCore, AGPL-3.0) was read as a reference for behaviour ideas
  (for example dungeon dispersal and fleeing rules). Its code was not copied; the logic was
  re-written here. Comments mark where an idea came from.
- **Vanilla encounter data and scripts** follow VMaNGOS (GPL-2.0), as do the Classic ports
  already in `src/server/scripts/Custom/Classic`.
- **Love is in the Air (vanilla)**: the Amorous, Valentine and End Check spell logic in
  `classic_spell_scripts.cpp` and the NPC lists, love texts and token option in
  `sql/custom/world/2026_12_25_07_world_forever_love_is_in_the_air.sql` are ported from VMaNGOS (GPL-2.0-or-later).
- **SimulationCraft (simc)** (GPL-3.0) action lists and talent loadouts were used as
  reference for the retail-era rotations and `sql/playerbot_v2/0004_simc_seed.sql`.

## Licence of each part

**Our own work in the bot module (by Karrz / Karrz1) is licensed GPL-2.0-or-later.** Code that came
from others keeps its original licence, as listed here:

- **From agatho's PlayerbotV2 (GPL-2.0, "same as TrinityCore"):** in `src/modules/PlayerbotV2/`,
  the bot API files `Api/PlayerbotAPI`, `Api/PlayerbotMovement` and `Api/BotItemScorer` (moved here
  from agatho's `src/server/game/Playerbot/`), most of `Threading/`,
  `Persistence/`, `World/`, `Group/`, `Session/`, the module's own `sql/`, and the original files of
  `Bot/`, `Combat/`, `Fleet/`, `Travel/` and `Diagnostics/`, plus the first 18 files of
  `sql/playerbot_v2/`. A file that existed in agatho's `playerbot-v2` branch stays under agatho's
  terms, even where we have changed it since.
- **Ported from ike3 / cMaNGOS playerbots, by way of the VMaNGOS-based bot tree (GPL-2.0):** the
  Classic raid brain in `Bot/Raid/`, battleground paths and objectives in `Bot/Battleground/`,
  rpg and idle states in `Bot/States/`, the Classic class rotations in `Combat/Apl/Apl_Classic_*`,
  bot speech lines (`Bot/BotTextMgr`), and parts of travel (`Travel/PortalIndex`,
  `Travel/TownNpcIndex`, `Travel/UnifiedTravelGraph`). Source comments name the routine each one
  follows.
- **Forever Combat Nameplates:** the add-on `Addon/ForeverCombatNameplates` was contributed to WoW Forever with permission to
  use it as the project's own work, so it is licensed GPL-2.0-or-later like the rest of our own work (`COPYING` in its folder).
- **Ours from the start:** the add-ons `Addon/ForeverBots` and `Addon/ForeverDots`, `Commands/`,
  the rest of `Api/`, and every file not named above that was added for WoW Forever.

Keep these notices, and the copyright and licence headers that individual files carry, when
redistributing. Source files of the module do not carry per-file headers; this notice and
`COPYING` apply to all of them.

## This repository

- This branch is advocaite's TrinityCore `forever` tree (https://github.com/advocaite/TrinityCore, GPL-2.0, copyright the TrinityCore
  project and contributors) plus WoW Forever Bots. The files that were changed are derived from TrinityCore and stay under its GPL-2.0.
- The 1.12 numbers (spell values, creature stats, ...) are read from the VMaNGOS database dump by `tools/classic_spell_values/`. The dump is
  not part of this repository; it belongs to its authors.
- Libraries under `dep/` keep their own licenses (see each folder).
- mod-playerbots (AzerothCore) is AGPL-3.0: used only as a reference for ideas, no code copied. SimulationCraft is GPL-3.0: data used as reference.
- World of Warcraft data, names and client files belong to Blizzard Entertainment and are not included.
- Some live WoW Forever world data (quest texts and objective counts, object templates, vendor items, trainer levels and prices) in
  `sql/custom/world/2026_11_11_10_world_forever_eg_link_live_data.sql` and `2026_11_11_11_world_forever_eg_link_trainer_prices.sql`:
  Data from [Efficient Games](https://efficient.games) (https://github.com/JIVESCORP/eg-link-output-wowf), licensed under
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changed: only the records we lacked or had different were picked and
  converted to our database tables.
- Live WoW Forever quest data (quest order, givers and turn-ins) in `sql/custom/world/2026_11_12_15_*.sql`, `2026_11_13_86_*.sql`,
  `2026_11_13_87_*.sql`, `2026_11_14_97_*.sql`, `2026_11_16_96_*.sql`, `2026_11_18_97_*.sql`, `2026_11_19_97_*.sql`, `2026_11_20_95_*.sql`, `2026_11_22_39_*.sql`, `2026_11_22_40_*.sql`, `2026_11_22_41_*.sql`, `2026_11_23_12_*.sql`, `2026_11_24_13_*.sql`, `2026_11_26_13_*.sql`, `2026_11_27_13_*.sql`, `2026_11_28_13_*.sql` and `2026_11_28_14_*.sql`: from [Questie](https://github.com/Questie/QuestieDB) (Questie team, GPL-3.0), its Forever corrections and
  play traces. Changed: converted to our database tables, only where ours lacked it.
- Live WoW Forever world data (quest records, object templates, vendor items, trainer levels) in
  `sql/custom/world/2026_11_12_14_*.sql`, `2026_11_13_88_*.sql`, `2026_11_13_90_*.sql`, `2026_11_14_96_*.sql`, `2026_11_15_96_*.sql`, `2026_11_17_81_*.sql`,
  `2026_11_17_96_*.sql`, `2026_11_18_96_*.sql`, `2026_11_19_96_*.sql`, `2026_11_21_95_*.sql`, `2026_11_21_51_*.sql` and `2026_12_27_40_*.sql` (vendors and trainers) (and the prerequisite check in
  `2026_11_19_97_*.sql`; the giver in `2026_11_21_95_*.sql` from NorgannonDB by zmarotrix, GPL-3.0): Data from
  [Efficient Games](https://efficient.games) (https://github.com/JIVESCORP/eg-link-output-wowf), licensed under
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changed: only the records we lacked or had different were picked and
  converted to our database tables.
- Creature drops in `sql/custom/world/2026_11_20_99_world_forever_wowhead_drops_1120.sql` and
  `2026_11_21_50_world_forever_wowhead_dungeon_drops_1121.sql` (dungeon bosses, rares and elites): Wowhead's WoW Forever database
  (www.wowhead.com/forever), drop counts over kills from its NPC pages. Changed: written as our own loot rows with the measured chance.
- Trainer lists in `sql/custom/world/2026_11_21_54_world_forever_wowhead_trainers_1121.sql`: Wowhead's WoW Forever database
  (www.wowhead.com/forever), the spells, prices and skill levels on its trainer pages. Changed: written as our own trainer rows.
- Trying Times and Bring Back a Bang in `sql/custom/world/2026_11_22_34_world_forever_wetlands_quests_and_markers.sql`: quest records
  from [Efficient Games](https://efficient.games) (EG Link, CC BY 4.0), givers from QuestieDB's Forever traces (GPL-3.0), and the egg and
  explosives spawns and loot from Everlake's world data (buildthehomelab/wow-everlake-world-data, GPL-3.0, from Wowhead Forever map
  points). Changed: compared with our world and only what we lacked was written as ours; the map areas are drawn from our own spawns.
- Spark of Freedom in `sql/custom/world/2026_11_22_35_world_forever_spark_of_freedom_escort.sql`: quest record from Efficient Games
  (EG Link, CC BY 4.0) as Everlake's world data has it (GPL-3.0), giver and turn-in from QuestieDB's Forever traces (GPL-3.0). Changed:
  written as our rows; the escort script and path are ours.
- My Little Friends in `sql/custom/world/2026_11_30_91_world_forever_my_little_friends.sql`: quest record, objectives, texts,
  vendor item and NPC names from [Efficient Games](https://efficient.games) (EG Link, CC BY 4.0); kit contents and critter spawn spots
  from QuestieDB's Forever and Season of Discovery data (GPL-3.0). Changed: written as our rows; spawn heights read on our own maps,
  and the specimen catch is our own SmartAI.
- Missing Forever quests in `sql/custom/world/2026_12_01_30_world_forever_missing_quests_kalimdor_1.sql`: quest records, objectives,
  rewards, texts and the givers and turn-ins players met from [Efficient Games](https://efficient.games) (EG Link, CC BY 4.0); previous
  quests, exclusive pairs and object givers from QuestieDB's Forever data (GPL-3.0). Changed: written as our rows.
- French quest text in `sql/custom/world/2026_11_15_98_world_forever_quest_locale_frFR_wowhead.sql`: from Wowhead's WoW Forever
  database (www.wowhead.com/forever), French pages, collected and shared by Ashendris (Mizuka). Changed: compared with our world and
  only the fields we lacked or that differ from live were written.
- Quest givers, drops and vendor items in `sql/custom/world/2026_11_13_91_world_forever_everlake_data.sql` and
  `2026_11_15_97_world_forever_everlake_data_1115.sql`, `2026_11_16_97_world_forever_everlake_data_1116.sql`,
  `2026_11_17_97_world_forever_everlake_data_1117.sql`, `2026_11_19_98_world_forever_everlake_data_1119.sql` (with Everlake's fixes for
  Kobold Tracks, spawn heights and the Azuregos ledger) `2026_11_19_99_world_forever_everlake_writs_1119.sql` (Craftsman's Writs,
  rare drops, quest fixes) and `2026_11_20_96_world_forever_everlake_npcs_1120.sql` (creatures and objects quests need, EG Link
  templates only; fixed by `2026_11_20_98_world_forever_everlake_npcs_fix_1120.sql`) and
  `2026_11_20_97_world_forever_everlake_quests_1120.sql` (seven Forever quests),
  `2026_11_21_90_world_forever_everlake_npcs_objects_1121.sql` (creatures, objects, quest-item drops, swim fixes) and
  `2026_11_21_91_world_forever_everlake_quests_1121.sql` (Forever quests and Icy Veins turn-in texts),
  `2026_11_21_52_world_forever_everlake_quests_2_1121.sql` (six more of those quests) and
  `2026_11_21_92_world_forever_everlake_bosses_1121.sql` (Kresh, Old Serra'kis and Mana Wraith abilities) and
  `2026_11_21_93_world_forever_everlake_gossip_1121.sql` (132 gossip choices that had no option; VMaNGOS menus and conditions) and
  `2026_11_21_94_world_forever_everlake_gossip_2_1121.sql` (the last gossip choices and conversations; VMaNGOS and AzerothCore): from Everlake's world data
  ([buildthehomelab/wow-everlake-world-data](https://github.com/buildthehomelab/wow-everlake-world-data), GPL-3.0), which in turn
  credits EG Link (CC BY 4.0), Polestar forever-db, QuestieDB, ForeverDB.net (GPL-3.0), NorgannonDB by zmarotrix (GPL-3.0), Icy Veins'
  WoW Forever database (db.icy-veins.com/wow-forever) and Wowhead's WoW Forever database (www.wowhead.com/forever). Changed: compared with our world and only rows we lacked were written as ours.
- Ideas from the Everlake core (https://github.com/buildthehomelab/wow-trinitycore-everlake, GPL-2.0, a fork of this core), written
  as our own code: the hunter pet's food type taken from the client's Item table (`ObjectMgr::LoadItemTemplates`), and the hunter
  pet's wild attack speed through the client's Faster / Slower Attack passives (`ClassicPetAttackSpeed.h`), and Classic mob tagging,
  where the first player or bot to hit a mob owns it with their group (`Classic.FirstTagOwnsMob`, `Creature::SetTappedBy`, off by default).
- From the Everlake core (https://github.com/buildthehomelab/wow-trinitycore-everlake, GPL, a fork of this core), written as our
  own code: ranged weapons and wands take the ranged stat budget column (`GetRandomPropertyPoints`, ItemEnchantmentMgr.cpp).
- From the Everlake core (https://github.com/buildthehomelab/wow-trinitycore-everlake, GPL-2.0, a fork of this core), taken as
  given: a TACT key we don't hold is answered "not public" (`HotfixHandler.cpp`, Everlake 973f193b), and worldserver.conf.d files
  keep their keys with no `[section]` header or with several (`ConfigMgr::LoadAdditionalFile` and its test, Everlake db11c6d9 and
  03481268).
- Weapon chance-on-hit rates in `sql/custom/world/2026_11_06_41_world_classic_weapon_proc_every_hit.sql` and
  `2026_11_16_80_world_forever_item_proc_ppm_measured.sql` and `2026_12_12_80_world_forever_raid_weapon_proc_rates.sql`: from [wowsims/forever](https://github.com/wowsims/forever)
  (`tools/database/overrides/weapon_procs.go`), MIT licence, copyright the wowsims contributors. Only the rates were taken.
- From PlayDargoon's fork of this core (Sakhwoow/WoWForever, https://github.com/Sakhwoow/WoWForever, GPL-2.0), taken as given and
  re-committed with credit: battleground maps that outlive their battleground (`Map.cpp`, `Object.cpp`, `MovementHandler.cpp`,
  2d040b9), quest-bound loot items with full bags (`Loot.cpp`, `Player.cpp`, 2d4246b), resetting a kept dungeon copy that is still
  loaded (`InstanceLockMgr.cpp`, 636690f), and the rows in `sql/custom/world/2026_12_27_20_*.sql` (2046998) and `2026_12_27_21_*.sql`
  (958fcb3).
- ForeverBots Remote, created by Tempritscher (OxideGer): the server part of the ForeverBots Panel's inventory, gear, professions,
  camp, supply and Prepare for Adventure pages (`src/modules/PlayerbotV2/Session/AddonRemote*`, `Session/RemoteCamp.*`,
  `Session/RemotePrep.*`, `Session/RemoteSupply.*`, `Api/Remote*`, `src/server/game/Spells/ClassicCampPlacements.h`, the
  `tests/game/ClassicRemote*` tests and `src/modules/PlayerbotV2/REMOTE.md`). Contributed with permission and taken as given, with
  Oxide as the commits' author; licensed GPL-2.0-or-later like the rest of the module.
- TortoiseBotsForeverManager v1.2.0 by Sagiroth (`src/modules/PlayerbotV2/Addon/TortoiseBotsForeverManager`), MIT, taken as
  given; its LICENSE and NOTICE are in the folder.
- Raid boss loot in `sql/custom/world/2026_12_14_86_world_forever_raid_loot_wowsims_bosses.sql` and `2026_12_14_88_world_forever_raid_loot_wowsims_hyjal_1216.sql`, `2026_12_16_88_world_forever_raid_loot_wowsims_1217.sql`, `2026_12_16_89_world_forever_raid_loot_wowsims_1218.sql`, `2026_12_19_83_world_forever_barrow_umbrinoth_loot_wowsims.sql`, `2026_12_19_84_world_forever_barrow_sonya_cache_of_the_warden.sql`, `2026_12_19_85_world_forever_barrow_cache_of_the_warden_chest.sql`, `2026_12_18_82_world_forever_hyjal_valdrus_loot_wowsims_1218.sql`, `2026_12_18_83_world_forever_hyjal_valdrus_crown_on_list.sql`, `2026_12_18_89_world_forever_hyjal_council_loot_wowsims_1220.sql`, `2026_12_20_84_world_forever_hyjal_nythus_loot_wowsims_1221.sql`, `2026_12_19_88_world_forever_raid_loot_wowsims_libforeverloot_1223.sql`, `2026_12_25_85_world_forever_raid_loot_1225.sql`, `2026_12_25_89_world_forever_umbrinoth_worldbreaker_belt.sql`: which boss drops which item, from
  [wowsims/forever](https://github.com/wowsims/forever) (`tools/database/overrides/raid_boss_drops.go`), MIT licence, copyright the
  wowsims contributors. Only the boss and item ids were taken.
- Right Tusk of Umbrinoth proc rate in `sql/custom/world/2026_12_19_89_world_forever_right_tusk_of_umbrinoth_proc.sql`: 1.75 procs a
  minute against Demons, from [wowsims/forever](https://github.com/wowsims/forever) (`tools/database/overrides/spell_overrides.go`,
  `EV-0337`), MIT licence, copyright the wowsims contributors. Only the rate was taken.
- Raid boss loot in `sql/custom/world/2026_12_19_88_world_forever_raid_loot_wowsims_libforeverloot_1223.sql` and `2026_12_25_85_world_forever_raid_loot_1225.sql`: which boss drops which
  item, checked against [LibForeverLoot](https://github.com/Danpiel/LibForeverLoot) by Danpiel, MIT licence. Only the boss and item
  ids were taken.
- Hyjal Summit melee in `sql/custom/world/2026_12_18_86_world_forever_hyjal_summit_melee_before_armor.sql` and `2026_12_18_87_world_forever_hyjal_summit_exact_melee_ground_fix.sql`: boss swing medians
  and the finding that logged creature swings are before armor, from [wowsims/forever](https://github.com/wowsims/forever)
  (`docs/evidence/EV-0287` and `EV-0294`), MIT licence, copyright the wowsims contributors. Only the numbers were taken.
- Barrow Deeps melee in `sql/custom/world/2026_12_19_86_world_forever_barrow_melee_before_armor.sql`: that EG Link and Warcraft Logs
  melee is before armor, the x 1.10 full-attack-power step and Umbrinoth's swing are from [wowsims/forever](https://github.com/wowsims/forever)
  (`docs/evidence/EV-0287`, `EV-0294`, `EV-0317`), MIT licence, copyright the wowsims contributors. Only the facts were taken.
- Umbrinoth's creature id and spell timings in `sql/custom/world/2026_12_19_80_world_forever_barrow_umbrinoth_live.sql`,
  `2026_12_19_81_world_forever_barrow_umbrinoth_slash_mark_fix.sql` and the Umbrinoth spell scripts in `classic_instance_forever_raids.cpp`: from
  [wowsims/forever](https://github.com/wowsims/forever) (`docs/evidence/EV-0317-umbrinoth-tank-encounter.md`), MIT licence,
  copyright the wowsims contributors. Only the ids and timings were taken.
- Raid item levels and stat lines of build 71427 in `sql/custom/hotfixes/2026_12_13_84_hotfixes_forever_raid_items_71427_ilvl.sql`: from
  [wowsims/forever](https://github.com/wowsims/forever) (`assets/database/db.json`), MIT licence, copyright the wowsims contributors.
- Forever Combat Nameplates (`src/modules/PlayerbotV2/Addon/ForeverCombatNameplates` and the combat nameplate filter in `Player.cpp`,
  `ChatHandler.cpp`, `WorldSession.cpp` and `ViewerDependentValues.h`): contributed with permission to use it as this project's own
  work, so it is part of our own code and licensed GPL-2.0-or-later.
- LazyKey module (`src/modules/LazyKey`, the one-button rotation `.lazy`): the rules (`LazyKeyRules.h`, `LazyLockRules.h`) and
  their glue (`LazyKeyPress.cpp`, `LazyLockPress.cpp`) are Karrz's lazy keys, moved from Playerbot V2, where Karrz wrote them; none
  of it comes from agatho's PlayerbotV2. The game actions (`LazyKeyGame.cpp`: cast, swing, pet attack, trinkets, spec, power) were
  written new from a behaviour spec, modelled on core's own client handlers, in place of the Playerbot API calls, so the module
  holds no agatho code. Licensed GPL-2.0-or-later.
- The Hallow's End link for the Southshore Stink Bomb Counter in `sql/custom/world/2026_11_16_97_*.sql` and the Pledge of Adoration
  cards in `2026_11_19_98_*.sql` were checked against
  [cmangos classic-db](https://github.com/cmangos/classic-db) (GPL-3.0; only facts were checked, no rows copied).
- `sql/custom/world/2026_11_20_70_*`, `_71_*` and `_72_*` (live NPC templates, new quests, live drops): data from
  [Efficient Games](https://efficient.games) (https://github.com/JIVESCORP/eg-link-output-wowf), licensed under
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), picked and converted to our tables. Quest givers, turn-ins, classes
  and previous quests in `_71_` also from [NorgannonDB](https://github.com/zmarotrix/NorgannonDB) by zmarotrix (GPL-3.0).
- Hyjal Summit trash and boss data in `sql/custom/world/2026_12_17_80_world_forever_hyjal_summit_trash.sql` and
  `2026_12_17_81_world_forever_hyjal_summit_best_guess_fights.sql` (creature names, displays, health and difficulty values, melee
  hits, casts and the spots where players fought them): data from [Efficient Games](https://efficient.games)
  (https://github.com/JIVESCORP/eg-link-output-wowf), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
  Changed: picked, converted to our tables, and mixed with our own best-guess placements and timers.
- Hyjal Summit trash on its live spots in `sql/custom/world/2027_01_08_05_world_forever_hyjal_summit_live_trash.sql` and the hippogryph in
  `2027_01_08_06_world_forever_hyjal_summit_undergrove_bosses.sql` (spots, creature
  names, displays, health, difficulty values, melee hits and casts): data from [Efficient Games](https://efficient.games)
  (https://github.com/JIVESCORP/eg-link-output-wowf), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
  Changed: picked, converted to our tables, heights from our navmesh, own timers. Further spots and drop counts from Wowhead.
- Hyjal Summit trapdoor in `sql/custom/world/2027_01_08_07_world_forever_hyjal_summit_trapdoor.sql` (object 660993) and trash health and
  Jereman in `2027_01_08_09_world_forever_hyjal_summit_trash_health_jereman.sql` (health values, name, display): data from
  [Efficient Games](https://efficient.games) (https://github.com/JIVESCORP/eg-link-output-wowf), licensed under
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changed: picked, converted to our tables, own spots.
- Raid boss creature ids and boss loot lists for Hyjal Summit and The Barrow Deeps in
  `sql/custom/world/2026_12_10_96_world_forever_early_raids_loot_forever_db.sql` and `2026_12_10_97_world_forever_early_raids_live_boss_ids.sql`:
  Data from [ForeverDB.net](https://github.com/foreverfraddons/forever-db) (forever-db, GPL-3.0), facts only (which creature id
  drops which item ids). Changed: no code or text copied; matched against our own boss lists and written as our own rows.
- Translated quest titles, quest log text, NPC names and object names in `sql/custom/world/2026_12_27_10_*.sql` to `2026_12_27_18_*.sql`
  (one file per client language): from [QuestieDB](https://github.com/Questie/QuestieDB)'s Forever localization traces (Questie team,
  GPL-3.0), recorded from live WoW Forever clients. The Korean file and the German story texts are also Data from
  [Efficient Games](https://efficient.games) (https://github.com/JIVESCORP/eg-link-output-wowf), licensed under
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Some NPC names that have both male and female models are the classic names
  from the VMaNGOS database. Changed: only missing, placeholder or older rows are written, `<name>` is turned into `$n`, and the lines of
  a quest log are joined with `$B$B`.
- Ported from cMaNGOS mangos-classic (https://github.com/cmangos/mangos-classic, GPL-2.0), written as our own code with the
  cMaNGOS commit named in a comment: quest items counted again when one is looted, completed quests going back to incomplete
  and failed timed quests (`Player.cpp`, 7567d3b, f80e578, bafd05b), the Razorfen Downs Extinguishing the Idol event
  (`classic_razorfen_downs.cpp`, 654911e, 5beef69, 124bfea, 4bf4095), and the Classic size backfires of the shrink and
  enlarge devices (`classic_item_effects.cpp`).
- From AzerothCore (https://github.com/azerothcore/azerothcore-wotlk, GPL-2.0), written as our own code: items in the bank
  can only be moved, split or equipped with the bank open (`ItemHandler.cpp`, AzerothCore 08d517d).
- From Codeofthelich's fork of this core (https://github.com/codeofthelich/ForeverCore, GPL-2.0), taken as given with credit:
  `ChannelMgr.cpp` (ffaca03), `SpellHandler.cpp` (6a4a7c8), the priest and paladin talent fixes in
  `classic_talents_priest_paladin.cpp` (56fd5e2 and 7a2702a, from the Everlake core f81978b676 and 6af4c41eac), the
  spell power coefficient in `SpellMgr.cpp` (e417a8d, from the Everlake core 4edc23d582), and the quest fixes in
  `sql/custom/world/2026_12_21_91_*.sql`.
- From PlayDargoon's fork of this core (Sakhwoow/WoWForever, GPL-2.0), with credit: poisons and shaman
  imbues in their own weapon enchant slot (ported as our own code: `ItemDefines.h`, `Item.cpp` and
  the spell and handler files that use the slot, 03dc896; the rest taken as given), the quest windows of the dying archaeologist and Plucky Johnson
  (`classic_searing_gorge.cpp`, `classic_thousand_needles.cpp`, 18ef687), and the rows in
  `sql/custom/world/2026_12_21_90_*.sql` and `2026_12_27_22_*.sql` (e10d5e5).
- Facts (rates, timings, values, which item or creature) from [wowsims/forever](https://github.com/wowsims/forever) (MIT
  licence, copyright the wowsims contributors), named with their evidence note in each file's header or comment: in
  `sql/custom/world` and `sql/custom/hotfixes` `2026_12_25_30_*`, `2026_12_25_31_*`, `2026_12_25_32_*`, `2026_12_25_33_*`, `2026_12_25_36_*`, `2026_12_25_37_*`, 
  `2026_12_25_52_*`, `2026_12_25_53_*`, `2026_12_25_59_*`, `2026_12_25_62_*`, `2026_12_25_80_*`, `2026_12_26_72_*`, 
  `2026_12_26_81_*`, `2026_12_26_84_*`, `2026_12_26_87_*`, `2026_12_26_88_*`, `2026_12_27_23_*`, and in comments of the
  core and Classic scripts that cite an `EV-` note. Only the numbers were taken.
- Facts from [LibForeverLoot](https://github.com/Danpiel/LibForeverLoot) and
  [LibForeverQuests](https://github.com/Danpiel/LibForeverQuests) by Danpiel (MIT licence): which boss or creature drops which
  item, quest links and rewards, in `sql/custom/world` `2026_12_20_18_*`, `2026_12_25_55_*`, `2026_12_25_56_*`, `2026_12_25_63_*`, `2026_12_25_76_*`, `2026_12_26_12_*`, 
  `2026_12_26_14_*`, `2026_12_26_30_*`, `2026_12_26_63_*`. Only ids and chances were taken.
- Live WoW Forever records in `sql/custom/world`, `sql/custom/hotfixes` and `sql/custom/characters`
  `2026_12_13_53_*`, `2026_12_19_34_*`, `2026_12_19_35_*`, `2026_12_19_36_*`, `2026_12_19_38_*`, `2026_12_19_96_*`, 
  `2026_12_20_15_*`, `2026_12_20_16_*`, `2026_12_20_18_*`, `2026_12_21_55_*`, `2026_12_21_56_*`, `2026_12_21_57_*`, 
  `2026_12_21_58_*`, `2026_12_21_73_*`, `2026_12_21_74_*`, `2026_12_21_78_*`, `2026_12_21_79_*`, `2026_12_22_50_*`, 
  `2026_12_24_80_*`, `2026_12_25_19_*`, `2026_12_25_20_*`, `2026_12_25_21_*`, `2026_12_25_22_*`, `2026_12_25_23_*`, 
  `2026_12_25_24_*`, `2026_12_25_27_*`, `2026_12_25_50_*`, `2026_12_25_51_*`, `2026_12_25_54_*`, `2026_12_25_55_*`, 
  `2026_12_25_56_*`, `2026_12_25_57_*`, `2026_12_25_60_*`, `2026_12_25_61_*`, `2026_12_25_62_*`, `2026_12_25_63_*`, 
  `2026_12_25_70_*`, `2026_12_25_71_*`, `2026_12_25_72_*`, `2026_12_25_73_*`, `2026_12_25_75_*`, `2026_12_25_76_*`, 
  `2026_12_25_77_*`, `2026_12_25_79_*`, `2026_12_25_81_*`, `2026_12_25_82_*`, `2026_12_25_83_*`, `2026_12_25_84_*`, 
  `2026_12_25_88_*`, `2026_12_25_90_*`, `2026_12_26_10_*`, `2026_12_26_11_*`, `2026_12_26_12_*`, `2026_12_26_14_*`, 
  `2026_12_26_15_*`, `2026_12_26_16_*`, `2026_12_26_17_*`, `2026_12_26_18_*`, `2026_12_26_30_*`, `2026_12_26_32_*`, 
  `2026_12_26_33_*`, `2026_12_26_40_*`, `2026_12_26_41_*`, `2026_12_26_61_*`, `2026_12_26_63_*`, `2026_12_26_64_*`, 
  `2026_12_26_80_*`, `2026_12_26_85_*`, `2026_12_26_86_*`, `2026_12_26_87_*`, `2026_12_26_90_*`: Data from [Efficient Games](https://efficient.games)
  (https://github.com/JIVESCORP/eg-link-output-wowf), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
  Changed: only the records we lacked or had different were picked and converted to our database tables.
- Vanilla 1.12 rows and facts from the VMaNGOS database (https://github.com/vmangos/core, GPL-2.0), converted to our tables, in
  `sql/custom/world` `2026_12_19_35_*`, `2026_12_19_37_*`, `2026_12_19_92_*`, `2026_12_19_93_*`, `2026_12_19_94_*`, `2026_12_19_95_*`, 
  `2026_12_19_96_*`, `2026_12_20_17_*`, `2026_12_21_54_*`, `2026_12_21_75_*`, `2026_12_21_76_*`, `2026_12_21_77_*`, 
  `2026_12_21_78_*`, `2026_12_22_70_*`, `2026_12_24_80_*`, `2026_12_25_01_*`, `2026_12_25_03_*`, `2026_12_25_04_*`, 
  `2026_12_25_06_*`, `2026_12_25_08_*`, `2026_12_25_12_*`, `2026_12_25_15_*`, `2026_12_25_16_*`, `2026_12_25_17_*`, 
  `2026_12_25_18_*`, `2026_12_25_22_*`, `2026_12_25_24_*`, `2026_12_25_27_*`, `2026_12_25_36_*`, `2026_12_25_61_*`, 
  `2026_12_25_62_*`, `2026_12_25_64_*`, `2026_12_25_65_*`, `2026_12_25_66_*`, `2026_12_25_67_*`, `2026_12_25_68_*`, 
  `2026_12_25_70_*`, `2026_12_25_71_*`, `2026_12_25_77_*`, `2026_12_25_86_*`, `2026_12_25_87_*`, `2026_12_26_30_*`, 
  `2026_12_26_31_*`, `2026_12_26_32_*`, `2026_12_26_33_*`, `2026_12_26_50_*`, `2026_12_26_51_*`, `2026_12_26_62_*`, 
  `2026_12_26_70_*`, `2026_12_26_71_*`, `2026_12_26_86_*`, `2026_12_27_30_*`, `2026_12_27_31_*`.
- Facts checked against [cmangos classic-db](https://github.com/cmangos/classic-db) (GPL-3.0) and cMaNGOS (GPL-2.0) in
  `2026_12_19_37_*`, `2026_12_20_17_*`, `2026_12_25_22_*`, `2026_12_25_24_*`, `2026_12_26_61_*`, `2026_12_26_62_*`, 
  `2026_12_26_82_*`. Only facts were taken; no rows were copied.
- Facts from Everlake's world data ([buildthehomelab/wow-everlake-world-data](https://github.com/buildthehomelab/wow-everlake-world-data),
  GPL-3.0) in `2026_12_19_38_*`, `2026_12_22_50_*`, `2026_12_25_17_*`, from [NorgannonDB](https://github.com/zmarotrix/NorgannonDB) by zmarotrix (GPL-3.0)
  in `2026_12_25_19_*`, and from [QuestieDB](https://github.com/Questie/QuestieDB) (Questie team, GPL-3.0) in
  `2026_12_26_18_*`. Only facts were taken and written as our own rows.
- Drop chances, trainer and vendor lists read from Wowhead's WoW Forever database (www.wowhead.com/forever) in
  `2026_12_19_34_*`, `2026_12_19_37_*`, `2026_12_19_96_*`, `2026_12_21_55_*`, `2026_12_21_74_*`, `2026_12_21_91_*`, 
  `2026_12_22_50_*`, `2026_12_23_82_*`, `2026_12_25_21_*`, `2026_12_25_42_*`, `2026_12_25_54_*`, `2026_12_25_56_*`, 
  `2026_12_25_58_*`, `2026_12_25_83_*`, `2026_12_25_90_*`, `2026_12_26_84_*`, `2026_12_26_87_*`. Changed: written as our own rows.

## Licence of Karrz's own work

As stated under "Licence of each part" above, Karrz's own work in the bot module is licensed GPL-2.0-or-later, while files derived from agatho's PlayerbotV2, ike3/cmangos playerbots or VMaNGOS keep those projects' GPL-2.0 terms.

### Files that are Karrz's own work

```
src/modules/PlayerbotV2/Bot/Dungeon/TankStill.h
src/modules/PlayerbotV2/Bot/Gear/RaidEnchants.cpp
src/modules/PlayerbotV2/Bot/Gear/RaidEnchants.h
src/modules/PlayerbotV2/Bot/Gear/RaidLoadout.cpp
src/modules/PlayerbotV2/Bot/Gear/RaidLoadout.h
src/modules/PlayerbotV2/Bot/PlayerCraftOrder.h
src/modules/PlayerbotV2/Bot/Raid/BossWarnings.cpp
src/modules/PlayerbotV2/Bot/Raid/BossWarnings.h
src/modules/PlayerbotV2/Bot/Raid/DispelWorth.h
src/modules/PlayerbotV2/Bot/Raid/RaidEncounterData_AQ20.cpp
src/modules/PlayerbotV2/Bot/Raid/RaidEncounterData_AQ40.cpp
src/modules/PlayerbotV2/Bot/Raid/RaidEncounterData_NAXX.cpp
src/modules/PlayerbotV2/Bot/Raid/RaidEncounterData_ZG.cpp
src/modules/PlayerbotV2/Bot/Raid/RaidFightScript.cpp
src/modules/PlayerbotV2/Bot/Raid/RaidFightScript.h
src/modules/PlayerbotV2/Bot/Raid/RaidHealGroups.h
src/modules/PlayerbotV2/Bot/Raid/RaidHealSlots.h
src/modules/PlayerbotV2/Bot/Raid/RaidManaLedger.h
src/modules/PlayerbotV2/Bot/Raid/RaidMechanics_AQ40.cpp
src/modules/PlayerbotV2/Bot/Raid/RaidMechanics_Naxx.cpp
src/modules/PlayerbotV2/Bot/Raid/RaidMechanics_ZG.cpp
src/modules/PlayerbotV2/Bot/Raid/RaidReadiness.h
src/modules/PlayerbotV2/Bot/Raid/RaidRoster.h
src/modules/PlayerbotV2/Bot/Raid/ZgHakkar.h
src/modules/PlayerbotV2/Bot/World/SpreadSpot.h
src/modules/PlayerbotV2/Combat/Apl/AplPetThrottle.h
src/modules/PlayerbotV2/Combat/LazyLock.h
src/modules/PlayerbotV2/Fleet/AreaCap.h
src/modules/PlayerbotV2/Fleet/BotSize.h
src/modules/PlayerbotV2/Fleet/DayRhythm.h
src/modules/PlayerbotV2/Fleet/OwnerCatchUp.h
src/modules/PlayerbotV2/Fleet/OwnerTrail.h
src/modules/PlayerbotV2/Fleet/PetSnap.h
src/modules/PlayerbotV2/Fleet/PickupGroups.h
src/modules/PlayerbotV2/Fleet/PlayerCraftOrders.cpp
src/modules/PlayerbotV2/Fleet/PlayerCraftOrders.h
src/modules/PlayerbotV2/Fleet/PlayerWorkAreas.h
src/modules/PlayerbotV2/Fleet/QuestSiteShare.h
src/modules/PlayerbotV2/Fleet/RaidSubgroupPlan.h
src/modules/PlayerbotV2/Fleet/SoakAnchors.h
src/modules/PlayerbotV2/Fleet/StrandedWatch.h
src/modules/PlayerbotV2/Fleet/StrangerBoard.h
src/modules/PlayerbotV2/Fleet/TownGather.h
src/modules/PlayerbotV2/Fleet/TownGatherSource.h
src/modules/PlayerbotV2/Fleet/WorldLeash.h
src/modules/PlayerbotV2/Fleet/WorldPvp.h
src/modules/PlayerbotV2/Session/LazyLock.cpp
src/modules/PlayerbotV2/Session/LazyLock.h
src/server/game/Groups/BotGroupRules.h
tests/game/ClassicAreaCap.cpp
tests/game/ClassicBossWarnings.cpp
tests/game/ClassicBotGroupRules.cpp
tests/game/ClassicBotSize.cpp
tests/game/ClassicDayRhythm.cpp
tests/game/ClassicLazyLock.cpp
tests/game/ClassicOwnerCatchUp.cpp
tests/game/ClassicOwnerTrail.cpp
tests/game/ClassicPetAttackSpeed.cpp
tests/game/ClassicPetFollowSpeed.cpp
tests/game/ClassicPetSnap.cpp
tests/game/ClassicPlayerCraftOrder.cpp
tests/game/ClassicPlayerWorkAreas.cpp
tests/game/ClassicQuestSiteShare.cpp
tests/game/ClassicRaidConsumables.cpp
tests/game/ClassicRaidDispel.cpp
tests/game/ClassicRaidFightScript.cpp
tests/game/ClassicRaidHealGroups.cpp
tests/game/ClassicRaidHealSlots.cpp
tests/game/ClassicRaidLoadout.cpp
tests/game/ClassicRaidResistPotions.cpp
tests/game/ClassicRaidRoster.cpp
tests/game/ClassicRaidSubgroupPlan.cpp
tests/game/ClassicSoakAnchors.cpp
tests/game/ClassicSpreadSpot.cpp
tests/game/ClassicStrandedWatch.cpp
tests/game/ClassicStrangerBoard.cpp
tests/game/ClassicTankStill.cpp
tests/game/ClassicTownGather.cpp
tests/game/ClassicWorldPvp.cpp
tests/game/PetStayCommand.cpp
```

### Files with other contributors who agreed to GPL-2.0-or-later

```
src/modules/PlayerbotV2/Fleet/InstanceGroupCap.h: Karrz and Tempritscher (OxideGer), agreed 2026-12-03
```

Tempritscher's contributions stay credited to him under the username Tempritscher.
