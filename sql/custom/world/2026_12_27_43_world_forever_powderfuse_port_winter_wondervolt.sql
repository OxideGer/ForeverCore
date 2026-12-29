-- WoW Forever Feast of Winter Veil: live has a PX-238 Winter Wondervolt with its Wonderform Operator just outside Powderfuse Port
-- (Riverglades); Blizzard's hotfix of 18 December 2026: "The goblins of Powderfuse Port have fixed their Winter Wonderform". Ours had
-- the machine only at the seven vanilla spots. Position from player guides' map point (Riverglades 77.8, 56.2, UiMap 2548 ->
-- world -8283.8, -5665.0); height from the Powderfuse Bruiser / Paletusk spawns 12 yd away. INFERRED spot (no live sniff): the
-- PC check reads the ground there. Layout (trap on the machine, operator 2.5/4.8 yd off) copied from the Gadgetzan machine.
-- Winter Veil only (game_event 2). New spawns: curHealthPct NULL. Safe to run again.
DELETE FROM `game_event_gameobject` WHERE `guid` IN (48181562,48181563);
DELETE FROM `game_event_creature` WHERE `guid` = 48181564;
DELETE FROM `gameobject` WHERE `guid` IN (48181562,48181563);
DELETE FROM `creature` WHERE `guid` = 48181564;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,
`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,
`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48181562,180796,0,0,0,'0',0,0,0,-1,-8283.8,-5665.0,5.0,0.994837,0,0,0,0,180,100,1,'',NULL,0),
(48181563,180797,0,0,0,'0',0,0,0,-1,-8283.8,-5664.94,5.0,-2.00713,0,0,0,0,180,100,1,'',NULL,0);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,
`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,
`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48181564,15732,0,0,0,'0',0,0,0,-1,0,0,-8281.3,-5660.2,5.0,0.15708,180,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);
INSERT INTO `game_event_gameobject` (`eventEntry`,`guid`) VALUES (2,48181562),(2,48181563);
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES (2,48181564);
