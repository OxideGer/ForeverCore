-- WoW Forever: the Hyjal Summit raid quest chain of Jereman (Wild God), as on the live realm (build 1.60.1.71619):
-- The Gods of the Summit 93314 -> The Darkness Below 99600 -> The Wild King Must Die 99602.
-- Quest records, objectives and their live ids, level, flags, rewards and texts: Data from Efficient Games (https://efficient.games),
-- licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf
-- quests.enUS, npcs.json hidden (93314 offered and handed in inside map 2981), creature_details (Jereman 259944/278025: display
-- 142089 scale 0.7, health x5, elite, friendly). Changed: picked and converted to our tables.
-- Objectives are live criteria trees (client CriteriaTree, criteria type 165 Defeat Encounter): 236507 = Sylvestris and Stormwraith
-- 3340, 236505 = Kathris 3346, 236503 = Tracker Stillwind 3343, 236509 = Nythus 3348, 236511 = the Wild King. The instance script
-- already credits those encounters (InstanceScript::SetBossState DONE -> DefeatDungeonEncounter).
-- INFERRED: who takes which quest (259944 gives 93314 and 99600 at the way in; 278025 takes 99600 and gives 99602 beside Nythus, as
-- 99602's text says she stays with Nythus), both spawn spots, no money, no progress/reward text (live has none recorded).
-- Safe to run again: every row is replaced by key.


-- 93314 The Gods of the Summit
DELETE FROM `quest_template` WHERE `ID`=93314;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionID2`,`RewardFactionValue2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93314,2,16597,62,99600,0,1.0,0,1.0,8,18446744073709551615,0,0,2765,7,609,7,'The Gods of the Summit','Fully explore the Verdant Labyrinth, the Undergrove, and the Southern Peaks areas of Hyjal Summit.','<Jereman shifts her weight, her feathers bristling in anger as she clacks her beak in displeasure.>$B$BI do not know what awaits us here, but there is an overwhelming sense of wrongness about the mountain I have not felt in centuries. Having gotten a taste of the Wild King\'s magic first-talon however, I know he must be stopped.$B$BI only pray we have arrived in time to save the other Wild Gods who reside here.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=93314;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (480410,93314,14,0,3,236507,1,0,1,'Verdant Labyrinth Explored',71619),(480411,93314,14,1,4,236505,1,0,1,'Undergrove Explored',71619),(480412,93314,14,2,5,236503,1,0,1,'Southern Peaks Explored',71619);
DELETE FROM `quest_template_addon` WHERE `ID`=93314;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93314,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93314;
DELETE FROM `quest_classic_level` WHERE `ID`=93314;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93314,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93314;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93314,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=93314;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93314;
DELETE FROM `creature_questender` WHERE `quest`=93314;
DELETE FROM `gameobject_questender` WHERE `quest`=93314;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (259944,93314,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (259944,93314,0);

-- 99600 The Darkness Below
DELETE FROM `quest_template` WHERE `ID`=99600;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionID2`,`RewardFactionValue2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99600,2,16597,62,99602,0,1.0,0,1.0,0,18446744073709551615,0,0,2765,7,0,0,'The Darkness Below','Descend into the depths below Hyjal and continue your search for the Wild King.','We\'ve done what we can for my fellows, but this is far from over. Something is very wrong down here in the dark.$B$BThere is something ancient down here, yes... very ancient indeed. And there is... pain and loss. Whatever this feeling is, it makes my feathers crawl.$B$BWhatever these druids are doing, they must be stopped.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99600;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (480578,99600,14,0,0,236509,1,0,1,'Explore the Rootspire',71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99600;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99600,0,0,93314,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99600;
DELETE FROM `quest_classic_level` WHERE `ID`=99600;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99600,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99600;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99600,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99600;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99600;
DELETE FROM `creature_questender` WHERE `quest`=99600;
DELETE FROM `gameobject_questender` WHERE `quest`=99600;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (259944,99600,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (278025,99600,0);

-- 99602 The Wild King Must Die
DELETE FROM `quest_template` WHERE `ID`=99602;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionID2`,`RewardFactionValue2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99602,2,16597,62,0,0,1.0,0,1.0,0,18446744073709551615,294110,1,2765,7,0,0,'The Wild King Must Die','Kill the Wild King.','Valdrus Blackthorne. The \'Wild King\'.$B$B<Jereman lets out a low hiss.>$B$BHe has turned his back on his oath as a druid and will pay for his crimes against the natural order! Only blood can repay the harm he has done here.$B$BGo, $n! Enter the domain of Wild King and end him.$B$BI will remain here with Nythus to ensure that he is protected from any lingering remnants of Blackthorne\'s forces, and to ensure that none interfere as you bring the Wild King to justice.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99602;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (480579,99602,14,0,0,236511,1,0,1,'Kill the Wild King',71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99602;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99602,0,0,99600,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99602;
DELETE FROM `quest_classic_level` WHERE `ID`=99602;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99602,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99602;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99602,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99602;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99602;
DELETE FROM `creature_questender` WHERE `quest`=99602;
DELETE FROM `gameobject_questender` WHERE `quest`=99602;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (278025,99602,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (278025,99602,0);

-- Jereman in the raid: two live entries (259944, 278025), copies of the Mount Hyjal Jereman 267158 (faction 35, level 60, health x5,
-- display 142089) at scale 0.7 as live, quest giver only (her Mount Hyjal gossip text is not copied).
DELETE FROM `creature_template` WHERE `entry` IN (259944,278025);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (259944,278025);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (259944,278025);
DELETE FROM `creature_classic_level` WHERE `entry` IN (259944,278025);
DROP TEMPORARY TABLE IF EXISTS `tmp_j`; CREATE TEMPORARY TABLE `tmp_j` SELECT * FROM `creature_template` WHERE `entry`=267158;
UPDATE `tmp_j` SET `npcflag`=2, `entry`=259944; INSERT INTO `creature_template` SELECT * FROM `tmp_j`;
UPDATE `tmp_j` SET `entry`=278025; INSERT INTO `creature_template` SELECT * FROM `tmp_j`;
DROP TEMPORARY TABLE IF EXISTS `tmp_j`; CREATE TEMPORARY TABLE `tmp_j` SELECT * FROM `creature_template_model` WHERE `CreatureID`=267158;
UPDATE `tmp_j` SET `DisplayScale`=0.7, `CreatureID`=259944; INSERT INTO `creature_template_model` SELECT * FROM `tmp_j`;
UPDATE `tmp_j` SET `CreatureID`=278025; INSERT INTO `creature_template_model` SELECT * FROM `tmp_j`;
DROP TEMPORARY TABLE IF EXISTS `tmp_j`; CREATE TEMPORARY TABLE `tmp_j` SELECT * FROM `creature_template_difficulty` WHERE `Entry`=267158;
UPDATE `tmp_j` SET `Entry`=259944; INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_j`;
UPDATE `tmp_j` SET `Entry`=278025; INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_j`;
DROP TEMPORARY TABLE IF EXISTS `tmp_j`; CREATE TEMPORARY TABLE `tmp_j` SELECT * FROM `creature_classic_level` WHERE `entry`=267158;
UPDATE `tmp_j` SET `entry`=259944; INSERT INTO `creature_classic_level` SELECT * FROM `tmp_j`;
UPDATE `tmp_j` SET `entry`=278025; INSERT INTO `creature_classic_level` SELECT * FROM `tmp_j`;
DROP TEMPORARY TABLE IF EXISTS `tmp_j`;

-- Spawns (INFERRED spots, ground still to be checked): 259944 4 yards in from the way-in landing (world_safe_locs 1104149),
-- 278025 6 yards beside Nythus the Dreambound (48181014). Guids from this thread's block 48199500-48199999.
DELETE FROM `creature` WHERE `guid` IN (48199501,48199502);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`VerifiedBuild`) VALUES
(48199501,259944,2981,0,0,'242,255',0,0,0,-1,0,0,-4624.53,4853.96,1139.6,3.14159,300,0,0,NULL,0,0),
(48199502,278025,2981,0,0,'242,255',0,0,0,-1,0,0,-5551.33,5386.67,1412.7,3.14159,300,0,0,NULL,0,0);
