-- Del'lynar Songwood's four Arcane Images (265728). EG Link (data from Efficient Games, https://efficient.games, CC BY 4.0) build
-- 71619 logs them (level 60, immune by Astral Presence 1297871, casting Inexorable Advance 1297898); DBM-Vanilla 80a1451 (facts
-- only): they channel Arcane Cascade (blasts the players near them every 2 s) and stop for each Advance, which blasts near the boss
-- and the images (0.3 and 5.1 s; live also 7.6 and 10.0), starting the channel again 17.8 s later; at 10% (Time Stop) they go
-- away. BEST GUESS: they appear on the pull 14 yd around him and stay put (on live they move to the boss for the Advance).
-- Safe to run again.
DELETE FROM `creature_template` WHERE `entry` = 265728;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(265728,0,0,'Arcane Image',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,8,0,2048,0,0,0,10,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 265728;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(265728,0,0,0,6773,0,120.0,1.0,1,1,349242,2097260,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71619);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 265728;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (265728,0,144612,1.6,1.0,71619);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES (144612,0.5,1.5,0,71619);
DELETE FROM `creature_classic_level` WHERE `entry` = 265728;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (265728,60,60);
DELETE FROM `creature_classic_stats` WHERE `entry` = 265728;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 259911 AND `id` BETWEEN 40 AND 46) OR `entryorguid` = 265728);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259911,0,40,0,'',4,0,100,0,0,0,0,0,0,'',12,265728,4,5000,0,0,1,0,'',1,0,0,0,0,'',14,0,0,0,'Del''lynar Songwood - on pull, an Arcane Image 14 yd away (live: 4 images; spots BEST GUESS)'),
(259911,0,41,0,'',4,0,100,0,0,0,0,0,0,'',12,265728,4,5000,0,0,1,0,'',1,0,0,0,0,'',0,14,0,0,'Del''lynar Songwood - on pull, an Arcane Image 14 yd away (live: 4 images; spots BEST GUESS)'),
(259911,0,42,0,'',4,0,100,0,0,0,0,0,0,'',12,265728,4,5000,0,0,1,0,'',1,0,0,0,0,'',-14,0,0,0,'Del''lynar Songwood - on pull, an Arcane Image 14 yd away (live: 4 images; spots BEST GUESS)'),
(259911,0,43,0,'',4,0,100,0,0,0,0,0,0,'',12,265728,4,5000,0,0,1,0,'',1,0,0,0,0,'',0,-14,0,0,'Del''lynar Songwood - on pull, an Arcane Image 14 yd away (live: 4 images; spots BEST GUESS)'),
(259911,0,44,0,'',0,0,100,0,47900,47900,60500,60500,0,'',45,1,1,0,0,0,0,0,'',9,265728,0,100,0,'',0,0,0,0,'Del''lynar Songwood - Inexorable Advance: the images blast too (DBM)'),
(259911,0,45,0,'',2,0,100,1,0,10,0,0,0,'',41,0,0,0,0,0,0,0,'',9,265728,0,100,0,'',0,0,0,0,'Del''lynar Songwood - Time Stop at 10%: the images go away (DBM)'),
(259911,0,46,0,'',6,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,0,'',9,265728,0,100,0,'',0,0,0,0,'Del''lynar Songwood - on death the images go away'),
(265728,0,0,1,'',54,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - passive'),
(265728,0,1,2,'',61,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - rooted'),
(265728,0,2,3,'',61,0,100,0,0,0,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - in combat with the raid'),
(265728,0,3,4,'',61,0,100,0,0,0,0,0,0,'',11,1297871,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - Astral Presence: immune (live)'),
(265728,0,4,0,'',61,0,100,0,0,0,0,0,0,'',11,1295636,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - Arcane Cascade channel: blasts players near it every 2 s (live spell)'),
(265728,0,10,11,'',38,0,100,0,1,1,0,0,0,'',28,1295636,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - Inexorable Advance: Cascade stops'),
(265728,0,11,12,'',61,0,100,0,0,0,0,0,0,'',11,1297898,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - Inexorable Advance blast near it (live: images cast it)'),
(265728,0,12,13,'',61,0,100,0,0,0,0,0,0,'',67,1,5100,5100,0,0,100,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - second blast at +5.1 s (DBM)'),
(265728,0,13,0,'',61,0,100,0,0,0,0,0,0,'',67,2,17800,17800,0,0,100,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - Cascade again at +17.8 s (DBM)'),
(265728,0,14,0,'',59,0,100,0,1,0,0,0,0,'',11,1297898,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - second Inexorable Advance blast'),
(265728,0,15,0,'',59,0,100,0,2,0,0,0,0,'',11,1295636,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Arcane Image - Arcane Cascade again');
