-- Barrow Deeps trash to live. EG Link (data from Efficient Games, https://efficient.games, CC BY 4.0) builds 71542/71619 (to
-- 24 Dec) now log the south wing too, so the best-guess south packs of world 2026_12_16_81 (guids 48181400-48181435: frost,
-- fungal and Legashi types live has in the north) are replaced by what live has there, at the logged fight spots
-- (guids 48181500-48181561; heights from our navmesh): Vor'danaar Huntress, Sentinel, Priestess, Sentry, Wildkin and Jailer,
-- a Nightsaber, Hungering Felhounds, and the two rare elites Ze'flaera and Oghma. Enslaved Felhunters join the Legashi in the
-- north. Umbrinoth's hall trash (48181436-48181440) stays.
-- Not added: Guardian Effigy 271484 (never killed in the logs, casts Mark of the Raven by line of sight: mechanic unknown),
-- Spirit of Vengeance and the two effigies in Sonya's crypt (part of her fight, no data on how), Amethyst Wall (Amethrax).
-- Templates: live models, health (hpMultiplier, after the cuts), level, class, type, flags; melee = live mid x 1.10 / the level's
-- base (123.205 at 61, 125.504 at 62), as world 2026_12_19_86. Spells: each type's live casts, timers INFERRED from casts a
-- kill (as world 2026_12_14_82). Ze'flaera's Blink and Oghma's Hurricane (dummy / areatrigger) are not used.
-- Loot: Wowhead Forever (online sweep 17 Dec): the Barrow trash pool items at the pooled rates of world 2026_12_16_84/_85;
-- 278991 Ancient Verdict only from the Vor'danaar Huntress/Sentinel/Wildkin and Enslaved Felhunters.
-- All other Barrow trash: health now the live value (about 28% lower; the live trash cut we had not applied).
-- Safe to run again.
DELETE FROM `creature_formations` WHERE `memberGUID` BETWEEN 48181400 AND 48181435 OR `leaderGUID` BETWEEN 48181400 AND 48181435;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 48181400 AND 48181435;
DELETE FROM `waypoint_path_node` WHERE `PathId` BETWEEN 481814000 AND 481814359;
DELETE FROM `waypoint_path` WHERE `PathId` BETWEEN 481814000 AND 481814359;
DELETE FROM `creature` WHERE `guid` BETWEEN 48181400 AND 48181435;
DELETE FROM `creature_template` WHERE `entry` IN (267967,267968,267969,267979,268017,268252,269090,271413,271494,277690,277691);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(267967,0,0,'Vor''danaar Huntress',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(267968,0,0,'Vor''danaar Sentinel',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(267969,0,0,'Vor''danaar Priestess',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(267979,0,0,'Vor''danaar Sentry',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(268017,0,0,'Vor''danaar Wildkin',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(268252,0,0,'Nightsaber',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(269090,0,0,'Hungering Felhound',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(271413,0,0,'Enslaved Felhunter',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(271494,0,0,'Vor''danaar Jailer',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(277690,0,0,'Ze''flaera',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,2,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619),
(277691,0,0,'Oghma',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71619);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (267967,267968,267969,267979,268017,268252,269090,271413,271494,277690,277691);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(267967,0,0,0,6773,0,11.9,1.0,1,10.41,351556,136317000,0,0,267967,0,0,400,1100,0,0,0,0,0,0,0,0,71619),
(267968,0,0,0,6773,0,9.3,1.0,1,9.16,351557,136314952,0,0,267968,0,0,400,1100,0,0,0,0,0,0,0,0,71619),
(267969,0,0,0,6773,0,7.6,1.0,1,8.38,351558,136314952,0,0,267969,0,0,400,1100,0,0,0,0,0,0,0,0,71619),
(267979,0,0,0,6773,0,7.6,1.0,1,8.66,351568,136314952,0,0,267979,0,0,400,1100,0,0,0,0,0,0,0,0,71619),
(268017,0,0,0,6773,0,13.6,1.0,1,16.89,351606,2097224,0,0,268017,0,0,400,1100,0,0,0,0,0,0,0,0,71619),
(268252,0,0,0,6773,0,8.6,1.0,1,10.28,351850,136314952,0,0,268252,0,0,0,0,0,0,0,0,0,0,0,0,71619),
(269090,0,0,0,6773,0,10.1,1.0,1,10.45,352740,72,0,0,269090,0,0,400,1100,0,0,0,0,0,0,0,0,71619),
(271413,0,0,0,6773,0,2.1,1.0,1,2.12,355126,0,0,0,271413,0,0,0,0,0,0,0,0,0,0,0,0,71619),
(271494,0,0,0,6773,0,14.4,1.0,1,16.89,355211,136314952,0,0,271494,0,0,400,1100,0,0,0,0,0,0,0,0,71619),
(277690,0,0,0,6773,0,38.25,1.0,1,1,361765,136314984,0,0,277690,0,0,400,1100,0,0,0,0,0,0,0,0,71619),
(277691,0,0,0,6773,0,44.2,1.0,1,32.13,361766,136314984,0,0,277691,0,0,400,1100,0,0,0,0,0,0,0,0,71619);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (267967,267968,267969,267979,268017,268252,269090,271413,271494,277690,277691);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(267967,0,145244,1.6,1.0,71619),
(267967,1,145245,1.55,1.0,71619),
(267967,2,145246,1.65,1.0,71619),
(267968,0,145241,1.4,1.0,71619),
(267968,1,145242,1.45,1.0,71619),
(267968,2,145243,1.35,1.0,71619),
(267969,0,145238,1.4,1.0,71619),
(267969,1,145239,1.4,1.0,71619),
(267969,2,145240,1.4,1.0,71619),
(267979,0,145221,1.4,1.0,71619),
(268017,0,12237,1.7,1.0,71619),
(268252,0,11452,2.0,1.0,71619),
(269090,0,1913,1.5,1.0,71619),
(271413,0,1913,1.2,1.0,71619),
(271494,0,146675,1.7,1.0,71619),
(277690,0,148997,3.0,1.0,71619),
(277691,0,11905,1.0,1.0,71619);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(1913,0.5,1.5,0,71619),
(11452,0.5,1.5,0,71619),
(11905,0.5,1.5,0,71619),
(12237,0.5,1.5,0,71619),
(145221,0.5,1.5,0,71619),
(145238,0.5,1.5,0,71619),
(145239,0.5,1.5,0,71619),
(145240,0.5,1.5,0,71619),
(145241,0.5,1.5,0,71619),
(145242,0.5,1.5,0,71619),
(145243,0.5,1.5,0,71619),
(145244,0.5,1.5,0,71619),
(145245,0.5,1.5,0,71619),
(145246,0.5,1.5,0,71619),
(146675,0.5,1.5,0,71619),
(148997,0.5,1.5,0,71619);
DELETE FROM `creature_classic_level` WHERE `entry` IN (267967,267968,267969,267979,268017,268252,269090,271413,271494,277690,277691);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (267967,61,61),(267968,61,61),(267969,61,61),(267979,61,61),(268017,61,61),(268252,61,61),(269090,61,61),(271413,61,61),(271494,62,62),(277690,62,62),(277691,62,62);
DELETE FROM `creature_classic_stats` WHERE `entry` IN (267967,267968,267969,267979,268017,268252,269090,271413,271494,277690,277691);
DELETE FROM `creature` WHERE `guid` BETWEEN 48181500 AND 48181599;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48181500,267967,3052,0,0,'243,256',0,0,0,-1,0,0,774.39,-11.93,548.99,5.61,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181501,267967,3052,0,0,'243,256',0,0,0,-1,0,0,775.27,124.75,594.28,0.64,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181502,267967,3052,0,0,'243,256',0,0,0,-1,0,0,781.89,127.78,594.84,1.95,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181503,267967,3052,0,0,'243,256',0,0,0,-1,0,0,783.55,-11.14,550.12,3.26,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181504,267967,3052,0,0,'243,256',0,0,0,-1,0,0,804.62,-32.39,548.44,4.57,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181505,267967,3052,0,0,'243,256',0,0,0,-1,0,0,855.95,-454.17,524.39,5.88,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181506,267967,3052,0,0,'243,256',0,0,0,-1,0,0,856.01,-440.65,524.44,0.91,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181507,267967,3052,0,0,'243,256',0,0,0,-1,0,0,871.69,-255.05,545.21,2.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181508,267967,3052,0,0,'243,256',0,0,0,-1,0,0,871.9,-233.44,539.59,3.53,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181509,267967,3052,0,0,'243,256',0,0,0,-1,0,0,953.21,-449.38,538.01,4.84,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181510,267967,3052,0,0,'243,256',0,0,0,-1,0,0,971.59,-166.47,524.44,6.15,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181511,267967,3052,0,0,'243,256',0,0,0,-1,0,0,973.97,-195.2,524.44,1.18,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181512,267967,3052,0,0,'243,256',0,0,0,-1,0,0,990.87,-195.5,524.44,2.49,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181513,267967,3052,0,0,'243,256',0,0,0,-1,0,0,993.2,-166.3,524.44,3.8,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181514,267968,3052,0,0,'243,256',0,0,0,-1,0,0,571.65,-221.41,524.44,5.68,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181515,267968,3052,0,0,'243,256',0,0,0,-1,0,0,582.89,-189.5,520.48,0.71,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181516,267968,3052,0,0,'243,256',0,0,0,-1,0,0,714.46,-202.5,548.44,2.02,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181517,267968,3052,0,0,'243,256',0,0,0,-1,0,0,716.56,-191.89,548.44,3.33,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181518,267968,3052,0,0,'243,256',0,0,0,-1,0,0,773.2,-336.19,548.7,4.64,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181519,267968,3052,0,0,'243,256',0,0,0,-1,0,0,786.54,-336.14,548.7,5.95,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181520,267968,3052,0,0,'243,256',0,0,0,-1,0,0,792.44,-26.34,548.44,0.98,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181521,267968,3052,0,0,'243,256',0,0,0,-1,0,0,816.47,-85.99,548.63,2.29,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181522,267968,3052,0,0,'243,256',0,0,0,-1,0,0,825.13,-85.65,548.52,3.6,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181523,267968,3052,0,0,'243,256',0,0,0,-1,0,0,829.79,-294.92,548.44,4.91,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181524,267968,3052,0,0,'243,256',0,0,0,-1,0,0,838.96,-292.45,548.44,6.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181525,267968,3052,0,0,'243,256',0,0,0,-1,0,0,840.0,-201.49,548.44,1.25,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181526,267968,3052,0,0,'243,256',0,0,0,-1,0,0,842.81,-179.9,548.44,2.56,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181527,267968,3052,0,0,'243,256',0,0,0,-1,0,0,844.65,-85.73,549.83,3.87,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181528,267968,3052,0,0,'243,256',0,0,0,-1,0,0,845.83,-286.12,548.44,5.18,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181529,267968,3052,0,0,'243,256',0,0,0,-1,0,0,849.7,-440.57,524.44,0.21,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181530,267968,3052,0,0,'243,256',0,0,0,-1,0,0,883.18,-447.41,523.16,1.52,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181531,267968,3052,0,0,'243,256',0,0,0,-1,0,0,927.89,-447.52,524.46,2.83,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181532,267968,3052,0,0,'243,256',0,0,0,-1,0,0,974.19,-215.62,524.44,4.14,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181533,267968,3052,0,0,'243,256',0,0,0,-1,0,0,987.16,-215.53,524.44,5.45,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181534,267969,3052,0,0,'243,256',0,0,0,-1,0,0,773.42,-175.22,548.44,5.75,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181535,267969,3052,0,0,'243,256',0,0,0,-1,0,0,782.95,130.96,594.88,0.78,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181536,267969,3052,0,0,'243,256',0,0,0,-1,0,0,793.71,-178.59,548.44,2.09,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181537,267969,3052,0,0,'243,256',0,0,0,-1,0,0,933.55,-445.75,524.53,3.4,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181538,267969,3052,0,0,'243,256',0,0,0,-1,0,0,983.52,-249.33,525.62,4.71,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181539,267979,3052,0,0,'243,256',0,0,0,-1,0,0,771.47,120.44,593.47,0.17,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181540,267979,3052,0,0,'243,256',0,0,0,-1,0,0,852.67,-461.15,524.23,1.48,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181541,267979,3052,0,0,'243,256',0,0,0,-1,0,0,900.68,-454.04,524.7,2.79,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181542,268017,3052,0,0,'243,256',0,0,0,-1,0,0,575.92,-211.22,524.44,2.83,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181543,268017,3052,0,0,'243,256',0,0,0,-1,0,0,577.08,-218.8,524.44,4.14,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181544,268017,3052,0,0,'243,256',0,0,0,-1,0,0,780.35,-436.45,524.44,5.45,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181545,268017,3052,0,0,'243,256',0,0,0,-1,0,0,786.49,-99.83,548.7,0.48,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181546,268017,3052,0,0,'243,256',0,0,0,-1,0,0,794.94,-103.33,548.79,1.79,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181547,268252,3052,0,0,'243,256',0,0,0,-1,0,0,939.74,-243.81,534.62,0.44,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181548,269090,3052,0,0,'243,256',0,0,0,-1,0,0,976.54,-137.26,524.44,2.58,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181549,269090,3052,0,0,'243,256',0,0,0,-1,0,0,979.63,-129.42,524.44,3.89,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181550,269090,3052,0,0,'243,256',0,0,0,-1,0,0,975.0,-131.0,524.44,5.2,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181551,271413,3052,0,0,'243,256',0,0,0,-1,0,0,521.68,124.34,619.69,1.91,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181552,271413,3052,0,0,'243,256',0,0,0,-1,0,0,509.7,119.07,616.8,3.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181553,271494,3052,0,0,'243,256',0,0,0,-1,0,0,629.7,-245.6,542.0,1.3,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181554,271494,3052,0,0,'243,256',0,0,0,-1,0,0,778.71,-19.31,548.44,2.61,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181555,271494,3052,0,0,'243,256',0,0,0,-1,0,0,779.47,-177.57,548.44,3.92,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181556,271494,3052,0,0,'243,256',0,0,0,-1,0,0,790.37,-183.39,548.44,5.23,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181557,271494,3052,0,0,'243,256',0,0,0,-1,0,0,878.66,-444.45,523.61,0.26,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181558,271494,3052,0,0,'243,256',0,0,0,-1,0,0,883.94,-442.42,523.92,1.57,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181559,271494,3052,0,0,'243,256',0,0,0,-1,0,0,986.18,-250.55,525.07,2.88,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181560,277690,3052,0,0,'243,256',0,0,0,-1,0,0,830.69,-192.23,548.44,1.7,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619),
(48181561,277691,3052,0,0,'243,256',0,0,0,-1,0,0,726.31,-190.26,548.44,1.77,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71619);
-- all spots on the navmesh
UPDATE `creature_template` SET `AIName` = '' WHERE `entry` IN (268252,277690); -- no live casts we use
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (267967,267968,267969,267979,268017,268252,269090,271413,271494,277690,277691);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(267967,0,0,0,'',0,0,100,0,1600,2400,3200,4800,0,'',11,1300342,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Vor''danaar Huntress - Glaive (9.9 casts a kill live)'),
(267968,0,0,0,'',0,0,100,0,2275,3413,4551,6827,0,'',11,1300347,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Vor''danaar Sentinel - Poisoned Knife (5.3 casts a kill live)'),
(267969,0,0,0,'',74,0,100,0,0,50,4645,6967,40,'',11,1300352,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Vor''danaar Priestess - Renew on a hurt friend below 50% (5.2 casts a kill live)'),
(267979,0,0,0,'',0,0,100,0,1600,2400,3200,4800,0,'',11,1300398,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Vor''danaar Sentry - Shoot (67.0 casts a kill live)'),
(268017,0,0,0,'',2,0,100,1,0,30,0,0,0,'',11,1300380,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Vor''danaar Wildkin - Berserk at 30% health (live: about once a kill)'),
(268017,0,1,0,'',0,0,100,0,6000,9000,12000,18000,0,'',11,1300383,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Vor''danaar Wildkin - Rend (2.0 casts a kill live)'),
(269090,0,0,0,'',0,0,100,0,12000,18000,24000,36000,0,'',11,1303209,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Hungering Felhound - Plague Mind (1.0 casts a kill live)'),
(271413,0,0,0,'',0,0,100,0,1714,2571,3428,5142,0,'',11,1308860,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Enslaved Felhunter - Mana Burn (7.0 casts a kill live)'),
(271494,0,0,0,'',0,0,100,0,2333,3500,4666,7000,0,'',11,1308857,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Vor''danaar Jailer - Mortal Strike (5.1 casts a kill live)'),
(277691,0,0,0,'',2,0,100,1,0,30,0,0,0,'',11,1324542,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Oghma - Tranquility at 30% health (live: about once a kill)');
DELETE FROM `creature_loot_template` WHERE `Entry` IN (267967,267968,267969,267979,268017,268252,269090,271413,271494,277690,277691);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(267967,0,279511,1.55,0,1,0,1,1,'Vor''danaar Huntress: Rootsilk Cuffs (Barrow trash pool)'),
(267967,0,279512,1.59,0,1,0,1,1,'Vor''danaar Huntress: Ring of Feral Hunger (Barrow trash pool)'),
(267967,0,278992,1.48,0,1,0,1,1,'Vor''danaar Huntress: Barrow Bastion (Barrow trash pool)'),
(267967,1,8387100,1.11,0,1,0,1,1,'Vor''danaar Huntress: raid BoE pool 279295-279322 (reference 8387100)'),
(267967,0,275985,10.8,0,1,0,1,1,'Vor''danaar Huntress: Unsullied Owl Statuette (Barrow trash pool, Wowhead live 10.8%)'),
(267968,0,279511,1.55,0,1,0,1,1,'Vor''danaar Sentinel: Rootsilk Cuffs (Barrow trash pool)'),
(267968,0,279512,1.59,0,1,0,1,1,'Vor''danaar Sentinel: Ring of Feral Hunger (Barrow trash pool)'),
(267968,0,278992,1.48,0,1,0,1,1,'Vor''danaar Sentinel: Barrow Bastion (Barrow trash pool)'),
(267968,1,8387100,1.11,0,1,0,1,1,'Vor''danaar Sentinel: raid BoE pool 279295-279322 (reference 8387100)'),
(267968,0,275985,10.8,0,1,0,1,1,'Vor''danaar Sentinel: Unsullied Owl Statuette (Barrow trash pool, Wowhead live 10.8%)'),
(267969,0,279511,1.55,0,1,0,1,1,'Vor''danaar Priestess: Rootsilk Cuffs (Barrow trash pool)'),
(267969,0,279512,1.59,0,1,0,1,1,'Vor''danaar Priestess: Ring of Feral Hunger (Barrow trash pool)'),
(267969,0,278992,1.48,0,1,0,1,1,'Vor''danaar Priestess: Barrow Bastion (Barrow trash pool)'),
(267969,1,8387100,1.11,0,1,0,1,1,'Vor''danaar Priestess: raid BoE pool 279295-279322 (reference 8387100)'),
(267969,0,275985,10.8,0,1,0,1,1,'Vor''danaar Priestess: Unsullied Owl Statuette (Barrow trash pool, Wowhead live 10.8%)'),
(268017,0,279511,1.55,0,1,0,1,1,'Vor''danaar Wildkin: Rootsilk Cuffs (Barrow trash pool)'),
(268017,0,279512,1.59,0,1,0,1,1,'Vor''danaar Wildkin: Ring of Feral Hunger (Barrow trash pool)'),
(268017,0,278992,1.48,0,1,0,1,1,'Vor''danaar Wildkin: Barrow Bastion (Barrow trash pool)'),
(268017,1,8387100,1.11,0,1,0,1,1,'Vor''danaar Wildkin: raid BoE pool 279295-279322 (reference 8387100)'),
(268017,0,275985,10.8,0,1,0,1,1,'Vor''danaar Wildkin: Unsullied Owl Statuette (Barrow trash pool, Wowhead live 10.8%)'),
(268252,0,279511,1.55,0,1,0,1,1,'Nightsaber: Rootsilk Cuffs (Barrow trash pool)'),
(268252,0,279512,1.59,0,1,0,1,1,'Nightsaber: Ring of Feral Hunger (Barrow trash pool)'),
(268252,0,278992,1.48,0,1,0,1,1,'Nightsaber: Barrow Bastion (Barrow trash pool)'),
(268252,1,8387100,1.11,0,1,0,1,1,'Nightsaber: raid BoE pool 279295-279322 (reference 8387100)'),
(268252,0,275985,10.8,0,1,0,1,1,'Nightsaber: Unsullied Owl Statuette (Barrow trash pool, Wowhead live 10.8%)'),
(269090,0,279511,1.55,0,1,0,1,1,'Hungering Felhound: Rootsilk Cuffs (Barrow trash pool)'),
(269090,0,279512,1.59,0,1,0,1,1,'Hungering Felhound: Ring of Feral Hunger (Barrow trash pool)'),
(269090,0,278992,1.48,0,1,0,1,1,'Hungering Felhound: Barrow Bastion (Barrow trash pool)'),
(269090,1,8387100,1.11,0,1,0,1,1,'Hungering Felhound: raid BoE pool 279295-279322 (reference 8387100)'),
(269090,0,275985,10.8,0,1,0,1,1,'Hungering Felhound: Unsullied Owl Statuette (Barrow trash pool, Wowhead live 10.8%)'),
(271494,0,279511,1.55,0,1,0,1,1,'Vor''danaar Jailer: Rootsilk Cuffs (Barrow trash pool)'),
(271494,0,279512,1.59,0,1,0,1,1,'Vor''danaar Jailer: Ring of Feral Hunger (Barrow trash pool)'),
(271494,0,278992,1.48,0,1,0,1,1,'Vor''danaar Jailer: Barrow Bastion (Barrow trash pool)'),
(271494,1,8387100,1.11,0,1,0,1,1,'Vor''danaar Jailer: raid BoE pool 279295-279322 (reference 8387100)'),
(271494,0,275985,10.8,0,1,0,1,1,'Vor''danaar Jailer: Unsullied Owl Statuette (Barrow trash pool, Wowhead live 10.8%)'),
(277690,0,279511,1.55,0,1,0,1,1,'Ze''flaera: Rootsilk Cuffs (Barrow trash pool)'),
(277690,0,279512,1.59,0,1,0,1,1,'Ze''flaera: Ring of Feral Hunger (Barrow trash pool)'),
(277690,0,278992,1.48,0,1,0,1,1,'Ze''flaera: Barrow Bastion (Barrow trash pool)'),
(277690,1,8387100,1.11,0,1,0,1,1,'Ze''flaera: raid BoE pool 279295-279322 (reference 8387100)'),
(277691,0,279511,1.55,0,1,0,1,1,'Oghma: Rootsilk Cuffs (Barrow trash pool)'),
(277691,0,279512,1.59,0,1,0,1,1,'Oghma: Ring of Feral Hunger (Barrow trash pool)'),
(277691,0,278992,1.48,0,1,0,1,1,'Oghma: Barrow Bastion (Barrow trash pool)'),
(277691,1,8387100,1.11,0,1,0,1,1,'Oghma: raid BoE pool 279295-279322 (reference 8387100)'),
(267967,0,278991,14.3,0,1,0,1,1,'Vor''danaar Huntress: Ancient Verdict (Wowhead live Vordanaar 8/56 kills)'),
(267968,0,278991,14.3,0,1,0,1,1,'Vor''danaar Sentinel: Ancient Verdict (Wowhead live Vordanaar 8/56 kills)'),
(268017,0,278991,14.3,0,1,0,1,1,'Vor''danaar Wildkin: Ancient Verdict (Wowhead live Vordanaar 8/56 kills)'),
(271413,0,278991,9.3,0,1,0,1,1,'Enslaved Felhunter: Ancient Verdict (Wowhead live 22/236 kills)'),
(271413,0,12662,56.4,0,1,0,1,1,'Enslaved Felhunter: Demonic Rune (Wowhead live 133/236 kills)'),
(269090,0,12662,27.8,0,1,0,1,1,'Hungering Felhound: Demonic Rune (Wowhead live 5/18 kills)');
UPDATE `creature_template_difficulty` SET `LootID` = 0 WHERE `DifficultyID` = 0 AND `Entry` = 267979; -- Vor''danaar Sentry: no live drops of ours (1 kill)
UPDATE `creature_template_difficulty` SET `HealthModifier` = 9.39 WHERE `DifficultyID` = 0 AND `Entry` = 260151; -- Hoarfrost Revenant: was 13
UPDATE `creature_template_difficulty` SET `HealthModifier` = 3.2 WHERE `DifficultyID` = 0 AND `Entry` = 260152; -- Frost Elemental: was 4.5
UPDATE `creature_template_difficulty` SET `HealthModifier` = 18.78 WHERE `DifficultyID` = 0 AND `Entry` = 260154; -- Frost Giant: was 26
UPDATE `creature_template_difficulty` SET `HealthModifier` = 17.15 WHERE `DifficultyID` = 0 AND `Entry` = 260433; -- Fungal Abomination: was 23.75
UPDATE `creature_template_difficulty` SET `HealthModifier` = 8.6 WHERE `DifficultyID` = 0 AND `Entry` = 260451; -- Forlorn Sentinel: was 12
UPDATE `creature_template_difficulty` SET `HealthModifier` = 8.3 WHERE `DifficultyID` = 0 AND `Entry` = 260452; -- Phantom Druid: was 11.5
UPDATE `creature_template_difficulty` SET `HealthModifier` = 7.9 WHERE `DifficultyID` = 0 AND `Entry` = 260455; -- Doomed Naturalist: was 11
UPDATE `creature_template_difficulty` SET `HealthModifier` = 7.2 WHERE `DifficultyID` = 0 AND `Entry` = 260456; -- Spectral Wildkin: was 10
UPDATE `creature_template_difficulty` SET `HealthModifier` = 2.23 WHERE `DifficultyID` = 0 AND `Entry` = 260574; -- Deathvenom Spiderling: was 3.1
UPDATE `creature_template_difficulty` SET `HealthModifier` = 7.2 WHERE `DifficultyID` = 0 AND `Entry` = 260575; -- Deathvenom Spider: was 10
UPDATE `creature_template_difficulty` SET `HealthModifier` = 6.5 WHERE `DifficultyID` = 0 AND `Entry` = 265694; -- Deathvenom Crawler: was 9
UPDATE `creature_template_difficulty` SET `HealthModifier` = 13.0 WHERE `DifficultyID` = 0 AND `Entry` = 265713; -- Fungal Brute: was 18
UPDATE `creature_template_difficulty` SET `HealthModifier` = 8.3 WHERE `DifficultyID` = 0 AND `Entry` = 266586; -- Deepfrost Weaver: was 11.5
UPDATE `creature_template_difficulty` SET `HealthModifier` = 7.9 WHERE `DifficultyID` = 0 AND `Entry` = 266590; -- Deepscar Yeti: was 11
UPDATE `creature_template_difficulty` SET `HealthModifier` = 8.8 WHERE `DifficultyID` = 0 AND `Entry` = 266592; -- Deepscar Wendigo: was 12.25
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.7 WHERE `DifficultyID` = 0 AND `Entry` = 266595; -- Deepscar Seer: was 14.9
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.8 WHERE `DifficultyID` = 0 AND `Entry` = 266598; -- Deepscar Brute: was 15
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.1 WHERE `DifficultyID` = 0 AND `Entry` = 266605; -- Deepfrost Matriarch: was 14
UPDATE `creature_template_difficulty` SET `HealthModifier` = 2.2 WHERE `DifficultyID` = 0 AND `Entry` = 266607; -- Deepfrost Spiderling: was 3.1
UPDATE `creature_template_difficulty` SET `HealthModifier` = 7.2 WHERE `DifficultyID` = 0 AND `Entry` = 266749; -- Ice Elemental: was 10.1
UPDATE `creature_template_difficulty` SET `HealthModifier` = 6.8 WHERE `DifficultyID` = 0 AND `Entry` = 267527; -- Blackmaw Totemic: was 9.5
UPDATE `creature_template_difficulty` SET `HealthModifier` = 15.5 WHERE `DifficultyID` = 0 AND `Entry` = 267528; -- Blackmaw Avenger: was 21.53
UPDATE `creature_template_difficulty` SET `HealthModifier` = 8.7 WHERE `DifficultyID` = 0 AND `Entry` = 267530; -- Blackmaw Augur: was 12.1
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.6 WHERE `DifficultyID` = 0 AND `Entry` = 267531; -- Blackmaw Defender: was 14.75
UPDATE `creature_template_difficulty` SET `HealthModifier` = 8.0 WHERE `DifficultyID` = 0 AND `Entry` = 267532; -- Blackmaw Shaman: was 11.1
UPDATE `creature_template_difficulty` SET `HealthModifier` = 15.1 WHERE `DifficultyID` = 0 AND `Entry` = 267533; -- Blackmaw Warrior: was 21
UPDATE `creature_template_difficulty` SET `HealthModifier` = 20.2 WHERE `DifficultyID` = 0 AND `Entry` = 267535; -- Blackmaw Ursa: was 28
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.9 WHERE `DifficultyID` = 0 AND `Entry` = 267799; -- Blackmaw Hunter: was 15.2
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.1 WHERE `DifficultyID` = 0 AND `Entry` = 267834; -- Crystal Revenant: was 14
UPDATE `creature_template_difficulty` SET `HealthModifier` = 20.9 WHERE `DifficultyID` = 0 AND `Entry` = 271356; -- Stone Giant: was 29
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.1 WHERE `DifficultyID` = 0 AND `Entry` = 271381; -- Rime Elemental: was 14
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.1 WHERE `DifficultyID` = 0 AND `Entry` = 271405; -- Legashi Spiritcaller: was 14
UPDATE `creature_template_difficulty` SET `HealthModifier` = 9.3 WHERE `DifficultyID` = 0 AND `Entry` = 271411; -- Legashi Warlock: was 13
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.8 WHERE `DifficultyID` = 0 AND `Entry` = 271412; -- Legashi Slayer: was 15
UPDATE `creature_template_difficulty` SET `HealthModifier` = 1.8 WHERE `DifficultyID` = 0 AND `Entry` = 271419; -- Blackmaw Screecher: was 2.6
