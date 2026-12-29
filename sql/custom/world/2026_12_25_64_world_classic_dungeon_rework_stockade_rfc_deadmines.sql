-- Classic dungeons: The Stockade, Ragefire Chasm and the Deadmines as VMaNGOS reworked them in Nov 2026
-- (VMaNGOS core commits 917b123 Stockade, 34aeaa8 Ragefire Chasm, a28c514 Deadmines; their world DB from 2026-09-13,
-- which is what our classic import was built from, against their world DB now with all 1161 migrations).
-- What changes:
-- * The Stockade: Targorr the Dread on one of three cells and Dextren Ward on one of three (live boss kills on the
--   realm were seen at each of those cells: Targorr 81,-29 / 103,30 / 160,0; Dextren 116,123 / 155..167,112..134),
--   Bruegal 20 % on one of four spots, else a Defias Insurgent there; the bosses and the trash wander, three patrols
--   walk the corridors, every trash spot rolls its own Defias entry, one chest per wing.
-- * Ragefire Chasm: five missing spawns, troggs and the Enforcer walk their paths, the rest wander.
-- * Deadmines: random Overseer/Evoker, Taskmaster/Wizard and Pirate/Squallshaper spots, boss walks (Rhahk'Zor, Sneed's
--   Shredder, Greenskin, Cookie), boss-death patrols, ore/crate/parts pools, linked guards, locked boss doors.
-- Boss and trash spells are not in here (the casts sweep owns them). Every generated row was only written where our
-- world still had the import's value; where an earlier fix of ours changed it, ours was kept.
-- Alternative entries use our import's scheme: guid 25000000 + 4 * VMaNGOS guid + n, pool 1000000 + VMaNGOS guid.
-- New pools 48203000-48203004, spawn groups 48203900-48203902. The Defias Pirates 79289/79290 keep their entry and
-- respawn 43202: the Deadmines instance script finds the two that run to the Iron Clad Door by them.

