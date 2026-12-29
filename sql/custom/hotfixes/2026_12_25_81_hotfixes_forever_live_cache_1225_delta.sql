-- WoW Forever: live hotfix records new or changed in the public live cache of 25 December 2026 09:23 UTC against the copy of
-- 23 December 15:27 UTC (client build 71619), after 2026_12_23_60. Real changes: spell 1329555's global cooldown 1.5 s (SpellCooldowns
-- 102442, was 1.0 s) and spell 400573's Attributes9 0x1000 (SpellMisc 659470). Item records 279271 Felblood Soul Bag and 284072
-- Scarlet Judge's Mace come again with the same values. Broadcast texts (56) and cooldown sets (not served) are left out; Festive
-- Mystery Gift 286203 is 2026_12_24_96. Blizzard's values, unchanged; taken with tools/full_forever/live_hotfix_sql.py --records
-- (https://storage.googleapis.com/raidbots-static/wow/forever/enUS/DBCache.bin). hotfix_data ids 2142200-2142699. Safe to run again.
DELETE FROM `item_search_name` WHERE `ID` IN (284072);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(284072,'Scarlet Judge''s Mace',0,0,0,0,-1,57,0,0,0,62,0,4,0,0,0,-1,-1,71619);
DELETE FROM `item_sparse` WHERE `ID` IN (279271,284072);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(279271,'','','','','Felblood Soul Bag',0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,5000,20000,1,1,0.9924,32768,24580,0,0,64,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,256,0,0,0,0,0,0,0,8,0,2,0,36,0,0,60,18,4,0,71619),
(284072,'','','','','Scarlet Judge''s Mace',0,0.6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7150,10237,0,0,0,0,0,0,0,0,5,136,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,2,11,1,1,1.0265,0,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2000,0,0,0,62,-1,0,0,0,0,0,0,3,2,0,0,0,0,0,0,57,13,0,0,71619);
DELETE FROM `spell_cooldowns` WHERE `ID` IN (102442);
INSERT INTO `spell_cooldowns` (`ID`,`DifficultyID`,`CategoryRecoveryTime`,`RecoveryTime`,`StartRecoveryTime`,`AuraSpellID`,`SpellID`,`VerifiedBuild`) VALUES
(102442,0,0,15000,1500,0,1329555,71619);
DELETE FROM `spell_misc` WHERE `ID` IN (659470);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(659470,67371008,1024,268435456,196608,8388737,0,0,0,4096,0,0,0,0,0,0,8192,0,0,1,85,0,1,64,0,0,0,135735,0,0,0,0,0,400573,71619);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2142200 AND 2142699;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((428746933,284072),(2442913102,279271),(2442913102,284072),(4193483863,102442),(3322146344,659470));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2142200,1397862200,428746933,284072,1,71619),
(2142201,1397862201,2442913102,279271,1,71619),
(2142202,1397862202,2442913102,284072,1,71619),
(2142203,1397862203,4193483863,102442,1,71619),
(2142204,1397862204,3322146344,659470,1,71619);
