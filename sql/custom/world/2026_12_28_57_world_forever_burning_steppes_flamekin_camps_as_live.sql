-- WoW Forever: Burning Steppes, the Flamekin camps as live has them (35 live capture sessions, Efficient Games data agrees).
-- Live has NO Flamekin around Magma Lord Bokk (-8160,-1300): 13 sessions saw Bokk there, never a Flamekin within 60 yd. But it does have two
-- camps we lack, both among the Greater Obsidian Elementals: five spots at -7875,-1475 (all five filled in each of 8 sessions) and four at
-- -7885,-1555 (5 sessions). On every spot a Flamekin Torcher 9778 one time and a Flamekin Rager 9779 the next, so they are one-of-two pools,
-- just like ours. The five one-of-two pools of the Bokk ring (1005310-1005314, VMaNGOS inline) move onto the first camp, and the second
-- camp gets four new pools of the same kind (48198040-48198043, guids 48198430-48198437). Positions and facing are the captured ones.
-- Nothing else hangs on these spawns (no formation, script, event or spawn group). The other Flamekin camps, which no capture
-- watched, stay. Undo: ow6-1225-UNDO-2026_12_28_57.sql (library). Safe to run again.
UPDATE `creature` SET `position_x`=-7879.49,`position_y`=-1468.46,`position_z`=141.14,`orientation`=2.465,`currentwaypoint`=0 WHERE `guid` IN (20005310,25021240) AND `id` IN (9778,9779);
UPDATE `creature` SET `position_x`=-7872.19,`position_y`=-1468.5,`position_z`=144.68,`orientation`=0.263,`currentwaypoint`=0 WHERE `guid` IN (20005311,25021244) AND `id` IN (9778,9779);
UPDATE `creature` SET `position_x`=-7863.49,`position_y`=-1488.26,`position_z`=144.79,`orientation`=2.72,`currentwaypoint`=0 WHERE `guid` IN (20005312,25021248) AND `id` IN (9778,9779);
UPDATE `creature` SET `position_x`=-7877.18,`position_y`=-1475.18,`position_z`=144.68,`orientation`=1.809,`currentwaypoint`=0 WHERE `guid` IN (20005313,25021252) AND `id` IN (9778,9779);
UPDATE `creature` SET `position_x`=-7870.11,`position_y`=-1477.59,`position_z`=141.44,`orientation`=3.514,`currentwaypoint`=0 WHERE `guid` IN (20005314,25021256) AND `id` IN (9778,9779);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 48198430 AND 48198437;
DELETE FROM `pool_template` WHERE `entry` BETWEEN 48198040 AND 48198043;
DELETE FROM `creature` WHERE `guid` BETWEEN 48198430 AND 48198437;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES
(48198040,1,'Burning Steppes, Flamekin Torcher or Rager (live camp -7885,-1555)'),
(48198041,1,'Burning Steppes, Flamekin Torcher or Rager (live camp -7885,-1555)'),
(48198042,1,'Burning Steppes, Flamekin Torcher or Rager (live camp -7885,-1555)'),
(48198043,1,'Burning Steppes, Flamekin Torcher or Rager (live camp -7885,-1555)');
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48198430,9778,0,0,0,'0',0,0,0,-1,0,0,-7879.33,-1551.4,132.93,1.962,500,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48198431,9779,0,0,0,'0',0,0,0,-1,0,0,-7879.33,-1551.4,132.93,1.962,500,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48198432,9778,0,0,0,'0',0,0,0,-1,0,0,-7879.29,-1561.0,131.28,0.272,500,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48198433,9779,0,0,0,'0',0,0,0,-1,0,0,-7879.29,-1561.0,131.28,0.272,500,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48198434,9778,0,0,0,'0',0,0,0,-1,0,0,-7890.19,-1558.02,132.53,1.239,500,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48198435,9779,0,0,0,'0',0,0,0,-1,0,0,-7890.19,-1558.02,132.53,1.239,500,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48198436,9778,0,0,0,'0',0,0,0,-1,0,0,-7892.61,-1555.93,133.05,4.888,500,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48198437,9779,0,0,0,'0',0,0,0,-1,0,0,-7892.61,-1555.93,133.05,4.888,500,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0);
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES
(0,48198430,48198040,0,'Flamekin Torcher'),
(0,48198431,48198040,0,'Flamekin Rager'),
(0,48198432,48198041,0,'Flamekin Torcher'),
(0,48198433,48198041,0,'Flamekin Rager'),
(0,48198434,48198042,0,'Flamekin Torcher'),
(0,48198435,48198042,0,'Flamekin Rager'),
(0,48198436,48198043,0,'Flamekin Torcher'),
(0,48198437,48198043,0,'Flamekin Rager');
