-- Hyjal Summit (raid 2981): a way back from the Wild King's room. Until now only a GM command or the hearthstone led out of it.
-- The portal opens when he is dead (boss state 12, state 3 = done) at the raid's landing spot and leads to the lower Jereman (278025), who takes
-- "The Wild King Must Die" (99602).
-- INFERRED: all of it. No guide or video at hand shows how the raid leaves on live. Look is that of the Portal to the Dream (633661).
-- Entry 9298104 is our own. Safe to run again.
DELETE FROM `gameobject_template` WHERE `entry` = 9298104;
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `size`, `ScriptName`, `VerifiedBuild`) VALUES
(9298104, 10, 122797, 'Portal to The Rootspire', 1, 'classic_go_hyjal_wild_king_way_back', 0);

DELETE FROM `gameobject` WHERE `guid` = 48182704;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `VerifiedBuild`) VALUES
(48182704, 9298104, 2981, '242,255', -4751, 14274, 917, 3.1416, 0, 0, 1, 0, 7200, 255, 1, 0);

DELETE FROM `spawn_group_template` WHERE `groupId` = 298104;
INSERT INTO `spawn_group_template` (`groupId`, `groupName`, `groupFlags`) VALUES
(298104, 'Hyjal Summit - Portal back (Wild King dead)', 4);
DELETE FROM `spawn_group` WHERE `groupId` = 298104;
INSERT INTO `spawn_group` (`groupId`, `spawnType`, `spawnId`) VALUES
(298104, 1, 48182704);
DELETE FROM `instance_spawn_groups` WHERE `spawnGroupId` = 298104;
INSERT INTO `instance_spawn_groups` (`instanceMapId`, `bossStateId`, `bossStates`, `spawnGroupId`, `flags`) VALUES
(2981, 12, 8, 298104, 1);
