-- WoW Forever: spots where live shows a different name than ours on the same place (35 live capture sessions).
-- 1. Ironforge stables: live has White Ram 267474 and the ram 267475 where our White Riding Ram 12374 and Gray Ram 12373 stand (9-10 sessions,
--    0 of the old ones). We already spawn both live rams there, so the two old ones go.
-- 2. Southshore stables: live has Pinto 276789 2 yd from our Swift Palamino 14559 (10 sessions, never the Palamino). Our Pinto is already
--    there, so the Palamino goes. The two Palaminos at the other stables, which no capture watched, stay.
-- 3. Eastsea (Farholde): live has Sentry Price 260060 on the post of our Farholde Sentry 260494 (10 sessions, never the Farholde Sentry).
--    Our Sentry Price stood 14 yd away, so she moves onto the live post and the Farholde Sentry goes.
-- 4. Inn chairs: live replaced Wooden Chair 22535-22538 with Chair 694824-694827 on exactly the same spots (14 of our 16, in 4 inns, 6-20
--    sessions; never a Wooden Chair). Same look, only the name changes; the other 2 sit in the same inn as swapped ones.
-- 5. Live has a pair of Cozy Fires 694821/694822 at -8247,-230 (13 sessions) where we have none. Our other Cozy Fires (3799/3800) already
--    stand on the live spots with the same name and look, so they stay as they are.
-- No quest, vendor, gossip, pool, script or event hangs on any of these. Undo: ow4-1225-UNDO-2026_12_28_55.sql. Safe to run again.
DELETE FROM `creature` WHERE `guid`=20004148 AND `id`=12373;
DELETE FROM `creature` WHERE `guid`=20004154 AND `id`=12374;
DELETE FROM `creature` WHERE `guid`=20095117 AND `id`=14559;
DELETE FROM `creature` WHERE `guid`=26049400 AND `id`=260494;
UPDATE `creature` SET `position_x`=-9202.81,`position_y`=-4873.46,`position_z`=60.33,`orientation`=4.724 WHERE `guid`=26006000 AND `id`=260060;
UPDATE `gameobject` SET `id`=694827 WHERE `id`=22535;
UPDATE `gameobject` SET `id`=694824 WHERE `id`=22536;
UPDATE `gameobject` SET `id`=694825 WHERE `id`=22537;
UPDATE `gameobject` SET `id`=694826 WHERE `id`=22538;
DELETE FROM `gameobject` WHERE `guid` IN (48198010,48198011);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48198010,694821,0,0,0,'0',0,0,0,-1,-8247.33,-230.37,268.2,6.148,0,0,0.067541,-0.997716,120,255,1,'',NULL,0),
(48198011,694822,0,0,0,'0',0,0,0,-1,-8246.91,-229.57,268.2,1.157,0,0,0.546769,0.837284,120,255,1,'',NULL,0);
