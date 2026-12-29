-- WoW Forever: three live quests we lacked, for the quest NPCs the levelling-quests thread adds (its kit must be applied first:
-- it creates Brave Stonetorch 214529, Halea 253096 and Drazzit Dripvalve 270723 at their live spots).
-- 81944 A Newly Discovered Purpose... (Brave Stonetorch, Alliance paladins' quest list, completes itself, Symbol of Faith),
-- 92755 Mysterious Mysticism (Halea, Gelkis Village; Friendly with the Gelkis and 3 Greater Mystic Essences),
-- 98215 Dragon Scales, Post Burnt Tails (Drazzit Dripvalve, Dustwallow Marsh; 20 Shed Dark Dragonscales, which our whelps already drop).
-- Quest records, objectives and their live ids, level, flags, rewards and texts: Data from Efficient Games (https://efficient.games),
-- licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf
-- quests.enUS. Givers and takers: LibForeverQuests by Danpiel (MIT, EG Link and AllTheThings data). Changed: picked and converted
-- to our tables; the client's amount tokens in the log text are written out.
-- No live progress or reward text is recorded for these, so the game's default lines show.
-- Safe to run again: every row is replaced by key.

-- 81944 A Newly Discovered Purpose... (level 53, min 45)
DELETE FROM `quest_template` WHERE `ID`=81944;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (81944,0,-141,0,6,1.0,0,1.0,0,65536,0,6130900294268439629,220169,1,'A Newly Discovered Purpose...','','','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=81944;
DELETE FROM `quest_template_addon` WHERE `ID`=81944;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (81944,0,2,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=81944;
DELETE FROM `quest_classic_level` WHERE `ID`=81944;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (81944,53,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=81944;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (81944,2,53);
DELETE FROM `creature_queststarter` WHERE `quest`=81944;
DELETE FROM `creature_questender` WHERE `quest`=81944;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (214529,81944,0);

-- 92755 Mysterious Mysticism (level 35, min 30)
DELETE FROM `quest_template` WHERE `ID`=92755;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92755,2,405,0,4,1.0,0,1.0,0,8,0,18446744073709551615,249486,1,249489,1,92,0,100000,93,0,-500000,'Mysterious Mysticism','Maintain your reputation with the Gelkis, and bring 3 Greater Mystic Essences to Halea in the Gelkis Village in Desolace.','With each passing day, our scavengers return with fewer and fewer armaments from fallen adventurers.

While we cannot use these pieces directly, we do salvage them for scraps. The most magical of the armaments go to me, as I can disenchant them and make use of the mysterious remnants to enchant our weapons, particularly those of our windchasers.

I am in need of Greater Mystic Essences if I am to supply our next raiding party with worthwhile equipment.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=92755;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465563,92755,1,0,1,11135,3,0,1,NULL,71619),(465564,92755,6,1,-1,92,3000,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=92755;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92755,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92755;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (92755,1800,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92755;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92755,35,30,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92755;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92755,2,35);
DELETE FROM `creature_queststarter` WHERE `quest`=92755;
DELETE FROM `creature_questender` WHERE `quest`=92755;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (253096,92755,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (253096,92755,0);

-- 98215 Dragon Scales, Post Burnt Tails (level 44, min 39)
DELETE FROM `quest_template` WHERE `ID`=98215;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98215,2,15,0,5,1.0,0,1.0,0,33554440,0,18446744073709551615,369,5,0,'Dragon Scales, Post Burnt Tails','Bring 20 Shed Dark Dragonscales to Drazzit Dripvalve.','After going through a gauntlet of very cranky whelps, I think it''s time we fix this little reoccurring problem we keep running into.

Being flammable.

I''ve been watching these dragons for awhile and it seems like they are immune to their own fire! Well, at least their scales are.

If you''re willing to do some extra work, I''d be happy to compensate you for any shed scales you come across out there. With any luck we''ll have enough to make us some gear to cover ourselves. Oh, and Melly too of course.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=98215;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (477018,98215,1,0,0,279934,20,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=98215;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (98215,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98215;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (98215,6500,0);
DELETE FROM `quest_classic_level` WHERE `ID`=98215;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98215,44,39,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98215;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98215,2,44);
DELETE FROM `creature_queststarter` WHERE `quest`=98215;
DELETE FROM `creature_questender` WHERE `quest`=98215;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (270723,98215,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (270723,98215,0);
