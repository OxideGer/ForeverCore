-- Classic 1.60 (Forever): eight Craftsman's Writs that live players get and ours never handed out. The letters' rows were taken out in 2026_11_29_50
-- because nobody knew who takes them; who does is known now.
-- Who takes them: public Forever data, which name the same person as ours for all 139 writs we do have; player comments
-- on Wowhead say the same for six of the eight (not for 94332 and 94342). Texts, objectives and rewards: Data from Efficient Games
-- (https://efficient.games), licensed under CC BY 4.0. The rewards are the same as for every other artisan writ (copied from 94340).
-- Left out: 94345 Volcanic Breastplate, handed in at a Scorched Dwarf in the Burning Steppes that we do not have.
-- Safe to run again.

DELETE FROM `quest_template` WHERE `ID` IN (94330,94331,94332,94339,94342,94344,94349,94357);
DELETE FROM `quest_template_addon` WHERE `ID` IN (94330,94331,94332,94339,94342,94344,94349,94357);
DELETE FROM `quest_classic_level` WHERE `ID` IN (94330,94331,94332,94339,94342,94344,94349,94357);
DELETE FROM `quest_template_classic_level` WHERE `ID` IN (94330,94331,94332,94339,94342,94344,94349,94357);
DELETE FROM `quest_treasure_pickers` WHERE `QuestID` IN (94330,94331,94332,94339,94342,94344,94349,94357);
DELETE FROM `quest_objectives` WHERE `QuestID` IN (94330,94331,94332,94339,94342,94344,94349,94357);
DELETE FROM `quest_poi` WHERE `QuestID` IN (94330,94331,94332,94339,94342,94344,94349,94357);
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (94330,94331,94332,94339,94342,94344,94349,94357);
DELETE FROM `creature_questender` WHERE `quest` IN (94330,94331,94332,94339,94342,94344,94349,94357);
DELETE FROM `quest_request_items` WHERE `ID` IN (94330,94331,94332,94339,94342,94344,94349,94357);

DROP TEMPORARY TABLE IF EXISTS `writs_1225`;
CREATE TEMPORARY TABLE `writs_1225` (`quest` INT UNSIGNED NOT NULL PRIMARY KEY, `title` TEXT, `text` TEXT);
INSERT INTO `writs_1225` VALUES
(94330,'Craftsman''s Writ: Darkrune Gauntlets',
 '
<Penned in faded ink, the note is requesting $2oa Darkrune Gauntlets, along with information about delivery location and payment. At the bottom appears text denoting this writ is transferable.>'),
(94331,'Craftsman''s Writ: Huge Thorium Battleaxe',
 '
<Penned in faded ink, the note is requesting $2oa Huge Thorium Battleaxe, along with information about delivery location and payment. At the bottom appears text denoting this writ is transferable.>'),
(94332,'Craftsman''s Writ: Arcanite Skeleton Key',
 '<Penned in faded ink, the note is requesting $2oa Arcanite Skeleton Key, along with information about delivery location and payment. At the bottom appears text denoting this writ is transferable.>'),
(94339,'Craftsman''s Writ: Field Repair Bot 74A',
 '
<Penned in faded ink, the note is requesting $2oa Field Repair Bot 74A, along with information about delivery location and payment. At the bottom appears text denoting this writ is transferable.>'),
(94342,'Craftsman''s Writ: Tranquil Mechanical Yeti',
 '<Penned in faded ink, the note is requesting $2oa Tranquil Mechanical Yeti, along with information about delivery location and payment. At the bottom appears text denoting this writ is transferable.>'),
(94344,'Craftsman''s Writ: Gordok Ogre Suit',
 '<Penned in faded ink, the note is requesting $2oa Gordok Ogre Suit, along with information about delivery location and payment. At the bottom appears text denoting this writ is transferable.>'),
(94349,'Craftsman''s Writ: Heavy Scorpid Helm',
 '<Penned in faded ink, the note is requesting $2oa Heavy Scorpid Helm, along with information about delivery location and payment. At the bottom appears text denoting this writ is transferable.>'),
(94357,'Craftsman''s Writ: Cenarion Herb Bag',
 '<Penned in faded ink, the note is requesting $2oa Cenarion Herb Bag, along with information about delivery location and payment. At the bottom appears text denoting this writ is transferable.>');

INSERT INTO `quest_template` (
`ID`,`QuestType`,`QuestPackageID`,`ContentTuningID`,`QuestSortID`,`QuestInfoID`,`SuggestedGroupNum`,`RewardNextQuest`,`RewardXPDifficulty`,
`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardBonusMoney`,`RewardDisplaySpell1`,`RewardDisplaySpell2`,
`RewardDisplaySpell3`,`RewardSpell`,`RewardHonor`,`RewardKillHonor`,`StartItem`,`RewardArtifactXPDifficulty`,`RewardArtifactXPMultiplier`,
`RewardArtifactCategoryID`,`Flags`,`FlagsEx`,`FlagsEx2`,`FlagsEx3`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,
`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,
`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,
`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,
`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,
`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,
`POIContinent`,`POIx`,`POIy`,`POIPriority`,`RewardTitle`,`RewardArenaPoints`,`RewardSkillLineID`,`RewardNumSkillUps`,`PortraitGiver`,
`PortraitGiverMount`,`PortraitGiverModelSceneID`,`PortraitTurnIn`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,
`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,
`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,
`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`RewardFactionFlags`,
`RewardCurrencyID1`,`RewardCurrencyQty1`,`RewardCurrencyID2`,`RewardCurrencyQty2`,`RewardCurrencyID3`,`RewardCurrencyQty3`,
`RewardCurrencyID4`,`RewardCurrencyQty4`,`AcceptedSoundKitID`,`CompleteSoundKitID`,`AreaGroupID`,`TimeAllowed`,`AllowableRaces`,`Expansion`,
`ManagedWorldStateID`,`QuestSessionBonus`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,
`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`ResetByScheduler`,`VerifiedBuild`,`RewardFavor`)
SELECT n.`quest`,t.`QuestType`,t.`QuestPackageID`,t.`ContentTuningID`,t.`QuestSortID`,t.`QuestInfoID`,t.`SuggestedGroupNum`,t.`RewardNextQuest`,
t.`RewardXPDifficulty`,t.`RewardXPMultiplier`,t.`RewardMoneyDifficulty`,t.`RewardMoneyMultiplier`,t.`RewardBonusMoney`,
t.`RewardDisplaySpell1`,t.`RewardDisplaySpell2`,t.`RewardDisplaySpell3`,t.`RewardSpell`,t.`RewardHonor`,t.`RewardKillHonor`,n.`quest`+169800,
t.`RewardArtifactXPDifficulty`,t.`RewardArtifactXPMultiplier`,t.`RewardArtifactCategoryID`,t.`Flags`,t.`FlagsEx`,t.`FlagsEx2`,t.`FlagsEx3`,
t.`RewardItem1`,t.`RewardAmount1`,t.`RewardItem2`,t.`RewardAmount2`,t.`RewardItem3`,t.`RewardAmount3`,t.`RewardItem4`,t.`RewardAmount4`,
t.`ItemDrop1`,t.`ItemDropQuantity1`,t.`ItemDrop2`,t.`ItemDropQuantity2`,t.`ItemDrop3`,t.`ItemDropQuantity3`,t.`ItemDrop4`,
t.`ItemDropQuantity4`,t.`RewardChoiceItemID1`,t.`RewardChoiceItemQuantity1`,t.`RewardChoiceItemDisplayID1`,t.`RewardChoiceItemID2`,
t.`RewardChoiceItemQuantity2`,t.`RewardChoiceItemDisplayID2`,t.`RewardChoiceItemID3`,t.`RewardChoiceItemQuantity3`,
t.`RewardChoiceItemDisplayID3`,t.`RewardChoiceItemID4`,t.`RewardChoiceItemQuantity4`,t.`RewardChoiceItemDisplayID4`,t.`RewardChoiceItemID5`,
t.`RewardChoiceItemQuantity5`,t.`RewardChoiceItemDisplayID5`,t.`RewardChoiceItemID6`,t.`RewardChoiceItemQuantity6`,
t.`RewardChoiceItemDisplayID6`,t.`POIContinent`,t.`POIx`,t.`POIy`,t.`POIPriority`,t.`RewardTitle`,t.`RewardArenaPoints`,
t.`RewardSkillLineID`,t.`RewardNumSkillUps`,t.`PortraitGiver`,t.`PortraitGiverMount`,t.`PortraitGiverModelSceneID`,t.`PortraitTurnIn`,
t.`RewardFactionID1`,t.`RewardFactionValue1`,t.`RewardFactionOverride1`,t.`RewardFactionCapIn1`,t.`RewardFactionID2`,t.`RewardFactionValue2`,
t.`RewardFactionOverride2`,t.`RewardFactionCapIn2`,t.`RewardFactionID3`,t.`RewardFactionValue3`,t.`RewardFactionOverride3`,
t.`RewardFactionCapIn3`,t.`RewardFactionID4`,t.`RewardFactionValue4`,t.`RewardFactionOverride4`,t.`RewardFactionCapIn4`,t.`RewardFactionID5`,
t.`RewardFactionValue5`,t.`RewardFactionOverride5`,t.`RewardFactionCapIn5`,t.`RewardFactionFlags`,t.`RewardCurrencyID1`,
t.`RewardCurrencyQty1`,t.`RewardCurrencyID2`,t.`RewardCurrencyQty2`,t.`RewardCurrencyID3`,t.`RewardCurrencyQty3`,t.`RewardCurrencyID4`,
t.`RewardCurrencyQty4`,t.`AcceptedSoundKitID`,t.`CompleteSoundKitID`,t.`AreaGroupID`,t.`TimeAllowed`,t.`AllowableRaces`,t.`Expansion`,
t.`ManagedWorldStateID`,t.`QuestSessionBonus`,n.`title`,t.`LogDescription`,n.`text`,t.`AreaDescription`,t.`PortraitGiverText`,
t.`PortraitGiverName`,t.`PortraitTurnInText`,t.`PortraitTurnInName`,t.`QuestCompletionLog`,t.`ResetByScheduler`,t.`VerifiedBuild`,
t.`RewardFavor`
FROM `quest_template` t JOIN `writs_1225` n WHERE t.`ID`=94340;

INSERT INTO `quest_template_addon` (
`ID`,`MaxLevel`,`AllowableClasses`,`SourceSpellID`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`BreadcrumbForQuestId`,
`RewardMailTemplateID`,`RewardMailDelay`,`RequiredSkillID`,`RequiredSkillPoints`,`RequiredMinRepFaction`,`RequiredMaxRepFaction`,
`RequiredMinRepValue`,`RequiredMaxRepValue`,`ProvidedItemCount`,`SpecialFlags`,`ScriptName`)
SELECT n.`quest`,t.`MaxLevel`,t.`AllowableClasses`,t.`SourceSpellID`,t.`PrevQuestID`,t.`NextQuestID`,t.`ExclusiveGroup`,t.`BreadcrumbForQuestId`,
t.`RewardMailTemplateID`,t.`RewardMailDelay`,t.`RequiredSkillID`,t.`RequiredSkillPoints`,t.`RequiredMinRepFaction`,t.`RequiredMaxRepFaction`,
t.`RequiredMinRepValue`,t.`RequiredMaxRepValue`,t.`ProvidedItemCount`,t.`SpecialFlags`,t.`ScriptName`
FROM `quest_template_addon` t JOIN `writs_1225` n WHERE t.`ID`=94340;

INSERT INTO `quest_classic_level` (
`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`)
SELECT n.`quest`,t.`QuestLevel`,t.`MinLevel`,t.`MaxLevel`
FROM `quest_classic_level` t JOIN `writs_1225` n WHERE t.`ID`=94340;

INSERT INTO `quest_template_classic_level` (
`ID`,`LevelType`,`QuestLevel`)
SELECT n.`quest`,t.`LevelType`,t.`QuestLevel`
FROM `quest_template_classic_level` t JOIN `writs_1225` n WHERE t.`ID`=94340;

INSERT INTO `quest_treasure_pickers` (
`QuestID`,`TreasurePickerID`,`OrderIndex`)
SELECT n.`quest`,t.`TreasurePickerID`,t.`OrderIndex`
FROM `quest_treasure_pickers` t JOIN `writs_1225` n WHERE t.`QuestID`=94340;

INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(468371,94330,1,0,0,264130,1,32,1,'',71619),
(468372,94330,1,1,1,20549,1,32,1,'',71619),
(468373,94331,1,0,0,264131,1,32,1,'',71619),
(468374,94331,1,1,1,12775,1,32,1,'',71619),
(468375,94332,1,0,0,264132,1,32,1,'',71619),
(468376,94332,1,1,1,15872,1,32,1,'',71619),
(468389,94339,1,0,0,264139,1,32,1,'',71619),
(468390,94339,1,1,1,18232,1,32,1,'',71619),
(468395,94342,1,0,0,264142,1,32,1,'',71619),
(468396,94342,1,1,1,21277,1,32,1,'',71619),
(468399,94344,1,0,0,264144,1,32,1,'',71619),
(468400,94344,1,1,1,18258,1,32,1,'',71619),
(468409,94349,1,0,0,264149,1,32,1,'',71619),
(468410,94349,1,1,1,15080,1,32,1,'',71619),
(468425,94357,1,0,0,264157,1,32,1,'',71619),
(468426,94357,1,1,1,22251,1,32,1,'',71619);

INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES
(14348,94330,0), -- Earthcaller Franzahl
(261998,94331,0), -- Cenarion Hold Berserker
(262033,94332,0), -- Suspicious Adventurer
(249235,94339,0), -- Kaylaena Springwhisper
(10305,94342,0), -- Umi Rumplesnicker
(7363,94344,0), -- Kum'isha the Collector
(12956,94349,0), -- Zannok Hidepiercer
(258908,94357,0); -- Noruu

UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (14348,261998,262033,249235,10305,7363,12956,258908);

-- the spot on the map
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(94330,0,0,-1,0,0,1,1452,0,1,0,0,0,0,0,0),
(94331,0,0,-1,0,0,1,1451,0,1,0,0,0,0,0,0),
(94332,0,0,-1,0,0,0,1423,0,1,0,0,0,0,0,0),
(94339,0,0,-1,0,0,1,2482,0,1,0,0,0,0,0,0),
(94342,0,0,-1,0,0,1,1452,0,1,0,0,0,0,0,0),
(94344,0,0,-1,0,0,0,1419,0,1,0,0,0,0,0,0),
(94349,0,0,-1,0,0,1,1451,0,1,0,0,0,0,0,0),
(94357,0,0,-1,0,0,1,2482,0,1,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(94330,0,0,4255,-4149,946,0),
(94331,0,0,-6801,571,1,0),
(94332,0,0,1188,-2396,60,0),
(94339,0,0,4883,-3014,1190,0),
(94342,0,0,6753,-4639,722,0),
(94344,0,0,-11363,-2983,1,0),
(94349,0,0,-6370,-319,-1,0),
(94357,0,0,5138,-3305,1644,0);

-- what the three say when asked again (public Forever data)
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES
(94332,'Not a word.',0),
(94344,'Why do you approach Kum''isha?',0),
(94357,'Have you come to aid the Cenarion Circle?',0);

-- and the letters hold them again, as the other writs of their rank
DELETE FROM `spell_loot_template` WHERE `Entry` IN (1247526,1269675) AND `Item` IN (264130,264131,264132,264139,264142,264144,264149,264157);
DELETE FROM `reference_loot_template` WHERE `Entry`=9500003 AND `Item` IN (264130,264131,264132,264139,264142,264144,264149,264157);
INSERT INTO `spell_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(1247526,0,264130,0,0,1,1,1,1,'Open Letter (Sealed Craftsman''s Writ) - writ 264130'),
(1247526,0,264131,0,0,1,1,1,1,'Open Letter (Sealed Craftsman''s Writ) - writ 264131'),
(1247526,0,264132,0,0,1,1,1,1,'Open Letter (Sealed Craftsman''s Writ) - writ 264132'),
(1247526,0,264139,0,0,1,1,1,1,'Open Letter (Sealed Craftsman''s Writ) - writ 264139'),
(1247526,0,264142,0,0,1,1,1,1,'Open Letter (Sealed Craftsman''s Writ) - writ 264142'),
(1247526,0,264144,0,0,1,1,1,1,'Open Letter (Sealed Craftsman''s Writ) - writ 264144'),
(1247526,0,264149,0,0,1,1,1,1,'Open Letter (Sealed Craftsman''s Writ) - writ 264149'),
(1247526,0,264157,0,0,1,1,1,1,'Open Letter (Sealed Craftsman''s Writ) - writ 264157'),
(1269675,0,264130,0,0,1,1,1,1,'Open Letter (tier 134600) - writ 264130'),
(1269675,0,264131,0,0,1,1,1,1,'Open Letter (tier 134600) - writ 264131'),
(1269675,0,264132,0,0,1,1,1,1,'Open Letter (tier 134600) - writ 264132'),
(1269675,0,264139,0,0,1,1,1,1,'Open Letter (tier 134600) - writ 264139'),
(1269675,0,264142,0,0,1,1,1,1,'Open Letter (tier 134600) - writ 264142'),
(1269675,0,264144,0,0,1,1,1,1,'Open Letter (tier 134600) - writ 264144'),
(1269675,0,264149,0,0,1,1,1,1,'Open Letter (tier 134600) - writ 264149'),
(1269675,0,264157,0,0,1,1,1,1,'Open Letter (tier 134600) - writ 264157');
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(9500003,0,264130,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94330)'),
(9500003,0,264131,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94331)'),
(9500003,0,264132,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94332)'),
(9500003,0,264139,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94339)'),
(9500003,0,264142,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94342)'),
(9500003,0,264144,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94344)'),
(9500003,0,264149,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94349)'),
(9500003,0,264157,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94357)');
DROP TEMPORARY TABLE IF EXISTS `writs_1225`;
