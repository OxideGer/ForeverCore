-- Three companions whose item teaches another spell than the one their collection record names, so the item taught a spell and
-- the companion never reached the collection: Tallstrider Hatchling 284176 (1315267; the record names the Baby Crocolisk's spell
-- and took that pet's place as well), Chicken Egg 11110 (13548) and Green Helper Box 21301 (26532). Records otherwise unchanged.
DELETE FROM `battle_pet_species` WHERE `ID` IN (119,5004,5172);
INSERT INTO `battle_pet_species` (`ID`,`Description`,`SourceText`,`CreatureID`,`SummonSpellID`,`IconFileDataID`,`PetTypeEnum`,`Flags`,`SourceTypeEnum`,`CardUIModelSceneID`,`LoadoutUIModelSceneID`,`CovenantID`,`VerifiedBuild`) VALUES
(119,'','',15698,26532,133204,4,2,-1,1273,7,0,71619),
(5004,'','',7392,13548,135996,4,2,-1,1271,7,0,71619),
(5172,'','',274334,1315267,132198,7,2,-1,1272,7,0,71619);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2147560 AND 2147569;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2147560,2147560,1821637041,119,1,71619),
(2147561,2147561,1821637041,5004,1,71619),
(2147562,2147562,1821637041,5172,1,71619);
