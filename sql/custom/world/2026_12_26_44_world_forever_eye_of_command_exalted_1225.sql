-- The Eye of Command (7167 Frostwolf, 7172 Stormpike; Alterac Valley): both asked for reputation 42999, the old top of
-- Exalted. Our reputation stops at 42000 (ReputationMgr::Reputation_Cap, where Exalted starts), so the server marked
-- them "can't be done" at startup and nobody could take them. Exalted is 42000 here. Safe to run again.
UPDATE `quest_template_addon` SET `RequiredMinRepValue` = 42000 WHERE `ID` IN (7167, 7172) AND `RequiredMinRepValue` = 42999;