-- 8 ([598]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20000008,25000032,25000033,25000034,25000035);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20000008,598,36,0,0,1,0,0,0,-1,0,1,-65.8746,-348.985,56.1873,2.68781,43200,0.0,0,NULL,0,'',NULL,0);
-- 111 ([598]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20000111,25000444,25000445,25000446,25000447);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20000111,598,36,0,0,1,0,0,0,-1,0,1,-60.2339,-350.185,55.9296,6.19592,43200,0.0,0,NULL,0,'',NULL,0);
-- 119 ([641]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20000119,25000476,25000477,25000478,25000479);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20000119,641,36,0,0,1,0,0,0,-1,0,1,-300.831,-493.873,49.4399,1.4796,43200,0.0,0,NULL,2,'',NULL,0);
-- 126 ([641]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20000126,25000504,25000505,25000506,25000507);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20000126,641,36,0,0,1,0,0,0,-1,0,1,-284.815,-518.513,48.5385,4.5204,43200,0.0,0,NULL,0,'',NULL,0);
-- 127 ([657, 1732]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20000127,25000508,25000509,25000510,25000511);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20000127,657,36,0,0,1,0,0,0,-1,0,1,-97.2866,-714.351,8.69282,1.44085,43200,0.0,0,NULL,2,'',NULL,0);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (25000508,1732,36,0,0,1,0,0,0,-1,0,1,-97.2866,-714.351,8.69282,1.44085,43200,0.0,0,NULL,2,'',NULL,0);
-- 568 ([11318]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20000568,25002272,25002273,25002274,25002275);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20000568,11318,389,0,0,1,0,0,0,-1,0,1,-181.661,-65.8376,-59.5157,2.30383,7200,2.0,0,NULL,1,'',NULL,0);
-- 642 ([11323]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20000642,25002568,25002569,25002570,25002571);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20000642,11323,389,0,0,1,0,0,0,-1,0,1,-334.274,216.032,-20.5413,0.296706,7200,0.0,0,NULL,0,'',NULL,0);
-- 1449 ([11319]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20001449,25005796,25005797,25005798,25005799);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20001449,11319,389,0,0,1,0,0,0,-1,0,1,-286.766,-70.4934,-60.4778,1.16064,7200,2.0,0,NULL,1,'',NULL,0);
-- 1754 ([11318]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20001754,25007016,25007017,25007018,25007019);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20001754,11318,389,0,0,1,0,0,0,-1,0,1,-157.09,3.8,-42.94,2.812,7200,0.0,0,NULL,2,'',NULL,0);
-- 1756 ([11321]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20001756,25007024,25007025,25007026,25007027);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20001756,11321,389,0,0,1,0,0,0,-1,0,1,-106.828,31.6561,-18.0723,1.2437,7200,0.0,0,NULL,2,'',NULL,0);
-- 2641 ([1696]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002641,25010564,25010565,25010566,25010567);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002641,1696,34,0,0,1,0,0,0,-1,0,1,104.329,30.2956,-26.4396,5.79617,36000,5.0,0,NULL,1,'',NULL,0);
-- 2642 ([1696]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002642,25010568,25010569,25010570,25010571);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002642,1696,34,0,0,1,0,0,0,-1,0,1,81.5282,-28.9002,-26.4396,2.81227,36000,5.0,0,NULL,1,'',NULL,0);
-- 2659 ([1663]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002659,25010636,25010637,25010638,25010639);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002659,1663,34,0,0,1,0,0,0,-1,0,1,179.046,95.3598,-33.9396,3.22548,43200,5.0,0,NULL,1,'',NULL,0);
-- 2660 ([1663]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002660,25010640,25010641,25010642,25010643);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002660,1663,34,0,0,1,0,0,0,-1,0,1,115.412,123.827,-33.8562,2.10432,43200,5.0,0,NULL,1,'',NULL,0);
-- 2661 ([1720]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002661,25010644,25010645,25010646,25010647);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002661,1720,34,0,0,1,0,0,0,-1,0,1,116.88,67.0619,-34.7729,0.383972,43200,0.0,0,NULL,0,'',NULL,0);
-- 2662 ([1720]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002662,25010648,25010649,25010650,25010651);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002662,1720,34,0,0,1,0,0,0,-1,0,1,98.8619,-43.2932,-34.7729,0.191986,43200,0.0,0,NULL,0,'',NULL,0);
-- 2663 ([1720]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002663,25010652,25010653,25010654,25010655);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002663,1720,34,0,0,1,0,0,0,-1,0,1,157.306,-42.5939,-34.7729,3.50811,43200,0.0,0,NULL,0,'',NULL,0);
-- 2664 ([1715]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002664,25010656,25010657,25010658,25010659);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002664,1715,34,0,0,1,0,0,0,-1,0,1,160.051,45.709,-34.7729,3.36849,43200,0.0,0,NULL,0,'',NULL,0);
-- 2665 ([1715]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002665,25010660,25010661,25010662,25010663);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002665,1715,34,0,0,1,0,0,0,-1,0,1,116.88,67.0619,-34.7729,0.383972,43200,0.0,0,NULL,0,'',NULL,0);
-- 2666 ([1715]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002666,25010664,25010665,25010666,25010667);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002666,1715,34,0,0,1,0,0,0,-1,0,1,98.8619,-43.2932,-34.7729,0.191986,43200,0.0,0,NULL,0,'',NULL,0);
-- 2667 ([1715]) new spawn
DELETE FROM `creature` WHERE `guid` IN (20002667,25010668,25010669,25010670,25010671);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (20002667,1715,34,0,0,1,0,0,0,-1,0,1,157.306,-42.5939,-34.7729,3.50811,43200,0.0,0,NULL,0,'',NULL,0);
-- 43580 [11319] -> [11319]
UPDATE `creature` SET `position_x`=-142.207, `position_y`=-19.379, `position_z`=-54.859, `orientation`=1.45697 WHERE `guid`=20043580;
-- 48640 [11318] -> [11318]
UPDATE `creature` SET `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20048640;
-- 48644 [11517] -> [11517]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048644;
-- 48645 [11318] -> [11318]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048645;
-- 48663 ([11318]) removed by the rework
DELETE FROM `creature` WHERE `guid` IN (20048663,25194652,25194653,25194654,25194655);
DELETE FROM `creature_addon` WHERE `guid` IN (20048663,25194652,25194653,25194654,25194655);
DELETE FROM `creature_formations` WHERE `memberGUID` IN (20048663,25194652,25194653,25194654,25194655) OR `leaderGUID` IN (20048663,25194652,25194653,25194654,25194655);
DELETE FROM `linked_respawn` WHERE `guid` IN (20048663,25194652,25194653,25194654,25194655) OR `linkedGuid` IN (20048663,25194652,25194653,25194654,25194655);
DELETE FROM `pool_members` WHERE (`type`=0 AND `spawnId` IN (20048663,25194652,25194653,25194654,25194655)) OR (`type`=2 AND `spawnId`=1048663) OR `poolSpawnId`=1048663;
DELETE FROM `pool_template` WHERE `entry`=1048663;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800486630;
DELETE FROM `waypoint_path` WHERE `PathId`=800486630;
-- 48669 [11319] -> [11318]
UPDATE `creature` SET `id`=11318 WHERE `guid`=20048669;
DELETE FROM `creature` WHERE `guid` IN (25194676,25194677,25194678,25194679);
DELETE FROM `creature_addon` WHERE `guid` IN (25194676,25194677,25194678,25194679);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25194676,25194677,25194678,25194679);
-- 48675 [11320] -> [11320]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048675;
-- 48689 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048689;
-- 48690 [11323] -> [11323]
UPDATE `creature` SET `MovementType`=0 WHERE `guid`=20048690;
-- 48693 [11324] -> [11324]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048693;
-- 48698 [11321] -> [11321]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048698;
-- 48703 [11323] -> [11323]
UPDATE `creature` SET `wander_distance`=0.0, `MovementType`=0 WHERE `guid`=20048703;
-- 48705 [11322] -> [11322]
UPDATE `creature` SET `position_x`=-265.208, `position_y`=100.599, `position_z`=-24.9443, `orientation`=2.75762 WHERE `guid`=20048705;
-- 48706 [11520] -> [11520]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048706;
-- 48707 [11323] -> [11323]
UPDATE `creature` SET `position_x`=-247.37, `position_y`=140.41, `position_z`=-18.69, `orientation`=4.293 WHERE `guid`=20048707;
-- 48709 [11324] -> [11324]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048709;
-- 48710 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048710;
-- 48716 [11324] -> [11324]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048716;
-- 48717 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048717;
-- 48722 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048722;
-- 48724 [11324] -> [11324]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048724;
-- 48726 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0 WHERE `guid`=20048726;
-- 48727 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0 WHERE `guid`=20048727;
-- 48733 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0 WHERE `guid`=20048733;
-- 48734 [11322] -> [11322]
UPDATE `creature` SET `position_x`=-369.555, `position_y`=261.144, `position_z`=-4.97183, `orientation`=4.0072, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048734;
-- 48735 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048735;
-- 48736 [11324] -> [11324]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048736;
-- 48738 [11324] -> [11324]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048738;
-- 48743 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048743;
-- 48746 [11322] -> [11322]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20048746;
-- 79035 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079035;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079035;
DELETE FROM `creature` WHERE `guid` IN (25316140,25316141,25316142,25316143);
DELETE FROM `creature_addon` WHERE `guid` IN (25316140,25316141,25316142,25316143);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316140,25316141,25316142,25316143);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316140,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079035;
-- 79036 [1706] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079036;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079036;
DELETE FROM `creature` WHERE `guid` IN (25316144,25316145,25316146,25316147);
DELETE FROM `creature_addon` WHERE `guid` IN (25316144,25316145,25316146,25316147);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316144,25316145,25316146,25316147);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316144,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079036;
-- 79037 [1715] -> [1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079037;
-- 79038 [1715] -> [1715]
UPDATE `creature` SET `position_x`=128.395, `position_y`=-36.2513, `position_z`=-33.9396, `orientation`=0.139626, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079038;
-- 79039 [1711] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079039;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079039;
DELETE FROM `creature` WHERE `guid` IN (25316156,25316157,25316158,25316159);
DELETE FROM `creature_addon` WHERE `guid` IN (25316156,25316157,25316158,25316159);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316156,25316157,25316158,25316159);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316156,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079039;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316157,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079039;
-- 79040 [1715] -> [1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079040;
-- 79041 [1708] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079041;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079041;
DELETE FROM `creature` WHERE `guid` IN (25316164,25316165,25316166,25316167);
DELETE FROM `creature_addon` WHERE `guid` IN (25316164,25316165,25316166,25316167);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316164,25316165,25316166,25316167);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316164,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079041;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316165,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079041;
-- 79042 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079042;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079042;
DELETE FROM `creature` WHERE `guid` IN (25316168,25316169,25316170,25316171);
DELETE FROM `creature_addon` WHERE `guid` IN (25316168,25316169,25316170,25316171);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316168,25316169,25316170,25316171);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316168,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079042;
-- 79043 [1706] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079043;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079043;
DELETE FROM `creature` WHERE `guid` IN (25316172,25316173,25316174,25316175);
DELETE FROM `creature_addon` WHERE `guid` IN (25316172,25316173,25316174,25316175);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316172,25316173,25316174,25316175);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316172,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079043;
-- 79044 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079044;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079044;
DELETE FROM `creature` WHERE `guid` IN (25316176,25316177,25316178,25316179);
DELETE FROM `creature_addon` WHERE `guid` IN (25316176,25316177,25316178,25316179);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316176,25316177,25316178,25316179);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316176,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079044;
-- 79045 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079045;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079045;
DELETE FROM `creature` WHERE `guid` IN (25316180,25316181,25316182,25316183);
DELETE FROM `creature_addon` WHERE `guid` IN (25316180,25316181,25316182,25316183);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316180,25316181,25316182,25316183);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316180,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079045;
-- 79046 [1706] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079046;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079046;
DELETE FROM `creature` WHERE `guid` IN (25316184,25316185,25316186,25316187);
DELETE FROM `creature_addon` WHERE `guid` IN (25316184,25316185,25316186,25316187);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316184,25316185,25316186,25316187);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316184,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079046;
-- 79047 [1711] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079047;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079047;
DELETE FROM `creature` WHERE `guid` IN (25316188,25316189,25316190,25316191);
DELETE FROM `creature_addon` WHERE `guid` IN (25316188,25316189,25316190,25316191);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316188,25316189,25316190,25316191);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316188,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079047;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316189,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079047;
-- 79048 [1706] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079048;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079048;
DELETE FROM `creature` WHERE `guid` IN (25316192,25316193,25316194,25316195);
DELETE FROM `creature_addon` WHERE `guid` IN (25316192,25316193,25316194,25316195);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316192,25316193,25316194,25316195);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316192,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079048;
-- 79049 [1715] -> [1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079049;
-- 79050 [1706, 1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079050;
UPDATE `creature` `a` JOIN `creature` `m` ON `m`.`guid`=20079050 SET `a`.`position_x`=`m`.`position_x`, `a`.`position_y`=`m`.`position_y`, `a`.`position_z`=`m`.`position_z`, `a`.`orientation`=`m`.`orientation`, `a`.`spawntimesecs`=`m`.`spawntimesecs`, `a`.`wander_distance`=`m`.`wander_distance`, `a`.`MovementType`=`m`.`MovementType` WHERE `a`.`guid` IN (25316200,25316201,25316202,25316203);
-- 79051 [1707] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079051;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079051;
DELETE FROM `creature` WHERE `guid` IN (25316204,25316205,25316206,25316207);
DELETE FROM `creature_addon` WHERE `guid` IN (25316204,25316205,25316206,25316207);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316204,25316205,25316206,25316207);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316204,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079051;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316205,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079051;
-- 79052 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079052;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079052;
DELETE FROM `creature` WHERE `guid` IN (25316208,25316209,25316210,25316211);
DELETE FROM `creature_addon` WHERE `guid` IN (25316208,25316209,25316210,25316211);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316208,25316209,25316210,25316211);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316208,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079052;
-- 79053 [1711] -> [1708, 1711]
UPDATE `creature` SET `position_x`=129.198, `position_y`=25.9958, `position_z`=-30.883, `orientation`=1.50148, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079053;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079053;
DELETE FROM `creature` WHERE `guid` IN (25316212,25316213,25316214,25316215);
DELETE FROM `creature_addon` WHERE `guid` IN (25316212,25316213,25316214,25316215);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316212,25316213,25316214,25316215);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316212,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079053;
-- 79054 [1708] -> [1708, 1711]
UPDATE `creature` SET `position_x`=75.4996, `position_y`=0.029221, `position_z`=-25.6062, `orientation`=3.49974, `MovementType`=2 WHERE `guid`=20079054;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079054;
DELETE FROM `creature` WHERE `guid` IN (25316216,25316217,25316218,25316219);
DELETE FROM `creature_addon` WHERE `guid` IN (25316216,25316217,25316218,25316219);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316216,25316217,25316218,25316219);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316216,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079054;
-- 79055 [1706] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079055;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079055;
DELETE FROM `creature` WHERE `guid` IN (25316220,25316221,25316222,25316223);
DELETE FROM `creature_addon` WHERE `guid` IN (25316220,25316221,25316222,25316223);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316220,25316221,25316222,25316223);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316220,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079055;
-- 79056 [1706] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079056;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079056;
DELETE FROM `creature` WHERE `guid` IN (25316224,25316225,25316226,25316227);
DELETE FROM `creature_addon` WHERE `guid` IN (25316224,25316225,25316226,25316227);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316224,25316225,25316226,25316227);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316224,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079056;
-- 79057 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079057;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079057;
DELETE FROM `creature` WHERE `guid` IN (25316228,25316229,25316230,25316231);
DELETE FROM `creature_addon` WHERE `guid` IN (25316228,25316229,25316230,25316231);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316228,25316229,25316230,25316231);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316228,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079057;
-- 79058 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079058;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079058;
DELETE FROM `creature` WHERE `guid` IN (25316232,25316233,25316234,25316235);
DELETE FROM `creature_addon` WHERE `guid` IN (25316232,25316233,25316234,25316235);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316232,25316233,25316234,25316235);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316232,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079058;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316233,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079058;
-- 79059 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079059;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079059;
DELETE FROM `creature` WHERE `guid` IN (25316236,25316237,25316238,25316239);
DELETE FROM `creature_addon` WHERE `guid` IN (25316236,25316237,25316238,25316239);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316236,25316237,25316238,25316239);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316236,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079059;
-- 79060 [1707] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079060;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079060;
DELETE FROM `creature` WHERE `guid` IN (25316240,25316241,25316242,25316243);
DELETE FROM `creature_addon` WHERE `guid` IN (25316240,25316241,25316242,25316243);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316240,25316241,25316242,25316243);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316240,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079060;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316241,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079060;
-- 79061 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079061;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079061;
DELETE FROM `creature` WHERE `guid` IN (25316244,25316245,25316246,25316247);
DELETE FROM `creature_addon` WHERE `guid` IN (25316244,25316245,25316246,25316247);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316244,25316245,25316246,25316247);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316244,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079061;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316245,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079061;
-- 79062 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079062;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079062;
DELETE FROM `creature` WHERE `guid` IN (25316248,25316249,25316250,25316251);
DELETE FROM `creature_addon` WHERE `guid` IN (25316248,25316249,25316250,25316251);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316248,25316249,25316250,25316251);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316248,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079062;
-- 79063 [1711] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079063;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079063;
DELETE FROM `creature` WHERE `guid` IN (25316252,25316253,25316254,25316255);
DELETE FROM `creature_addon` WHERE `guid` IN (25316252,25316253,25316254,25316255);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316252,25316253,25316254,25316255);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316252,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079063;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316253,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079063;
-- 79064 [1706] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079064;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079064;
DELETE FROM `creature` WHERE `guid` IN (25316256,25316257,25316258,25316259);
DELETE FROM `creature_addon` WHERE `guid` IN (25316256,25316257,25316258,25316259);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316256,25316257,25316258,25316259);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316256,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079064;
-- 79065 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079065;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079065;
DELETE FROM `creature` WHERE `guid` IN (25316260,25316261,25316262,25316263);
DELETE FROM `creature_addon` WHERE `guid` IN (25316260,25316261,25316262,25316263);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316260,25316261,25316262,25316263);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316260,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079065;
-- 79066 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079066;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079066;
DELETE FROM `creature` WHERE `guid` IN (25316264,25316265,25316266,25316267);
DELETE FROM `creature_addon` WHERE `guid` IN (25316264,25316265,25316266,25316267);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316264,25316265,25316266,25316267);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316264,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079066;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316265,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079066;
-- 79067 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079067;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079067;
DELETE FROM `creature` WHERE `guid` IN (25316268,25316269,25316270,25316271);
DELETE FROM `creature_addon` WHERE `guid` IN (25316268,25316269,25316270,25316271);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316268,25316269,25316270,25316271);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316268,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079067;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316269,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079067;
-- 79068 [1706] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079068;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079068;
DELETE FROM `creature` WHERE `guid` IN (25316272,25316273,25316274,25316275);
DELETE FROM `creature_addon` WHERE `guid` IN (25316272,25316273,25316274,25316275);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316272,25316273,25316274,25316275);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316272,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079068;
-- 79069 [1708] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079069;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079069;
DELETE FROM `creature` WHERE `guid` IN (25316276,25316277,25316278,25316279);
DELETE FROM `creature_addon` WHERE `guid` IN (25316276,25316277,25316278,25316279);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316276,25316277,25316278,25316279);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316276,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079069;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316277,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079069;
-- 79070 [1711] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079070;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079070;
DELETE FROM `creature` WHERE `guid` IN (25316280,25316281,25316282,25316283);
DELETE FROM `creature_addon` WHERE `guid` IN (25316280,25316281,25316282,25316283);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316280,25316281,25316282,25316283);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316280,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079070;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316281,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079070;
-- 79071 [1711] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079071;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079071;
DELETE FROM `creature` WHERE `guid` IN (25316284,25316285,25316286,25316287);
DELETE FROM `creature_addon` WHERE `guid` IN (25316284,25316285,25316286,25316287);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316284,25316285,25316286,25316287);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316284,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079071;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316285,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079071;
-- 79072 [1708] -> [1708, 1711]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079072;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079072;
DELETE FROM `creature` WHERE `guid` IN (25316288,25316289,25316290,25316291);
DELETE FROM `creature_addon` WHERE `guid` IN (25316288,25316289,25316290,25316291);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316288,25316289,25316290,25316291);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316288,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079072;
-- 79073 [1707] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079073;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079073;
DELETE FROM `creature` WHERE `guid` IN (25316292,25316293,25316294,25316295);
DELETE FROM `creature_addon` WHERE `guid` IN (25316292,25316293,25316294,25316295);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316292,25316293,25316294,25316295);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316292,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079073;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316293,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079073;
-- 79074 [1711] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079074;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079074;
DELETE FROM `creature` WHERE `guid` IN (25316296,25316297,25316298,25316299);
DELETE FROM `creature_addon` WHERE `guid` IN (25316296,25316297,25316298,25316299);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316296,25316297,25316298,25316299);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316296,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079074;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316297,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079074;
-- 79075 [1711] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079075;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079075;
DELETE FROM `creature` WHERE `guid` IN (25316300,25316301,25316302,25316303);
DELETE FROM `creature_addon` WHERE `guid` IN (25316300,25316301,25316302,25316303);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316300,25316301,25316302,25316303);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316300,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079075;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316301,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079075;
-- 79076 [1708] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079076;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079076;
DELETE FROM `creature` WHERE `guid` IN (25316304,25316305,25316306,25316307);
DELETE FROM `creature_addon` WHERE `guid` IN (25316304,25316305,25316306,25316307);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316304,25316305,25316306,25316307);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316304,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079076;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316305,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079076;
-- 79077 [1715] -> [1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079077;
-- 79078 [1711] -> [1708, 1711]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079078;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079078;
DELETE FROM `creature` WHERE `guid` IN (25316312,25316313,25316314,25316315);
DELETE FROM `creature_addon` WHERE `guid` IN (25316312,25316313,25316314,25316315);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316312,25316313,25316314,25316315);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316312,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079078;
-- 79079 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079079;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079079;
DELETE FROM `creature` WHERE `guid` IN (25316316,25316317,25316318,25316319);
DELETE FROM `creature_addon` WHERE `guid` IN (25316316,25316317,25316318,25316319);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316316,25316317,25316318,25316319);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316316,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079079;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316317,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079079;
-- 79080 [1706, 1708] -> [1706, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079080;
UPDATE `creature` `a` JOIN `creature` `m` ON `m`.`guid`=20079080 SET `a`.`position_x`=`m`.`position_x`, `a`.`position_y`=`m`.`position_y`, `a`.`position_z`=`m`.`position_z`, `a`.`orientation`=`m`.`orientation`, `a`.`spawntimesecs`=`m`.`spawntimesecs`, `a`.`wander_distance`=`m`.`wander_distance`, `a`.`MovementType`=`m`.`MovementType` WHERE `a`.`guid` IN (25316320,25316321,25316322,25316323);
-- 79081 [1707] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079081;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079081;
DELETE FROM `creature` WHERE `guid` IN (25316324,25316325,25316326,25316327);
DELETE FROM `creature_addon` WHERE `guid` IN (25316324,25316325,25316326,25316327);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316324,25316325,25316326,25316327);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316324,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079081;
-- 79082 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079082;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079082;
DELETE FROM `creature` WHERE `guid` IN (25316328,25316329,25316330,25316331);
DELETE FROM `creature_addon` WHERE `guid` IN (25316328,25316329,25316330,25316331);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316328,25316329,25316330,25316331);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316328,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079082;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316329,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079082;
-- 79083 [1706] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079083;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079083;
DELETE FROM `creature` WHERE `guid` IN (25316332,25316333,25316334,25316335);
DELETE FROM `creature_addon` WHERE `guid` IN (25316332,25316333,25316334,25316335);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316332,25316333,25316334,25316335);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316332,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079083;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316333,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079083;
-- 79084 [1708] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079084;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079084;
DELETE FROM `creature` WHERE `guid` IN (25316336,25316337,25316338,25316339);
DELETE FROM `creature_addon` WHERE `guid` IN (25316336,25316337,25316338,25316339);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316336,25316337,25316338,25316339);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316336,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079084;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316337,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079084;
-- 79085 [1715] -> [1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079085;
-- 79086 [1706] -> [1706, 1707]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079086;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079086;
DELETE FROM `creature` WHERE `guid` IN (25316344,25316345,25316346,25316347);
DELETE FROM `creature_addon` WHERE `guid` IN (25316344,25316345,25316346,25316347);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316344,25316345,25316346,25316347);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316344,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079086;
-- 79087 [1707] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079087;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079087;
DELETE FROM `creature` WHERE `guid` IN (25316348,25316349,25316350,25316351);
DELETE FROM `creature_addon` WHERE `guid` IN (25316348,25316349,25316350,25316351);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316348,25316349,25316350,25316351);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316348,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079087;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316349,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079087;
-- 79088 [1666] -> [1666]
UPDATE `creature` SET `position_x`=143.8, `position_y`=-68.93, `position_z`=-34.8562, `orientation`=4.49228, `wander_distance`=5.0, `MovementType`=1 WHERE `guid`=20079088;
-- 79089 [1711] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079089;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079089;
DELETE FROM `creature` WHERE `guid` IN (25316356,25316357,25316358,25316359);
DELETE FROM `creature_addon` WHERE `guid` IN (25316356,25316357,25316358,25316359);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316356,25316357,25316358,25316359);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316356,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079089;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316357,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079089;
-- 79091 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079091;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079091;
DELETE FROM `creature` WHERE `guid` IN (25316364,25316365,25316366,25316367);
DELETE FROM `creature_addon` WHERE `guid` IN (25316364,25316365,25316366,25316367);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316364,25316365,25316366,25316367);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316364,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079091;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316365,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079091;
-- 79092 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079092;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079092;
DELETE FROM `creature` WHERE `guid` IN (25316368,25316369,25316370,25316371);
DELETE FROM `creature_addon` WHERE `guid` IN (25316368,25316369,25316370,25316371);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316368,25316369,25316370,25316371);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316368,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079092;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316369,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079092;
-- 79093 [1707] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079093;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079093;
DELETE FROM `creature` WHERE `guid` IN (25316372,25316373,25316374,25316375);
DELETE FROM `creature_addon` WHERE `guid` IN (25316372,25316373,25316374,25316375);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316372,25316373,25316374,25316375);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316372,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079093;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316373,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079093;
-- 79094 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079094;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079094;
DELETE FROM `creature` WHERE `guid` IN (25316376,25316377,25316378,25316379);
DELETE FROM `creature_addon` WHERE `guid` IN (25316376,25316377,25316378,25316379);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316376,25316377,25316378,25316379);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316376,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079094;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316377,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079094;
-- 79095 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079095;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079095;
DELETE FROM `creature` WHERE `guid` IN (25316380,25316381,25316382,25316383);
DELETE FROM `creature_addon` WHERE `guid` IN (25316380,25316381,25316382,25316383);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316380,25316381,25316382,25316383);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316380,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079095;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316381,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079095;
-- 79096 [1706] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079096;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079096;
DELETE FROM `creature` WHERE `guid` IN (25316384,25316385,25316386,25316387);
DELETE FROM `creature_addon` WHERE `guid` IN (25316384,25316385,25316386,25316387);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316384,25316385,25316386,25316387);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316384,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079096;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316385,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079096;
-- 79097 [1708] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079097;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079097;
DELETE FROM `creature` WHERE `guid` IN (25316388,25316389,25316390,25316391);
DELETE FROM `creature_addon` WHERE `guid` IN (25316388,25316389,25316390,25316391);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316388,25316389,25316390,25316391);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316388,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079097;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316389,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079097;
-- 79100 [1708] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079100;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079100;
DELETE FROM `creature` WHERE `guid` IN (25316400,25316401,25316402,25316403);
DELETE FROM `creature_addon` WHERE `guid` IN (25316400,25316401,25316402,25316403);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316400,25316401,25316402,25316403);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316400,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079100;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316401,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079100;
-- 79102 [1707] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079102;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079102;
DELETE FROM `creature` WHERE `guid` IN (25316408,25316409,25316410,25316411);
DELETE FROM `creature_addon` WHERE `guid` IN (25316408,25316409,25316410,25316411);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316408,25316409,25316410,25316411);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316408,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079102;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316409,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079102;
-- 79103 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079103;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079103;
DELETE FROM `creature` WHERE `guid` IN (25316412,25316413,25316414,25316415);
DELETE FROM `creature_addon` WHERE `guid` IN (25316412,25316413,25316414,25316415);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316412,25316413,25316414,25316415);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316412,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079103;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316413,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079103;
-- 79104 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079104;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079104;
DELETE FROM `creature` WHERE `guid` IN (25316416,25316417,25316418,25316419);
DELETE FROM `creature_addon` WHERE `guid` IN (25316416,25316417,25316418,25316419);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316416,25316417,25316418,25316419);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316416,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079104;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316417,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079104;
-- 79105 [1708] -> [1706, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079105;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079105;
DELETE FROM `creature` WHERE `guid` IN (25316420,25316421,25316422,25316423);
DELETE FROM `creature_addon` WHERE `guid` IN (25316420,25316421,25316422,25316423);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316420,25316421,25316422,25316423);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316420,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079105;
-- 79106 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079106;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079106;
DELETE FROM `creature` WHERE `guid` IN (25316424,25316425,25316426,25316427);
DELETE FROM `creature_addon` WHERE `guid` IN (25316424,25316425,25316426,25316427);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316424,25316425,25316426,25316427);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316424,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079106;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316425,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079106;
-- 79107 [1707] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079107;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079107;
DELETE FROM `creature` WHERE `guid` IN (25316428,25316429,25316430,25316431);
DELETE FROM `creature_addon` WHERE `guid` IN (25316428,25316429,25316430,25316431);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316428,25316429,25316430,25316431);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316428,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079107;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316429,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079107;
-- 79108 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079108;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079108;
DELETE FROM `creature` WHERE `guid` IN (25316432,25316433,25316434,25316435);
DELETE FROM `creature_addon` WHERE `guid` IN (25316432,25316433,25316434,25316435);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316432,25316433,25316434,25316435);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316432,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079108;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316433,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079108;
-- 79109 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079109;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079109;
DELETE FROM `creature` WHERE `guid` IN (25316436,25316437,25316438,25316439);
DELETE FROM `creature_addon` WHERE `guid` IN (25316436,25316437,25316438,25316439);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316436,25316437,25316438,25316439);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316436,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079109;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316437,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079109;
-- 79110 [1708] -> [1706, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079110;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079110;
DELETE FROM `creature` WHERE `guid` IN (25316440,25316441,25316442,25316443);
DELETE FROM `creature_addon` WHERE `guid` IN (25316440,25316441,25316442,25316443);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316440,25316441,25316442,25316443);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316440,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079110;
-- 79111 [1706] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079111;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079111;
DELETE FROM `creature` WHERE `guid` IN (25316444,25316445,25316446,25316447);
DELETE FROM `creature_addon` WHERE `guid` IN (25316444,25316445,25316446,25316447);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316444,25316445,25316446,25316447);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316444,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079111;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316445,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079111;
-- 79112 [1707] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079112;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079112;
DELETE FROM `creature` WHERE `guid` IN (25316448,25316449,25316450,25316451);
DELETE FROM `creature_addon` WHERE `guid` IN (25316448,25316449,25316450,25316451);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316448,25316449,25316450,25316451);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316448,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079112;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316449,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079112;
-- 79113 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079113;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079113;
DELETE FROM `creature` WHERE `guid` IN (25316452,25316453,25316454,25316455);
DELETE FROM `creature_addon` WHERE `guid` IN (25316452,25316453,25316454,25316455);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316452,25316453,25316454,25316455);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316452,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079113;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316453,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079113;
-- 79114 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079114;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079114;
DELETE FROM `creature` WHERE `guid` IN (25316456,25316457,25316458,25316459);
DELETE FROM `creature_addon` WHERE `guid` IN (25316456,25316457,25316458,25316459);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316456,25316457,25316458,25316459);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316456,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079114;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316457,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079114;
-- 79115 [1706] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079115;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079115;
DELETE FROM `creature` WHERE `guid` IN (25316460,25316461,25316462,25316463);
DELETE FROM `creature_addon` WHERE `guid` IN (25316460,25316461,25316462,25316463);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316460,25316461,25316462,25316463);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316460,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079115;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316461,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079115;
-- 79116 [1663] -> [1663]
UPDATE `creature` SET `wander_distance`=5.0, `MovementType`=1 WHERE `guid`=20079116;
-- 79117 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079117;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079117;
DELETE FROM `creature` WHERE `guid` IN (25316468,25316469,25316470,25316471);
DELETE FROM `creature_addon` WHERE `guid` IN (25316468,25316469,25316470,25316471);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316468,25316469,25316470,25316471);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316468,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079117;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316469,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079117;
-- 79118 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079118;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079118;
DELETE FROM `creature` WHERE `guid` IN (25316472,25316473,25316474,25316475);
DELETE FROM `creature_addon` WHERE `guid` IN (25316472,25316473,25316474,25316475);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316472,25316473,25316474,25316475);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316472,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079118;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316473,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079118;
-- 79119 [1708] -> [1706, 1707, 1708]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079119;
UPDATE `creature` SET `id`=1706 WHERE `guid`=20079119;
DELETE FROM `creature` WHERE `guid` IN (25316476,25316477,25316478,25316479);
DELETE FROM `creature_addon` WHERE `guid` IN (25316476,25316477,25316478,25316479);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316476,25316477,25316478,25316479);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316476,1707,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079119;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316477,1708,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079119;
-- 79120 [1711] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079120;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079120;
DELETE FROM `creature` WHERE `guid` IN (25316480,25316481,25316482,25316483);
DELETE FROM `creature_addon` WHERE `guid` IN (25316480,25316481,25316482,25316483);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316480,25316481,25316482,25316483);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316480,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079120;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316481,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079120;
-- 79121 [1715] -> [1715]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079121;
-- 79122 [1708] -> [1708, 1711, 1715]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079122;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079122;
DELETE FROM `creature` WHERE `guid` IN (25316488,25316489,25316490,25316491);
DELETE FROM `creature_addon` WHERE `guid` IN (25316488,25316489,25316490,25316491);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316488,25316489,25316490,25316491);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316488,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079122;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316489,1715,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079122;
-- 79123 [1708] -> [1708, 1711]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079123;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079123;
DELETE FROM `creature` WHERE `guid` IN (25316492,25316493,25316494,25316495);
DELETE FROM `creature_addon` WHERE `guid` IN (25316492,25316493,25316494,25316495);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316492,25316493,25316494,25316495);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316492,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079123;
-- 79124 [1716] -> [1716]
UPDATE `creature` SET `position_x`=92.0066, `position_y`=-134.439, `position_z`=-33.9396, `orientation`=1.36279, `wander_distance`=7.0, `MovementType`=1 WHERE `guid`=20079124;
-- 79125 [1715] -> [1715]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079125;
-- 79126 [1711] -> [1708, 1711]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079126;
UPDATE `creature` SET `id`=1708 WHERE `guid`=20079126;
DELETE FROM `creature` WHERE `guid` IN (25316504,25316505,25316506,25316507);
DELETE FROM `creature_addon` WHERE `guid` IN (25316504,25316505,25316506,25316507);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316504,25316505,25316506,25316507);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316504,1711,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079126;
-- 79132 [4075] -> [4075]
UPDATE `creature` SET `position_x`=-94.6634, `position_y`=-403.933, `position_z`=57.5862, `orientation`=0.505054, `spawntimesecs`=420, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079132;
-- 79138 [1729] -> [634, 1729]
UPDATE `creature` SET `position_x`=-56.6421, `position_y`=-376.924, `position_z`=54.2363, `orientation`=5.91667 WHERE `guid`=20079138;
UPDATE `creature` SET `id`=634 WHERE `guid`=20079138;
DELETE FROM `creature` WHERE `guid` IN (25316552,25316553,25316554,25316555);
DELETE FROM `creature_addon` WHERE `guid` IN (25316552,25316553,25316554,25316555);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316552,25316553,25316554,25316555);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316552,1729,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079138;
-- 79139 [1729] -> [634, 1729]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079139;
UPDATE `creature` SET `id`=634 WHERE `guid`=20079139;
DELETE FROM `creature` WHERE `guid` IN (25316556,25316557,25316558,25316559);
DELETE FROM `creature_addon` WHERE `guid` IN (25316556,25316557,25316558,25316559);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316556,25316557,25316558,25316559);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316556,1729,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079139;
-- 79141 [4075] -> [4075]
UPDATE `creature` SET `spawntimesecs`=420, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079141;
-- 79144 [598] -> [598]
UPDATE `creature` SET `MovementType`=0 WHERE `guid`=20079144;
-- 79147 [1729] -> [634, 1729]
UPDATE `creature` SET `position_x`=-86.5816, `position_y`=-376.203, `position_z`=57.2615, `orientation`=0.820305 WHERE `guid`=20079147;
UPDATE `creature` SET `id`=634 WHERE `guid`=20079147;
DELETE FROM `creature` WHERE `guid` IN (25316588,25316589,25316590,25316591);
DELETE FROM `creature_addon` WHERE `guid` IN (25316588,25316589,25316590,25316591);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316588,25316589,25316590,25316591);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316588,1729,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079147;
-- 79151 [634] -> [634, 1729]
UPDATE `creature` SET `position_x`=-102.589, `position_y`=-395.528, `position_z`=58.1602, `orientation`=3.71755, `spawntimesecs`=43200, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079151;
UPDATE `creature` SET `id`=634 WHERE `guid`=20079151;
DELETE FROM `creature` WHERE `guid` IN (25316604,25316605,25316606,25316607);
DELETE FROM `creature_addon` WHERE `guid` IN (25316604,25316605,25316606,25316607);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316604,25316605,25316606,25316607);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316604,1729,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079151;
-- 79152 [634] -> [634, 1729]
UPDATE `creature` SET `position_x`=-116.775, `position_y`=-444.119, `position_z`=54.7599, `orientation`=3.735 WHERE `guid`=20079152;
UPDATE `creature` SET `id`=634 WHERE `guid`=20079152;
DELETE FROM `creature` WHERE `guid` IN (25316608,25316609,25316610,25316611);
DELETE FROM `creature_addon` WHERE `guid` IN (25316608,25316609,25316610,25316611);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316608,25316609,25316610,25316611);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316608,1729,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079152;
-- 79153 [4075] -> [4075]
UPDATE `creature` SET `position_x`=-137.211, `position_y`=-415.714, `position_z`=58.8877, `orientation`=5.55015, `spawntimesecs`=420, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079153;
-- 79165 [1725] -> [1725]
UPDATE `creature` SET `wander_distance`=0.5, `MovementType`=1 WHERE `guid`=20079165;
-- 79166 [4075] -> [4075]
UPDATE `creature` SET `position_x`=-176.587, `position_y`=-428.736, `position_z`=54.9092, `orientation`=2.3911, `spawntimesecs`=420, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079166;
-- 79167 [1725] -> [1725]
UPDATE `creature` SET `wander_distance`=0.5, `MovementType`=1 WHERE `guid`=20079167;
-- 79168 [644] -> [644]
UPDATE `creature` SET `MovementType`=2 WHERE `guid`=20079168;
-- 79170 [634] -> [634]
UPDATE `creature` SET `MovementType`=0 WHERE `guid`=20079170;
-- 79171 [1729] -> [634, 1729]
UPDATE `creature` SET `position_x`=-185.988, `position_y`=-487.112, `position_z`=54.0442, `orientation`=1.77559 WHERE `guid`=20079171;
UPDATE `creature` SET `id`=634 WHERE `guid`=20079171;
DELETE FROM `creature` WHERE `guid` IN (25316684,25316685,25316686,25316687);
DELETE FROM `creature_addon` WHERE `guid` IN (25316684,25316685,25316686,25316687);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316684,25316685,25316686,25316687);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316684,1729,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079171;
-- 79177 [1729] -> [1729]
UPDATE `creature` SET `MovementType`=2 WHERE `guid`=20079177;
-- 79186 [4075] -> [4075]
UPDATE `creature` SET `spawntimesecs`=420, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079186;
-- 79188 [1729] -> [1729]
UPDATE `creature` SET `spawntimesecs`=43200, `MovementType`=0 WHERE `guid`=20079188;
-- 79196 [622] -> [622]
UPDATE `creature` SET `position_x`=-199.981, `position_y`=-576.727, `position_z`=20.9768, `orientation`=4.45445, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079196;
-- 79197 [1731] -> [1731]
UPDATE `creature` SET `position_x`=-214.418, `position_y`=-548.663, `position_z`=19.3065, `orientation`=0.57346, `wander_distance`=3.0 WHERE `guid`=20079197;
-- 79198 [622] -> [622]
UPDATE `creature` SET `position_x`=-208.01, `position_y`=-546.208, `position_z`=19.3065, `orientation`=1.66172, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079198;
-- 79199 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079199;
-- 79200 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079200;
-- 79201 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079201;
-- 79203 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079203;
-- 79204 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079204;
-- 79205 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079205;
-- 79207 [641] -> [641]
UPDATE `creature` SET `position_x`=-284.024, `position_y`=-483.88, `position_z`=49.9265, `orientation`=2.83592 WHERE `guid`=20079207;
-- 79208 [622] -> [622]
UPDATE `creature` SET `position_x`=-231.832, `position_y`=-558.14, `position_z`=19.3065, `orientation`=2.36989, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079208;
-- 79209 [622] -> [622]
UPDATE `creature` SET `position_x`=-194.589, `position_y`=-586.258, `position_z`=20.9768, `orientation`=5.51389, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079209;
-- 79211 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079211;
-- 79212 [622] -> [622]
UPDATE `creature` SET `position_x`=-212.866, `position_y`=-592.364, `position_z`=20.9768, `orientation`=4.06948, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079212;
-- 79213 [622] -> [622]
UPDATE `creature` SET `position_x`=-234.781, `position_y`=-574.082, `position_z`=19.3065, `orientation`=1.08319 WHERE `guid`=20079213;
-- 79214 [4417] -> [4417, 4418]
UPDATE `creature` SET `position_x`=-158.413, `position_y`=-580.41, `position_z`=19.2986, `orientation`=3.12269 WHERE `guid`=20079214;
UPDATE `creature` SET `id`=4417 WHERE `guid`=20079214;
DELETE FROM `creature` WHERE `guid` IN (25316856,25316857,25316858,25316859);
DELETE FROM `creature_addon` WHERE `guid` IN (25316856,25316857,25316858,25316859);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316856,25316857,25316858,25316859);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316856,4418,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079214;
-- 79217 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079217;
-- 79218 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079218;
-- 79221 [641] -> [641]
UPDATE `creature` SET `position_x`=-270.228, `position_y`=-523.864, `position_z`=49.9504, `orientation`=0.296706 WHERE `guid`=20079221;
-- 79222 [641] -> [641]
UPDATE `creature` SET `position_x`=-295.156, `position_y`=-504.554, `position_z`=49.5035, `orientation`=0.715585, `wander_distance`=1.0, `MovementType`=1 WHERE `guid`=20079222;
-- 79223 [642] -> [642]
UPDATE `creature` SET `position_x`=-309.309, `position_y`=-508.855, `position_z`=57.3001, `orientation`=1.31301 WHERE `guid`=20079223;
-- 79227 [641] -> [641]
UPDATE `creature` SET `position_x`=-296.991, `position_y`=-528.2, `position_z`=49.3709, `orientation`=1.72788, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079227;
-- 79228 [4075] -> [4075]
UPDATE `creature` SET `position_x`=-247.067, `position_y`=-586.607, `position_z`=51.1427, `orientation`=6.0705, `spawntimesecs`=420, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079228;
-- 79229 [4418] -> [4417, 4418]
UPDATE `creature` SET `position_x`=-286.735, `position_y`=-549.687, `position_z`=49.4398, `orientation`=0.749327 WHERE `guid`=20079229;
UPDATE `creature` SET `id`=4417 WHERE `guid`=20079229;
DELETE FROM `creature` WHERE `guid` IN (25316916,25316917,25316918,25316919);
DELETE FROM `creature_addon` WHERE `guid` IN (25316916,25316917,25316918,25316919);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316916,25316917,25316918,25316919);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316916,4418,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079229;
-- 79233 [4417] -> [4417, 4418]
UPDATE `creature` SET `position_x`=-247.105, `position_y`=-578.548, `position_z`=51.1961, `orientation`=0.561151 WHERE `guid`=20079233;
UPDATE `creature` SET `id`=4417 WHERE `guid`=20079233;
DELETE FROM `creature` WHERE `guid` IN (25316932,25316933,25316934,25316935);
DELETE FROM `creature_addon` WHERE `guid` IN (25316932,25316933,25316934,25316935);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316932,25316933,25316934,25316935);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316932,4418,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079233;
-- 79242 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079242;
-- 79243 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079243;
-- 79246 [4417] -> [4417, 4418]
UPDATE `creature` SET `position_x`=-292.016, `position_y`=-553.296, `position_z`=49.4529, `orientation`=3.03062 WHERE `guid`=20079246;
UPDATE `creature` SET `id`=4417 WHERE `guid`=20079246;
DELETE FROM `creature` WHERE `guid` IN (25316984,25316985,25316986,25316987);
DELETE FROM `creature_addon` WHERE `guid` IN (25316984,25316985,25316986,25316987);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25316984,25316985,25316986,25316987);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25316984,4418,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079246;
-- 79247 [1731] -> [1731]
UPDATE `creature` SET `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079247;
-- 79254 [4075] -> [4075]
UPDATE `creature` SET `position_x`=-111.361, `position_y`=-617.724, `position_z`=13.3961, `orientation`=1.50113, `spawntimesecs`=420, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079254;
-- 79260 [4418] -> [4417, 4418]
UPDATE `creature` SET `position_x`=-103.953, `position_y`=-654.06, `position_z`=7.42374, `orientation`=5.21559 WHERE `guid`=20079260;
UPDATE `creature` SET `id`=4417 WHERE `guid`=20079260;
DELETE FROM `creature` WHERE `guid` IN (25317040,25317041,25317042,25317043);
DELETE FROM `creature_addon` WHERE `guid` IN (25317040,25317041,25317042,25317043);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317040,25317041,25317042,25317043);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317040,4418,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079260;
-- 79262 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079262;
-- 79276 ([4075]) removed by the rework
DELETE FROM `creature` WHERE `guid` IN (20079276,25317104,25317105,25317106,25317107);
DELETE FROM `creature_addon` WHERE `guid` IN (20079276,25317104,25317105,25317106,25317107);
DELETE FROM `creature_formations` WHERE `memberGUID` IN (20079276,25317104,25317105,25317106,25317107) OR `leaderGUID` IN (20079276,25317104,25317105,25317106,25317107);
DELETE FROM `linked_respawn` WHERE `guid` IN (20079276,25317104,25317105,25317106,25317107) OR `linkedGuid` IN (20079276,25317104,25317105,25317106,25317107);
DELETE FROM `pool_members` WHERE (`type`=0 AND `spawnId` IN (20079276,25317104,25317105,25317106,25317107)) OR (`type`=2 AND `spawnId`=1079276) OR `poolSpawnId`=1079276;
DELETE FROM `pool_template` WHERE `entry`=1079276;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792760;
DELETE FROM `waypoint_path` WHERE `PathId`=800792760;
-- 79283 [4417] -> [4417]
UPDATE `creature` SET `position_x`=-229.58, `position_y`=-576.38, `position_z`=51.23, `orientation`=1.58573, `spawntimesecs`=43200, `MovementType`=0 WHERE `guid`=20079283;
-- 79284 [4418] -> [4418]
UPDATE `creature` SET `position_x`=-232.19, `position_y`=-576.18, `position_z`=51.23, `orientation`=1.30298, `spawntimesecs`=43200, `MovementType`=0 WHERE `guid`=20079284;
-- 79285 [4417] -> [4417]
UPDATE `creature` SET `position_x`=-230.55, `position_y`=-574.55, `position_z`=51.23, `orientation`=1.30298, `spawntimesecs`=43200, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079285;
-- 79286 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079286;
-- 79287 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079287;
-- 79289 [657] -> [657, 1732]
-- 79290 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-89.9524, `position_y`=-719.418, `position_z`=8.56835, `orientation`=1.587 WHERE `guid`=20079290;
-- 79292 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-96.144, `position_y`=-721.424, `position_z`=8.46089, `orientation`=2.78066, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079292;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079292;
DELETE FROM `creature` WHERE `guid` IN (25317168,25317169,25317170,25317171);
DELETE FROM `creature_addon` WHERE `guid` IN (25317168,25317169,25317170,25317171);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317168,25317169,25317170,25317171);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317168,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079292;
-- 79293 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079293;
-- 79297 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-80.4421, `position_y`=-728.939, `position_z`=8.9417, `orientation`=2.97403, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079297;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079297;
DELETE FROM `creature` WHERE `guid` IN (25317188,25317189,25317190,25317191);
DELETE FROM `creature_addon` WHERE `guid` IN (25317188,25317189,25317190,25317191);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317188,25317189,25317190,25317191);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317188,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079297;
-- 79298 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079298;
-- 79299 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-49.6348, `position_y`=-723.231, `position_z`=8.86231, `orientation`=4.51901, `wander_distance`=2.0 WHERE `guid`=20079299;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079299;
DELETE FROM `creature` WHERE `guid` IN (25317196,25317197,25317198,25317199);
DELETE FROM `creature_addon` WHERE `guid` IN (25317196,25317197,25317198,25317199);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317196,25317197,25317198,25317199);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317196,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079299;
-- 79300 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-32.1472, `position_y`=-727.729, `position_z`=8.6162, `orientation`=0.575959, `wander_distance`=2.0 WHERE `guid`=20079300;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079300;
DELETE FROM `creature` WHERE `guid` IN (25317200,25317201,25317202,25317203);
DELETE FROM `creature_addon` WHERE `guid` IN (25317200,25317201,25317202,25317203);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317200,25317201,25317202,25317203);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317200,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079300;
-- 79301 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-41.0659, `position_y`=-730.668, `position_z`=9.1289, `orientation`=4.62512, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079301;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079301;
DELETE FROM `creature` WHERE `guid` IN (25317204,25317205,25317206,25317207);
DELETE FROM `creature_addon` WHERE `guid` IN (25317204,25317205,25317206,25317207);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317204,25317205,25317206,25317207);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317204,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079301;
-- 79302 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-60.41, `position_y`=-731.54, `position_z`=8.94, `orientation`=2.51001, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079302;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079302;
DELETE FROM `creature` WHERE `guid` IN (25317208,25317209,25317210,25317211);
DELETE FROM `creature_addon` WHERE `guid` IN (25317208,25317209,25317210,25317211);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317208,25317209,25317210,25317211);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317208,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079302;
-- 79303 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079303;
-- 79304 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079304;
-- 79305 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-79.9947, `position_y`=-782.891, `position_z`=17.3834, `orientation`=3.80414, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079305;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079305;
DELETE FROM `creature` WHERE `guid` IN (25317220,25317221,25317222,25317223);
DELETE FROM `creature_addon` WHERE `guid` IN (25317220,25317221,25317222,25317223);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317220,25317221,25317222,25317223);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317220,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079305;
-- 79306 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-22.7183, `position_y`=-736.561, `position_z`=8.65445, `orientation`=3.06076, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079306;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079306;
DELETE FROM `creature` WHERE `guid` IN (25317224,25317225,25317226,25317227);
DELETE FROM `creature_addon` WHERE `guid` IN (25317224,25317225,25317226,25317227);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317224,25317225,25317226,25317227);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317224,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079306;
-- 79307 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-75.4199, `position_y`=-783.754, `position_z`=26.4547, `orientation`=3.01942, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079307;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079307;
DELETE FROM `creature` WHERE `guid` IN (25317228,25317229,25317230,25317231);
DELETE FROM `creature_addon` WHERE `guid` IN (25317228,25317229,25317230,25317231);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317228,25317229,25317230,25317231);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317228,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079307;
-- 79308 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-83.0546, `position_y`=-775.971, `position_z`=26.7998, `orientation`=4.17361, `wander_distance`=2.0 WHERE `guid`=20079308;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079308;
DELETE FROM `creature` WHERE `guid` IN (25317232,25317233,25317234,25317235);
DELETE FROM `creature_addon` WHERE `guid` IN (25317232,25317233,25317234,25317235);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317232,25317233,25317234,25317235);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317232,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079308;
-- 79309 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079309;
-- 79310 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-99.0812, `position_y`=-778.771, `position_z`=22.3042, `orientation`=3.16656, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079310;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079310;
DELETE FROM `creature` WHERE `guid` IN (25317240,25317241,25317242,25317243);
DELETE FROM `creature_addon` WHERE `guid` IN (25317240,25317241,25317242,25317243);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317240,25317241,25317242,25317243);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317240,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079310;
-- 79311 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-130.556, `position_y`=-790.178, `position_z`=17.5284, `orientation`=2.80998, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079311;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079311;
DELETE FROM `creature` WHERE `guid` IN (25317244,25317245,25317246,25317247);
DELETE FROM `creature_addon` WHERE `guid` IN (25317244,25317245,25317246,25317247);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317244,25317245,25317246,25317247);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317244,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079311;
-- 79312 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079312;
-- 79313 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-57.3139, `position_y`=-783.428, `position_z`=18.192, `orientation`=2.56563, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079313;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079313;
DELETE FROM `creature` WHERE `guid` IN (25317252,25317253,25317254,25317255);
DELETE FROM `creature_addon` WHERE `guid` IN (25317252,25317253,25317254,25317255);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317252,25317253,25317254,25317255);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317252,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079313;
-- 79314 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079314;
-- 79315 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079315;
-- 79316 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-15.1034, `position_y`=-724.563, `position_z`=8.09061, `orientation`=1.32645, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079316;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079316;
DELETE FROM `creature` WHERE `guid` IN (25317264,25317265,25317266,25317267);
DELETE FROM `creature_addon` WHERE `guid` IN (25317264,25317265,25317266,25317267);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317264,25317265,25317266,25317267);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317264,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079316;
-- 79317 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-90.68, `position_y`=-785.59, `position_z`=27.08, `orientation`=5.65511, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079317;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079317;
DELETE FROM `creature` WHERE `guid` IN (25317268,25317269,25317270,25317271);
DELETE FROM `creature_addon` WHERE `guid` IN (25317268,25317269,25317270,25317271);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317268,25317269,25317270,25317271);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317268,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079317;
-- 79319 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079319;
-- 79320 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079320;
-- 79321 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-65.2587, `position_y`=-793.513, `position_z`=39.4216, `orientation`=0.781476, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079321;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079321;
DELETE FROM `creature` WHERE `guid` IN (25317284,25317285,25317286,25317287);
DELETE FROM `creature_addon` WHERE `guid` IN (25317284,25317285,25317286,25317287);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317284,25317285,25317286,25317287);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317284,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079321;
-- 79322 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-110.961, `position_y`=-795.765, `position_z`=17.1208, `orientation`=2.14675, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079322;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079322;
DELETE FROM `creature` WHERE `guid` IN (25317288,25317289,25317290,25317291);
DELETE FROM `creature_addon` WHERE `guid` IN (25317288,25317289,25317290,25317291);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317288,25317289,25317290,25317291);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317288,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079322;
-- 79323 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-42.0314, `position_y`=-787.62, `position_z`=18.5949, `orientation`=1.67209, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079323;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079323;
DELETE FROM `creature` WHERE `guid` IN (25317292,25317293,25317294,25317295);
DELETE FROM `creature_addon` WHERE `guid` IN (25317292,25317293,25317294,25317295);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317292,25317293,25317294,25317295);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317292,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079323;
-- 79324 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-9.5506, `position_y`=-740.607, `position_z`=8.92614, `orientation`=5.81186, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079324;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079324;
DELETE FROM `creature` WHERE `guid` IN (25317296,25317297,25317298,25317299);
DELETE FROM `creature_addon` WHERE `guid` IN (25317296,25317297,25317298,25317299);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317296,25317297,25317298,25317299);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317296,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079324;
-- 79325 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0, `MovementType`=1 WHERE `guid`=20079325;
-- 79326 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-105.196, `position_y`=-793.858, `position_z`=28.1211, `orientation`=0.915151, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079326;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079326;
DELETE FROM `creature` WHERE `guid` IN (25317304,25317305,25317306,25317307);
DELETE FROM `creature_addon` WHERE `guid` IN (25317304,25317305,25317306,25317307);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317304,25317305,25317306,25317307);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317304,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079326;
-- 79327 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-78.214, `position_y`=-796.647, `position_z`=38.3901, `orientation`=5.86461, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079327;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079327;
DELETE FROM `creature` WHERE `guid` IN (25317308,25317309,25317310,25317311);
DELETE FROM `creature_addon` WHERE `guid` IN (25317308,25317309,25317310,25317311);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317308,25317309,25317310,25317311);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317308,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079327;
-- 79328 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-51.6316, `position_y`=-790.106, `position_z`=38.5582, `orientation`=1.08955, `wander_distance`=2.0 WHERE `guid`=20079328;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079328;
DELETE FROM `creature` WHERE `guid` IN (25317312,25317313,25317314,25317315);
DELETE FROM `creature_addon` WHERE `guid` IN (25317312,25317313,25317314,25317315);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317312,25317313,25317314,25317315);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317312,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079328;
-- 79329 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-41.7312, `position_y`=-798.82, `position_z`=39.3107, `orientation`=4.92562, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079329;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079329;
DELETE FROM `creature` WHERE `guid` IN (25317316,25317317,25317318,25317319);
DELETE FROM `creature_addon` WHERE `guid` IN (25317316,25317317,25317318,25317319);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317316,25317317,25317318,25317319);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317316,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079329;
-- 79330 [657] -> [657, 1732]
UPDATE `creature` SET `id`=657 WHERE `guid`=20079330;
DELETE FROM `creature` WHERE `guid` IN (25317320,25317321,25317322,25317323);
DELETE FROM `creature_addon` WHERE `guid` IN (25317320,25317321,25317322,25317323);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317320,25317321,25317322,25317323);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317320,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079330;
-- 79331 [4075] -> [4075]
UPDATE `creature` SET `position_x`=-19.7409, `position_y`=-817.841, `position_z`=19.7463, `orientation`=0.767945, `spawntimesecs`=420, `wander_distance`=0.0, `MovementType`=2 WHERE `guid`=20079331;
-- 79333 [647] -> [647]
UPDATE `creature` SET `position_x`=-64.1282, `position_y`=-832.946, `position_z`=41.2341, `orientation`=1.22898 WHERE `guid`=20079333;
-- 79334 [657] -> [657]
UPDATE `creature` SET `position_x`=-65.7304, `position_y`=-833.171, `position_z`=41.0901, `orientation`=1.22054 WHERE `guid`=20079334;
-- 79335 [1732] -> [1732]
UPDATE `creature` SET `position_x`=-63.266, `position_y`=-834.741, `position_z`=41.3167, `orientation`=1.1591 WHERE `guid`=20079335;
-- 79338 [1732] -> [657, 1732]
UPDATE `creature` SET `id`=657 WHERE `guid`=20079338;
DELETE FROM `creature` WHERE `guid` IN (25317352,25317353,25317354,25317355);
DELETE FROM `creature_addon` WHERE `guid` IN (25317352,25317353,25317354,25317355);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317352,25317353,25317354,25317355);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317352,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079338;
-- 79340 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-20.7975, `position_y`=-835.39, `position_z`=19.7428, `orientation`=3.63029, `wander_distance`=2.0 WHERE `guid`=20079340;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079340;
DELETE FROM `creature` WHERE `guid` IN (25317360,25317361,25317362,25317363);
DELETE FROM `creature_addon` WHERE `guid` IN (25317360,25317361,25317362,25317363);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317360,25317361,25317362,25317363);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317360,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079340;
-- 79341 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-19.1605, `position_y`=-830.005, `position_z`=19.7436, `orientation`=4.18621, `wander_distance`=2.0 WHERE `guid`=20079341;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079341;
DELETE FROM `creature` WHERE `guid` IN (25317364,25317365,25317366,25317367);
DELETE FROM `creature_addon` WHERE `guid` IN (25317364,25317365,25317366,25317367);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317364,25317365,25317366,25317367);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317364,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079341;
-- 79343 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-30.6561, `position_y`=-844.164, `position_z`=19.1616, `orientation`=3.90784, `wander_distance`=2.0 WHERE `guid`=20079343;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079343;
DELETE FROM `creature` WHERE `guid` IN (25317372,25317373,25317374,25317375);
DELETE FROM `creature_addon` WHERE `guid` IN (25317372,25317373,25317374,25317375);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317372,25317373,25317374,25317375);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317372,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079343;
-- 79344 [645] -> [645]
UPDATE `creature` SET `position_x`=-69.3213, `position_y`=-850.149, `position_z`=16.9312, `orientation`=4.92527 WHERE `guid`=20079344;
-- 79347 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=3.0 WHERE `guid`=20079347;
-- 79348 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-90.7913, `position_y`=-854.351, `position_z`=17.1905, `orientation`=3.44494, `wander_distance`=2.0 WHERE `guid`=20079348;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079348;
DELETE FROM `creature` WHERE `guid` IN (25317392,25317393,25317394,25317395);
DELETE FROM `creature_addon` WHERE `guid` IN (25317392,25317393,25317394,25317395);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317392,25317393,25317394,25317395);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317392,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079348;
-- 79349 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-85.2253, `position_y`=-856.464, `position_z`=17.2988, `orientation`=3.50743, `wander_distance`=2.0 WHERE `guid`=20079349;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079349;
DELETE FROM `creature` WHERE `guid` IN (25317396,25317397,25317398,25317399);
DELETE FROM `creature_addon` WHERE `guid` IN (25317396,25317397,25317398,25317399);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317396,25317397,25317398,25317399);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317396,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079349;
-- 79351 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-102.881, `position_y`=-848.688, `position_z`=17.0205, `orientation`=3.51906, `wander_distance`=2.0 WHERE `guid`=20079351;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079351;
DELETE FROM `creature` WHERE `guid` IN (25317404,25317405,25317406,25317407);
DELETE FROM `creature_addon` WHERE `guid` IN (25317404,25317405,25317406,25317407);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317404,25317405,25317406,25317407);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317404,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079351;
-- 79352 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-116.984, `position_y`=-837.988, `position_z`=16.9256, `orientation`=0.829051, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079352;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079352;
DELETE FROM `creature` WHERE `guid` IN (25317408,25317409,25317410,25317411);
DELETE FROM `creature_addon` WHERE `guid` IN (25317408,25317409,25317410,25317411);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317408,25317409,25317410,25317411);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317408,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079352;
-- 79353 [3947] -> [3947]
UPDATE `creature` SET `wander_distance`=2.0 WHERE `guid`=20079353;
-- 79354 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-121.246, `position_y`=-835.798, `position_z`=16.885, `orientation`=2.95799, `wander_distance`=2.0 WHERE `guid`=20079354;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079354;
DELETE FROM `creature` WHERE `guid` IN (25317416,25317417,25317418,25317419);
DELETE FROM `creature_addon` WHERE `guid` IN (25317416,25317417,25317418,25317419);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317416,25317417,25317418,25317419);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317416,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079354;
-- 79355 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-142.501, `position_y`=-874.329, `position_z`=1.75254, `orientation`=4.44325, `wander_distance`=2.0 WHERE `guid`=20079355;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079355;
DELETE FROM `creature` WHERE `guid` IN (25317420,25317421,25317422,25317423);
DELETE FROM `creature_addon` WHERE `guid` IN (25317420,25317421,25317422,25317423);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317420,25317421,25317422,25317423);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317420,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079355;
-- 79373 [634] -> [634, 1729]
UPDATE `creature` SET `position_x`=-192.542, `position_y`=-484.369, `position_z`=54.1321, `orientation`=6.21337, `spawntimesecs`=43200 WHERE `guid`=20079373;
UPDATE `creature` SET `id`=634 WHERE `guid`=20079373;
DELETE FROM `creature` WHERE `guid` IN (25317492,25317493,25317494,25317495);
DELETE FROM `creature_addon` WHERE `guid` IN (25317492,25317493,25317494,25317495);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317492,25317493,25317494,25317495);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317492,1729,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079373;
-- 79374 [1729] -> [634, 1729]
UPDATE `creature` SET `position_x`=-222.824, `position_y`=-489.603, `position_z`=48.5341, `orientation`=2.16041, `spawntimesecs`=43200 WHERE `guid`=20079374;
UPDATE `creature` SET `id`=634 WHERE `guid`=20079374;
DELETE FROM `creature` WHERE `guid` IN (25317496,25317497,25317498,25317499);
DELETE FROM `creature_addon` WHERE `guid` IN (25317496,25317497,25317498,25317499);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317496,25317497,25317498,25317499);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317496,1729,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079374;
-- 79381 ([4075]) removed by the rework
DELETE FROM `creature` WHERE `guid` IN (20079381,25317524,25317525,25317526,25317527);
DELETE FROM `creature_addon` WHERE `guid` IN (20079381,25317524,25317525,25317526,25317527);
DELETE FROM `creature_formations` WHERE `memberGUID` IN (20079381,25317524,25317525,25317526,25317527) OR `leaderGUID` IN (20079381,25317524,25317525,25317526,25317527);
DELETE FROM `linked_respawn` WHERE `guid` IN (20079381,25317524,25317525,25317526,25317527) OR `linkedGuid` IN (20079381,25317524,25317525,25317526,25317527);
DELETE FROM `pool_members` WHERE (`type`=0 AND `spawnId` IN (20079381,25317524,25317525,25317526,25317527)) OR (`type`=2 AND `spawnId`=1079381) OR `poolSpawnId`=1079381;
DELETE FROM `pool_template` WHERE `entry`=1079381;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793810;
DELETE FROM `waypoint_path` WHERE `PathId`=800793810;
-- 79384 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-154.924, `position_y`=-892.052, `position_z`=5.62754, `orientation`=0.559828, `wander_distance`=2.0 WHERE `guid`=20079384;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079384;
DELETE FROM `creature` WHERE `guid` IN (25317536,25317537,25317538,25317539);
DELETE FROM `creature_addon` WHERE `guid` IN (25317536,25317537,25317538,25317539);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317536,25317537,25317538,25317539);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317536,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079384;
-- 79385 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-146.586, `position_y`=-906.106, `position_z`=8.04366, `orientation`=0.792333, `wander_distance`=2.0 WHERE `guid`=20079385;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079385;
DELETE FROM `creature` WHERE `guid` IN (25317540,25317541,25317542,25317543);
DELETE FROM `creature_addon` WHERE `guid` IN (25317540,25317541,25317542,25317543);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317540,25317541,25317542,25317543);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317540,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079385;
-- 79387 ([4075]) removed by the rework
DELETE FROM `creature` WHERE `guid` IN (20079387,25317548,25317549,25317550,25317551);
DELETE FROM `creature_addon` WHERE `guid` IN (20079387,25317548,25317549,25317550,25317551);
DELETE FROM `creature_formations` WHERE `memberGUID` IN (20079387,25317548,25317549,25317550,25317551) OR `leaderGUID` IN (20079387,25317548,25317549,25317550,25317551);
DELETE FROM `linked_respawn` WHERE `guid` IN (20079387,25317548,25317549,25317550,25317551) OR `linkedGuid` IN (20079387,25317548,25317549,25317550,25317551);
DELETE FROM `pool_members` WHERE (`type`=0 AND `spawnId` IN (20079387,25317548,25317549,25317550,25317551)) OR (`type`=2 AND `spawnId`=1079387) OR `poolSpawnId`=1079387;
DELETE FROM `pool_template` WHERE `entry`=1079387;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793870;
DELETE FROM `waypoint_path` WHERE `PathId`=800793870;
-- 79388 [657] -> [657, 1732]
UPDATE `creature` SET `position_x`=-153.453, `position_y`=-909.507, `position_z`=8.91866, `orientation`=1.46693, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079388;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079388;
DELETE FROM `creature` WHERE `guid` IN (25317552,25317553,25317554,25317555);
DELETE FROM `creature_addon` WHERE `guid` IN (25317552,25317553,25317554,25317555);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317552,25317553,25317554,25317555);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317552,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079388;
-- 79390 [1732] -> [657, 1732]
UPDATE `creature` SET `position_x`=-148.683, `position_y`=-919.162, `position_z`=12.6687, `orientation`=3.29188, `wander_distance`=2.0, `MovementType`=1 WHERE `guid`=20079390;
UPDATE `creature` SET `id`=657 WHERE `guid`=20079390;
DELETE FROM `creature` WHERE `guid` IN (25317560,25317561,25317562,25317563);
DELETE FROM `creature_addon` WHERE `guid` IN (25317560,25317561,25317562,25317563);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25317560,25317561,25317562,25317563);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`ScriptName`,`StringId`,`VerifiedBuild`) SELECT 25317560,1732,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,0,1,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,0,NULL,`MovementType`,'',NULL,0 FROM `creature` WHERE `guid`=20079390;
-- 84027 [1696] -> [1696]
UPDATE `creature` SET `wander_distance`=5.0, `MovementType`=1 WHERE `guid`=20084027;

