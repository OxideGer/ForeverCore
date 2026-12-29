-- Ten Forever quests had no level row, so their ContentTuning (0) set no minimum: Friendly Advice, Skill Issue, Honorable
-- Mentions and the six profession quests of 264797/255151 could be taken at any level, though live offers them only at 60.
-- Quest level and minimum level as the live quest records. Crate Return is offered from level 1 on live.
-- Safe to run again.
DELETE FROM `quest_classic_level` WHERE `ID` IN (93862,96344,96351,96366,96404,96405,96414,96415,96422,96423);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES
(93862,60,1,0),(96344,60,60,0),(96351,60,60,0),(96366,60,60,0),(96404,60,60,0),(96405,60,60,0),(96414,60,60,0),(96415,60,60,0),(96422,60,60,0),(96423,60,60,0);
