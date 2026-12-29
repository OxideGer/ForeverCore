-- Item and ItemSparse rows for raid drops placed in world 2026_12_19_88 that our data had no row for: Umbrinoth 278608
-- Demonhide Harness, 278685 Armplates of Dominion, 278915 Pauldrons of Shattered Summits, 278922 Legion Commander Mantle,
-- 278923 Grips of Tortured Worlds, 278990 Left Tusk of Umbrinoth, 280573 Right Tusk of Umbrinoth; Nythus 278507 Dream
-- Prison Shackles; Valdrus 280603 (mount). As the live hotfix cache (raidbots mirror, 23 Dec 2026) sends them.
-- hotfix_data 2135450-2135467 (file clears 2135450-2135499). Safe to run again.
DELETE FROM `item` WHERE `ID` IN (278507,278608,278685,278915,278922,278923,278990,280573,280603);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(278507,4,4,6,9,0,0,-1,132614,11,0,0,0,0,0,0,0,71619),
(278608,4,2,8,5,0,0,-1,132720,7,0,0,0,0,0,0,0,71619),
(278685,4,4,6,9,0,0,-1,132616,11,0,0,0,0,0,0,0,71619),
(278915,4,4,6,3,0,0,-1,135058,11,0,0,0,0,0,0,0,71619),
(278922,4,1,7,3,0,0,-1,135040,7,0,0,0,0,0,0,0,71619),
(278923,4,1,7,10,0,0,-1,132958,7,0,0,0,0,0,0,0,71619),
(278990,4,0,4,12,0,0,-1,237378,13,0,0,0,0,0,0,0,71619),
(280573,4,0,4,12,0,0,-1,134229,13,0,0,0,0,0,0,0,71619),
(280603,15,5,0,0,0,0,-1,7949972,16,0,0,0,0,0,0,0,71619);
DELETE FROM `item_sparse` WHERE `ID` IN (278507,278608,278685,278915,278922,278923,278990,280573,280603);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(278507,'','','','','Dream Prison Shackles',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,6666,5666,1666,3000,0,0,0,0,0,0,45,7,12,31,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,11005,55026,1,1,1.0179,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,75,-1,0,0,0,0,0,0,0,6,0,1,0,0,0,0,60,9,4,0,71619),
(278608,'','','','','Demonhide Harness',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4680,4042,2800,8800,3000,2600,0,0,0,0,7,6,32,41,42,5,-1,-1,-1,-1,1,0,0,0,-1,-1,15903,79515,1,1,0.9739,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,8,0,1,0,0,0,0,60,5,4,0,71619),
(278685,'','','','','Armplates of Dominion',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7666,3666,3333,0,0,0,0,0,0,0,4,37,7,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,6464,32324,1,1,0.9888,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,75,-1,0,0,0,0,0,0,0,6,0,1,0,0,0,0,60,9,4,0,71619),
(278915,'','','','','Pauldrons of Shattered Summits',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,6052,5526,2777,0,0,0,0,0,0,0,4,32,31,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,14592,72964,1,1,1.0035,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,6,0,1,0,0,0,0,60,3,4,0,71619),
(278922,'','','','','Legion Commander Mantle',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3888,5000,12631,4166,0,0,0,0,0,0,7,5,41,42,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,4630,23152,1,1,1.0292,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,3,4,0,71619),
(278923,'','','','','Grips of Tortured Worlds',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3947,6111,8684,2777,-3947,5526,0,0,0,0,7,5,41,42,6,32,-1,-1,-1,-1,1,0,0,0,-1,-1,4898,24493,1,1,1.0329,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,10,4,0,71619),
(278990,'','','','','Left Tusk of Umbrinoth',0,0,713,0,0,1048576,0,0,0,0,0,0,0,0,0,0,0,0,0,2777,0,0,0,0,0,0,0,0,0,31,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,34471,172356,1,1,0.9846,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,4,0,1,0,0,0,0,60,12,4,0,71619),
(280573,'','','','','Right Tusk of Umbrinoth',0,0,713,0,0,1048576,0,0,0,0,0,0,0,0,0,0,0,0,0,2777,0,0,0,0,0,0,0,0,0,37,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,34471,172356,1,1,1.0148,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,4,0,1,0,0,0,0,60,12,4,0,71619),
(280603,'Teaches you how to summon this mount.','','','','Mossmane Groverunner',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,33391,-1,-1,0,2000000,1,1,0.9778,64,16388,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,60,0,4,0,71619);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2135450 AND 2135499;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,278507),(1344507586,278608),(1344507586,278685),(1344507586,278915),(1344507586,278922),(1344507586,278923),(1344507586,278990),(1344507586,280573),(1344507586,280603),(2442913102,278507),(2442913102,278608),(2442913102,278685),(2442913102,278915),(2442913102,278922),(2442913102,278923),(2442913102,278990),(2442913102,280573),(2442913102,280603));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2135450,1397855450,1344507586,278507,1,71619),
(2135451,1397855451,1344507586,278608,1,71619),
(2135452,1397855452,1344507586,278685,1,71619),
(2135453,1397855453,1344507586,278915,1,71619),
(2135454,1397855454,1344507586,278922,1,71619),
(2135455,1397855455,1344507586,278923,1,71619),
(2135456,1397855456,1344507586,278990,1,71619),
(2135457,1397855457,1344507586,280573,1,71619),
(2135458,1397855458,1344507586,280603,1,71619),
(2135459,1397855459,2442913102,278507,1,71619),
(2135460,1397855460,2442913102,278608,1,71619),
(2135461,1397855461,2442913102,278685,1,71619),
(2135462,1397855462,2442913102,278915,1,71619),
(2135463,1397855463,2442913102,278922,1,71619),
(2135464,1397855464,2442913102,278923,1,71619),
(2135465,1397855465,2442913102,278990,1,71619),
(2135466,1397855466,2442913102,280573,1,71619),
(2135467,1397855467,2442913102,280603,1,71619);
