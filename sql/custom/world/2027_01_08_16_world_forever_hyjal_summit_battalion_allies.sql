-- Hyjal Summit (raid 2981): the Time-Lost Battalion calls its allies and speaks.
-- Source: world first video (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=1190): names, levels, health and lines are read off the screen.
-- Basaltus calls a Druid of the Claw (62, 23.1K) and two Treant Saplings (61, 9.0K), Astraea a Dryad (62, 17.6K), a Treant Sapling and an
-- Archer (9.1K), Vaelorian a Huntress (62, 18.9K). Their live ids are not known, so they have entries of our own (8387221-8387225).
-- INFERRED: their melee damage, and the models (the raid's own druids, dryads and Blackthorne elves).
-- 8387226 is a hidden marker for Anara's Singularity (file _18). Script: classic_instance_forever_raids.cpp. Safe to run again.
DELETE FROM `creature_template` WHERE `entry` BETWEEN 8387221 AND 8387226;
INSERT INTO `creature_template` (`entry`,`name`,`faction`,`speed_walk`,`speed_run`,`scale`,`Classification`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`type`,`AIName`,`ExperienceModifier`,`RegenHealth`,`flags_extra`,`VerifiedBuild`) VALUES
(8387221,'Druid of the Claw',16,1,1.14286,1,1,2000,2000,1,1,1,0,2048,7,'SmartAI',1,1,0,0),
(8387222,'Treant Sapling',16,1,1.14286,1,0,2000,2000,1,1,1,0,2048,4,'',1,1,0,0),
(8387223,'Dryad',16,1,1.14286,1,1,2000,2000,1,1,2,0,2048,7,'SmartAI',1,1,0,0),
(8387224,'Archer',16,1,1.14286,1,0,2000,2000,1,1,1,0,2048,7,'',1,1,0,0),
(8387225,'Huntress',16,1,1.14286,1,1,2000,2000,1,1,1,0,2048,7,'',1,1,0,0),
(8387226,'Singularity',35,1,1.14286,1,0,2000,2000,1,1,1,33555200,2048,10,'NullCreatureAI',1,1,128,0);
DELETE FROM `creature_template_difficulty` WHERE `Entry` BETWEEN 8387221 AND 8387226;
-- Health: measured in the video (Druid of the Claw 23.1K, Treant Sapling 9.0K, Dryad 17.6K, Archer 9.1K, Huntress 18.9K) minus the
-- 15 % that build 71619 took from the trash of this raid (2027_01_08_09).
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`ContentTuningID`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`VerifiedBuild`) VALUES
(8387221,0,6773,4.49,1,1,8,0),(8387222,0,6773,1.755,1,1,4,0),(8387223,0,6773,3.44,1,1,6,0),(8387224,0,6773,1.783,1,1,4,0),(8387225,0,6773,3.65,1,1,8,0),(8387226,0,6773,1,1,1,1,0);
DELETE FROM `creature_template_model` WHERE `CreatureID` BETWEEN 8387221 AND 8387226;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(8387221,0,144434,1.6,1,0),(8387222,0,40691,0.4,1,0),(8387223,0,2722,1.65,1,0),(8387224,0,139674,1.4,1,0),(8387225,0,139679,1.6,1,0),(8387226,0,11686,1,1,0);
-- the druid and the dryad fight like their kin in the raid
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (8387221,8387223);
DROP TEMPORARY TABLE IF EXISTS `hyjal_ally_ai`;
CREATE TEMPORARY TABLE `hyjal_ally_ai` SELECT * FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (256478,263298);
UPDATE `hyjal_ally_ai` SET `entryorguid` = IF(`entryorguid` = 256478, 8387221, 8387223);
INSERT INTO `smart_scripts` SELECT * FROM `hyjal_ally_ai`;
DROP TEMPORARY TABLE `hyjal_ally_ai`;
-- lines (yells), groups: 0 joins, 1 joins again, 2 calls allies, 3 spell, 4 dies. Vaelorian's and Astraea's first lines were not on screen.
DELETE FROM `creature_text` WHERE `CreatureID` IN (250080,250081,261790);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`comment`) VALUES
(250080,0,0,'No path to the roots.',14,0,100,'Basaltus - joins'),
(250080,1,0,'Stone denies you.',14,0,100,'Basaltus - joins again'),
(250080,2,0,'Saplings, bind!',14,0,100,'Basaltus - calls allies'),
(250080,3,0,'Boulder rolls.',14,0,100,'Basaltus - Boulder Toss'),
(250080,4,0,'Hyjal endures.',14,0,100,'Basaltus - dies'),
(250081,1,0,'Felsight marks the vanguard.',14,0,100,'Vaelorian - joins again'),
(250081,3,0,'Fel barrage!',14,0,100,'Vaelorian - Metamorphosis'),
(261790,1,0,'The Burning Legion! Get out of this gravel shop!',14,0,100,'Astraea - joins again'),
(261790,2,0,'Tag them, pin them.',14,0,100,'Astraea - calls allies'),
(261790,4,0,'Show''s over... colors... dim...',14,0,100,'Astraea - dies');
