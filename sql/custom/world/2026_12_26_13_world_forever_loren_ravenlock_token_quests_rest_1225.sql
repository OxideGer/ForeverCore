-- WoW Forever: the rest of Loren Ravenlock's (268044, Mount Hyjal) tier 2 token quests that live has, as on the live realm
-- (builds 1.60.1.71542/71619): The Weight of the World for the Sentinel and Harbinger pauldrons (the Warden one is in
-- 2026_12_21_74), Blood Pact (gloves), A Kingly Tribute (leggings) and The Path of Frost (boots).
-- Quest records, objectives and their live ids, level, flags and which bosses or chest give the quest items: Data from
-- Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source:
-- github.com/JIVESCORP/eg-link-output-wowf quests.enUS, creature_details and object_details. Changed: picked and converted to our
-- tables. Giver and taker: LibForeverQuests by Danpiel (MIT).
-- Reward choices INFERRED: live hands the piece out through a treasure picker (5261-5264). Here the choices are the tier 2 pieces
-- for that slot, in the same set order as her helm and shoulder quests (Harbinger: warlock, warrior x2, shaman x3; Warden: mage,
-- hunter, druid x4; Sentinel: rogue, priest x2, paladin x3).
-- Sentinel gloves/leggings (99010/99030) and Harbinger/Warden versions live has no record of are left out.
-- Quest drops (only for players on one of these quests): Blood of Immol'thar 285949 from Immol'thar, Crown Jewels of Eldre'Thalas
-- 285953 from the Gordok Tribute chest, Everfrost Sample 285960 from Ras Frostwhisper, Gandling's Signet Ring 285962 from
-- Darkmaster Gandling. One of each is needed; 100 % INFERRED, as the other Loren drops.
-- Safe to run again: every row is replaced by key.

DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND ((`Entry`=11496 AND `Item`=285949) OR (`Entry`=10508 AND `Item`=285960) OR (`Entry`=1853 AND `Item`=285962));
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(11496,0,285949,100,1,1,0,1,1,'Immol''thar: Blood of Immol''thar, Loren Ravenlock token quests'),
(10508,0,285960,100,1,1,0,1,1,'Ras Frostwhisper: Everfrost Sample, Loren Ravenlock token quests'),
(1853,0,285962,100,1,1,0,1,1,'Darkmaster Gandling: Gandling''s Signet Ring, Loren Ravenlock token quests');
DELETE FROM `gameobject_loot_template` WHERE `Entry`=16577 AND `ItemType`=0 AND `Item`=285953;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(16577,0,285953,100,1,1,0,1,1,'Gordok Tribute: Crown Jewels of Eldre''Thalas, Loren Ravenlock token quests');

-- 98979 The Weight of the World (Sentinel pauldrons, level 60, min 60, live build 71619)
DELETE FROM `quest_template` WHERE `ID`=98979;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98979,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280876,1,280917,1,280923,1,280929,1,280935,1,280942,1,'The Weight of the World','Travel to Stratholme and collect the Mantle of The Grand Crusader and the Shattered Pauldron of Rivendare for Loren Ravenlock.','You wade through toil and torment in search of riches and glory, ever pushing onward and upward. The weight of such an existence weighs heavily on all of us who choose this life. Should we not unburden our enemies of that which weighs heavily on their shoulders? 

