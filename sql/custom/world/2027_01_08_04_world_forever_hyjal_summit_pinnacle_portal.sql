-- Hyjal Summit (raid 2981): the portal to the Pinnacle of the Dream, and the Wild King in his room there.
-- Until now the last boss stood at the far end of the Southern Peaks and there was no way to the Pinnacle.
-- Live data:
--   Portal to the Dream 633661, type 22, display 122797 (Wowhead, https://www.wowhead.com/forever/object=633661; its name is also
--   the tooltip in the world first video when the raid clicks it, https://www.youtube.com/watch?v=x1_Rr0X6v10&t=13267).
--   Spell 1286242 "Portal Effect: Emerald Dream" (client 1.60.1.71542): teleports to a database target, facing 3.15643.
-- Portal spot: .gps from ggwez (ForeverCore Discord, 24 Dec 2026), the middle of the council's platform.
-- The room: a flat round floor on the 2981 navmesh, middle -4790.75 14274, z 916.6, radius 46 yd. It matches the minimap in the
-- video: the raid lands on the crescent moon at the north edge and looks south, the Wild King waits at the south edge.
-- INFERRED: that the portal casts 1286242 (the only teleport spell of that name, and its facing is the one in the video), the
-- landing and the Wild King's spot (measured from the video, good to a few yards), and that the portal opens when Nythus is dead
-- (boss state 11 = Nythus, state 3 = done; the video and ggwez show it only after him).
-- Tested with 20 bots: no portal before Nythus is done; after it they arrive at the landing one by one. Safe to run again.
DELETE FROM `gameobject_template` WHERE `entry` = 633661;
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `size`, `Data0`, `Data6`, `VerifiedBuild`) VALUES
(633661, 22, 122797, 'Portal to the Dream', 1, 1286242, 1, 0);

DELETE FROM `spell_target_position` WHERE `ID` = 1286242;
INSERT INTO `spell_target_position` (`ID`, `EffectIndex`, `OrderIndex`, `MapID`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `VerifiedBuild`) VALUES
(1286242, 0, 0, 2981, -4757, 14274, 917, 3.15643, 0);

DELETE FROM `gameobject` WHERE `guid` = 48182300;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `VerifiedBuild`) VALUES
(48182300, 633661, 2981, '242,255', -5048.101, 5031.117, 1042.167, 5.2531, 0, 0, 0.4926, -0.8703, 7200, 255, 1, 0);

DELETE FROM `spawn_group_template` WHERE `groupId` = 298100;
INSERT INTO `spawn_group_template` (`groupId`, `groupName`, `groupFlags`) VALUES
(298100, 'Hyjal Summit - Portal to the Dream (Nythus dead)', 4);
DELETE FROM `spawn_group` WHERE `groupId` = 298100;
INSERT INTO `spawn_group` (`groupId`, `spawnType`, `spawnId`) VALUES
(298100, 1, 48182300);
DELETE FROM `instance_spawn_groups` WHERE `spawnGroupId` = 298100;
INSERT INTO `instance_spawn_groups` (`instanceMapId`, `bossStateId`, `bossStates`, `spawnGroupId`, `flags`) VALUES
(2981, 11, 8, 298100, 1);

UPDATE `creature` SET `position_x` = -4825, `position_y` = 14274, `position_z` = 916.9, `orientation` = 0 WHERE `guid` = 48181015 AND `id` = 250079; -- the Wild King
