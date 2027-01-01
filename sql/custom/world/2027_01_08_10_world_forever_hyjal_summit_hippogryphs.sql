-- Hyjal Summit (raid 2981): the two other hippogryph rides. After Sylvestris and after Tracker Stillwind are dead, a Summit Hippogryph
-- flies in and brings the raid to the round stone platform in the forest, as in the world first video
-- (https://www.youtube.com/watch?v=x1_Rr0X6v10, &t=2672 and &t=8100). Both are bound to the boss state, so they also stand there when a
-- saved raid is entered again.
-- Creatures 260727 and 260729: Efficient Games (https://efficient.games, https://github.com/JIVESCORP/eg-link-output-wowf, CC BY 4.0),
-- build 1.60.1.71619.
-- INFERRED: which of the six Summit Hippogryph ids stands where, the spots beside the bosses (about 20 yd, read from the minimap in the
-- video), the landings (east and south edge of the platform, same source) and the facings.
-- SIMPLER THAN LIVE: they appear on the ground, and a click moves the player at once. The flight paths are not in any data we have.
-- Safe to run again.
DELETE FROM `creature_template` WHERE `entry` IN (260727,260729);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(260727,0,0,'Summit Hippogryph',NULL,NULL,NULL,NULL,0,0,35,1,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,768,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(260729,0,0,'Summit Hippogryph',NULL,NULL,NULL,NULL,0,0,35,1,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,768,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (260727,260729);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(260727,0,0,0,6773,0,1.15,1.0,1,1.0,343934,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71619),
(260729,0,0,0,6773,0,1.15,1.0,1,1.0,343936,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71619);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (260727,260729);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(260727,0,6756,1.85,1,71619),
(260729,0,3210,1.5,1,71619);
DELETE FROM `creature_classic_level` WHERE `entry` IN (260727,260729);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(260727,60,60),
(260729,60,60);

DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (260727,260729);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(260727,0,0,1,'',64,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Summit Hippogryph - clicked: close the window'),
(260727,0,1,0,'',61,0,100,0,0,0,0,0,0,'',62,2981,0,0,0,0,0,0,'',7,0,0,0,0,'',-5050,4833,1195,1.5708,'Summit Hippogryph - bring the player to the platform in the forest'),
(260729,0,0,1,'',64,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Summit Hippogryph - clicked: close the window'),
(260729,0,1,0,'',61,0,100,0,0,0,0,0,0,'',62,2981,0,0,0,0,0,0,'',7,0,0,0,0,'',-5088,4868,1195.08,0,'Summit Hippogryph - bring the player to the platform in the forest');

DELETE FROM `creature` WHERE `guid` IN (48182703,48182704);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48182703,260727,2981,0,0,'242,255',0,0,0,-1,0,0,-5078,3848,1191.05,1.5708,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619) /* Summit Hippogryph, after Sylvestris */,
(48182704,260729,2981,0,0,'242,255',0,0,0,-1,0,0,-5571,5393,1411.38,4.7124,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619) /* Summit Hippogryph, after Tracker Stillwind */;

DELETE FROM `spawn_group_template` WHERE `groupId` IN (298101,298102);
INSERT INTO `spawn_group_template` (`groupId`, `groupName`, `groupFlags`) VALUES
(298101, 'Hyjal Summit - Summit Hippogryph (Sylvestris dead)', 4),
(298102, 'Hyjal Summit - Summit Hippogryph (Tracker Stillwind dead)', 4);
DELETE FROM `spawn_group` WHERE `groupId` IN (298101,298102);
INSERT INTO `spawn_group` (`groupId`, `spawnType`, `spawnId`) VALUES
(298101, 0, 48182703),
(298102, 0, 48182704);
DELETE FROM `instance_spawn_groups` WHERE `spawnGroupId` IN (298101,298102);
INSERT INTO `instance_spawn_groups` (`instanceMapId`, `bossStateId`, `bossStates`, `spawnGroupId`, `flags`) VALUES
(2981, 3, 8, 298101, 1),
(2981, 6, 8, 298102, 1);
