-- Blackrock Depths: Ever After (82062) gives its live XP. 2026_12_13_36 set its offer range (quest_classic_level 56 / 48) but not
-- its quest level, which the XP and money use (quest_template_classic_level): the dev check of 12-19 handed it in for 0 XP.
-- Live (EG Link, Efficient Games, CC BY 4.0): level 56, min level 48, xpDifficulty 6, xpMultiplier 1.15. Same row shape as Ever
-- After's model quest 3907. A sweep of every live quest we have with no ContentTuning and no quest level found no other live one.
-- Safe to run again.
DELETE FROM `quest_template_classic_level` WHERE `ID` = 82062;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (82062,2,56);
