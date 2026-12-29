-- WoW Forever: Loren Ravenlock (268044, Mount Hyjal) turns the corrupted tier 2 helm and shoulder tokens into tier pieces, as on
-- the live realm (build 1.60.1.71542). Only the four quests whose full reward list is known are here: the three Eyes of the Spire
-- helm quests and the Warden Weight of the World. The other fourteen (gloves, chest, legs, boots, Sentinel and Harbinger shoulders)
-- wait for their reward lists.
-- Quest records, objectives and their live ids, levels and flags: Data from Efficient Games (https://efficient.games), licensed
-- under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS and
-- creature_details (which bosses drop the eyes, mantle and pauldron). Changed: picked and converted to our tables.
-- Reward choices: Wowhead Forever quest pages. Live hands the piece out through a treasure picker (5259/5261); here the same items
-- are the quest's reward choices.
-- Drops: the eyes, mantle and pauldron drop only for players on one of these quests. Dathrohan and Balnazzar share loot id 10813.
-- Safe to run again: every row is replaced by key.

-- quest drops

DELETE FROM `creature_loot_template` WHERE `Entry`=10429 AND `ItemType`=0 AND `Item`=285808;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (10429,0,285808,100,1,1,0,1,1,'Eye of Blackhand, Loren Ravenlock token quests');
DELETE FROM `creature_loot_template` WHERE `Entry`=10363 AND `ItemType`=0 AND `Item`=285868;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (10363,0,285868,100,1,1,0,1,1,'Eye of Drakkisath, Loren Ravenlock token quests');
DELETE FROM `creature_loot_template` WHERE `Entry`=10813 AND `ItemType`=0 AND `Item`=285872;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (10813,0,285872,100,1,1,0,1,1,'Mantle of the Grand Crusader, Loren Ravenlock token quests');
DELETE FROM `creature_loot_template` WHERE `Entry`=10440 AND `ItemType`=0 AND `Item`=285873;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (10440,0,285873,100,1,1,0,1,1,'Shattered Pauldron of Rivendare, Loren Ravenlock token quests');

-- 98969 The Eyes of the Spire (Harbinger helm, level 60, min 60, live build 71542)
DELETE FROM `quest_template` WHERE `ID`=98969;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98969,2,616,0,0,0,1.0,0,1.0,0,0,2097216,0,0,0,18446744073709551615,280887,1,280904,1,280910,1,280951,1,280957,1,280963,1,'The Eyes of the Spire','Travel to Blackrock Spire and collect the Eye of Blackhand and Eye of Drakkisath for Loren Ravenlock.','This was once a helm of sorts, though it is difficult to tell it now in its twisted form. We can restore it, however. Like all things, there is a cost to this.

Go to the bastion of Blackrock Spire and claim the left eye of the false warchief, Rend Blackhand. From there, reach the pinnacle of the stronghold and claim the right eye of General Drakkisath, chief agent of the Lord of Blackrock.

Do this and you will remove two great evils from the world. Then I will cleanse the artifact you hold.','','',71542);
DELETE FROM `quest_objectives` WHERE `QuestID`=98969;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479070,98969,1,0,0,285808,1,0,1,NULL,71542),(479071,98969,1,1,1,285868,1,0,1,NULL,71542),(479084,98969,1,2,2,279033,1,0,1,NULL,71542);
DELETE FROM `quest_template_addon` WHERE `ID`=98969;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (98969,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98969;
DELETE FROM `quest_classic_level` WHERE `ID`=98969;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98969,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98969;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98969,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=98969;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98969;
DELETE FROM `creature_questender` WHERE `quest`=98969;
DELETE FROM `gameobject_questender` WHERE `quest`=98969;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98969,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98969,0);

-- 98970 The Eyes of the Spire (Warden helm, level 60, min 60, live build 71542)
DELETE FROM `quest_template` WHERE `ID`=98970;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98970,2,616,0,0,0,1.0,0,1.0,0,0,2097216,0,0,0,18446744073709551615,280455,1,280898,1,280977,1,280986,1,280992,1,280998,1,'The Eyes of the Spire','Travel to Blackrock Spire and collect the Eye of Blackhand and Eye of Drakkisath for Loren Ravenlock.','This was once a helm of sorts, though it is difficult to tell it now in its twisted form. We can restore it, however. Like all things, there is a cost to this.

