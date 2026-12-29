-- Two live rare elites that have templates, loot lists and coin but were never spawned (EG Link creatures.json: classification
-- rareelite; live captures 71309-71427 show both in the open world). Their Wowhead loot rows in 2026_11_26_70 were skipped
-- because they had no LootID and no spawn, so they are added here with the same items and chances.
-- Twilight Forgemaster 258032: level 46 (EG), stands at the Twilight camp (capture: first seen at -7953.36,-3285.04,173.92).
-- Gul'gash 259758: level 49 (EG), walks the Eastsea shore; path = his walk legs in capture 71309 2026-12-05 22-46 (16 legs,
-- -7452,-6095 to -7663,-6196), walked back the same way (INFERRED: the capture saw one direction only).
-- Respawn 3600 s like the other Forever rares (live respawn time not known, INFERRED). Guids/path from block 48198000-48198999.
DELETE FROM `creature_classic_level` WHERE `entry` IN (258032,259758);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(258032,46,46),
(259758,49,49);
UPDATE `creature_template_difficulty` SET `LootID`=`Entry` WHERE `Entry` IN (258032,259758) AND `DifficultyID`=0 AND `LootID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry` IN (258032,259758);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(258032,0,9917,3.74,0,1,0,1,1,'Wowhead 3.74%'),
(258032,0,9881,3.74,0,1,0,1,1,'Wowhead 3.74%'),
(259758,0,10207,4.26,0,1,0,1,1,'Wowhead 4.26%'),
(259758,0,10131,3.19,0,1,0,1,1,'Wowhead 3.19%'),
(259758,0,10067,3.19,0,1,0,1,1,'Wowhead 3.19%'),
(259758,0,9936,3.19,0,1,0,1,1,'Wowhead 3.19%');
DELETE FROM `creature` WHERE `guid` IN (48198200,48198201);
DELETE FROM `creature_addon` WHERE `guid` IN (48198200,48198201);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48198200,258032,0,0,0,'0',0,0,0,-1,0,0,-7953.36,-3285.04,173.92,0.000,3600,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0), -- Twilight Forgemaster
(48198201,259758,0,0,0,'0',0,0,0,-1,0,0,-7452.04,-6095.27,-4.48,4.500,3600,0,0,NULL,2,NULL,NULL,NULL,NULL,'',NULL,0); -- Gul'gash
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(48198201,481980040,0,0,0,0,0,1,0,0,0,0,0,0,NULL);
DELETE FROM `waypoint_path` WHERE `PathId`=481980040;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(481980040,0,1,NULL,'Gul''gash 259758 Eastsea shore walk (live capture 71309), back the same way');
DELETE FROM `waypoint_path_node` WHERE `PathId`=481980040;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(481980040,0,-7452.04,-6095.27,-4.48,NULL,0),
(481980040,1,-7455.67,-6112.12,-5.86,NULL,0),
(481980040,2,-7464.75,-6125.93,-5.77,NULL,0),
(481980040,3,-7472.23,-6138.54,-5.06,NULL,0),
(481980040,4,-7484.31,-6146.88,-3.99,NULL,0),
(481980040,5,-7493.08,-6160.98,-1.81,NULL,0),
(481980040,6,-7505.79,-6166.30,-2.42,NULL,0),
(481980040,7,-7518.49,-6175.89,-3.00,NULL,0),
(481980040,8,-7534.43,-6179.71,-2.49,NULL,0),
(481980040,9,-7544.07,-6183.46,-2.65,NULL,0),
(481980040,10,-7559.69,-6186.19,-2.40,NULL,0),
(481980040,11,-7573.10,-6189.83,-2.49,NULL,0),
(481980040,12,-7585.44,-6188.37,-2.00,NULL,0),
(481980040,13,-7607.94,-6193.30,-2.56,NULL,0),
(481980040,14,-7627.13,-6190.78,-2.36,NULL,0),
(481980040,15,-7647.37,-6189.52,-2.75,NULL,0),
(481980040,16,-7663.37,-6196.02,-3.68,NULL,0);