In the city Stratholme reside two great, but opposing evils. Bring me the mantle of the false crusader, Dathrohan in his great bastion, and the pauldron of the one called Rivendare in his slaughterhouse sanctuary.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=98979;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479113,98979,1,0,0,279029,1,0,1,NULL,71619),(479114,98979,1,1,1,285872,1,0,1,NULL,71619),(479115,98979,1,2,5,285873,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=98979;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (98979,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98979;
DELETE FROM `quest_classic_level` WHERE `ID`=98979;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98979,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98979;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98979,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=98979;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98979;
DELETE FROM `creature_questender` WHERE `quest`=98979;
DELETE FROM `gameobject_questender` WHERE `quest`=98979;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98979,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98979,0);

-- 98981 The Weight of the World (Harbinger pauldrons, level 60, min 60, live build 71619)
DELETE FROM `quest_template` WHERE `ID`=98981;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98981,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280882,1,280903,1,280909,1,280944,1,280956,1,280962,1,'The Weight of the World','Travel to Stratholme and collect the Mantle of The Grand Crusader and the Shattered Pauldron of Rivendare for Loren Ravenlock.','You wade through toil and torment in search of riches and glory, ever pushing onward and upward. The weight of such an existence weighs heavily on all of us who choose this life. Should we not unburden our enemies of that which weighs heavily on their shoulders? 

In the city Stratholme reside two great, but opposing evils. Bring me the mantle of the false crusader, Dathrohan in his great bastion, and the pauldron of the one called Rivendare in his slaughterhouse sanctuary.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=98981;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479122,98981,1,0,0,279030,1,0,1,NULL,71619),(479123,98981,1,1,1,285872,1,0,1,NULL,71619),(479124,98981,1,2,5,285873,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=98981;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (98981,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98981;
DELETE FROM `quest_classic_level` WHERE `ID`=98981;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98981,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98981;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98981,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=98981;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98981;
DELETE FROM `creature_questender` WHERE `quest`=98981;
DELETE FROM `gameobject_questender` WHERE `quest`=98981;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98981,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,98981,0);

-- 99008 Blood Pact (Warden gloves, level 60, min 60, live build 71619)
DELETE FROM `quest_template` WHERE `ID`=99008;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99008,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280451,1,280893,1,280965,1,280991,1,280997,1,281003,1,'Blood Pact','Travel to Dire Maul and retrieve the Blood of Immol''thar.','The ruin known as Dire Maul is a solemn tomb. Countless kaldorei souls have died to pay the balance of a grim bargain struck with an unthinking, uncaring evil. All in the name of maintaining the splendor and immortality of a privileged few. 

Go there and slay the beast known as Immol''thar that lies at the center of the western wing of the city. Bring me a phial of its cursed blood and break the cycle of death in that haunted place. Then I will cleanse the artifact you carry.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99008;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479160,99008,1,0,2,279034,1,0,1,NULL,71619),(479161,99008,1,1,4,285949,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99008;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99008,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99008;
DELETE FROM `quest_classic_level` WHERE `ID`=99008;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99008,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99008;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99008,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99008;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99008;
DELETE FROM `creature_questender` WHERE `quest`=99008;
DELETE FROM `gameobject_questender` WHERE `quest`=99008;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99008,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99008,0);

-- 99015 Blood Pact (Harbinger gloves, level 60, min 60, live build 71619)
DELETE FROM `quest_template` WHERE `ID`=99015;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99015,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280888,1,280899,1,280905,1,280949,1,280952,1,280958,1,'Blood Pact','Travel to Dire Maul and retrieve the Blood of Immol''thar.','The ruin known as Dire Maul is a solemn tomb. Countless kaldorei souls have died to pay the balance of a grim bargain struck with an unthinking, uncaring evil. All in the name of maintaining the splendor and immortality of a privileged few. 

Go there and slay the beast known as Immol''thar that lies at the center of the western wing of the city. Bring me a phial of its cursed blood and break the cycle of death in that haunted place. Then I will cleanse the artifact you carry.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99015;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479176,99015,1,0,2,279036,1,0,1,NULL,71619),(479177,99015,1,1,3,285949,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99015;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99015,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99015;
DELETE FROM `quest_classic_level` WHERE `ID`=99015;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99015,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99015;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99015,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99015;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99015;
DELETE FROM `creature_questender` WHERE `quest`=99015;
DELETE FROM `gameobject_questender` WHERE `quest`=99015;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99015,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99015,0);

-- 99027 A Kingly Tribute (Harbinger leggings, level 60, min 60, live build 71619)
DELETE FROM `quest_template` WHERE `ID`=99027;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99027,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280886,1,280901,1,280907,1,280947,1,280954,1,280960,1,'A Kingly Tribute','Travel to Dire Maul and recover the Crown Jewels of Eldre''Thalas from the Gordok Tribute Chest.','In the ruins of Dire Maul lies the seat of the king of the Gordok ogres. This warlord has plundered most of the riches of the fallen kingdom of the kaldorei, including the crown jewels of the ruling house of ancient Eldre''Thalas. I require these gems and you will retrieve them for me.

These riches will be well hidden, so you may need to use guile to not only defeat the king, but earn the tribute of his followers. Return the jewels to me and I will purify the corrupted leg armor you carry.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99027;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479221,99027,1,0,3,279039,1,0,1,NULL,71619),(479222,99027,1,1,5,285953,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99027;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99027,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99027;
DELETE FROM `quest_classic_level` WHERE `ID`=99027;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99027,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99027;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99027,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99027;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99027;
DELETE FROM `creature_questender` WHERE `quest`=99027;
DELETE FROM `gameobject_questender` WHERE `quest`=99027;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99027,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99027,0);

-- 99033 A Kingly Tribute (Warden leggings, level 60, min 60, live build 71619)
DELETE FROM `quest_template` WHERE `ID`=99033;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99033,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280453,1,280895,1,280971,1,280989,1,280995,1,281001,1,'A Kingly Tribute','Travel to Dire Maul and recover the Crown Jewels of Eldre''Thalas from the Gordok Tribute Chest.','In the ruins of Dire Maul lies the seat of the king of the Gordok ogres. This warlord has plundered most of the riches of the fallen kingdom of the kaldorei, including the crown jewels of the ruling house of ancient Eldre''Thalas. I require these gems and you will retrieve them for me.

