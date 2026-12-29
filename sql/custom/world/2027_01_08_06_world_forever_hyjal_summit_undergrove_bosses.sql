-- Hyjal Summit (raid 2981): Gharalis and Kathris stand in The Undergrove, and a hippogryph brings the raid back up.
-- Boss spots: .gps of ggwez (ForeverCore Discord, 24 Dec 2026). Both lie on the one connected floor of The Undergrove (2981 navmesh).
-- Way in, as in the world first video (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=3032): the hole in the ground beside Old
-- Gloomlurker's pool, about -4790 4540. The client terrain has it, about 90 yd wide, and the lake lies right under it.
-- Way out: the Summit Hippogryph at the end of the cave (spot: .gps of ggwez). In the video (&t=5052) the raid rides it to the round
-- stone platform in the forest. Creature 260728: Efficient Games (https://efficient.games,
-- https://github.com/JIVESCORP/eg-link-output-wowf, CC BY 4.0), build 1.60.1.71619.
-- INFERRED: which of the six Summit Hippogryph ids stands here, the facings, and the landing (north edge of the platform, measured
-- from the video). SIMPLER THAN LIVE: a click moves the player there at once, the flight path is not in any data we have.
-- Tested with 20 bots: both bosses fight on their spots, and the move up arrives (set off by walking near, a bot cannot click).
-- It is there from the start, so nobody who jumps in early is stuck. Safe to run again.
UPDATE `creature` SET `position_x` = -4909.55, `position_y` = 4408.93, `position_z` = 446.77, `orientation` = 0.83 WHERE `guid` = 48181009 AND `id` = 250075; -- Gharalis the Abyssal
UPDATE `creature` SET `position_x` = -5366.36, `position_y` = 3700.36, `position_z` = 373.77, `orientation` = 1.68 WHERE `guid` = 48181010 AND `id` = 250077; -- Kathris the Haunted

DELETE FROM `creature_template` WHERE `entry` = 260728;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(260728,0,0,'Summit Hippogryph',NULL,NULL,NULL,NULL,0,0,35,1,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,768,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 260728;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(260728,0,0,0,6773,0,1.15,1.0,1,1.0,343935,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71619);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 260728;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(260728,0,3210,2.0,1,71619);
DELETE FROM `creature_classic_level` WHERE `entry` = 260728;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(260728,60,60);

DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 260728;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(260728,0,0,1,'',64,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Summit Hippogryph - clicked: close the window'),
(260728,0,1,0,'',61,0,100,0,0,0,0,0,0,'',62,2981,0,0,0,0,0,0,'',7,0,0,0,0,'',-5005,4869,1195.67,3.1416,'Summit Hippogryph - bring the player to the platform in the forest');

DELETE FROM `creature` WHERE `guid` = 48182700;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48182700,260728,2981,0,0,'242,255',0,0,0,-1,0,0,-5385.38,3869.24,376.01,4.9518,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619) /* Summit Hippogryph, The Undergrove */;
