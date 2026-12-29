-- Escaping Ban'ethil (99053, Discord 12-21, Scourn): the quest completed as soon as it was taken at the den entrance. Live it is an
-- escort ("Escort Lynessa Duskblossom out of Ban'ethil", live flags with party accept): Sentinel Lynessa Duskblossom waits deep in
-- Ban'ethil Barrow Den by the sleeping druid Oben Rageclaw, and you lead her up through the den to the road. Ours had no objective
-- event, no escort and three map-pin spawns at the entrance.
--   * Quest: event objective (SpecialFlags 2), live flags 36700162 and its objective line (EG Link, build 71139).
--   * Lynessa: one spawn in the room beside Oben Rageclaw (as Scourn describes; the room from our spawns), 120 s respawn (INFERRED).
--   * On accepting she joins the fight as an escortee (faction 231, no longer immune to creatures) and walks to the road. The path is
--     the navmesh route through the den (54 corners, 565 yd), ending at the road where
--     she was seen before (her old pin). The quest completes for the escorting player and group at the end; it fails if she dies.
--   * No speech: there is no live text for her.
-- New ids: creature guid 48201203, waypoint path 48201300 (block 48201000-48201399).
UPDATE `quest_template` SET `Flags` = 36700162, `AreaDescription` = 'Escort Lynessa Duskblossom out of Ban''ethil' WHERE `ID` = 99053;
UPDATE `quest_template_addon` SET `SpecialFlags` = `SpecialFlags` | 2 WHERE `ID` = 99053;
DELETE FROM `creature` WHERE `guid` IN (27574400,27574401,27574402,48201203);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48201203,275744,1,0,0,'0',0,0,0,-1,0,0,9745.5,1525.8,1280.5,1.03,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);
DELETE FROM `waypoint_path` WHERE `PathId` = 48201300;
DELETE FROM `waypoint_path_node` WHERE `PathId` = 48201300;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (48201300,0,0,NULL,'Sentinel Lynessa Duskblossom - Escaping Ban''ethil 99053 escort');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(48201300,0,9749.33,1532.27,1279.92,NULL,0),
(48201300,1,9749.87,1536.0,1279.92,NULL,0),
(48201300,2,9733.07,1595.47,1272.72,NULL,0),
(48201300,3,9732.27,1602.93,1275.65,NULL,0),
(48201300,4,9733.07,1608.53,1277.78,NULL,0),
(48201300,5,9735.2,1614.93,1279.65,NULL,0),
(48201300,6,9737.07,1616.8,1279.65,NULL,0),
(48201300,7,9744.27,1619.73,1283.65,NULL,0),
(48201300,8,9749.33,1621.33,1284.72,NULL,0),
(48201300,9,9753.33,1627.2,1282.58,NULL,0),
(48201300,10,9758.93,1625.6,1282.85,NULL,0),
(48201300,11,9770.67,1621.33,1284.98,NULL,0),
(48201300,12,9771.47,1617.33,1287.38,NULL,0),
(48201300,13,9783.47,1591.2,1289.52,NULL,0),
(48201300,14,9784.8,1589.07,1290.05,NULL,0),
(48201300,15,9792.0,1578.67,1291.38,NULL,0),
(48201300,16,9797.6,1576.0,1294.58,NULL,0),
(48201300,17,9802.67,1575.47,1296.72,NULL,0),
(48201300,18,9805.33,1576.8,1296.72,NULL,0),
(48201300,19,9806.13,1578.67,1296.98,NULL,0),
(48201300,20,9806.13,1583.2,1298.58,NULL,0),
(48201300,21,9801.87,1594.67,1300.72,NULL,0),
(48201300,22,9800.27,1602.93,1301.25,NULL,0),
(48201300,23,9801.6,1606.67,1303.12,NULL,0),
(48201300,24,9805.6,1612.53,1302.32,NULL,0),
(48201300,25,9807.73,1614.67,1302.05,NULL,0),
(48201300,26,9824.0,1621.87,1303.92,NULL,0),
(48201300,27,9834.67,1621.33,1306.58,NULL,0),
(48201300,28,9849.07,1582.13,1311.38,NULL,0),
(48201300,29,9854.67,1574.67,1313.25,NULL,0),
(48201300,30,9856.8,1570.67,1314.85,NULL,0),
(48201300,31,9856.8,1569.33,1315.12,NULL,0),
(48201300,32,9856.0,1565.33,1316.45,NULL,0),
(48201300,33,9855.2,1564.27,1316.72,NULL,0),
(48201300,34,9852.0,1561.6,1318.05,NULL,0),
(48201300,35,9850.13,1561.33,1318.58,NULL,0),
(48201300,36,9845.6,1561.6,1319.92,NULL,0),
(48201300,37,9841.6,1565.07,1321.52,NULL,0),
(48201300,38,9840.8,1569.87,1322.85,NULL,0),
(48201300,39,9840.8,1571.2,1323.38,NULL,0),
(48201300,40,9843.2,1575.2,1324.72,NULL,0),
(48201300,41,9848.0,1577.07,1326.32,NULL,0),
(48201300,42,9849.87,1577.07,1326.85,NULL,0),
(48201300,43,9853.87,1575.47,1328.18,NULL,0),
(48201300,44,9854.67,1574.67,1328.45,NULL,0),
(48201300,45,9861.07,1564.27,1329.52,NULL,0),
(48201300,46,9868.27,1557.33,1329.52,NULL,0),
(48201300,47,9908.27,1554.13,1327.12,NULL,0),
(48201300,48,9909.07,1554.13,1326.85,NULL,0),
(48201300,49,9940.0,1569.33,1323.65,NULL,0),
(48201300,50,9967.47,1583.2,1318.32,NULL,0),
(48201300,51,10005.33,1621.33,1328.45,NULL,0),
(48201300,52,10008.8,1620.07,1327.5,NULL,0);
DELETE FROM `smart_scripts` WHERE `entryorguid` = 275744 AND `source_type` = 0 AND `id` IN (3,4,5);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(275744,0,3,4,19,0,100,0,99053,0,0,0,0,2,231,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - On Escaping Ban''ethil accepted - Set faction escortee'),
(275744,0,4,5,61,0,100,0,0,0,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - No longer immune to creatures'),
(275744,0,5,0,61,0,100,0,0,0,0,0,0,53,0,48201300,0,99053,10000,0,7,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - Start escort to the road (despawn 10 s after)');
