-- WoW Forever: live quests of Mount Hyjal and the Shaper's Terrace that we lacked, as on the live realm (build 1.60.1.71619):
-- 90854 Leather for Inclement Weather (Zet'gan, Horde), 92189 Back to the Grind (Trigg Ironhand, Alliance), 93747 Violence
-- Into Verdure (Ketharas, after Seeds for a New Season and Hope for Hatchlings), 95925 Mapping the Way Forward (Curator Thorius,
-- Alliance, Shaper's Terrace). Their objects, credits and item scripts are already ours (Ruined War Machinery objects,
-- classic_spell_forever_toss_enchanted_seeds, classic_spell_forever_drawing_kit); only the quests were missing.
-- Quest records, objectives and their live ids, level, flags, rewards and texts: Data from Efficient Games (https://efficient.games),
-- licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf
-- quests.enUS. Givers, takers and earlier quests: LibForeverQuests by Danpiel (MIT, EG Link and AllTheThings data). Changed: picked
-- and converted to our tables; the client's amount tokens in the log text are written out.
-- No live progress or reward text is recorded for these four, so the game's default lines show.
-- Safe to run again: every row is replaced by key, the two flag and link changes only touch rows that still hold the old value.

-- 90854 Leather for Inclement Weather (level 57, min 54)
DELETE FROM `quest_template` WHERE `ID`=90854;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (90854,2,616,0,4,1.0,0,1.0,0,3145728,0,12261800583900083122,252877,1,252933,1,274719,1,274720,1,'Leather for Inclement Weather','Bring 2 Rugged Armor Kits and 1 Cured Rugged Hide to Zet''gan in Elderwild on Mount Hyjal.','Livin'' out in da wild for five years done take a toll on our supplies. We had to make dis place from scratch! We could use your skills as a leatherworker.

I need to repair some of da tents and buildings, and patch up some armor. You bring me a pair of Rugged Armor Kits and a Cured Rugged Hide, I help you turn it into something special.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=90854;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473433,90854,1,0,0,15564,2,0,1,NULL,71619),(473444,90854,1,1,2,15407,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=90854;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (90854,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=90854;
DELETE FROM `quest_classic_level` WHERE `ID`=90854;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (90854,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=90854;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (90854,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=90854;
DELETE FROM `gameobject_queststarter` WHERE `quest`=90854;
DELETE FROM `creature_questender` WHERE `quest`=90854;
DELETE FROM `gameobject_questender` WHERE `quest`=90854;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,90854,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,90854,0);

-- 92189 Back to the Grind (level 57, min 54)
DELETE FROM `quest_template` WHERE `ID`=92189;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92189,2,616,0,4,1.0,0,1.0,0,3145736,0,6130900294268439629,274718,1,251468,1,'Back to the Grind','Bring 2 Dense Sharpening Stones and 2 Dense Grinding Stones to Trigg Ironhand in Elderwild on Mount Hyjal.','Och, we had to make this village from scratch with what we could scrounge up after the war. All of the fighting has taken a toll on our weapons, not to mention the need for tools!

I can always tell another blacksmith. Think you could spare the time and materials to make me some Dense Sharpening and Dense Grinding Stones? We could really use ''em!','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=92189;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473440,92189,1,0,0,12404,2,0,1,NULL,71619),(473441,92189,1,1,1,12644,2,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=92189;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92189,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92189;
DELETE FROM `quest_classic_level` WHERE `ID`=92189;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92189,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92189;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92189,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=92189;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92189;
DELETE FROM `creature_questender` WHERE `quest`=92189;
DELETE FROM `gameobject_questender` WHERE `quest`=92189;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (265866,92189,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265866,92189,0);

-- Trigg Ironhand gives and takes 92189 on live; ours had no quest flag
UPDATE `creature_template` SET `npcflag` = `npcflag` | 2 WHERE `entry` = 265866 AND (`npcflag` & 2) = 0;

-- 93747 Violence Into Verdure (level 56, min 54); needs both earlier quests
DELETE FROM `quest_template` WHERE `ID`=93747;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93747,2,616,0,2,1.0,0,1.0,269944,842006528,0,18446744073709551615,'Violence Into Verdure','Plant the Enchanted Seeds near the Ruined Ballista, the Ruined Catapult, and the Ruined Flying Machine.','The old hulks of the war are decaying and rusting, but we can speed the process of reclamation.

Take this bag of the seeds that you collected before. I have given them a small helping of magic to speed their growth. Place them near the old war machinery and let them grow over and cover them. The memories of the war will fade into the past and nature will reclaim its space.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=93747;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474450,93747,0,0,1,262036,1,0,1,'Ruined Ballista reclaimed',71619),(474452,93747,0,1,4,266887,1,0,1,'Ruined Catapult reclaimed',71619),(474451,93747,0,2,3,266886,1,0,1,'Ruined Flying Machine reclaimed',71619);
DELETE FROM `quest_template_addon` WHERE `ID`=93747;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93747,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=93747;
DELETE FROM `quest_classic_level` WHERE `ID`=93747;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93747,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93747;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93747,2,56);
DELETE FROM `creature_queststarter` WHERE `quest`=93747;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93747;
DELETE FROM `creature_questender` WHERE `quest`=93747;
DELETE FROM `gameobject_questender` WHERE `quest`=93747;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,93747,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,93747,0);
-- 93747 needs both Seeds for a New Season 95568 and Hope for Hatchlings 95569 (all of a negative group, then the next quest)
UPDATE `quest_template_addon` SET `ExclusiveGroup` = -95568, `NextQuestID` = 93747 WHERE `ID` IN (95568, 95569) AND `ExclusiveGroup` = 0 AND `NextQuestID` = 0;

-- 95925 Mapping the Way Forward (level 60, min 55)
DELETE FROM `quest_template` WHERE `ID`=95925;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionID2`,`RewardFactionValue2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95925,2,16985,81,5,2.675,0,1.0,271770,33554688,0,6130900294268439629,279908,1,279910,1,279912,1,47,5,72,3,'Mapping the Way Forward','Find Interesting Landmarks in Shaper''s Terrace and fill out the explorer''s map at each.','$C, we''ve made the discovery of a lifetime! I can''t believe it; the ruins in Un''Goro are open!

We''ve already sent a team but they have encountered... trouble. If you''re headed in there anyway would ya be able to finish this map?

It sounds like there''s an Achromatic Crystal in there and an unearthed watcher somewhere near a giant Western Gate that sounds interesting.

The other landmarks that would be helpful are the Pillar of Assimilation, the Western Gate and the Regrowth Vestibule.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=95925;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (471744,95925,0,0,0,263458,1,0,1,'Pillar of Assimilation',71619),(471746,95925,0,1,1,263277,1,0,1,'The Achromatic Crystal',71619),(471870,95925,0,2,4,263461,1,0,1,'The Western Gates',71619),(471871,95925,0,3,5,263460,1,0,1,'The Regrowth Vestibule',71619),(471872,95925,0,4,6,263462,1,0,1,'The Unearthed Stone Watcher',71619);
DELETE FROM `quest_template_addon` WHERE `ID`=95925;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95925,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=95925;
DELETE FROM `quest_classic_level` WHERE `ID`=95925;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95925,60,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95925;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95925,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=95925;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95925;
DELETE FROM `creature_questender` WHERE `quest`=95925;
DELETE FROM `gameobject_questender` WHERE `quest`=95925;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (8256,95925,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (8256,95925,0);