-- pools: the rework's pools replace the import's ones for these dungeons
-- drop import pool 4485 (Deadmines - Tin Vein / Silver Vein (Master Pool))
DELETE FROM `pool_members` WHERE `poolSpawnId`=4485 OR (`type`=2 AND `spawnId`=4485);
DELETE FROM `pool_template` WHERE `entry`=4485;
-- drop import pool 4486 (Copper Veins - Deadmines (Master Pool))
DELETE FROM `pool_members` WHERE `poolSpawnId`=4486 OR (`type`=2 AND `spawnId`=4486);
DELETE FROM `pool_template` WHERE `entry`=4486;
-- drop import pool 10001 (Spawn Elite Prison : Bruegal Ironknuckle)
DELETE FROM `pool_members` WHERE `poolSpawnId`=10001 OR (`type`=2 AND `spawnId`=10001);
DELETE FROM `pool_template` WHERE `entry`=10001;
-- drop import pool 21509 (Stockades - Large Iron Bound Chest / Large Solid Chest (Master Pool))
DELETE FROM `pool_members` WHERE `poolSpawnId`=21509 OR (`type`=2 AND `spawnId`=21509);
DELETE FROM `pool_template` WHERE `entry`=21509;
-- vm2 pool 107
DELETE FROM `pool_members` WHERE `poolSpawnId`=48203000;
DELETE FROM `pool_template` WHERE `entry`=48203000;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (48203000,6,'Deadmines - Box of Assorted Parts');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30001161;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30001161,48203000,0.0,'Deadmines - Box of Assorted Parts');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30026190;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30026190,48203000,0.0,'Deadmines - Box of Assorted Parts');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30026196;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30026196,48203000,0.0,'Deadmines - Box of Assorted Parts');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30026209;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30026209,48203000,0.0,'Deadmines - Box of Assorted Parts');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30030537;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30030537,48203000,0.0,'Deadmines - Box of Assorted Parts');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30030539;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30030539,48203000,0.0,'Deadmines - Box of Assorted Parts');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30034848;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30034848,48203000,0.0,'Deadmines - Box of Assorted Parts');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30034852;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30034852,48203000,0.0,'Deadmines - Box of Assorted Parts');
-- vm2 pool 407
DELETE FROM `pool_members` WHERE `poolSpawnId`=48203001;
DELETE FROM `pool_template` WHERE `entry`=48203001;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (48203001,1,'The Stockade - Targorr the Dread');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002641;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002641,48203001,0.0,'The Stockade - Targorr the Dread');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002642;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002642,48203001,0.0,'The Stockade - Targorr the Dread');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20084027;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20084027,48203001,0.0,'The Stockade - Targorr the Dread');
-- vm2 pool 413
DELETE FROM `pool_members` WHERE `poolSpawnId`=48203002;
DELETE FROM `pool_template` WHERE `entry`=48203002;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (48203002,3,'Deadmines - Food Crate / Barrel of Milk (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=2991;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,2991,48203002,0.0,'Deadmines - Food Crate / Barrel of Milk (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=2992;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,2992,48203002,0.0,'Deadmines - Food Crate / Barrel of Milk (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=2993;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,2993,48203002,0.0,'Deadmines - Food Crate / Barrel of Milk (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=2994;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,2994,48203002,0.0,'Deadmines - Food Crate / Barrel of Milk (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=2995;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,2995,48203002,0.0,'Deadmines - Food Crate / Barrel of Milk (Master Pool)');
-- vm2 pool 1066
DELETE FROM `pool_members` WHERE `poolSpawnId`=48203003;
DELETE FROM `pool_template` WHERE `entry`=48203003;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (48203003,1,'The Stockade - Dextren Ward');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002659;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002659,48203003,0.0,'The Stockade - Dextren Ward');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002660;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002660,48203003,0.0,'The Stockade - Dextren Ward');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079116;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079116,48203003,0.0,'The Stockade - Dextren Ward');
-- vm2 pool 1070
DELETE FROM `pool_members` WHERE `poolSpawnId`=48203004;
DELETE FROM `pool_template` WHERE `entry`=48203004;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (48203004,1,'Stockades - Large Iron Bound Chest / Large Solid Chest (East Wing Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=21503;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,21503,48203004,0.0,'Stockades - Large Iron Bound Chest / Large Solid Chest (East Wing Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=21504;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,21504,48203004,0.0,'Stockades - Large Iron Bound Chest / Large Solid Chest (East Wing Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=21505;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,21505,48203004,0.0,'Stockades - Large Iron Bound Chest / Large Solid Chest (East Wing Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=21506;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,21506,48203004,0.0,'Stockades - Large Iron Bound Chest / Large Solid Chest (East Wing Master Pool)');
-- vm2 pool 4485
DELETE FROM `pool_members` WHERE `poolSpawnId`=4485;
DELETE FROM `pool_template` WHERE `entry`=4485;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (4485,3,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=4478;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,4478,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=4479;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,4479,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=4480;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,4480,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=4481;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,4481,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=4482;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,4482,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=4483;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,4483,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=4484;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,4484,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=10006;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,10006,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=10007;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,10007,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=10008;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,10008,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=10009;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,10009,4485,0.0,'Deadmines - Tin Vein / Silver Vein (Master Pool)');
-- vm2 pool 4486
DELETE FROM `pool_members` WHERE `poolSpawnId`=4486;
DELETE FROM `pool_template` WHERE `entry`=4486;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (4486,2,'Copper Veins - Deadmines (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30050315;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30050315,4486,0.0,'Copper Veins - Deadmines (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30050316;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30050316,4486,0.0,'Copper Veins - Deadmines (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30050317;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30050317,4486,0.0,'Copper Veins - Deadmines (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30050318;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30050318,4486,0.0,'Copper Veins - Deadmines (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30050319;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30050319,4486,0.0,'Copper Veins - Deadmines (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30050320;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30050320,4486,0.0,'Copper Veins - Deadmines (Master Pool)');
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId`=30100509;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (1,30100509,4486,0.0,'Copper Veins - Deadmines (Master Pool)');
-- vm2 pool 10001
DELETE FROM `pool_members` WHERE `poolSpawnId`=10001;
DELETE FROM `pool_template` WHERE `entry`=10001;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (10001,1,'The Stockade - Bruegal Ironknuckle');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002661;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002661,10001,0.0,'The Stockade - Bruegal Ironknuckle');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002662;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002662,10001,0.0,'The Stockade - Bruegal Ironknuckle');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002663;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002663,10001,0.0,'The Stockade - Bruegal Ironknuckle');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002664;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002664,10001,20.0,'The Stockade - Bruegal Ironknuckle');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002665;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002665,10001,20.0,'The Stockade - Bruegal Ironknuckle');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002666;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002666,10001,20.0,'The Stockade - Bruegal Ironknuckle');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20002667;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20002667,10001,20.0,'The Stockade - Bruegal Ironknuckle');
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079090;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079090,10001,0.0,'The Stockade - Bruegal Ironknuckle');
-- vm2 pool 21509
DELETE FROM `pool_members` WHERE `poolSpawnId`=21509;
DELETE FROM `pool_template` WHERE `entry`=21509;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (21509,1,'Stockades - Large Iron Bound Chest / Large Solid Chest (West Wing Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=21501;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,21501,21509,0.0,'Stockades - Large Iron Bound Chest / Large Solid Chest (West Wing Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=21502;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,21502,21509,0.0,'Stockades - Large Iron Bound Chest / Large Solid Chest (West Wing Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=21507;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,21507,21509,0.0,'Stockades - Large Iron Bound Chest / Large Solid Chest (West Wing Master Pool)');
DELETE FROM `pool_members` WHERE `type`=2 AND `spawnId`=21508;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (2,21508,21509,0.0,'Stockades - Large Iron Bound Chest / Large Solid Chest (West Wing Master Pool)');
-- pools of these dungeons left without members
DELETE `pt` FROM `pool_template` `pt` LEFT JOIN `pool_members` `pm` ON `pm`.`poolSpawnId`=`pt`.`entry` WHERE `pm`.`poolSpawnId` IS NULL AND `pt`.`entry` IN (253,2991,2992,2993,2994,2995,3601,4478,4479,4480,4481,4482,4483,4484,4485,4486,10001,10006,10007,10008,10009,21501,21502,21503,21504,21505,21506,21507,21508,21509,920096000,920096001,920096002);
DELETE `pm` FROM `pool_members` `pm` LEFT JOIN `pool_template` `pt` ON `pt`.`entry`=`pm`.`spawnId` WHERE `pm`.`type`=2 AND `pt`.`entry` IS NULL AND `pm`.`spawnId` IN (253,2991,2992,2993,2994,2995,3601,4478,4479,4480,4481,4482,4483,4484,4485,4486,10001,10006,10007,10008,10009,21501,21502,21503,21504,21505,21506,21507,21508,21509,920096000,920096001,920096002);

-- inline alternatives (one pool per spawn point, the entries take turns)
DELETE FROM `pool_members` WHERE `poolSpawnId`=1000008 OR (`type`=2 AND `spawnId`=1000008);
DELETE FROM `pool_template` WHERE `entry`=1000008;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1000111 OR (`type`=2 AND `spawnId`=1000111);
DELETE FROM `pool_template` WHERE `entry`=1000111;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1000119 OR (`type`=2 AND `spawnId`=1000119);
DELETE FROM `pool_template` WHERE `entry`=1000119;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1000126 OR (`type`=2 AND `spawnId`=1000126);
DELETE FROM `pool_template` WHERE `entry`=1000126;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1000127,1,'VMaNGOS inline creature 127');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1000127;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20000127;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20000127,1000127,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25000508,1000127,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1000568 OR (`type`=2 AND `spawnId`=1000568);
DELETE FROM `pool_template` WHERE `entry`=1000568;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1000642 OR (`type`=2 AND `spawnId`=1000642);
DELETE FROM `pool_template` WHERE `entry`=1000642;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1001449 OR (`type`=2 AND `spawnId`=1001449);
DELETE FROM `pool_template` WHERE `entry`=1001449;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1001754 OR (`type`=2 AND `spawnId`=1001754);
DELETE FROM `pool_template` WHERE `entry`=1001754;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1001756 OR (`type`=2 AND `spawnId`=1001756);
DELETE FROM `pool_template` WHERE `entry`=1001756;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002641 OR (`type`=2 AND `spawnId`=1002641);
DELETE FROM `pool_template` WHERE `entry`=1002641;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002642 OR (`type`=2 AND `spawnId`=1002642);
DELETE FROM `pool_template` WHERE `entry`=1002642;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002659 OR (`type`=2 AND `spawnId`=1002659);
DELETE FROM `pool_template` WHERE `entry`=1002659;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002660 OR (`type`=2 AND `spawnId`=1002660);
DELETE FROM `pool_template` WHERE `entry`=1002660;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002661 OR (`type`=2 AND `spawnId`=1002661);
DELETE FROM `pool_template` WHERE `entry`=1002661;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002662 OR (`type`=2 AND `spawnId`=1002662);
DELETE FROM `pool_template` WHERE `entry`=1002662;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002663 OR (`type`=2 AND `spawnId`=1002663);
DELETE FROM `pool_template` WHERE `entry`=1002663;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002664 OR (`type`=2 AND `spawnId`=1002664);
DELETE FROM `pool_template` WHERE `entry`=1002664;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002665 OR (`type`=2 AND `spawnId`=1002665);
DELETE FROM `pool_template` WHERE `entry`=1002665;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002666 OR (`type`=2 AND `spawnId`=1002666);
DELETE FROM `pool_template` WHERE `entry`=1002666;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1002667 OR (`type`=2 AND `spawnId`=1002667);
DELETE FROM `pool_template` WHERE `entry`=1002667;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1043580 OR (`type`=2 AND `spawnId`=1043580);
DELETE FROM `pool_template` WHERE `entry`=1043580;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048640 OR (`type`=2 AND `spawnId`=1048640);
DELETE FROM `pool_template` WHERE `entry`=1048640;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048644 OR (`type`=2 AND `spawnId`=1048644);
DELETE FROM `pool_template` WHERE `entry`=1048644;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048645 OR (`type`=2 AND `spawnId`=1048645);
DELETE FROM `pool_template` WHERE `entry`=1048645;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048663 OR (`type`=2 AND `spawnId`=1048663);
DELETE FROM `pool_template` WHERE `entry`=1048663;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048669 OR (`type`=2 AND `spawnId`=1048669);
DELETE FROM `pool_template` WHERE `entry`=1048669;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048675 OR (`type`=2 AND `spawnId`=1048675);
DELETE FROM `pool_template` WHERE `entry`=1048675;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048689 OR (`type`=2 AND `spawnId`=1048689);
DELETE FROM `pool_template` WHERE `entry`=1048689;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048690 OR (`type`=2 AND `spawnId`=1048690);
DELETE FROM `pool_template` WHERE `entry`=1048690;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048693 OR (`type`=2 AND `spawnId`=1048693);
DELETE FROM `pool_template` WHERE `entry`=1048693;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048698 OR (`type`=2 AND `spawnId`=1048698);
DELETE FROM `pool_template` WHERE `entry`=1048698;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048703 OR (`type`=2 AND `spawnId`=1048703);
DELETE FROM `pool_template` WHERE `entry`=1048703;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048705 OR (`type`=2 AND `spawnId`=1048705);
DELETE FROM `pool_template` WHERE `entry`=1048705;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048706 OR (`type`=2 AND `spawnId`=1048706);
DELETE FROM `pool_template` WHERE `entry`=1048706;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048707 OR (`type`=2 AND `spawnId`=1048707);
DELETE FROM `pool_template` WHERE `entry`=1048707;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048709 OR (`type`=2 AND `spawnId`=1048709);
DELETE FROM `pool_template` WHERE `entry`=1048709;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048710 OR (`type`=2 AND `spawnId`=1048710);
DELETE FROM `pool_template` WHERE `entry`=1048710;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048716 OR (`type`=2 AND `spawnId`=1048716);
DELETE FROM `pool_template` WHERE `entry`=1048716;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048717 OR (`type`=2 AND `spawnId`=1048717);
DELETE FROM `pool_template` WHERE `entry`=1048717;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048722 OR (`type`=2 AND `spawnId`=1048722);
DELETE FROM `pool_template` WHERE `entry`=1048722;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048724 OR (`type`=2 AND `spawnId`=1048724);
DELETE FROM `pool_template` WHERE `entry`=1048724;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048726 OR (`type`=2 AND `spawnId`=1048726);
DELETE FROM `pool_template` WHERE `entry`=1048726;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048727 OR (`type`=2 AND `spawnId`=1048727);
DELETE FROM `pool_template` WHERE `entry`=1048727;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048733 OR (`type`=2 AND `spawnId`=1048733);
DELETE FROM `pool_template` WHERE `entry`=1048733;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048734 OR (`type`=2 AND `spawnId`=1048734);
DELETE FROM `pool_template` WHERE `entry`=1048734;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048735 OR (`type`=2 AND `spawnId`=1048735);
DELETE FROM `pool_template` WHERE `entry`=1048735;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048736 OR (`type`=2 AND `spawnId`=1048736);
DELETE FROM `pool_template` WHERE `entry`=1048736;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048738 OR (`type`=2 AND `spawnId`=1048738);
DELETE FROM `pool_template` WHERE `entry`=1048738;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048743 OR (`type`=2 AND `spawnId`=1048743);
DELETE FROM `pool_template` WHERE `entry`=1048743;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1048746 OR (`type`=2 AND `spawnId`=1048746);
DELETE FROM `pool_template` WHERE `entry`=1048746;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079035,1,'VMaNGOS inline creature 79035');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079035;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079035;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079035,1079035,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316140,1079035,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079036,1,'VMaNGOS inline creature 79036');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079036;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079036;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079036,1079036,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316144,1079036,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079037 OR (`type`=2 AND `spawnId`=1079037);
DELETE FROM `pool_template` WHERE `entry`=1079037;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079038 OR (`type`=2 AND `spawnId`=1079038);
DELETE FROM `pool_template` WHERE `entry`=1079038;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079039,1,'VMaNGOS inline creature 79039');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079039;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079039;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079039,1079039,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316156,1079039,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316157,1079039,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079040 OR (`type`=2 AND `spawnId`=1079040);
DELETE FROM `pool_template` WHERE `entry`=1079040;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079041,1,'VMaNGOS inline creature 79041');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079041;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079041;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079041,1079041,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316164,1079041,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316165,1079041,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079042,1,'VMaNGOS inline creature 79042');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079042;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079042;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079042,1079042,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316168,1079042,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079043,1,'VMaNGOS inline creature 79043');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079043;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079043;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079043,1079043,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316172,1079043,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079044,1,'VMaNGOS inline creature 79044');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079044;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079044;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079044,1079044,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316176,1079044,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079045,1,'VMaNGOS inline creature 79045');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079045;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079045;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079045,1079045,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316180,1079045,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079046,1,'VMaNGOS inline creature 79046');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079046;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079046;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079046,1079046,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316184,1079046,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079047,1,'VMaNGOS inline creature 79047');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079047;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079047;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079047,1079047,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316188,1079047,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316189,1079047,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079048,1,'VMaNGOS inline creature 79048');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079048;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079048;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079048,1079048,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316192,1079048,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079049 OR (`type`=2 AND `spawnId`=1079049);
DELETE FROM `pool_template` WHERE `entry`=1079049;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079050,1,'VMaNGOS inline creature 79050');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079050;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079050;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079050,1079050,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316200,1079050,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079051,1,'VMaNGOS inline creature 79051');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079051;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079051;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079051,1079051,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316204,1079051,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316205,1079051,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079052,1,'VMaNGOS inline creature 79052');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079052;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079052;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079052,1079052,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316208,1079052,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079053,1,'VMaNGOS inline creature 79053');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079053;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079053;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079053,1079053,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316212,1079053,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079054,1,'VMaNGOS inline creature 79054');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079054;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079054;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079054,1079054,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316216,1079054,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079055,1,'VMaNGOS inline creature 79055');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079055;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079055;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079055,1079055,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316220,1079055,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079056,1,'VMaNGOS inline creature 79056');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079056;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079056;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079056,1079056,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316224,1079056,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079057,1,'VMaNGOS inline creature 79057');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079057;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079057;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079057,1079057,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316228,1079057,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079058,1,'VMaNGOS inline creature 79058');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079058;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079058;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079058,1079058,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316232,1079058,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316233,1079058,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079059,1,'VMaNGOS inline creature 79059');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079059;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079059;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079059,1079059,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316236,1079059,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079060,1,'VMaNGOS inline creature 79060');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079060;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079060;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079060,1079060,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316240,1079060,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316241,1079060,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079061,1,'VMaNGOS inline creature 79061');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079061;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079061;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079061,1079061,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316244,1079061,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316245,1079061,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079062,1,'VMaNGOS inline creature 79062');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079062;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079062;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079062,1079062,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316248,1079062,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079063,1,'VMaNGOS inline creature 79063');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079063;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079063;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079063,1079063,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316252,1079063,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316253,1079063,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079064,1,'VMaNGOS inline creature 79064');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079064;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079064;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079064,1079064,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316256,1079064,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079065,1,'VMaNGOS inline creature 79065');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079065;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079065;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079065,1079065,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316260,1079065,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079066,1,'VMaNGOS inline creature 79066');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079066;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079066;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079066,1079066,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316264,1079066,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316265,1079066,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079067,1,'VMaNGOS inline creature 79067');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079067;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079067;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079067,1079067,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316268,1079067,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316269,1079067,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079068,1,'VMaNGOS inline creature 79068');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079068;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079068;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079068,1079068,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316272,1079068,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079069,1,'VMaNGOS inline creature 79069');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079069;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079069;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079069,1079069,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316276,1079069,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316277,1079069,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079070,1,'VMaNGOS inline creature 79070');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079070;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079070;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079070,1079070,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316280,1079070,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316281,1079070,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079071,1,'VMaNGOS inline creature 79071');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079071;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079071;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079071,1079071,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316284,1079071,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316285,1079071,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079072,1,'VMaNGOS inline creature 79072');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079072;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079072;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079072,1079072,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316288,1079072,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079073,1,'VMaNGOS inline creature 79073');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079073;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079073;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079073,1079073,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316292,1079073,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316293,1079073,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079074,1,'VMaNGOS inline creature 79074');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079074;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079074;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079074,1079074,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316296,1079074,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316297,1079074,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079075,1,'VMaNGOS inline creature 79075');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079075;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079075;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079075,1079075,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316300,1079075,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316301,1079075,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079076,1,'VMaNGOS inline creature 79076');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079076;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079076;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079076,1079076,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316304,1079076,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316305,1079076,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079077 OR (`type`=2 AND `spawnId`=1079077);
DELETE FROM `pool_template` WHERE `entry`=1079077;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079078,1,'VMaNGOS inline creature 79078');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079078;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079078;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079078,1079078,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316312,1079078,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079079,1,'VMaNGOS inline creature 79079');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079079;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079079;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079079,1079079,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316316,1079079,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316317,1079079,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079080,1,'VMaNGOS inline creature 79080');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079080;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079080;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079080,1079080,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316320,1079080,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079081,1,'VMaNGOS inline creature 79081');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079081;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079081;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079081,1079081,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316324,1079081,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079082,1,'VMaNGOS inline creature 79082');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079082;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079082;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079082,1079082,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316328,1079082,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316329,1079082,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079083,1,'VMaNGOS inline creature 79083');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079083;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079083;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079083,1079083,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316332,1079083,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316333,1079083,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079084,1,'VMaNGOS inline creature 79084');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079084;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079084;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079084,1079084,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316336,1079084,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316337,1079084,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079085 OR (`type`=2 AND `spawnId`=1079085);
DELETE FROM `pool_template` WHERE `entry`=1079085;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079086,1,'VMaNGOS inline creature 79086');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079086;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079086;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079086,1079086,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316344,1079086,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079087,1,'VMaNGOS inline creature 79087');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079087;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079087;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079087,1079087,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316348,1079087,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316349,1079087,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079088 OR (`type`=2 AND `spawnId`=1079088);
DELETE FROM `pool_template` WHERE `entry`=1079088;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079089,1,'VMaNGOS inline creature 79089');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079089;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079089;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079089,1079089,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316356,1079089,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316357,1079089,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079091,1,'VMaNGOS inline creature 79091');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079091;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079091;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079091,1079091,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316364,1079091,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316365,1079091,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079092,1,'VMaNGOS inline creature 79092');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079092;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079092;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079092,1079092,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316368,1079092,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316369,1079092,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079093,1,'VMaNGOS inline creature 79093');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079093;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079093;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079093,1079093,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316372,1079093,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316373,1079093,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079094,1,'VMaNGOS inline creature 79094');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079094;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079094;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079094,1079094,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316376,1079094,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316377,1079094,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079095,1,'VMaNGOS inline creature 79095');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079095;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079095;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079095,1079095,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316380,1079095,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316381,1079095,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079096,1,'VMaNGOS inline creature 79096');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079096;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079096;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079096,1079096,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316384,1079096,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316385,1079096,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079097,1,'VMaNGOS inline creature 79097');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079097;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079097;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079097,1079097,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316388,1079097,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316389,1079097,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079100,1,'VMaNGOS inline creature 79100');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079100;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079100;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079100,1079100,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316400,1079100,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316401,1079100,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079102,1,'VMaNGOS inline creature 79102');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079102;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079102;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079102,1079102,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316408,1079102,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316409,1079102,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079103,1,'VMaNGOS inline creature 79103');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079103;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079103;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079103,1079103,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316412,1079103,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316413,1079103,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079104,1,'VMaNGOS inline creature 79104');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079104;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079104;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079104,1079104,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316416,1079104,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316417,1079104,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079105,1,'VMaNGOS inline creature 79105');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079105;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079105;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079105,1079105,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316420,1079105,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079106,1,'VMaNGOS inline creature 79106');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079106;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079106;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079106,1079106,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316424,1079106,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316425,1079106,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079107,1,'VMaNGOS inline creature 79107');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079107;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079107;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079107,1079107,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316428,1079107,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316429,1079107,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079108,1,'VMaNGOS inline creature 79108');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079108;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079108;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079108,1079108,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316432,1079108,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316433,1079108,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079109,1,'VMaNGOS inline creature 79109');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079109;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079109;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079109,1079109,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316436,1079109,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316437,1079109,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079110,1,'VMaNGOS inline creature 79110');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079110;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079110;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079110,1079110,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316440,1079110,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079111,1,'VMaNGOS inline creature 79111');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079111;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079111;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079111,1079111,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316444,1079111,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316445,1079111,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079112,1,'VMaNGOS inline creature 79112');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079112;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079112;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079112,1079112,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316448,1079112,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316449,1079112,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079113,1,'VMaNGOS inline creature 79113');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079113;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079113;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079113,1079113,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316452,1079113,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316453,1079113,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079114,1,'VMaNGOS inline creature 79114');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079114;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079114;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079114,1079114,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316456,1079114,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316457,1079114,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079115,1,'VMaNGOS inline creature 79115');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079115;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079115;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079115,1079115,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316460,1079115,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316461,1079115,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079116 OR (`type`=2 AND `spawnId`=1079116);
DELETE FROM `pool_template` WHERE `entry`=1079116;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079117,1,'VMaNGOS inline creature 79117');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079117;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079117;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079117,1079117,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316468,1079117,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316469,1079117,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079118,1,'VMaNGOS inline creature 79118');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079118;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079118;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079118,1079118,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316472,1079118,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316473,1079118,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079119,1,'VMaNGOS inline creature 79119');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079119;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079119;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079119,1079119,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316476,1079119,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316477,1079119,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079120,1,'VMaNGOS inline creature 79120');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079120;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079120;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079120,1079120,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316480,1079120,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316481,1079120,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079121 OR (`type`=2 AND `spawnId`=1079121);
DELETE FROM `pool_template` WHERE `entry`=1079121;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079122,1,'VMaNGOS inline creature 79122');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079122;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079122;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079122,1079122,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316488,1079122,0,'VMaNGOS inline alternative');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316489,1079122,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079123,1,'VMaNGOS inline creature 79123');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079123;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079123;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079123,1079123,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316492,1079123,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079124 OR (`type`=2 AND `spawnId`=1079124);
DELETE FROM `pool_template` WHERE `entry`=1079124;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079125 OR (`type`=2 AND `spawnId`=1079125);
DELETE FROM `pool_template` WHERE `entry`=1079125;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079126,1,'VMaNGOS inline creature 79126');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079126;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079126;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079126,1079126,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316504,1079126,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079132 OR (`type`=2 AND `spawnId`=1079132);
DELETE FROM `pool_template` WHERE `entry`=1079132;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079138,1,'VMaNGOS inline creature 79138');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079138;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079138;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079138,1079138,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316552,1079138,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079139,1,'VMaNGOS inline creature 79139');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079139;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079139;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079139,1079139,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316556,1079139,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079141 OR (`type`=2 AND `spawnId`=1079141);
DELETE FROM `pool_template` WHERE `entry`=1079141;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079144 OR (`type`=2 AND `spawnId`=1079144);
DELETE FROM `pool_template` WHERE `entry`=1079144;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079147,1,'VMaNGOS inline creature 79147');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079147;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079147;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079147,1079147,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316588,1079147,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079151,1,'VMaNGOS inline creature 79151');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079151;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079151;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079151,1079151,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316604,1079151,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079152,1,'VMaNGOS inline creature 79152');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079152;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079152;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079152,1079152,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316608,1079152,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079153 OR (`type`=2 AND `spawnId`=1079153);
DELETE FROM `pool_template` WHERE `entry`=1079153;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079165 OR (`type`=2 AND `spawnId`=1079165);
DELETE FROM `pool_template` WHERE `entry`=1079165;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079166 OR (`type`=2 AND `spawnId`=1079166);
DELETE FROM `pool_template` WHERE `entry`=1079166;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079167 OR (`type`=2 AND `spawnId`=1079167);
DELETE FROM `pool_template` WHERE `entry`=1079167;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079168 OR (`type`=2 AND `spawnId`=1079168);
DELETE FROM `pool_template` WHERE `entry`=1079168;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079170 OR (`type`=2 AND `spawnId`=1079170);
DELETE FROM `pool_template` WHERE `entry`=1079170;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079171,1,'VMaNGOS inline creature 79171');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079171;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079171;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079171,1079171,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316684,1079171,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079177 OR (`type`=2 AND `spawnId`=1079177);
DELETE FROM `pool_template` WHERE `entry`=1079177;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079186 OR (`type`=2 AND `spawnId`=1079186);
DELETE FROM `pool_template` WHERE `entry`=1079186;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079188 OR (`type`=2 AND `spawnId`=1079188);
DELETE FROM `pool_template` WHERE `entry`=1079188;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079196 OR (`type`=2 AND `spawnId`=1079196);
DELETE FROM `pool_template` WHERE `entry`=1079196;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079197 OR (`type`=2 AND `spawnId`=1079197);
DELETE FROM `pool_template` WHERE `entry`=1079197;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079198 OR (`type`=2 AND `spawnId`=1079198);
DELETE FROM `pool_template` WHERE `entry`=1079198;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079199 OR (`type`=2 AND `spawnId`=1079199);
DELETE FROM `pool_template` WHERE `entry`=1079199;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079200 OR (`type`=2 AND `spawnId`=1079200);
DELETE FROM `pool_template` WHERE `entry`=1079200;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079201 OR (`type`=2 AND `spawnId`=1079201);
DELETE FROM `pool_template` WHERE `entry`=1079201;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079203 OR (`type`=2 AND `spawnId`=1079203);
DELETE FROM `pool_template` WHERE `entry`=1079203;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079204 OR (`type`=2 AND `spawnId`=1079204);
DELETE FROM `pool_template` WHERE `entry`=1079204;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079205 OR (`type`=2 AND `spawnId`=1079205);
DELETE FROM `pool_template` WHERE `entry`=1079205;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079207 OR (`type`=2 AND `spawnId`=1079207);
DELETE FROM `pool_template` WHERE `entry`=1079207;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079208 OR (`type`=2 AND `spawnId`=1079208);
DELETE FROM `pool_template` WHERE `entry`=1079208;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079209 OR (`type`=2 AND `spawnId`=1079209);
DELETE FROM `pool_template` WHERE `entry`=1079209;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079211 OR (`type`=2 AND `spawnId`=1079211);
DELETE FROM `pool_template` WHERE `entry`=1079211;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079212 OR (`type`=2 AND `spawnId`=1079212);
DELETE FROM `pool_template` WHERE `entry`=1079212;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079213 OR (`type`=2 AND `spawnId`=1079213);
DELETE FROM `pool_template` WHERE `entry`=1079213;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079214,1,'VMaNGOS inline creature 79214');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079214;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079214;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079214,1079214,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316856,1079214,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079217 OR (`type`=2 AND `spawnId`=1079217);
DELETE FROM `pool_template` WHERE `entry`=1079217;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079218 OR (`type`=2 AND `spawnId`=1079218);
DELETE FROM `pool_template` WHERE `entry`=1079218;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079221 OR (`type`=2 AND `spawnId`=1079221);
DELETE FROM `pool_template` WHERE `entry`=1079221;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079222 OR (`type`=2 AND `spawnId`=1079222);
DELETE FROM `pool_template` WHERE `entry`=1079222;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079223 OR (`type`=2 AND `spawnId`=1079223);
DELETE FROM `pool_template` WHERE `entry`=1079223;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079227 OR (`type`=2 AND `spawnId`=1079227);
DELETE FROM `pool_template` WHERE `entry`=1079227;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079228 OR (`type`=2 AND `spawnId`=1079228);
DELETE FROM `pool_template` WHERE `entry`=1079228;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079229,1,'VMaNGOS inline creature 79229');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079229;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079229;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079229,1079229,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316916,1079229,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079233,1,'VMaNGOS inline creature 79233');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079233;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079233;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079233,1079233,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316932,1079233,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079242 OR (`type`=2 AND `spawnId`=1079242);
DELETE FROM `pool_template` WHERE `entry`=1079242;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079243 OR (`type`=2 AND `spawnId`=1079243);
DELETE FROM `pool_template` WHERE `entry`=1079243;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079246,1,'VMaNGOS inline creature 79246');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079246;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079246;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079246,1079246,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25316984,1079246,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079247 OR (`type`=2 AND `spawnId`=1079247);
DELETE FROM `pool_template` WHERE `entry`=1079247;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079254 OR (`type`=2 AND `spawnId`=1079254);
DELETE FROM `pool_template` WHERE `entry`=1079254;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079260,1,'VMaNGOS inline creature 79260');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079260;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079260;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079260,1079260,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317040,1079260,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079262 OR (`type`=2 AND `spawnId`=1079262);
DELETE FROM `pool_template` WHERE `entry`=1079262;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079276 OR (`type`=2 AND `spawnId`=1079276);
DELETE FROM `pool_template` WHERE `entry`=1079276;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079283 OR (`type`=2 AND `spawnId`=1079283);
DELETE FROM `pool_template` WHERE `entry`=1079283;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079284 OR (`type`=2 AND `spawnId`=1079284);
DELETE FROM `pool_template` WHERE `entry`=1079284;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079285 OR (`type`=2 AND `spawnId`=1079285);
DELETE FROM `pool_template` WHERE `entry`=1079285;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079286 OR (`type`=2 AND `spawnId`=1079286);
DELETE FROM `pool_template` WHERE `entry`=1079286;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079287 OR (`type`=2 AND `spawnId`=1079287);
DELETE FROM `pool_template` WHERE `entry`=1079287;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079289 OR (`type`=2 AND `spawnId`=1079289);
DELETE FROM `pool_template` WHERE `entry`=1079289;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079290 OR (`type`=2 AND `spawnId`=1079290);
DELETE FROM `pool_template` WHERE `entry`=1079290;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079292,1,'VMaNGOS inline creature 79292');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079292;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079292;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079292,1079292,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317168,1079292,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079293 OR (`type`=2 AND `spawnId`=1079293);
DELETE FROM `pool_template` WHERE `entry`=1079293;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079297,1,'VMaNGOS inline creature 79297');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079297;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079297;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079297,1079297,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317188,1079297,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079298 OR (`type`=2 AND `spawnId`=1079298);
DELETE FROM `pool_template` WHERE `entry`=1079298;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079299,1,'VMaNGOS inline creature 79299');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079299;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079299;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079299,1079299,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317196,1079299,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079300,1,'VMaNGOS inline creature 79300');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079300;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079300;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079300,1079300,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317200,1079300,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079301,1,'VMaNGOS inline creature 79301');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079301;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079301;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079301,1079301,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317204,1079301,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079302,1,'VMaNGOS inline creature 79302');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079302;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079302;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079302,1079302,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317208,1079302,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079303 OR (`type`=2 AND `spawnId`=1079303);
DELETE FROM `pool_template` WHERE `entry`=1079303;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079304 OR (`type`=2 AND `spawnId`=1079304);
DELETE FROM `pool_template` WHERE `entry`=1079304;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079305,1,'VMaNGOS inline creature 79305');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079305;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079305;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079305,1079305,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317220,1079305,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079306,1,'VMaNGOS inline creature 79306');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079306;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079306;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079306,1079306,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317224,1079306,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079307,1,'VMaNGOS inline creature 79307');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079307;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079307;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079307,1079307,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317228,1079307,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079308,1,'VMaNGOS inline creature 79308');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079308;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079308;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079308,1079308,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317232,1079308,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079309 OR (`type`=2 AND `spawnId`=1079309);
DELETE FROM `pool_template` WHERE `entry`=1079309;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079310,1,'VMaNGOS inline creature 79310');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079310;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079310;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079310,1079310,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317240,1079310,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079311,1,'VMaNGOS inline creature 79311');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079311;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079311;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079311,1079311,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317244,1079311,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079312 OR (`type`=2 AND `spawnId`=1079312);
DELETE FROM `pool_template` WHERE `entry`=1079312;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079313,1,'VMaNGOS inline creature 79313');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079313;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079313;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079313,1079313,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317252,1079313,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079314 OR (`type`=2 AND `spawnId`=1079314);
DELETE FROM `pool_template` WHERE `entry`=1079314;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079315 OR (`type`=2 AND `spawnId`=1079315);
DELETE FROM `pool_template` WHERE `entry`=1079315;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079316,1,'VMaNGOS inline creature 79316');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079316;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079316;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079316,1079316,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317264,1079316,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079317,1,'VMaNGOS inline creature 79317');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079317;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079317;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079317,1079317,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317268,1079317,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079319 OR (`type`=2 AND `spawnId`=1079319);
DELETE FROM `pool_template` WHERE `entry`=1079319;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079320 OR (`type`=2 AND `spawnId`=1079320);
DELETE FROM `pool_template` WHERE `entry`=1079320;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079321,1,'VMaNGOS inline creature 79321');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079321;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079321;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079321,1079321,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317284,1079321,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079322,1,'VMaNGOS inline creature 79322');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079322;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079322;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079322,1079322,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317288,1079322,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079323,1,'VMaNGOS inline creature 79323');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079323;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079323;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079323,1079323,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317292,1079323,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079324,1,'VMaNGOS inline creature 79324');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079324;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079324;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079324,1079324,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317296,1079324,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079325 OR (`type`=2 AND `spawnId`=1079325);
DELETE FROM `pool_template` WHERE `entry`=1079325;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079326,1,'VMaNGOS inline creature 79326');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079326;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079326;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079326,1079326,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317304,1079326,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079327,1,'VMaNGOS inline creature 79327');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079327;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079327;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079327,1079327,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317308,1079327,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079328,1,'VMaNGOS inline creature 79328');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079328;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079328;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079328,1079328,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317312,1079328,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079329,1,'VMaNGOS inline creature 79329');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079329;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079329;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079329,1079329,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317316,1079329,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079330,1,'VMaNGOS inline creature 79330');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079330;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079330;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079330,1079330,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317320,1079330,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079331 OR (`type`=2 AND `spawnId`=1079331);
DELETE FROM `pool_template` WHERE `entry`=1079331;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079333 OR (`type`=2 AND `spawnId`=1079333);
DELETE FROM `pool_template` WHERE `entry`=1079333;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079334 OR (`type`=2 AND `spawnId`=1079334);
DELETE FROM `pool_template` WHERE `entry`=1079334;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079335 OR (`type`=2 AND `spawnId`=1079335);
DELETE FROM `pool_template` WHERE `entry`=1079335;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079338,1,'VMaNGOS inline creature 79338');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079338;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079338;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079338,1079338,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317352,1079338,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079340,1,'VMaNGOS inline creature 79340');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079340;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079340;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079340,1079340,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317360,1079340,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079341,1,'VMaNGOS inline creature 79341');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079341;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079341;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079341,1079341,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317364,1079341,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079343,1,'VMaNGOS inline creature 79343');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079343;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079343;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079343,1079343,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317372,1079343,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079344 OR (`type`=2 AND `spawnId`=1079344);
DELETE FROM `pool_template` WHERE `entry`=1079344;
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079347 OR (`type`=2 AND `spawnId`=1079347);
DELETE FROM `pool_template` WHERE `entry`=1079347;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079348,1,'VMaNGOS inline creature 79348');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079348;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079348;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079348,1079348,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317392,1079348,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079349,1,'VMaNGOS inline creature 79349');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079349;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079349;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079349,1079349,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317396,1079349,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079351,1,'VMaNGOS inline creature 79351');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079351;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079351;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079351,1079351,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317404,1079351,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079352,1,'VMaNGOS inline creature 79352');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079352;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079352;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079352,1079352,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317408,1079352,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079353 OR (`type`=2 AND `spawnId`=1079353);
DELETE FROM `pool_template` WHERE `entry`=1079353;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079354,1,'VMaNGOS inline creature 79354');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079354;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079354;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079354,1079354,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317416,1079354,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079355,1,'VMaNGOS inline creature 79355');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079355;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079355;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079355,1079355,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317420,1079355,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079373,1,'VMaNGOS inline creature 79373');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079373;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079373;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079373,1079373,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317492,1079373,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079374,1,'VMaNGOS inline creature 79374');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079374;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079374;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079374,1079374,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317496,1079374,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079381 OR (`type`=2 AND `spawnId`=1079381);
DELETE FROM `pool_template` WHERE `entry`=1079381;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079384,1,'VMaNGOS inline creature 79384');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079384;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079384;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079384,1079384,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317536,1079384,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079385,1,'VMaNGOS inline creature 79385');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079385;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079385;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079385,1079385,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317540,1079385,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1079387 OR (`type`=2 AND `spawnId`=1079387);
DELETE FROM `pool_template` WHERE `entry`=1079387;
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079388,1,'VMaNGOS inline creature 79388');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079388;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079388;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079388,1079388,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317552,1079388,0,'VMaNGOS inline alternative');
INSERT IGNORE INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (1079390,1,'VMaNGOS inline creature 79390');
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=1079390;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=20079390;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,20079390,1079390,0,'VMaNGOS inline main');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,25317560,1079390,0,'VMaNGOS inline alternative');
DELETE FROM `pool_members` WHERE `poolSpawnId`=1084027 OR (`type`=2 AND `spawnId`=1084027);
DELETE FROM `pool_template` WHERE `entry`=1084027;

-- waypoint paths
DELETE FROM `waypoint_path_node` WHERE `PathId`=800001190;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800001190,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800001190,1,-301.79,-488.11,49.17,NULL,33000),
(800001190,2,-301.93,-488.65,49.16,NULL,0),
(800001190,3,-297.33,-497.1,49.65,NULL,0),
(800001190,4,-291.18,-498.39,50.23,NULL,0),
(800001190,5,-290.94,-519.6,49.63,NULL,0),
(800001190,6,-289.62,-523.95,49.64,NULL,0),
(800001190,7,-287.98,-523.66,49.57,NULL,10000),
(800001190,8,-288.59,-522.5,49.55,NULL,0),
(800001190,9,-288.81,-500.67,50.15,NULL,0),
(800001190,10,-296.87,-498.0,49.8,NULL,0),
(800001190,11,-300.83,-493.87,49.44,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20000119,800001190,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800001270;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800001270,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800001270,1,-97.29,-714.35,8.69,NULL,0),
(800001270,2,-96.21,-706.14,8.86,NULL,0),
(800001270,3,-97.29,-714.35,8.69,NULL,0),
(800001270,4,-93.33,-721.49,8.52,NULL,0),
(800001270,5,-80.45,-727.67,8.92,NULL,0),
(800001270,6,-69.57,-731.31,8.11,NULL,0),
(800001270,7,-56.12,-730.77,9.16,NULL,0),
(800001270,8,-47.2,-725.92,8.95,NULL,0),
(800001270,9,-35.19,-726.22,8.68,NULL,0),
(800001270,10,-22.7,-730.34,8.23,NULL,0),
(800001270,11,-12.23,-740.43,9.03,NULL,0),
(800001270,12,-2.22,-751.97,8.77,NULL,0),
(800001270,13,4.57,-763.57,9.84,NULL,1000),
(800001270,14,-2.22,-751.97,8.77,NULL,0),
(800001270,15,-12.23,-740.43,9.03,NULL,0),
(800001270,16,-22.7,-730.34,8.23,NULL,0),
(800001270,17,-35.19,-726.22,8.68,NULL,0),
(800001270,18,-47.2,-725.92,8.95,NULL,0),
(800001270,19,-56.12,-730.77,9.16,NULL,0),
(800001270,20,-69.57,-731.31,8.11,NULL,0),
(800001270,21,-80.45,-727.67,8.92,NULL,0),
(800001270,22,-93.33,-721.49,8.52,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20000127,800001270,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25000508,800001270,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800017540;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800017540,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800017540,1,-157.09,3.8,-42.94,NULL,0),
(800017540,2,-166.27,6.94,-48.94,NULL,0),
(800017540,3,-180.29,3.54,-55.41,NULL,0),
(800017540,4,-205.07,-1.31,-61.62,NULL,0),
(800017540,5,-180.29,3.54,-55.41,NULL,0),
(800017540,6,-166.27,6.94,-48.94,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20001754,800017540,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800017560;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800017560,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800017560,1,-106.83,31.66,-18.07,NULL,0),
(800017560,2,-100.82,49.36,-17.84,NULL,0),
(800017560,3,-109.6,65.0,-19.47,NULL,0),
(800017560,4,-119.28,73.45,-20.88,NULL,0),
(800017560,5,-130.94,76.28,-21.83,NULL,0),
(800017560,6,-131.89,90.13,-21.03,NULL,0),
(800017560,7,-126.45,100.32,-20.01,NULL,0),
(800017560,8,-118.16,102.36,-17.67,NULL,0),
(800017560,9,-104.32,104.22,-12.21,NULL,0),
(800017560,10,-89.42,99.67,-7.53,NULL,0),
(800017560,11,-71.77,84.52,-6.87,NULL,0),
(800017560,12,-89.42,99.67,-7.53,NULL,0),
(800017560,13,-104.32,104.22,-12.21,NULL,0),
(800017560,14,-118.16,102.36,-17.67,NULL,0),
(800017560,15,-126.45,100.32,-20.01,NULL,0),
(800017560,16,-131.89,90.13,-21.03,NULL,0),
(800017560,17,-130.94,76.28,-21.83,NULL,0),
(800017560,18,-119.28,73.45,-20.88,NULL,0),
(800017560,19,-109.6,65.0,-19.47,NULL,0),
(800017560,20,-100.82,49.36,-17.84,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20001756,800017560,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800486400;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800486400,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800486400,1,-160.75,-65.05,-59.43,NULL,0),
(800486400,2,-148.75,-64.99,-59.32,NULL,0),
(800486400,3,-147.61,-55.37,-58.26,NULL,0),
(800486400,4,-152.77,-49.35,-58.34,NULL,0),
(800486400,5,-161.03,-44.28,-59.35,NULL,0),
(800486400,6,-161.85,-34.8,-58.64,NULL,0),
(800486400,7,-159.93,-22.64,-57.42,NULL,0),
(800486400,8,-149.52,-19.09,-55.36,NULL,0),
(800486400,9,-142.34,-13.32,-54.3,NULL,0),
(800486400,10,-149.52,-19.09,-55.36,NULL,0),
(800486400,11,-159.93,-22.64,-57.42,NULL,0),
(800486400,12,-161.85,-34.8,-58.64,NULL,0),
(800486400,13,-161.03,-44.28,-59.35,NULL,0),
(800486400,14,-152.77,-49.35,-58.34,NULL,0),
(800486400,15,-147.61,-55.37,-58.26,NULL,0),
(800486400,16,-148.75,-64.99,-59.32,NULL,0),
(800486400,17,-160.75,-65.05,-59.43,NULL,0),
(800486400,18,-181.04,-66.69,-59.36,NULL,0),
(800486400,19,-205.76,-70.91,-62.96,NULL,0),
(800486400,20,-223.56,-66.81,-61.37,NULL,0),
(800486400,21,-205.76,-70.91,-62.96,NULL,0),
(800486400,22,-181.04,-66.69,-59.36,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20048640,800486400,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800486690;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800486690,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800486690,1,-287.74,-73.93,-60.52,0.0,0),
(800486690,2,-284.4,-91.36,-61.9,0.0,0),
(800486690,3,-260.87,-92.44,-61.29,0.0,0),
(800486690,4,-254.2,-62.23,-62.0,0.0,0),
(800486690,5,-232.56,-61.14,-61.13,0.0,0),
(800486690,6,-240.41,-58.23,-61.84,0.0,0),
(800486690,7,-255.44,-64.32,-62.05,0.0,0),
(800486690,8,-260.8,-92.88,-61.32,0.0,0),
(800486690,9,-282.26,-93.15,-61.9,0.0,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20048669,800486690,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800486750;
DELETE FROM `waypoint_path` WHERE `PathId`=800486750;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20048675) AND `PathId`=800486750;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800486900;
DELETE FROM `waypoint_path` WHERE `PathId`=800486900;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20048690) AND `PathId`=800486900;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800486980;
DELETE FROM `waypoint_path` WHERE `PathId`=800486980;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20048698) AND `PathId`=800486980;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800487070;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800487070,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800487070,1,-247.37,140.41,-18.69,NULL,0),
(800487070,2,-261.77,108.11,-25.02,NULL,0),
(800487070,3,-247.37,140.41,-18.69,NULL,0),
(800487070,4,-233.09,152.47,-18.82,NULL,0),
(800487070,5,-197.21,155.97,-25.24,NULL,0),
(800487070,6,-233.87,153.49,-18.81,NULL,0),
(800487070,7,-241.35,162.05,-18.64,NULL,0),
(800487070,8,-233.22,197.04,-24.93,NULL,0),
(800487070,9,-241.35,162.05,-18.64,NULL,0),
(800487070,10,-233.87,153.49,-18.81,NULL,0),
(800487070,11,-197.21,155.97,-25.24,NULL,0),
(800487070,12,-233.08,152.47,-18.85,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20048707,800487070,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800790380;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800790380,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800790380,1,128.4,-36.25,-33.94,NULL,0),
(800790380,2,127.21,-47.67,-33.94,NULL,0),
(800790380,3,124.21,-63.75,-33.94,NULL,0),
(800790380,4,119.28,-77.55,-33.94,NULL,0),
(800790380,5,113.78,-89.62,-33.94,NULL,0),
(800790380,6,119.28,-77.55,-33.94,NULL,0),
(800790380,7,124.21,-63.75,-33.94,NULL,0),
(800790380,8,127.21,-47.67,-33.94,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079038,800790380,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800790530;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800790530,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800790530,1,129.2,26.0,-30.88,NULL,0),
(800790530,2,129.23,34.08,-33.94,NULL,0),
(800790530,3,129.74,44.34,-33.94,NULL,0),
(800790530,4,132.81,57.19,-33.94,NULL,0),
(800790530,5,135.81,69.72,-33.94,NULL,0),
(800790530,6,140.1,83.22,-33.94,NULL,0),
(800790530,7,136.07,69.47,-33.94,NULL,0),
(800790530,8,133.04,56.99,-33.94,NULL,0),
(800790530,9,129.93,45.17,-33.94,NULL,0),
(800790530,10,129.13,34.17,-33.94,NULL,0),
(800790530,11,129.2,26.0,-30.88,NULL,0),
(800790530,12,129.5,14.45,-26.57,NULL,0),
(800790530,13,129.14,1.83,-25.61,NULL,0),
(800790530,14,129.3,-13.47,-26.76,NULL,0),
(800790530,15,128.91,-24.0,-30.7,NULL,0),
(800790530,16,129.3,-13.47,-26.76,NULL,0),
(800790530,17,129.14,1.83,-25.61,NULL,0),
(800790530,18,129.5,14.45,-26.57,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079053,800790530,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316212,800790530,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800790540;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800790540,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800790540,1,75.5,0.03,-25.61,NULL,0),
(800790540,2,89.6,-0.26,-25.61,NULL,0),
(800790540,3,102.69,0.41,-25.61,NULL,0),
(800790540,4,116.0,-0.36,-25.61,NULL,0),
(800790540,5,127.31,0.26,-25.61,NULL,0),
(800790540,6,150.46,0.39,-25.61,NULL,0),
(800790540,7,127.31,0.26,-25.61,NULL,0),
(800790540,8,116.0,-0.36,-25.61,NULL,0),
(800790540,9,102.69,0.41,-25.61,NULL,0),
(800790540,10,89.6,-0.26,-25.61,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079054,800790540,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316216,800790540,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791320;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791320,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791320,1,-90.65,-401.71,58.53,NULL,0),
(800791320,2,-93.95,-396.15,58.96,NULL,0),
(800791320,3,-100.54,-390.85,58.01,NULL,0),
(800791320,4,-102.45,-386.25,57.81,NULL,0),
(800791320,5,-102.63,-381.19,57.66,NULL,0),
(800791320,6,-103.86,-375.93,58.37,NULL,0),
(800791320,7,-110.79,-375.88,58.45,NULL,0),
(800791320,8,-114.81,-375.68,58.53,NULL,0),
(800791320,9,-115.03,-386.36,57.07,NULL,0),
(800791320,10,-110.42,-386.2,57.0,NULL,0),
(800791320,11,-109.28,-389.59,56.9,NULL,0),
(800791320,12,-108.31,-398.97,59.67,NULL,0),
(800791320,13,-113.04,-404.96,59.86,NULL,0),
(800791320,14,-117.25,-409.93,59.0,NULL,0),
(800791320,15,-123.46,-405.77,58.72,NULL,0),
(800791320,16,-128.7,-397.31,59.0,NULL,0),
(800791320,17,-126.5,-391.48,58.82,NULL,0),
(800791320,18,-125.56,-383.75,59.19,NULL,0),
(800791320,19,-122.48,-380.96,59.44,NULL,0),
(800791320,20,-114.87,-389.82,56.6,NULL,0),
(800791320,21,-105.27,-396.78,58.06,NULL,0),
(800791320,22,-94.07,-403.82,57.57,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079132,800791320,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791380;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791380,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791380,1,-58.76,-377.43,54.0,NULL,0),
(800791380,2,-66.11,-373.37,55.16,NULL,0),
(800791380,3,-73.79,-374.32,54.67,NULL,0),
(800791380,4,-84.69,-376.9,56.84,NULL,0),
(800791380,5,-99.67,-378.02,58.45,NULL,0),
(800791380,6,-112.35,-377.89,58.22,NULL,0),
(800791380,7,-119.73,-388.73,58.33,NULL,0),
(800791380,8,-112.35,-377.89,58.22,NULL,0),
(800791380,9,-99.67,-378.02,58.45,NULL,0),
(800791380,10,-84.69,-376.9,56.84,NULL,0),
(800791380,11,-73.79,-374.32,54.67,NULL,0),
(800791380,12,-66.11,-373.37,55.16,NULL,0),
(800791380,13,-58.76,-377.43,54.0,NULL,0),
(800791380,14,-52.47,-379.37,54.58,NULL,0),
(800791380,15,-39.57,-375.84,56.08,NULL,0),
(800791380,16,-52.47,-379.37,54.58,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079138,800791380,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316552,800791380,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791390;
DELETE FROM `waypoint_path` WHERE `PathId`=800791390;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079139,25316556) AND `PathId`=800791390;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791410;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791410,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791410,1,-13.34,-376.71,60.73,NULL,0),
(800791410,2,-26.27,-373.46,60.55,NULL,0),
(800791410,3,-36.63,-372.05,57.75,NULL,0),
(800791410,4,-48.58,-374.6,55.42,NULL,0),
(800791410,5,-57.26,-370.53,54.98,NULL,0),
(800791410,6,-62.88,-359.69,54.11,NULL,0),
(800791410,7,-64.42,-367.07,55.11,NULL,0),
(800791410,8,-68.61,-352.75,55.82,NULL,0),
(800791410,9,-64.42,-367.07,55.11,NULL,0),
(800791410,10,-66.5,-371.06,55.32,NULL,0),
(800791410,11,-67.34,-373.65,55.11,NULL,0),
(800791410,12,-69.15,-376.52,54.99,NULL,0),
(800791410,13,-68.02,-382.04,53.8,NULL,0),
(800791410,14,-59.62,-387.82,53.64,NULL,0),
(800791410,15,-61.51,-394.52,53.63,NULL,0),
(800791410,16,-54.93,-401.93,55.08,NULL,0),
(800791410,17,-61.51,-394.52,53.63,NULL,0),
(800791410,18,-72.98,-409.01,54.84,NULL,0),
(800791410,19,-67.18,-404.26,54.46,NULL,0),
(800791410,20,-61.98,-402.56,54.35,NULL,0),
(800791410,21,-60.02,-405.37,54.98,NULL,0),
(800791410,22,-51.21,-400.34,55.67,NULL,0),
(800791410,23,-50.31,-396.59,55.76,NULL,0),
(800791410,24,-44.33,-381.47,55.48,NULL,0),
(800791410,25,-34.61,-376.38,58.79,NULL,0),
(800791410,26,-23.8,-377.42,60.98,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079141,800791410,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791440;
DELETE FROM `waypoint_path` WHERE `PathId`=800791440;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079144) AND `PathId`=800791440;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791470;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791470,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791470,1,-86.58,-376.2,57.26,NULL,0),
(800791470,2,-72.23,-377.39,54.35,NULL,0),
(800791470,3,-86.58,-376.2,57.26,NULL,0),
(800791470,4,-106.5,-384.58,57.01,NULL,0),
(800791470,5,-115.67,-397.75,57.23,NULL,0),
(800791470,6,-126.16,-405.98,58.32,NULL,0),
(800791470,7,-136.25,-408.29,58.22,NULL,0),
(800791470,8,-141.92,-407.15,58.51,NULL,0),
(800791470,9,-144.31,-403.29,57.56,NULL,0),
(800791470,10,-153.66,-398.99,56.54,NULL,0),
(800791470,11,-165.12,-399.59,56.65,NULL,0),
(800791470,12,-174.87,-408.23,55.96,NULL,0),
(800791470,13,-187.57,-425.24,54.0,NULL,0),
(800791470,14,-174.87,-408.23,55.96,NULL,0),
(800791470,15,-165.12,-399.59,56.65,NULL,0),
(800791470,16,-153.66,-398.99,56.54,NULL,0),
(800791470,17,-144.31,-403.29,57.56,NULL,0),
(800791470,18,-141.92,-407.15,58.51,NULL,0),
(800791470,19,-136.25,-408.29,58.22,NULL,0),
(800791470,20,-126.16,-405.98,58.32,NULL,0),
(800791470,21,-115.67,-397.75,57.23,NULL,0),
(800791470,22,-106.5,-384.58,57.01,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079147,800791470,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316588,800791470,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791520;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791520,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791520,1,-116.78,-444.12,54.76,NULL,0),
(800791520,2,-117.96,-434.56,54.97,NULL,0),
(800791520,3,-115.91,-427.49,54.88,NULL,0),
(800791520,4,-120.18,-416.62,57.92,NULL,0),
(800791520,5,-119.55,-410.79,58.47,NULL,0),
(800791520,6,-115.11,-405.24,59.71,NULL,0),
(800791520,7,-105.37,-397.73,58.35,NULL,0),
(800791520,8,-104.52,-386.5,57.11,NULL,0),
(800791520,9,-100.74,-378.12,58.12,NULL,0),
(800791520,10,-82.71,-376.43,56.32,NULL,0),
(800791520,11,-72.69,-379.93,54.88,NULL,0),
(800791520,12,-65.48,-386.82,53.4,NULL,0),
(800791520,13,-61.65,-399.21,53.78,NULL,0),
(800791520,14,-65.48,-386.82,53.4,NULL,0),
(800791520,15,-72.69,-379.93,54.88,NULL,0),
(800791520,16,-82.71,-376.43,56.32,NULL,0),
(800791520,17,-100.74,-378.12,58.12,NULL,0),
(800791520,18,-104.52,-386.5,57.11,NULL,0),
(800791520,19,-105.37,-397.73,58.35,NULL,0),
(800791520,20,-115.11,-405.24,59.71,NULL,0),
(800791520,21,-119.55,-410.79,58.47,NULL,0),
(800791520,22,-120.18,-416.62,57.92,NULL,0),
(800791520,23,-115.91,-427.49,54.88,NULL,0),
(800791520,24,-117.96,-434.56,54.97,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079152,800791520,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316608,800791520,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791530;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791530,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791530,1,-136.44,-415.73,58.68,NULL,0),
(800791530,2,-131.91,-414.04,57.96,NULL,0),
(800791530,3,-119.45,-414.62,58.21,NULL,0),
(800791530,4,-117.8,-423.83,55.6,NULL,0),
(800791530,5,-120.59,-425.71,55.61,NULL,0),
(800791530,6,-120.61,-433.48,54.48,NULL,0),
(800791530,7,-124.45,-441.01,55.09,NULL,0),
(800791530,8,-110.14,-437.58,55.21,NULL,0),
(800791530,9,-108.72,-434.25,55.1,NULL,0),
(800791530,10,-105.42,-433.69,55.03,NULL,0),
(800791530,11,-115.74,-420.94,56.56,NULL,0),
(800791530,12,-126.89,-398.05,58.75,NULL,0),
(800791530,13,-139.08,-402.44,58.62,NULL,0),
(800791530,14,-143.37,-402.88,57.74,NULL,0),
(800791530,15,-142.87,-408.06,58.45,NULL,0),
(800791530,16,-136.61,-412.82,58.43,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079153,800791530,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791660;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791660,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791660,1,-205.92,-428.38,54.52,NULL,12000),
(800791660,2,-202.94,-428.6,54.6,NULL,0),
(800791660,3,-200.39,-434.33,53.7,NULL,0),
(800791660,4,-200.42,-436.42,53.36,NULL,0),
(800791660,5,-196.99,-440.89,53.41,NULL,0),
(800791660,6,-190.63,-439.7,53.44,NULL,0),
(800791660,7,-186.37,-437.05,53.66,NULL,0),
(800791660,8,-181.0,-443.29,54.75,NULL,0),
(800791660,9,-180.34,-438.02,54.73,NULL,0),
(800791660,10,-176.53,-428.86,54.84,NULL,6000),
(800791660,11,-178.68,-429.37,54.8,NULL,0),
(800791660,12,-180.25,-427.42,54.85,NULL,0),
(800791660,13,-180.11,-424.27,55.04,NULL,1000),
(800791660,14,-186.05,-426.06,53.99,NULL,0),
(800791660,15,-191.34,-430.06,53.8,NULL,0),
(800791660,16,-196.34,-432.65,53.76,NULL,0),
(800791660,17,-197.59,-429.45,54.13,NULL,0),
(800791660,18,-200.18,-430.28,54.3,NULL,0),
(800791660,19,-201.94,-429.11,54.5,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079166,800791660,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791680;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791680,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791680,1,-191.91,-440.38,53.5,NULL,15000),
(800791680,2,-192.56,-446.49,54.27,NULL,0),
(800791680,3,-191.67,-453.18,54.52,1.658,9000),
(800791680,4,-192.42,-453.2,54.43,NULL,0),
(800791680,5,-193.17,-445.62,54.15,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079168,800791680,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791700;
DELETE FROM `waypoint_path` WHERE `PathId`=800791700;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079170) AND `PathId`=800791700;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791710;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791710,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791710,1,-188.07,-479.89,54.05,NULL,0),
(800791710,2,-187.91,-496.45,53.41,NULL,0),
(800791710,3,-192.44,-503.42,53.12,NULL,0),
(800791710,4,-202.86,-505.95,52.57,NULL,0),
(800791710,5,-214.84,-511.11,50.76,NULL,0),
(800791710,6,-202.86,-505.95,52.57,NULL,0),
(800791710,7,-192.44,-503.42,53.12,NULL,0),
(800791710,8,-187.91,-496.45,53.41,NULL,0),
(800791710,9,-188.07,-479.89,54.05,NULL,0),
(800791710,10,-185.99,-487.11,54.04,NULL,0),
(800791710,11,-183.6,-498.62,53.54,NULL,0),
(800791710,12,-172.41,-506.08,53.9,NULL,0),
(800791710,13,-165.84,-506.68,53.35,NULL,0),
(800791710,14,-157.96,-511.5,53.09,NULL,0),
(800791710,15,-153.15,-526.75,50.83,NULL,0),
(800791710,16,-157.96,-511.5,53.09,NULL,0),
(800791710,17,-165.84,-506.68,53.35,NULL,0),
(800791710,18,-172.41,-506.08,53.9,NULL,0),
(800791710,19,-183.6,-498.62,53.54,NULL,0),
(800791710,20,-185.99,-487.11,54.04,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079171,800791710,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316684,800791710,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791770;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791770,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791770,1,-186.96,-481.76,54.04,NULL,0),
(800791770,2,-190.7,-502.36,52.76,NULL,0),
(800791770,3,-212.04,-505.86,50.91,NULL,0),
(800791770,4,-225.21,-491.13,48.06,NULL,0),
(800791770,5,-243.5,-482.05,48.79,NULL,0),
(800791770,6,-277.95,-482.44,48.81,NULL,0),
(800791770,7,-288.73,-490.04,49.88,NULL,0),
(800791770,8,-289.19,-502.87,50.14,NULL,0),
(800791770,9,-290.3,-515.02,49.65,NULL,0),
(800791770,10,-291.81,-547.08,49.45,NULL,0),
(800791770,11,-290.91,-555.22,49.45,NULL,0),
(800791770,12,-293.18,-569.42,48.78,NULL,0),
(800791770,13,-303.32,-584.9,47.86,NULL,0),
(800791770,14,-304.77,-598.61,48.2,NULL,0),
(800791770,15,-293.52,-603.13,47.57,NULL,0),
(800791770,16,-281.76,-597.13,50.22,NULL,0),
(800791770,17,-271.71,-581.93,50.0,NULL,0),
(800791770,18,-253.55,-578.51,51.14,NULL,0),
(800791770,19,-271.71,-581.93,50.0,NULL,0),
(800791770,20,-281.76,-597.13,50.22,NULL,0),
(800791770,21,-293.52,-603.13,47.57,NULL,0),
(800791770,22,-304.77,-598.61,48.2,NULL,0),
(800791770,23,-303.32,-584.9,47.86,NULL,0),
(800791770,24,-293.18,-569.42,48.78,NULL,0),
(800791770,25,-290.91,-555.22,49.45,NULL,0),
(800791770,26,-291.81,-547.08,49.45,NULL,0),
(800791770,27,-290.3,-515.02,49.65,NULL,0),
(800791770,28,-289.19,-502.87,50.14,NULL,0),
(800791770,29,-288.73,-490.04,49.88,NULL,0),
(800791770,30,-277.95,-482.44,48.81,NULL,0),
(800791770,31,-243.5,-482.05,48.79,NULL,0),
(800791770,32,-225.21,-491.13,48.06,NULL,0),
(800791770,33,-212.04,-505.86,50.91,NULL,0),
(800791770,34,-190.7,-502.36,52.76,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079177,800791770,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791860;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791860,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791860,1,-189.11,-479.76,54.02,NULL,0),
(800791860,2,-187.56,-488.17,54.05,NULL,0),
(800791860,3,-186.61,-478.29,54.04,NULL,0),
(800791860,4,-187.69,-468.94,54.09,NULL,0),
(800791860,5,-188.26,-486.0,54.04,NULL,0),
(800791860,6,-183.61,-497.14,53.61,NULL,0),
(800791860,7,-177.95,-502.32,53.91,NULL,0),
(800791860,8,-191.16,-502.81,52.86,NULL,0),
(800791860,9,-177.95,-502.32,53.91,NULL,0),
(800791860,10,-166.0,-503.37,54.99,NULL,0),
(800791860,11,-168.12,-503.96,54.48,NULL,0),
(800791860,12,-177.73,-502.62,53.91,NULL,0),
(800791860,13,-169.78,-507.98,53.59,NULL,0),
(800791860,14,-160.45,-507.88,53.27,NULL,0),
(800791860,15,-153.76,-516.42,52.54,NULL,0),
(800791860,16,-152.06,-528.58,50.21,NULL,1);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079186,800791860,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791880;
DELETE FROM `waypoint_path` WHERE `PathId`=800791880;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079188) AND `PathId`=800791880;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791890;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791890,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791890,1,-94.25,-400.69,57.76,NULL,0),
(800791890,2,-114.49,-393.16,56.66,NULL,0),
(800791890,3,-135.52,-406.14,57.98,NULL,0),
(800791890,4,-154.99,-400.08,56.5,NULL,0),
(800791890,5,-171.6,-403.33,57.05,NULL,0),
(800791890,6,-186.3,-422.38,54.31,NULL,0),
(800791890,7,-193.43,-440.73,53.55,NULL,0),
(800791890,8,-191.92,-454.98,54.5,NULL,0),
(800791890,9,-189.19,-481.08,54.01,NULL,0),
(800791890,10,-187.44,-493.87,53.54,NULL,0),
(800791890,11,-178.46,-502.0,53.89,NULL,0),
(800791890,12,-187.44,-493.87,53.54,NULL,0),
(800791890,13,-189.19,-481.08,54.01,NULL,0),
(800791890,14,-191.92,-454.98,54.5,NULL,0),
(800791890,15,-189.19,-481.08,54.01,NULL,0),
(800791890,16,-187.44,-493.87,53.54,NULL,0),
(800791890,17,-178.46,-502.0,53.89,NULL,0),
(800791890,18,-187.44,-493.87,53.54,NULL,0),
(800791890,19,-189.19,-481.08,54.01,NULL,0),
(800791890,20,-191.92,-454.98,54.5,NULL,0),
(800791890,21,-193.43,-440.73,53.55,NULL,0),
(800791890,22,-186.3,-422.38,54.31,NULL,0),
(800791890,23,-171.6,-403.33,57.05,NULL,0),
(800791890,24,-154.99,-400.08,56.5,NULL,0),
(800791890,25,-135.52,-406.14,57.98,NULL,0),
(800791890,26,-114.49,-393.16,56.66,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079189,800791890,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791960;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791960,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791960,1,-199.98,-576.73,20.98,4.454,22000),
(800791960,2,-192.08,-547.29,19.31,1.309,26000),
(800791960,3,-192.34,-547.75,19.31,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079196,800791960,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800791980;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800791980,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800791980,1,-208.01,-546.21,19.31,1.662,16000),
(800791980,2,-207.65,-546.09,19.31,NULL,0),
(800791980,3,-205.63,-572.29,20.98,4.789,15000);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079198,800791980,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792070;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792070,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792070,1,-284.02,-483.88,49.93,NULL,33000),
(800792070,2,-284.23,-485.69,49.95,NULL,0),
(800792070,3,-279.0,-485.99,48.91,NULL,0),
(800792070,4,-278.84,-490.92,49.24,NULL,0),
(800792070,5,-283.46,-493.58,49.2,NULL,0),
(800792070,6,-283.55,-514.03,48.91,NULL,0),
(800792070,7,-280.77,-519.9,48.86,NULL,0),
(800792070,8,-283.2,-521.42,48.64,NULL,10000),
(800792070,9,-283.31,-522.49,48.66,NULL,0),
(800792070,10,-274.22,-519.23,49.85,NULL,0),
(800792070,11,-275.34,-518.57,49.81,NULL,0),
(800792070,12,-283.06,-521.05,48.64,NULL,7000),
(800792070,13,-282.92,-519.98,48.62,NULL,0),
(800792070,14,-279.74,-485.23,48.99,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079207,800792070,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792080;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792080,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792080,1,-231.83,-558.14,19.31,2.37,16000),
(800792080,2,-232.19,-558.1,19.31,NULL,0),
(800792080,3,-226.43,-563.81,19.31,NULL,0),
(800792080,4,-219.59,-571.1,20.98,NULL,0),
(800792080,5,-211.99,-577.79,20.98,NULL,12000),
(800792080,6,-212.08,-577.36,20.98,NULL,0),
(800792080,7,-231.83,-558.14,19.31,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079208,800792080,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792090;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792090,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792090,1,-194.59,-586.26,20.98,NULL,15000),
(800792090,2,-199.7,-581.31,20.98,NULL,13000);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079209,800792090,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792120;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792120,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792120,1,-212.87,-592.36,20.98,4.069,15000),
(800792120,2,-213.17,-592.5,20.98,NULL,0),
(800792120,3,-207.48,-585.73,20.98,0.872,10000),
(800792120,4,-208.82,-587.37,21.48,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079212,800792120,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792130;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792130,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792130,1,-234.78,-574.08,19.31,NULL,0),
(800792130,2,-228.63,-562.48,19.31,NULL,0),
(800792130,3,-216.42,-552.24,19.31,NULL,0),
(800792130,4,-198.82,-550.13,19.31,NULL,0),
(800792130,5,-188.47,-557.79,19.31,NULL,0),
(800792130,6,-182.38,-566.18,19.31,NULL,0),
(800792130,7,-178.76,-577.11,19.31,NULL,0),
(800792130,8,-173.14,-587.1,19.32,NULL,8000),
(800792130,9,-178.76,-577.11,19.31,NULL,0),
(800792130,10,-182.38,-566.18,19.31,NULL,0),
(800792130,11,-188.47,-557.79,19.31,NULL,0),
(800792130,12,-198.82,-550.13,19.31,NULL,0),
(800792130,13,-216.42,-552.24,19.31,NULL,0),
(800792130,14,-228.63,-562.48,19.31,NULL,0),
(800792130,15,-234.78,-574.08,19.31,NULL,0),
(800792130,16,-236.19,-583.45,19.31,NULL,0),
(800792130,17,-230.18,-593.61,19.53,NULL,0),
(800792130,18,-222.14,-599.71,22.37,NULL,0),
(800792130,19,-213.66,-606.9,26.25,NULL,0),
(800792130,20,-199.07,-605.21,31.79,NULL,0),
(800792130,21,-191.25,-601.95,35.36,NULL,0),
(800792130,22,-199.07,-605.21,31.79,NULL,0),
(800792130,23,-213.66,-606.9,26.25,NULL,0),
(800792130,24,-222.14,-599.71,22.37,NULL,0),
(800792130,25,-230.18,-593.61,19.53,NULL,0),
(800792130,26,-236.19,-583.45,19.31,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079213,800792130,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792140;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792140,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792140,1,-158.41,-580.41,19.3,NULL,0),
(800792140,2,-139.72,-580.76,18.52,NULL,0),
(800792140,3,-131.47,-589.56,18.33,NULL,0),
(800792140,4,-130.63,-603.96,15.53,NULL,0),
(800792140,5,-130.12,-620.46,12.97,NULL,0),
(800792140,6,-127.79,-631.65,13.04,NULL,0),
(800792140,7,-113.73,-642.26,9.98,NULL,0),
(800792140,8,-103.51,-657.1,7.42,NULL,0),
(800792140,9,-113.73,-642.26,9.98,NULL,0),
(800792140,10,-127.79,-631.65,13.04,NULL,0),
(800792140,11,-130.12,-620.46,12.97,NULL,0),
(800792140,12,-130.63,-603.96,15.53,NULL,0),
(800792140,13,-131.47,-589.56,18.33,NULL,0),
(800792140,14,-139.72,-580.76,18.52,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079214,800792140,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316856,800792140,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792230;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792230,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792230,1,-309.31,-508.86,57.3,NULL,34000),
(800792230,2,-310.87,-514.59,54.4,NULL,0),
(800792230,3,-300.49,-516.39,51.41,NULL,0),
(800792230,4,-294.85,-517.71,48.96,NULL,0),
(800792230,5,-295.65,-525.09,49.31,NULL,0),
(800792230,6,-287.79,-525.94,49.65,NULL,14000),
(800792230,7,-287.84,-525.6,49.64,NULL,0),
(800792230,8,-294.98,-524.75,49.1,NULL,0),
(800792230,9,-296.04,-515.9,49.51,NULL,0),
(800792230,10,-310.82,-514.57,54.41,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079223,800792230,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792280;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792280,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792280,1,-247.07,-586.61,51.14,NULL,0),
(800792280,2,-248.59,-584.49,51.14,NULL,0),
(800792280,3,-251.88,-583.88,51.14,NULL,0),
(800792280,4,-255.13,-585.24,51.15,NULL,0),
(800792280,5,-254.31,-587.27,51.15,NULL,0),
(800792280,6,-274.53,-578.47,50.22,NULL,0),
(800792280,7,-277.5,-581.49,50.31,NULL,0),
(800792280,8,-276.72,-588.18,50.21,NULL,0),
(800792280,9,-286.49,-599.33,48.77,NULL,0),
(800792280,10,-306.93,-601.51,47.96,NULL,0),
(800792280,11,-308.79,-599.81,48.2,NULL,0),
(800792280,12,-294.04,-578.07,48.53,NULL,0),
(800792280,13,-290.56,-574.72,48.89,NULL,0),
(800792280,14,-289.32,-574.99,49.06,NULL,0),
(800792280,15,-289.63,-561.29,48.88,NULL,0),
(800792280,16,-297.99,-548.25,49.44,NULL,0),
(800792280,17,-296.79,-546.81,49.44,NULL,0),
(800792280,18,-296.26,-544.53,49.44,NULL,0),
(800792280,19,-297.51,-542.66,49.44,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079228,800792280,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792290;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792290,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792290,1,-286.74,-549.69,49.44,NULL,0),
(800792290,2,-286.55,-561.37,49.09,NULL,0),
(800792290,3,-291.01,-571.62,48.97,NULL,0),
(800792290,4,-298.57,-578.65,47.51,NULL,0),
(800792290,5,-305.55,-587.29,47.78,NULL,0),
(800792290,6,-306.79,-598.79,48.21,NULL,0),
(800792290,7,-302.51,-606.98,47.58,NULL,0),
(800792290,8,-291.7,-602.73,47.72,NULL,0),
(800792290,9,-279.93,-593.25,50.81,NULL,0),
(800792290,10,-268.7,-578.34,50.22,NULL,0),
(800792290,11,-257.36,-577.23,51.15,NULL,0),
(800792290,12,-268.7,-578.34,50.22,NULL,0),
(800792290,13,-279.93,-593.25,50.81,NULL,0),
(800792290,14,-291.7,-602.73,47.72,NULL,0),
(800792290,15,-302.51,-606.98,47.58,NULL,0),
(800792290,16,-306.79,-598.79,48.21,NULL,0),
(800792290,17,-305.55,-587.29,47.78,NULL,0),
(800792290,18,-298.57,-578.65,47.51,NULL,0),
(800792290,19,-291.01,-571.62,48.97,NULL,0),
(800792290,20,-286.55,-561.37,49.09,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079229,800792290,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316916,800792290,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792330;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792330,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792330,1,-247.1,-578.55,51.2,NULL,0),
(800792330,2,-266.95,-578.13,50.43,NULL,0),
(800792330,3,-273.79,-585.16,50.42,NULL,0),
(800792330,4,-282.28,-597.9,50.12,NULL,0),
(800792330,5,-296.1,-603.58,47.52,NULL,0),
(800792330,6,-306.11,-595.06,48.03,NULL,0),
(800792330,7,-298.44,-578.72,47.53,NULL,0),
(800792330,8,-290.47,-567.01,49.17,NULL,0),
(800792330,9,-298.44,-578.72,47.53,NULL,0),
(800792330,10,-306.11,-595.06,48.03,NULL,0),
(800792330,11,-296.1,-603.58,47.52,NULL,0),
(800792330,12,-282.28,-597.9,50.12,NULL,0),
(800792330,13,-273.79,-585.16,50.42,NULL,0),
(800792330,14,-266.95,-578.13,50.43,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079233,800792330,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316932,800792330,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792460;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792460,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792460,1,-292.02,-553.3,49.45,NULL,0),
(800792460,2,-296.85,-570.19,48.58,NULL,0),
(800792460,3,-302.37,-581.19,47.61,NULL,0),
(800792460,4,-301.97,-593.96,48.12,NULL,0),
(800792460,5,-293.55,-601.58,47.48,NULL,0),
(800792460,6,-279.0,-595.66,51.05,NULL,0),
(800792460,7,-274.24,-583.78,50.23,NULL,0),
(800792460,8,-265.88,-577.0,50.53,NULL,0),
(800792460,9,-252.44,-578.5,51.15,NULL,0),
(800792460,10,-265.88,-577.0,50.53,NULL,0),
(800792460,11,-274.24,-583.78,50.23,NULL,0),
(800792460,12,-279.0,-595.66,51.05,NULL,0),
(800792460,13,-293.55,-601.58,47.48,NULL,0),
(800792460,14,-301.97,-593.96,48.12,NULL,0),
(800792460,15,-302.37,-581.19,47.61,NULL,0),
(800792460,16,-296.85,-570.19,48.58,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079246,800792460,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316984,800792460,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792540;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792540,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792540,1,-111.36,-617.72,13.4,NULL,0),
(800792540,2,-117.82,-622.42,14.22,NULL,0),
(800792540,3,-118.58,-623.9,15.23,NULL,0),
(800792540,4,-123.61,-626.37,13.38,NULL,0),
(800792540,5,-123.37,-630.05,13.39,NULL,0),
(800792540,6,-119.49,-633.38,13.13,NULL,0),
(800792540,7,-107.7,-649.36,7.02,NULL,0),
(800792540,8,-103.64,-659.36,7.42,NULL,0),
(800792540,9,-108.41,-667.52,7.41,NULL,0),
(800792540,10,-108.16,-667.3,7.41,NULL,0),
(800792540,11,-95.7,-663.34,7.41,NULL,0),
(800792540,12,-114.81,-644.92,10.02,NULL,0),
(800792540,13,-133.62,-636.24,14.29,NULL,0),
(800792540,14,-137.67,-628.05,14.88,NULL,0),
(800792540,15,-135.1,-591.23,19.06,NULL,0),
(800792540,16,-137.55,-586.06,18.17,NULL,0),
(800792540,17,-141.38,-582.31,18.67,NULL,0),
(800792540,18,-145.32,-584.5,18.8,NULL,0),
(800792540,19,-147.06,-586.91,18.85,NULL,0),
(800792540,20,-146.37,-588.89,19.37,NULL,0),
(800792540,21,-146.6,-587.24,18.89,NULL,0),
(800792540,22,-144.88,-584.57,18.8,NULL,0),
(800792540,23,-140.9,-582.2,18.61,NULL,0),
(800792540,24,-140.05,-584.78,18.29,NULL,0),
(800792540,25,-128.18,-599.08,16.65,NULL,0),
(800792540,26,-127.13,-610.2,14.47,NULL,0),
(800792540,27,-117.73,-618.59,14.12,NULL,0),
(800792540,28,-108.56,-619.66,13.83,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079254,800792540,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792600;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792600,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792600,1,-103.95,-654.06,7.42,NULL,0),
(800792600,2,-108.64,-644.97,8.17,NULL,0),
(800792600,3,-133.58,-631.97,14.09,NULL,0),
(800792600,4,-128.9,-620.37,12.89,NULL,0),
(800792600,5,-118.38,-617.18,14.06,NULL,0),
(800792600,6,-131.37,-609.91,13.82,NULL,0),
(800792600,7,-130.78,-599.51,16.11,NULL,0),
(800792600,8,-132.14,-587.57,18.37,NULL,0),
(800792600,9,-140.86,-577.78,18.73,NULL,0),
(800792600,10,-153.78,-579.96,19.31,NULL,0),
(800792600,11,-140.86,-577.78,18.73,NULL,0),
(800792600,12,-132.14,-587.57,18.37,NULL,0),
(800792600,13,-130.78,-599.51,16.11,NULL,0),
(800792600,14,-131.37,-609.91,13.82,NULL,0),
(800792600,15,-118.38,-617.18,14.06,NULL,0),
(800792600,16,-128.9,-620.37,12.89,NULL,0),
(800792600,17,-133.58,-631.97,14.09,NULL,0),
(800792600,18,-108.64,-644.97,8.17,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079260,800792600,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25317040,800792600,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792830;
DELETE FROM `waypoint_path` WHERE `PathId`=800792830;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079283) AND `PathId`=800792830;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792840;
DELETE FROM `waypoint_path` WHERE `PathId`=800792840;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079284) AND `PathId`=800792840;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792850;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792850,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792850,1,-226.54,-564.53,51.23,NULL,0),
(800792850,2,-209.75,-553.33,51.23,NULL,0),
(800792850,3,-186.41,-561.53,51.23,NULL,0),
(800792850,4,-179.54,-580.25,45.52,NULL,0),
(800792850,5,-192.47,-603.79,34.47,NULL,0),
(800792850,6,-214.6,-604.65,25.75,NULL,0),
(800792850,7,-231.67,-588.09,19.31,NULL,0),
(800792850,8,-234.65,-569.72,19.31,NULL,0),
(800792850,9,-225.23,-556.56,19.31,NULL,0),
(800792850,10,-209.06,-551.34,19.31,NULL,0),
(800792850,11,-190.22,-555.42,19.31,NULL,0),
(800792850,12,-178.38,-569.77,19.31,NULL,0),
(800792850,13,-176.28,-580.13,19.31,NULL,0),
(800792850,14,-151.22,-579.63,19.31,NULL,0),
(800792850,15,-139.72,-580.76,18.52,NULL,0),
(800792850,16,-130.08,-598.42,16.41,NULL,0),
(800792850,17,-129.91,-617.78,13.53,NULL,0),
(800792850,18,-127.71,-634.46,13.02,NULL,0),
(800792850,19,-109.16,-646.92,8.09,NULL,0),
(800792850,20,-101.89,-660.66,7.51,NULL,0),
(800792850,21,-109.16,-646.92,8.09,NULL,0),
(800792850,22,-127.71,-634.46,13.02,NULL,0),
(800792850,23,-129.91,-617.78,13.53,NULL,0),
(800792850,24,-130.08,-598.42,16.41,NULL,0),
(800792850,25,-139.72,-580.76,18.52,NULL,0),
(800792850,26,-176.28,-580.13,19.31,NULL,0),
(800792850,27,-178.38,-569.77,19.31,NULL,0),
(800792850,28,-190.22,-555.42,19.31,NULL,0),
(800792850,29,-209.06,-551.34,19.31,NULL,0),
(800792850,30,-225.23,-556.56,19.31,NULL,0),
(800792850,31,-234.65,-569.72,19.31,NULL,0),
(800792850,32,-231.67,-588.09,19.31,NULL,0),
(800792850,33,-214.6,-604.65,25.75,NULL,0),
(800792850,34,-192.47,-603.79,34.47,NULL,0),
(800792850,35,-179.54,-580.25,45.52,NULL,0),
(800792850,36,-186.41,-561.53,51.23,NULL,0),
(800792850,37,-209.75,-553.33,51.23,NULL,0),
(800792850,38,-226.54,-564.53,51.23,NULL,0),
(800792850,39,-230.24,-579.24,51.28,NULL,0),
(800792850,40,-254.89,-578.32,51.14,NULL,0),
(800792850,41,-270.39,-580.42,49.79,NULL,0),
(800792850,42,-293.24,-604.67,47.67,NULL,0),
(800792850,43,-308.09,-589.34,47.7,NULL,0),
(800792850,44,-293.24,-604.67,47.67,NULL,0),
(800792850,45,-270.39,-580.42,49.79,NULL,0),
(800792850,46,-254.89,-578.32,51.14,NULL,0),
(800792850,47,-230.24,-579.24,51.28,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079285,800792850,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792890;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792890,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792890,1,-102.52,-697.94,8.84,NULL,1000),
(800792890,2,-102.62,-710.49,9.02,NULL,0),
(800792890,3,-102.22,-716.54,8.73,NULL,0),
(800792890,4,-103.39,-722.86,8.51,NULL,0),
(800792890,5,-102.22,-716.54,8.73,NULL,0),
(800792890,6,-102.62,-710.49,9.02,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079289,800792890,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792900;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800792900,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800792900,1,-89.95,-719.42,8.57,NULL,1000),
(800792900,2,-89.86,-712.89,8.77,NULL,0),
(800792900,3,-89.5,-703.43,9.0,NULL,0),
(800792900,4,-89.75,-687.98,8.01,NULL,0),
(800792900,5,-89.5,-703.33,8.99,NULL,0),
(800792900,6,-89.86,-712.89,8.77,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079290,800792900,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800792920;
DELETE FROM `waypoint_path` WHERE `PathId`=800792920;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079292,25317168) AND `PathId`=800792920;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793020;
DELETE FROM `waypoint_path` WHERE `PathId`=800793020;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079302,25317208) AND `PathId`=800793020;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793100;
DELETE FROM `waypoint_path` WHERE `PathId`=800793100;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079310,25317240) AND `PathId`=800793100;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793130;
DELETE FROM `waypoint_path` WHERE `PathId`=800793130;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079313,25317252) AND `PathId`=800793130;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793220;
DELETE FROM `waypoint_path` WHERE `PathId`=800793220;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079322,25317288) AND `PathId`=800793220;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793310;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800793310,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800793310,1,-19.69,-817.71,19.67,NULL,9000),
(800793310,2,-17.43,-818.64,19.81,NULL,0),
(800793310,3,-16.22,-817.13,19.88,NULL,0),
(800793310,4,-17.09,-806.59,19.85,NULL,0),
(800793310,5,-27.24,-794.38,19.28,NULL,0),
(800793310,6,-35.7,-787.36,18.89,NULL,0),
(800793310,7,-46.87,-782.29,18.41,NULL,0),
(800793310,8,-56.69,-779.28,18.04,NULL,0),
(800793310,9,-66.52,-778.34,17.72,NULL,0),
(800793310,10,-77.28,-778.68,17.42,NULL,0),
(800793310,11,-80.86,-779.43,17.34,NULL,0),
(800793310,12,-83.41,-778.94,17.65,NULL,0),
(800793310,13,-85.22,-779.51,17.61,NULL,0),
(800793310,14,-91.67,-782.14,17.11,NULL,0),
(800793310,15,-101.11,-785.77,16.97,NULL,0),
(800793310,16,-100.73,-787.2,16.99,NULL,0),
(800793310,17,-102.61,-787.96,16.97,NULL,0),
(800793310,18,-104.86,-787.12,16.92,NULL,0),
(800793310,19,-116.8,-794.6,16.81,NULL,0),
(800793310,20,-120.4,-805.06,16.95,NULL,8000),
(800793310,21,-122.42,-798.3,16.75,NULL,0),
(800793310,22,-134.4,-792.65,17.47,NULL,5000),
(800793310,23,-128.0,-802.27,17.1,NULL,0),
(800793310,24,-134.23,-792.84,17.46,NULL,0),
(800793310,25,-117.03,-794.84,16.81,NULL,0),
(800793310,26,-104.98,-787.26,16.92,NULL,0),
(800793310,27,-103.3,-786.54,16.94,NULL,0),
(800793310,28,-102.48,-787.72,16.97,NULL,0),
(800793310,29,-89.52,-790.72,18.62,NULL,0),
(800793310,30,-102.48,-787.72,16.97,NULL,0),
(800793310,31,-100.29,-786.72,16.99,NULL,0),
(800793310,32,-91.9,-782.02,17.11,NULL,0),
(800793310,33,-85.02,-780.51,17.25,NULL,0),
(800793310,34,-84.48,-781.75,17.27,NULL,0),
(800793310,35,-82.29,-781.13,17.32,NULL,0),
(800793310,36,-82.32,-779.74,17.31,NULL,0),
(800793310,37,-77.34,-778.61,17.42,NULL,0),
(800793310,38,-66.61,-778.23,17.7,NULL,0),
(800793310,39,-56.7,-779.3,18.03,NULL,0),
(800793310,40,-46.76,-781.83,18.4,NULL,0),
(800793310,41,-35.69,-787.28,18.89,NULL,0),
(800793310,42,-27.3,-794.8,19.27,NULL,0),
(800793310,43,-17.85,-807.02,19.8,NULL,0),
(800793310,44,-16.28,-816.93,19.88,NULL,0),
(800793310,45,-17.21,-819.07,19.82,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079331,800793310,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793330;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800793330,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800793330,1,-56.57,-830.98,41.93,NULL,0),
(800793330,2,-56.51,-826.07,41.92,NULL,0),
(800793330,3,-55.78,-812.33,41.97,NULL,0),
(800793330,4,-50.19,-809.09,42.5,NULL,0),
(800793330,5,-63.77,-808.27,41.22,NULL,0),
(800793330,6,-79.46,-807.55,39.84,NULL,0),
(800793330,7,-91.97,-808.26,38.83,NULL,0),
(800793330,8,-103.57,-814.18,37.99,NULL,0),
(800793330,9,-102.97,-824.11,38.04,NULL,0),
(800793330,10,-92.64,-831.09,38.81,NULL,0),
(800793330,11,-76.55,-835.92,40.12,NULL,0),
(800793330,12,-65.46,-836.7,41.12,NULL,0),
(800793330,13,-64.13,-832.95,41.23,NULL,2000);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079333,800793330,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793440;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800793440,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800793440,1,-69.32,-850.15,16.93,NULL,1000),
(800793440,2,-66.98,-855.53,17.11,NULL,0),
(800793440,3,-59.46,-857.24,17.35,NULL,0),
(800793440,4,-50.31,-855.71,18.3,NULL,0),
(800793440,5,-35.34,-851.6,18.97,NULL,0),
(800793440,6,-27.45,-842.36,19.31,NULL,0),
(800793440,7,-21.12,-832.78,19.62,NULL,0),
(800793440,8,-18.8,-829.07,19.76,NULL,0),
(800793440,9,-20.69,-833.73,19.66,NULL,0),
(800793440,10,-26.84,-843.59,19.35,NULL,0),
(800793440,11,-36.8,-850.12,18.88,NULL,0),
(800793440,12,-50.31,-856.98,18.31,NULL,0),
(800793440,13,-59.6,-855.61,17.34,NULL,0),
(800793440,14,-77.49,-856.55,16.91,NULL,0),
(800793440,15,-91.12,-853.85,17.19,NULL,0),
(800793440,16,-103.98,-848.83,17.0,NULL,0),
(800793440,17,-113.17,-842.34,16.92,NULL,0),
(800793440,18,-123.85,-832.82,16.9,NULL,0),
(800793440,19,-126.51,-822.9,16.83,NULL,0),
(800793440,20,-122.66,-832.29,16.93,NULL,0),
(800793440,21,-114.25,-843.25,16.88,NULL,0),
(800793440,22,-103.26,-847.57,17.03,NULL,0),
(800793440,23,-90.66,-852.49,17.2,NULL,0),
(800793440,24,-78.37,-857.97,17.44,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079344,800793440,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793520;
DELETE FROM `waypoint_path` WHERE `PathId`=800793520;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid` IN (20079352,25317408) AND `PathId`=800793520;
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793730;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800793730,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800793730,1,-187.69,-491.22,53.53,NULL,0),
(800793730,2,-187.07,-501.11,52.82,NULL,0),
(800793730,3,-198.58,-506.25,53.05,NULL,0),
(800793730,4,-210.26,-506.27,51.19,NULL,0),
(800793730,5,-217.77,-497.89,49.24,NULL,0),
(800793730,6,-227.0,-486.99,48.56,NULL,0),
(800793730,7,-239.54,-479.86,49.07,NULL,0),
(800793730,8,-257.0,-479.81,49.44,NULL,0),
(800793730,9,-239.54,-479.86,49.07,NULL,0),
(800793730,10,-227.0,-486.99,48.56,NULL,0),
(800793730,11,-217.77,-497.89,49.24,NULL,0),
(800793730,12,-210.26,-506.27,51.19,NULL,0),
(800793730,13,-198.58,-506.25,53.05,NULL,0),
(800793730,14,-187.07,-501.11,52.82,NULL,0),
(800793730,15,-187.69,-491.22,53.53,NULL,0),
(800793730,16,-191.73,-483.35,54.04,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079373,800793730,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25317492,800793730,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path_node` WHERE `PathId`=800793740;
INSERT IGNORE INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800793740,0,0,NULL,'VMaNGOS 1.12 spawn path');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800793740,1,-222.82,-489.6,48.53,NULL,0),
(800793740,2,-214.43,-502.15,50.96,NULL,0),
(800793740,3,-215.16,-513.85,51.2,NULL,0),
(800793740,4,-214.43,-502.15,50.96,NULL,0),
(800793740,5,-222.82,-489.6,48.53,NULL,0),
(800793740,6,-248.54,-481.88,49.45,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079374,800793740,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25317496,800793740,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);

-- creature addons (stand state, sheath, emote, auras)
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20000008,0,0,0,0,0,0,1,0,233,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=233, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20000111,0,0,0,0,0,0,1,0,233,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=233, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20000126,0,0,0,0,0,0,1,0,234,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=234, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079082,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316328,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316329,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079095,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316380,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316381,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079097,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316388,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316389,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079103,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316412,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316413,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079106,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316424,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25316425,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20079322,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (25317288,0,0,0,0,0,0,1,0,0,0,0,0,0,NULL) ON DUPLICATE KEY UPDATE `StandState`=0, `SheathState`=1, `emote`=0, `auras`=NULL;

-- formations
DELETE FROM `creature_formations` WHERE `memberGUID`=20000642;
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20048731,20000642,0.0,0.0,3,0,0);
DELETE FROM `creature_formations` WHERE `memberGUID`=20048690;
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20048696,20048690,15.0,180.0,515,0,0);
DELETE FROM `creature_formations` WHERE `memberGUID`=20048703;
DELETE FROM `creature_formations` WHERE `memberGUID`=20079114;
DELETE FROM `creature_formations` WHERE `memberGUID`=20079115;
DELETE FROM `creature_formations` WHERE `memberGUID`=20079144;
DELETE FROM `creature_formations` WHERE `memberGUID`=20079151;
DELETE FROM `creature_formations` WHERE `memberGUID`=20079170;
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20079177,20079170,2.2,260.696,515,0,0);
DELETE FROM `creature_formations` WHERE `memberGUID`=20079188;
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20079189,20079188,2.0,92.246,515,0,0);
DELETE FROM `creature_formations` WHERE `memberGUID`=20079283;
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20079285,20079283,2.0,93.392,515,0,0);
DELETE FROM `creature_formations` WHERE `memberGUID`=20079284;
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20079285,20079284,2.0,180.482,515,0,0);
DELETE FROM `creature_formations` WHERE `memberGUID`=20079336;
DELETE FROM `creature_formations` WHERE `memberGUID`=20079368;
DELETE FROM `creature_formations` WHERE `memberGUID`=20079373;
UPDATE `creature` SET `MovementType`=2 WHERE `guid` IN (20079373,25317492);  -- walks its own path again
DELETE FROM `creature_formations` WHERE `memberGUID`=20079383;
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20048696,20048696,0,0,515,0,0) ON DUPLICATE KEY UPDATE `leaderGUID`=VALUES(`leaderGUID`), `dist`=0, `angle`=0, `groupAI`=VALUES(`groupAI`);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20048731,20048731,0,0,3,0,0) ON DUPLICATE KEY UPDATE `leaderGUID`=VALUES(`leaderGUID`), `dist`=0, `angle`=0, `groupAI`=VALUES(`groupAI`);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20079177,20079177,0,0,515,0,0) ON DUPLICATE KEY UPDATE `leaderGUID`=VALUES(`leaderGUID`), `dist`=0, `angle`=0, `groupAI`=VALUES(`groupAI`);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20079189,20079189,0,0,515,0,0) ON DUPLICATE KEY UPDATE `leaderGUID`=VALUES(`leaderGUID`), `dist`=0, `angle`=0, `groupAI`=VALUES(`groupAI`);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20079285,20079285,0,0,515,0,0) ON DUPLICATE KEY UPDATE `leaderGUID`=VALUES(`leaderGUID`), `dist`=0, `angle`=0, `groupAI`=VALUES(`groupAI`);

-- gameobjects

-- ------------------------------------------------------------------------------------------------------------------
-- By hand: the rework's creature_linking rows in Deadmines
-- ------------------------------------------------------------------------------------------------------------------
-- Rhahk'Zor's two guards (1725) and VanCleef's two Blackguards (636) aggro with their boss and pull him (linking 1|2).
-- A formation without FLAG_IDLE_IN_FORMATION: they assist both ways but stay at their spot when Rhahk'Zor walks.
DELETE FROM `creature_formations` WHERE `memberGUID` IN (20079168, 20079165, 20079167, 20079336, 20079368, 20079383);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(20079168,20079168,0,0,3,0,0),
(20079168,20079165,0,0,3,0,0),
(20079168,20079167,0,0,3,0,0),
(20079336,20079336,0,0,3,0,0),
(20079336,20079368,0,0,3,0,0),
(20079336,20079383,0,0,3,0,0);

-- Patrols that only come out once a boss is dead (linking 2048, FLAG_CANT_SPAWN_IF_BOSS_ALIVE), as instance spawn
-- groups on the boss states the Deadmines instance script keeps (0 Rhahk'Zor, 1 Sneed, 2 Gilnid; 8 = 1 << DONE):
-- Rhahk'Zor: the rat 79186 and the Overseer/Evoker pair 79189/79188; Sneed: the pair 79177/79170 (walked from the start
-- before, the Shredder's patrol); Gilnid: the Taskmaster/Wizard trio 79285/79283/79284.
DELETE FROM `instance_spawn_groups` WHERE `spawnGroupId` IN (48203900, 48203901, 48203902);
DELETE FROM `spawn_group` WHERE `groupId` IN (48203900, 48203901, 48203902);
DELETE FROM `spawn_group_template` WHERE `groupId` IN (48203900, 48203901, 48203902);
INSERT INTO `spawn_group_template` (`groupId`,`groupName`,`groupFlags`) VALUES
(48203900,'Deadmines - patrol after Rhahk''Zor',4),
(48203901,'Deadmines - patrol after Sneed',4),
(48203902,'Deadmines - patrol after Gilnid',4);
INSERT INTO `spawn_group` (`groupId`,`spawnType`,`spawnId`) VALUES
(48203900,0,20079186),(48203900,0,20079188),(48203900,0,20079189),
(48203901,0,20079170),(48203901,0,20079177),
(48203902,0,20079283),(48203902,0,20079284),(48203902,0,20079285);
INSERT INTO `instance_spawn_groups` (`instanceMapId`,`bossStateId`,`bossStates`,`spawnGroupId`,`flags`) VALUES
(36,0,8,48203900,1),
(36,1,8,48203901,1),
(36,2,8,48203902,1);

-- Factory, Foundry and Mast Room doors: locked (GO_FLAG_LOCKED), only the instance script opens them at the boss
-- deaths; before they could be clicked open past Rhahk'Zor, Sneed and Gilnid.
UPDATE `gameobject_template_addon` SET `flags` = `flags` | 2 WHERE `entry` IN (13965, 16399, 16400);
