-- Azshara: Transmuted Tincture (86812) can be done, and with it First Aid's Manual: Powerful Poultice (255731) can be earned.
-- 2026_12_03_56 took the quest off because no source said which beasts carry the corruption. The client text of the tincture does:
-- "Purge satyr corruption from a weakened Mosshoof Courser or Thunderhead Skystormer." The spell (1217130) needs Satyr Corruption
-- (1217128) on its target, so the two beasts carry that aura. The credit, the walk away after the cure and "weakened" (half health or
-- less, live's number is not known) are already there (2026_12_03_82).
-- Quest text and rewards: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0.
-- Safe to run again.
DELETE FROM `quest_template` WHERE `ID`=86812;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('86812',2,16,0,86813,4,1.0,0,1.0,235509,36700160,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,255731,1,0,0,0,0,0,0,0,576,5,0,'Transmuted Tincture','Use the Satyrweed Tincture on $1oa Mosshoof Coursers or Thunderhead Skystormers after weakening them.','I have transmuted the firewater into a tincture which I believe will be the key to undoing the Legashi''s corruption. Eager as I am to ease the suffering of the Blackmaw, it must be tested.\n\nI have seen many of the coursers and skystormers east of Ursolan suffering from the satyr''s corruption. They will serve as our test subjects.\n\nGo, and test my would-be cure on the afflicted beasts. Before giving the tincture the beast must be weakened to ensure it can be administered with little resistance.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=86812;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (457452,86812,0,0,3,236987,3,0,1,'Satyrweed Tincture tested',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=86812;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (86812,0,0,86927,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=86812;
DELETE FROM `quest_classic_level` WHERE `ID`=86812;
DELETE FROM `quest_template_classic_level` WHERE `ID`=86812;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (86812,53,47,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (86812,2,53);
DELETE FROM `creature_queststarter` WHERE `quest`=86812;
DELETE FROM `gameobject_queststarter` WHERE `quest`=86812;
DELETE FROM `creature_questender` WHERE `quest`=86812;
DELETE FROM `gameobject_questender` WHERE `quest`=86812;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (235906,86812,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (235906,86812,0);
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=86812; -- its next quest 86813 has no known content
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=86812;
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=235906;
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (8761,'1217128'),(6378,'1217128') ON DUPLICATE KEY UPDATE `auras`='1217128';
