-- Classic 1.60 (Forever): two additions to 2026_12_28_46. Safe to run again.

-- Dustwraith (Zul'Farrak) is a rare: he is there in 30 % of the runs, 7.5 % at each of his four spots (cMaNGOS classic-db pool 46102, GPL). In the
-- other runs a Scarab walks at the first spot.
DELETE FROM `creature` WHERE `guid`=48202820;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`MovementType`,`curHealthPct`)
SELECT 48202820,7269,209,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,5,1,NULL FROM `creature` WHERE `guid`=48202813;
UPDATE `pool_members` SET `chance`=7.5 WHERE `type`=0 AND `spawnId` BETWEEN 48202813 AND 48202816 AND `poolSpawnId`=48202813;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId`=48202820;
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES (0,48202820,48202813,0,'Scarab instead of Dustwraith');

-- Two engineering trainers (5174, 11017) taught "Deprecated BKP Impact Shot" (3964). No trainer list of live or vanilla has it.
DELETE FROM `trainer_spell` WHERE `SpellId`=3964;
