-- Hyjal Summit (raid 2981): Bandalar stands on the closed stone trapdoor at the forest floor, not 108 yd below it.
-- In the world first video (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=300) he is fought on a closed round stone platform; at
-- &t=8142, after the ninth wing boss, half of it is open and stairs lead down to The Rootspire. The raid script opens it
-- (classic_instance_hyjal_summit). Before this the hole was always open and Bandalar stood on the floor under it.
-- Object 660993: Efficient Games (https://efficient.games, https://github.com/JIVESCORP/eg-link-output-wowf, CC BY 4.0),
-- build 1.60.1.71619.
-- Spot of the object: origin and turn of the building it closes (client map data); its open half fits the hole there.
-- INFERRED: Bandalar's exact spot. He stands on the fixed half of the platform, which the navmesh knows, 7 yd or less from the
-- middle; Wowhead's two points for him (37.2 44.1 and 38 44.1) are only exact to several yards. Safe to run again.
DELETE FROM `gameobject_template` WHERE `entry` = 660993;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data5`,`Data7`,`VerifiedBuild`) VALUES
(660993,35,127533,'c60_Hyjal_Door_TrapDoor',1,1,1,1,71619);
DELETE FROM `gameobject_template_addon` WHERE `entry` = 660993;
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES (660993,0,48); -- not selectable, never despawns
DELETE FROM `gameobject` WHERE `guid` = 48182701;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`VerifiedBuild`)
SELECT 48182701,660993,2981,`spawnDifficulties`,-5050.55,4870.05,1194.59,1.56207,0,0,0.704015,0.710185,604800,255,1,0 FROM `gameobject` WHERE `guid` = 48182300; -- same difficulties as the portal
UPDATE `creature` SET `position_x` = -5050.55, `position_y` = 4875, `position_z` = 1194.8, `orientation` = 1.57 WHERE `guid` = 48181000 AND `id` = 249790; -- Bandalar
