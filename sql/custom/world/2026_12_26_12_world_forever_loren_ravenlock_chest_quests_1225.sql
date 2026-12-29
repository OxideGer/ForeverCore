-- WoW Forever: Heart of Flesh, Heart of Stone (99019 Harbinger, 99020 Warden), Loren Ravenlock (268044, Mount Hyjal) turns the
-- corrupted tier 2 chest tokens into tier pieces, as on the live realm (build 1.60.1.71619). Same build as her helm and shoulder
-- quests (2026_12_21_74). The two hearts drop from the Direhorn Matriarch and Nanaya at the Shaper's Terrace (2026_12_25_76).
-- Quest records, objectives and their live ids, level and flags: Data from Efficient Games (https://efficient.games), licensed
-- under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS.
-- Changed: picked and converted to our tables. Giver and taker: LibForeverQuests by Danpiel (MIT).
-- Reward choices INFERRED: live hands the piece out through treasure picker 5260. Here the choices are the tier 2 chests of the
-- same classes and sets as her helm quests (Harbinger: warlock, warrior, shaman; Warden: mage, hunter, druid), one per spec look,
-- in the same order. The Sentinel chest quest (99025) is left out: live data has no record of it yet.
-- Safe to run again: every row is replaced by key.

-- 99019 Heart of Flesh, Heart of Stone (Harbinger chest, level 60, min 60)
DELETE FROM `quest_template` WHERE `ID`=99019;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99019,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280883,1,280902,1,280908,1,280950,1,280955,1,280961,1,'Heart of Flesh, Heart of Stone','Travel to the Shaper''s Terrace and collect the Matriarch''s Beating Heart and the Stone Heart of the Watcher for Loren Ravenlock.','There''s power in a creature''s heart. It''s the core of one''s life, and without it, the living cease to live. I sometimes miss the beating of my own heart, though I acknowledge that requiring a pulse to live is... strictly a liability.

Travel to the Shaper''s Terrace overlooking Un''goro Crater and retrieve the still-beating heart of the great Direhorn Matriarch there, as well as the hardened heart of the watcher, Nanaya.

Do this and I will cleanse the armor piece you carry.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99019;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479196,99019,1,0,3,279026,1,0,1,NULL,71619),(479197,99019,1,1,4,285951,1,0,1,NULL,71619),(479198,99019,1,2,5,285952,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99019;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99019,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99019;
DELETE FROM `quest_classic_level` WHERE `ID`=99019;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99019,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99019;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99019,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99019;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99019;
DELETE FROM `creature_questender` WHERE `quest`=99019;
DELETE FROM `gameobject_questender` WHERE `quest`=99019;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99019,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99019,0);

-- 99020 Heart of Flesh, Heart of Stone (Warden chest, level 60, min 60)
DELETE FROM `quest_template` WHERE `ID`=99020;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99020,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280450,1,280896,1,280974,1,280988,1,280994,1,281000,1,'Heart of Flesh, Heart of Stone','Travel to the Shaper''s Terrace and collect the Matriarch''s Beating Heart and the Stone Heart of the Watcher for Loren Ravenlock.','There''s power in a creature''s heart. It''s the core of one''s life, and without it, the living cease to live. I sometimes miss the beating of my own heart, though I acknowledge that requiring a pulse to live is... strictly a liability.

Travel to the Shaper''s Terrace overlooking Un''goro Crater and retrieve the still-beating heart of the great Direhorn Matriarch there, as well as the hardened heart of the watcher, Nanaya.

Do this and I will cleanse the armor piece you carry.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99020;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479199,99020,1,0,3,279024,1,0,1,NULL,71619),(479200,99020,1,1,4,285951,1,0,1,NULL,71619),(479201,99020,1,2,5,285952,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99020;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99020,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99020;
DELETE FROM `quest_classic_level` WHERE `ID`=99020;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99020,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99020;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99020,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99020;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99020;
DELETE FROM `creature_questender` WHERE `quest`=99020;
DELETE FROM `gameobject_questender` WHERE `quest`=99020;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99020,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99020,0);