Go to the bastion of Blackrock Spire and claim the left eye of the false warchief, Rend Blackhand. From there, reach the pinnacle of the stronghold and claim the right eye of General Drakkisath, chief agent of the Lord of Blackrock.

Do this and you will remove two great evils from the world. Then I will cleanse the artifact you hold.','','',71542);
DELETE FROM `quest_objectives` WHERE `QuestID`=98970;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479072,98970,1,0,0,285808,1,0,1,NULL,71542),(479073,98970,1,1,1,285868,1,0,1,NULL,71542),(479098,98970,1,2,2,279031,1,0,1,NULL,71542);
DELETE FROM `quest_template_addon` WHERE `ID`=98970;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (98970,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98970;
DELETE FROM `quest_classic_level` WHERE `ID`=98970;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98970,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98970;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98970,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=98970;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98970;
DELETE FROM `creature_questender` WHERE `quest`=98970;
DELETE FROM `gameobject_questender` WHERE `quest`=98970;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98970,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98970,0);

-- 98974 The Eyes of the Spire (Sentinel helm, level 60, min 60, live build 71542)
DELETE FROM `quest_template` WHERE `ID`=98974;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98974,2,616,0,0,0,1.0,0,1.0,0,0,2097216,0,0,0,18446744073709551615,280877,1,280918,1,280924,1,280930,1,280936,1,280937,1,'The Eyes of the Spire','Travel to Blackrock Spire and collect the Eye of Blackhand and Eye of Drakkisath for Loren Ravenlock.','This was once a helm of sorts, though it is difficult to tell it now in its twisted form. We can restore it, however. Like all things, there is a cost to this.

Go to the bastion of Blackrock Spire and claim the left eye of the false warchief, Rend Blackhand. From there, reach the pinnacle of the stronghold and claim the right eye of General Drakkisath, chief agent of the Lord of Blackrock.

Do this and you will remove two great evils from the world. Then I will cleanse the artifact you hold.','','',71542);
DELETE FROM `quest_objectives` WHERE `QuestID`=98974;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479095,98974,1,0,2,279032,1,0,1,NULL,71542),(479096,98974,1,1,3,285808,1,0,1,NULL,71542),(479097,98974,1,2,4,285868,1,0,1,NULL,71542);
DELETE FROM `quest_template_addon` WHERE `ID`=98974;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (98974,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98974;
DELETE FROM `quest_classic_level` WHERE `ID`=98974;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98974,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98974;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98974,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=98974;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98974;
DELETE FROM `creature_questender` WHERE `quest`=98974;
DELETE FROM `gameobject_questender` WHERE `quest`=98974;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98974,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98974,0);

-- 99004 The Weight of the World (Warden pauldrons, level 60, min 60, live build 71542)
DELETE FROM `quest_template` WHERE `ID`=99004;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99004,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280454,1,280897,1,280976,1,280987,1,280993,1,280999,1,'The Weight of the World','Travel to Stratholme and collect the Mantle of The Grand Crusader and the Shattered Pauldron of Rivendare for Loren Ravenlock.','You wade through toil and torment in search of riches and glory, ever pushing onward and upward. The weight of such an existence weighs heavily on all of us who choose this life. Should we not unburden our enemies of that which weighs heavily on their shoulders? 

In the city Stratholme reside two great, but opposing evils. Bring me the mantle of the false crusader, Dathrohan in his great bastion, and the pauldron of the one called Rivendare in his slaughterhouse sanctuary.','','',71542);
DELETE FROM `quest_objectives` WHERE `QuestID`=99004;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479142,99004,1,0,0,279028,1,0,1,NULL,71542),(479143,99004,1,1,1,285872,1,0,1,NULL,71542),(479144,99004,1,2,5,285873,1,0,1,NULL,71542);
DELETE FROM `quest_template_addon` WHERE `ID`=99004;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99004,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99004;
DELETE FROM `quest_classic_level` WHERE `ID`=99004;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99004,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99004;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99004,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99004;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99004;
DELETE FROM `creature_questender` WHERE `quest`=99004;
DELETE FROM `gameobject_questender` WHERE `quest`=99004;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99004,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99004,0);

UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=268044;
