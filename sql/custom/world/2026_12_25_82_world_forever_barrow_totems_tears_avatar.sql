-- Barrow Deeps boss adds from live templates. EG Link (data from Efficient Games, https://efficient.games, CC BY 4.0) builds 71542
-- and 71619 log these adds with their models, health, level, melee and casts; DBM-Vanilla 80a1451 (facts only) gives the timings.
-- Live health is after the 10 Dec cut. Forever health/damage path (no creature_classic_stats), as the Barrow trash (2026_12_13_85,
-- 2026_12_19_86): HealthModifier = live hpMultiplier, DamageModifier = live swing mid x 1.10 / the level's base.
-- 1. Elder Tangleclaw: Summon Totem brings 2 of Earth / Fire / Water / Wind Totem (live 2-3; Summon Totem 1298801 has 2 points).
--    Fire: Flame Nova every 3 s, stronger each time (1298919). Water: Crushing Waters on a player, a new one every ~12 s (it was
--    Tangleclaw's own cast here before; on live he casts only Chain Lightning and Summon Totem). Wind: Furious Assault channel on
--    the boss (stacking haste, 1298962). Earth: Raging Rumbler adds (Call of the Earth 1299020; how often is a BEST GUESS).
--    Totems are passive, rooted and in combat with the raid; they despawn 5 s out of combat and when Tangleclaw dies.
--    Totem spots around him: own layout (live spots are 5-25 yd from him).
-- 2. Well of Sorrow: Summon Tears (1293400) brings Corrupted Tears (264891) 30 s in, then every 40 s (DBM); 3 a cast (INFERRED:
--    15 tears in a live kill). Their death pool Fel Drenched (areatrigger 44399) has no data: not used.
-- 3. Sonya Darkhallow: Avatar of Vengeance (live: once a pull). At 25% (BEST GUESS: DBM saw Enveloping Shadows at 75% and 50%; no
--    live log reached a kill) she is stunned and takes 99% less damage (1285606, 1292836) while an Avatar of Vengeance (261108,
--    live spell 1295565 summons it) fights; when it dies she gets her +10% damage aura 1285610 (BEST GUESS order).
-- Safe to run again.
DELETE FROM `creature_template` WHERE `entry` IN (264891,267484,267487,267488,267489,267629,261108);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(264891,0,0,'Corrupted Tear',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71542),
(267484,0,0,'Earth Totem',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,11,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71542),
(267487,0,0,'Fire Totem',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,11,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71542),
(267488,0,0,'Water Totem',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,11,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71542),
(267489,0,0,'Wind Totem',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,11,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71542),
(267629,0,0,'Raging Rumbler',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71542),
(261108,0,0,'Avatar of Vengeance',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71542);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (264891,267484,267487,267488,267489,267629,261108);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(264891,0,0,0,6773,0,2.16,1.0,1,9.3,348395,2097256,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71542),
(267484,0,0,0,6773,0,4.5,1.0,1,1,351071,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71542),
(267487,0,0,0,6773,0,4.5,1.0,1,1,351074,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71542),
(267488,0,0,0,6773,0,4.5,1.0,1,1,351075,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71542),
(267489,0,0,0,6773,0,5.6,1.0,1,1,351076,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71542),
(267629,0,0,0,6773,0,2.0,1.0,1,3.05,351216,2097224,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71542),
(261108,0,0,0,6773,0,48.0,1.0,1,13.95,344316,2097260,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71542);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (264891,267484,267487,267488,267489,267629,261108);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(264891,0,144303,1.5,1.0,71542),
(267484,0,4588,2.25,1.0,71542),
(267487,0,145640,2.25,1.0,71542),
(267488,0,4587,2.25,1.0,71542),
(267489,0,4590,2.25,1.0,71542),
(267629,0,171,0.65,1.0,71542),
(261108,0,142783,1.0,1.0,71542);
-- Model sizes only where none exist yet (the classic totem models are older than us).
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(171,0.5,1.5,0,71542),
(4587,0.5,1.5,0,71542),
(4588,0.5,1.5,0,71542),
(4590,0.5,1.5,0,71542),
(142783,0.5,1.5,0,71542),
(144303,0.5,1.5,0,71542),
(145640,0.5,1.5,0,71542);
DELETE FROM `creature_classic_level` WHERE `entry` IN (264891,267484,267487,267488,267489,267629,261108);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (264891,62,62),(267484,60,60),(267487,60,60),(267488,60,60),(267489,60,60),(267629,60,60),(261108,63,63);
DELETE FROM `creature_classic_stats` WHERE `entry` IN (264891,267484,267487,267488,267489,267629,261108);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259904 AND `id` IN (20,21,22,23,24,25,26);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259866 AND `id` IN (22,23,24);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259912 AND `id` BETWEEN 61 AND 66;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (264891,267484,267487,267488,267489,267629,261108);
DELETE FROM `smart_scripts` WHERE `source_type` = 9 AND `entryorguid` BETWEEN 25990400 AND 25990405;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259904,0,21,0,'',0,0,100,0,13400,15600,42600,52300,0,'',87,25990400,25990401,25990402,25990403,25990404,25990405,0,'',1,0,0,0,0,'',0,0,0,0,'Elder Tangleclaw - Summon Totem: 2 of the 4 totems (DBM: 13.4-15.6 s, then every 42.6-52.3 s; which 2 is random)'),
(259904,0,22,0,'',6,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,0,'',9,267484,0,120,0,'',0,0,0,0,'Elder Tangleclaw - on death despawn Earth Totems'),
(259904,0,23,0,'',6,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,0,'',9,267487,0,120,0,'',0,0,0,0,'Elder Tangleclaw - on death despawn Fire Totems'),
(259904,0,24,0,'',6,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,0,'',9,267488,0,120,0,'',0,0,0,0,'Elder Tangleclaw - on death despawn Water Totems'),
(259904,0,25,0,'',6,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,0,'',9,267489,0,120,0,'',0,0,0,0,'Elder Tangleclaw - on death despawn Wind Totems'),
(259904,0,26,0,'',6,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,0,'',9,267629,0,120,0,'',0,0,0,0,'Elder Tangleclaw - on death despawn Raging Rumblers'),
(25990400,9,0,0,'',0,0,100,0,0,0,0,0,0,'',12,267484,4,5000,0,0,1,0,'',1,0,0,0,0,'',6,6,0,0,'Elder Tangleclaw - summon Earth Totem (type 4: gone 5 s out of combat)'),
(25990400,9,1,0,'',0,0,100,0,0,0,0,0,0,'',12,267487,4,5000,0,0,1,0,'',1,0,0,0,0,'',6,-6,0,0,'Elder Tangleclaw - summon Fire Totem (type 4: gone 5 s out of combat)'),
(25990401,9,0,0,'',0,0,100,0,0,0,0,0,0,'',12,267484,4,5000,0,0,1,0,'',1,0,0,0,0,'',6,6,0,0,'Elder Tangleclaw - summon Earth Totem (type 4: gone 5 s out of combat)'),
(25990401,9,1,0,'',0,0,100,0,0,0,0,0,0,'',12,267488,4,5000,0,0,1,0,'',1,0,0,0,0,'',-6,6,0,0,'Elder Tangleclaw - summon Water Totem (type 4: gone 5 s out of combat)'),
(25990402,9,0,0,'',0,0,100,0,0,0,0,0,0,'',12,267484,4,5000,0,0,1,0,'',1,0,0,0,0,'',6,6,0,0,'Elder Tangleclaw - summon Earth Totem (type 4: gone 5 s out of combat)'),
(25990402,9,1,0,'',0,0,100,0,0,0,0,0,0,'',12,267489,4,5000,0,0,1,0,'',1,0,0,0,0,'',-6,-6,0,0,'Elder Tangleclaw - summon Wind Totem (type 4: gone 5 s out of combat)'),
(25990403,9,0,0,'',0,0,100,0,0,0,0,0,0,'',12,267487,4,5000,0,0,1,0,'',1,0,0,0,0,'',6,-6,0,0,'Elder Tangleclaw - summon Fire Totem (type 4: gone 5 s out of combat)'),
(25990403,9,1,0,'',0,0,100,0,0,0,0,0,0,'',12,267488,4,5000,0,0,1,0,'',1,0,0,0,0,'',-6,6,0,0,'Elder Tangleclaw - summon Water Totem (type 4: gone 5 s out of combat)'),
(25990404,9,0,0,'',0,0,100,0,0,0,0,0,0,'',12,267487,4,5000,0,0,1,0,'',1,0,0,0,0,'',6,-6,0,0,'Elder Tangleclaw - summon Fire Totem (type 4: gone 5 s out of combat)'),
(25990404,9,1,0,'',0,0,100,0,0,0,0,0,0,'',12,267489,4,5000,0,0,1,0,'',1,0,0,0,0,'',-6,-6,0,0,'Elder Tangleclaw - summon Wind Totem (type 4: gone 5 s out of combat)'),
(25990405,9,0,0,'',0,0,100,0,0,0,0,0,0,'',12,267488,4,5000,0,0,1,0,'',1,0,0,0,0,'',-6,6,0,0,'Elder Tangleclaw - summon Water Totem (type 4: gone 5 s out of combat)'),
(25990405,9,1,0,'',0,0,100,0,0,0,0,0,0,'',12,267489,4,5000,0,0,1,0,'',1,0,0,0,0,'',-6,-6,0,0,'Elder Tangleclaw - summon Wind Totem (type 4: gone 5 s out of combat)'),
(267484,0,0,0,'',54,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Earth Totem - passive'),
(267484,0,1,0,'',54,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Earth Totem - rooted'),
(267484,0,2,0,'',54,0,100,0,0,0,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Earth Totem - in combat with the raid'),
(267487,0,0,0,'',54,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fire Totem - passive'),
(267487,0,1,0,'',54,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fire Totem - rooted'),
(267487,0,2,0,'',54,0,100,0,0,0,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fire Totem - in combat with the raid'),
(267488,0,0,0,'',54,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Water Totem - passive'),
(267488,0,1,0,'',54,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Water Totem - rooted'),
(267488,0,2,0,'',54,0,100,0,0,0,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Water Totem - in combat with the raid'),
(267489,0,0,0,'',54,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Wind Totem - passive'),
(267489,0,1,0,'',54,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Wind Totem - rooted'),
(267489,0,2,0,'',54,0,100,0,0,0,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Wind Totem - in combat with the raid'),
(267487,0,10,0,'',60,0,100,0,3700,3700,60000,60000,0,'',11,1298919,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fire Totem - Flame Nova aura: every 3 s from 6.7 s, stacking Kindling Flame (live spell; DBM timing)'),
(267488,0,10,0,'',60,0,100,0,3300,16200,12000,12000,0,'',11,1301177,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Water Totem - Crushing Waters on a player, a new one every 12 s (DBM)'),
(267489,0,10,0,'',60,0,100,1,1200,1200,0,0,0,'',11,1298962,0,0,0,0,0,0,'',19,259904,60,0,0,'',0,0,0,0,'Wind Totem - Furious Assault channel on Elder Tangleclaw at 1.2 s (live spell; DBM timing)'),
(267484,0,10,0,'',60,0,100,0,3700,3700,20000,20000,0,'',12,267629,4,5000,0,0,4,0,'',1,0,0,0,0,'',0,0,0,0,'Earth Totem - Call of the Earth: 4 Raging Rumblers at 3.7 s (DBM), again every 20 s (BEST GUESS: live 52 in 6 totems)'),
(267629,0,0,0,'',54,0,100,0,0,0,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Raging Rumbler - in combat with the raid'),
(259866,0,22,0,'',0,0,100,0,30000,30000,40000,40000,0,'',12,264891,4,5000,0,0,1,0,'',1,0,0,0,0,'',9,0,0,0,'Well of Sorrow - Summon Tears: a Corrupted Tear (DBM: 30 s, then every 40 s; 3 a cast INFERRED from 15 a live kill)'),
(259866,0,23,0,'',0,0,100,0,30000,30000,40000,40000,0,'',12,264891,4,5000,0,0,1,0,'',1,0,0,0,0,'',-5,8,0,0,'Well of Sorrow - Summon Tears: a Corrupted Tear (DBM: 30 s, then every 40 s; 3 a cast INFERRED from 15 a live kill)'),
(259866,0,24,0,'',0,0,100,0,30000,30000,40000,40000,0,'',12,264891,4,5000,0,0,1,0,'',1,0,0,0,0,'',-5,-8,0,0,'Well of Sorrow - Summon Tears: a Corrupted Tear (DBM: 30 s, then every 40 s; 3 a cast INFERRED from 15 a live kill)'),
(264891,0,0,0,'',54,0,100,0,0,0,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Corrupted Tear - in combat with the raid'),
(259912,0,61,62,'',2,0,100,1,0,25,0,0,0,'',11,1292836,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sonya Darkhallow - 25% (BEST GUESS): Avatar of Vengeance, she takes 99% less damage'),
(259912,0,62,63,'',61,0,100,0,0,0,0,0,0,'',11,1285606,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sonya Darkhallow - Avatar of Vengeance: she is stunned'),
(259912,0,63,0,'',61,0,100,0,0,0,0,0,0,'',12,261108,4,5000,0,0,1,0,'',1,0,0,0,0,'',5,0,0,0,'Sonya Darkhallow - Avatar of Vengeance: summon the Avatar (live spell 1295565 summons 261108)'),
(259912,0,64,65,'',82,0,100,0,261108,0,0,0,0,'',28,1292836,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sonya Darkhallow - Avatar dies: damage taken back to normal (BEST GUESS)'),
(259912,0,65,66,'',61,0,100,0,0,0,0,0,0,'',28,1285606,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sonya Darkhallow - Avatar dies: stun ends'),
(259912,0,66,0,'',61,0,100,0,0,0,0,0,0,'',11,1285610,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sonya Darkhallow - Avatar dies: she gains Avatar of Vengeance, +10% damage (live aura; her top swings show it)'),
(261108,0,0,0,'',54,0,100,0,0,0,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Avatar of Vengeance - in combat with the raid');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 1298962;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1298962,0,0,31,0,3,259904,0,'',0,0,0,'','Furious Assault (Wind Totem) only on Elder Tangleclaw');
