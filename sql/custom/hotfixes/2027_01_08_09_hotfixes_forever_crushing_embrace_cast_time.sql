-- Crushing Embrace 1331365 (Nythus' Crushing Brambles, Hyjal Summit): the missing cast time row 670.
-- The live push in 2026_12_20_60_hotfixes_forever_live_pushes_71542_resync.sql moved the spell from cast time 8 (20 s, client data) to
-- cast time 670. No client data or push we have holds row 670, so the server cast the spell at once and every bramble killed its
-- prisoner without a chance to free them.
-- INFERRED: 20 s, the time in the client data and on the cast bar in the world first kill. Replace it when a push shows the live row.
DELETE FROM `spell_cast_times` WHERE `ID` = 670;
INSERT INTO `spell_cast_times` (`ID`,`Base`,`Minimum`,`VerifiedBuild`) VALUES
(670,20000,20000,71542);
DELETE FROM `hotfix_data` WHERE `Id` = 2140000;
DELETE FROM `hotfix_data` WHERE `TableHash` = 4256848486 AND `RecordId` = 670;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2140000,1397860000,4256848486,670,1,71542);
