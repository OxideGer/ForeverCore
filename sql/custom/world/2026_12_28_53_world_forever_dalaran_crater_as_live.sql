-- WoW Forever: the Dalaran crater in Alterac, as live has it today.
-- 1. Kirin Tor Guard 246848: live has six posts that we lack: three on the west road (-97,207, -15,212 and -6,196), two by the west tower
--    (66,354 and 68,361) and one at 233,174 by the gate. Each was captured on the same spot in 2-4 of the 35 live sessions. Our other 21 guards already
--    stand on their live spots. The guards that only a single session saw (they're on patrol) are not added; there is no path for them.
-- 2. Dalaran Summoner 2358 and Elemental Slave 2359: live has none on the west floor of the crater (x below 130). Several sessions looked
--    straight down on it from the guard posts, and Efficient Games (https://efficient.games, CC BY 4.0) recorded 96+94 Summoners and
--    167+94 Slaves, every one at x 315 or more. Six Summoners and eight Slaves move to the eastern spots where live has them and we had none
--    (heights from the server's ground check); the other 5 and 2 go. That leaves 22 Summoners and 38 Slaves on the east side, which is
--    plenty for Dalaran Patrols 545 (6 + 8 kills). Nothing else hangs on these spawns: no pool, formation, script or event.
-- Undo: ow4-1225-UNDO-2026_12_28_53.sql (library). Safe to run again.
DELETE FROM `creature` WHERE `guid` BETWEEN 48198420 AND 48198425;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48198420,246848,0,0,0,'0',0,0,0,-1,0,1,-96.93,206.77,56.67,5.859,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48198421,246848,0,0,0,'0',0,0,0,-1,0,1,-14.83,212.04,81.73,3.926,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48198422,246848,0,0,0,'0',0,0,0,-1,0,1,-5.88,195.84,81.72,3.468,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48198423,246848,0,0,0,'0',0,0,0,-1,0,1,66.52,354.42,101.48,1.629,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48198424,246848,0,0,0,'0',0,0,0,-1,0,1,68.53,361.11,101.48,4.427,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48198425,246848,0,0,0,'0',0,0,0,-1,0,1,233.17,173.69,109.82,5.138,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);
UPDATE `creature` SET `position_x`=344.4,`position_y`=49.5,`position_z`=55.19,`currentwaypoint`=0 WHERE `guid`=20016797 AND `id`=2358;
UPDATE `creature` SET `position_x`=431.8,`position_y`=136.9,`position_z`=44.67,`currentwaypoint`=0 WHERE `guid`=20016853 AND `id`=2358;
UPDATE `creature` SET `position_x`=418.0,`position_y`=101.0,`position_z`=46.71,`currentwaypoint`=0 WHERE `guid`=20016856 AND `id`=2358;
UPDATE `creature` SET `position_x`=440.1,`position_y`=112.7,`position_z`=44.4,`currentwaypoint`=0 WHERE `guid`=20016859 AND `id`=2358;
UPDATE `creature` SET `position_x`=371.3,`position_y`=50.0,`position_z`=52.88,`currentwaypoint`=0 WHERE `guid`=20016865 AND `id`=2358;
UPDATE `creature` SET `position_x`=512.3,`position_y`=156.1,`position_z`=45.56,`currentwaypoint`=0 WHERE `guid`=20016869 AND `id`=2358;
UPDATE `creature` SET `position_x`=339.5,`position_y`=58.1,`position_z`=54.21,`currentwaypoint`=0 WHERE `guid`=20016861 AND `id`=2359;
UPDATE `creature` SET `position_x`=480.1,`position_y`=86.7,`position_z`=47.31,`currentwaypoint`=0 WHERE `guid`=20016866 AND `id`=2359;
UPDATE `creature` SET `position_x`=492.6,`position_y`=157.1,`position_z`=43.92,`currentwaypoint`=0 WHERE `guid`=20016867 AND `id`=2359;
UPDATE `creature` SET `position_x`=464.6,`position_y`=101.2,`position_z`=45.9,`currentwaypoint`=0 WHERE `guid`=20016868 AND `id`=2359;
UPDATE `creature` SET `position_x`=482.1,`position_y`=114.7,`position_z`=44.81,`currentwaypoint`=0 WHERE `guid`=20016871 AND `id`=2359;
UPDATE `creature` SET `position_x`=515.5,`position_y`=92.2,`position_z`=47.13,`currentwaypoint`=0 WHERE `guid`=20016874 AND `id`=2359;
UPDATE `creature` SET `position_x`=522.7,`position_y`=190.2,`position_z`=42.77,`currentwaypoint`=0 WHERE `guid`=20016875 AND `id`=2359;
UPDATE `creature` SET `position_x`=529.9,`position_y`=131.8,`position_z`=44.48,`currentwaypoint`=0 WHERE `guid`=20016912 AND `id`=2359;
DELETE FROM `creature` WHERE `guid` IN (20016870,20016872,20016877,20016915,20016986) AND `id`=2358;
DELETE FROM `creature` WHERE `guid` IN (20016916,20018031) AND `id`=2359;
