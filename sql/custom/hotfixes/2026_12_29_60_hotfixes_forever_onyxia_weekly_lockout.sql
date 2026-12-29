-- WoW Forever: Onyxia's Lair saves for a week, like the other live raids, not for five days.
-- 2026_12_29_60_hotfixes_forever_onyxia_weekly_lockout.sql (2026-12-25).
--
-- Onyxia's MapDifficulty row 4564 (40 players, difficulty 9) still carries the vanilla reset of five days (ResetInterval 4),
-- in the client data and in the copy of it Blizzard pushed with build 71346 (2026_12_10_61). The server lock length comes from
-- that row, so our Onyxia lock ran out every five days. Live saves it weekly: Blizzard's raid schedule for WoW Forever says
-- all launch raids (Barrow Deeps, Hyjal Summit, Onyxia's Lair) reset each week on the regional raid reset, and the reset
-- guides written after launch (Destructoid 17 Dec, mein-mmo, Icy Veins) list Onyxia as its own weekly save. Only the reset
-- changes (4 -> 2 = weekly); LockID 58, 40 players and the rest stay as Blizzard sent them. Sending the row to the client too
-- keeps its raid info in step with the server.
-- hotfix_data id 2142700 (block 2142700-2142709). Safe to run again.
DELETE FROM `map_difficulty` WHERE `ID` IN (4564);
INSERT INTO `map_difficulty` (`ID`,`Message`,`DifficultyID`,`LockID`,`ResetInterval`,`MaxPlayers`,`ItemContext`,`ItemContextPickerID`,`Flags`,`ContentTuningID`,`WorldStateExpressionID`,`MapID`,`VerifiedBuild`) VALUES
(4564,'',9,58,2,40,0,0,0,0,0,249,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2142700 AND 2142709;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2142700,1397862700,2456155917,4564,1,71346);