These riches will be well hidden, so you may need to use guile to not only defeat the king, but earn the tribute of his followers. Return the jewels to me and I will purify the corrupted leg armor you carry.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99033;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479234,99033,1,0,0,279037,1,0,1,NULL,71619),(479235,99033,1,1,1,285953,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99033;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99033,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99033;
DELETE FROM `quest_classic_level` WHERE `ID`=99033;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99033,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99033;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99033,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99033;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99033;
DELETE FROM `creature_questender` WHERE `quest`=99033;
DELETE FROM `gameobject_questender` WHERE `quest`=99033;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99033,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99033,0);

-- 99036 The Path of Frost (Harbinger boots, level 60, min 60, live build 71619)
DELETE FROM `quest_template` WHERE `ID`=99036;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99036,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280889,1,280900,1,280906,1,280945,1,280953,1,280959,1,'The Path of Frost','Travel to Scholomance and retrieve an Everfrost Sample and Gandling''s Signet Ring.','The Lich called Ras Frostwhisper resides on the isle of Caer Darrow, in the Cult of the Damned training grounds known as the Scholomance. This creature has a number of alchemical components of some value, including a sample of Everfrost taken from the Frozen Throne itself.

I need you to retrieve it for me.

Oh, and while you are there, I also want you to dispose of the headmaster of the school, Gandling. Bring me his signet as proof.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99036;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479242,99036,1,0,0,279042,1,0,1,NULL,71619),(479243,99036,1,1,1,285960,1,0,1,NULL,71619),(479244,99036,1,2,2,285962,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99036;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99036,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99036;
DELETE FROM `quest_classic_level` WHERE `ID`=99036;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99036,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99036;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99036,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99036;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99036;
DELETE FROM `creature_questender` WHERE `quest`=99036;
DELETE FROM `gameobject_questender` WHERE `quest`=99036;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99036,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99036,0);

-- 99039 The Path of Frost (Sentinel boots, level 60, min 60, live build 71542)
DELETE FROM `quest_template` WHERE `ID`=99039;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99039,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280878,1,280914,1,280921,1,280926,1,280932,1,280939,1,'The Path of Frost','Travel to Scholomance and retrieve an Everfrost Sample and Gandling''s Signet Ring.','The Lich called Ras Frostwhisper resides on the isle of Caer Darrow, in the Cult of the Damned training grounds known as the Scholomance. This creature has a number of alchemical components of some value, including a sample of Everfrost taken from the Frozen Throne itself.

I need you to retrieve it for me.

Oh, and while you are there, I also want you to dispose of the headmaster of the school, Gandling. Bring me his signet as proof.','','',71542);
DELETE FROM `quest_objectives` WHERE `QuestID`=99039;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479257,99039,1,0,0,279041,1,0,1,NULL,71542),(479258,99039,1,1,1,285960,1,0,1,NULL,71542),(479259,99039,1,2,2,285962,1,0,1,NULL,71542);
DELETE FROM `quest_template_addon` WHERE `ID`=99039;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99039,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99039;
DELETE FROM `quest_classic_level` WHERE `ID`=99039;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99039,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99039;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99039,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99039;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99039;
DELETE FROM `creature_questender` WHERE `quest`=99039;
DELETE FROM `gameobject_questender` WHERE `quest`=99039;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99039,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99039,0);

-- 99042 The Path of Frost (Warden boots, level 60, min 60, live build 71619)
DELETE FROM `quest_template` WHERE `ID`=99042;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99042,2,616,0,0,0,1.0,0,1.0,0,0,2097152,0,0,0,18446744073709551615,280452,1,280894,1,280967,1,280990,1,280996,1,281002,1,'The Path of Frost','Travel to Scholomance and retrieve an Everfrost Sample and Gandling''s Signet Ring.','The Lich called Ras Frostwhisper resides on the isle of Caer Darrow, in the Cult of the Damned training grounds known as the Scholomance. This creature has a number of alchemical components of some value, including a sample of Everfrost taken from the Frozen Throne itself.

I need you to retrieve it for me.

Oh, and while you are there, I also want you to dispose of the headmaster of the school, Gandling. Bring me his signet as proof.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=99042;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479267,99042,1,0,3,279040,1,0,1,NULL,71619),(479268,99042,1,1,4,285960,1,0,1,NULL,71619),(479269,99042,1,2,5,285962,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=99042;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99042,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99042;
DELETE FROM `quest_classic_level` WHERE `ID`=99042;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99042,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99042;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99042,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99042;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99042;
DELETE FROM `creature_questender` WHERE `quest`=99042;
DELETE FROM `gameobject_questender` WHERE `quest`=99042;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99042,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268044,99042,0);
