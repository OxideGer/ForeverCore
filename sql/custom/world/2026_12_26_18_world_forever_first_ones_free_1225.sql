-- WoW Forever: First One's Free (97266) at Nelanna Keeneye (266861, the Watchers quartermaster, Winterspring), as on the live realm.
-- A turn-in quest (no objectives) that hands out item 277519 once.
-- Quest record (title, level 60/60, flags, quest type 0 = turn-in, all races, reward 277519): Data from Efficient Games
-- (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source:
-- github.com/JIVESCORP/eg-link-output-wowf quests.enUS 1.60.1.71542. Changed: picked and converted to our tables.
-- Giver/taker Nelanna 266861, after A Ring of Gems 97235, needs the Watchers (2819) at Honored (9000): QuestieDB
-- (github.com/Questie/QuestieDB, GPL-3.0) src/corrections/Forever/foreverQuestFixes.lua.
-- Live sent no quest or reward text for it (none recorded), so none is added. Safe to run again.
DELETE FROM `quest_template` WHERE `ID`=97266;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(97266,0,618,0,0,1.0,0,1.0,3145736,18446744073709551615,277519,1,'First One''s Free','','','','',71542);
DELETE FROM `quest_objectives` WHERE `QuestID`=97266;
DELETE FROM `quest_template_addon` WHERE `ID`=97266;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`RequiredMinRepFaction`,`RequiredMinRepValue`,`ProvidedItemCount`) VALUES (97266,0,0,97235,2819,9000,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97266;
DELETE FROM `quest_classic_level` WHERE `ID`=97266;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97266,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97266;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97266,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97266;
DELETE FROM `creature_questender` WHERE `quest`=97266;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (266861,97266,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (266861,97266,0);
