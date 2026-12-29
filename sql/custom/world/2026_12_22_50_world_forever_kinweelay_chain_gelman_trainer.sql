-- Discord report (barselon, 2026-12-22), and seen on our server too.
--
-- Kin'weelay (2519, Grom'gol) offered A Tale Spun Around the Fire 96078, the end of his Drowned City chain, to players who had done
-- none of it. Nothing linked the chain. EG Link's quest_prerequisites (build 71542) shows every character who took a quest of it
-- had done the one before: The Gurubashi Legends of Old 95748 -> Locating the Lost City 95770 -> The Drowned City 95775 -> A Tale
-- Spun Around the Fire 96078, and the texts follow the same order (the cavern, the ruins past it, then the etchings to take to
-- Master Gadrin). 95748 keeps no prerequisite: what comes before it is not clear from the data.
UPDATE `quest_template_addon` SET `PrevQuestID` = 95748 WHERE `ID` = 95770;
UPDATE `quest_template_addon` SET `PrevQuestID` = 95770 WHERE `ID` = 95775;
UPDATE `quest_template_addon` SET `PrevQuestID` = 95775 WHERE `ID` = 96078;
--
-- Gelman Stonehand (5513, Stormwind mining trainer) listed Apprentice Blacksmithing 2018. 2026_11_22_30 took the blacksmithing
-- plans off his list 1005513 (Wowhead Forever's Teaches tab shows mining only), but the Everlake import of 2026-11-29 put the
-- apprenticeship back as a row with no skill line. He is the only trainer with 2018 that teaches no blacksmithing.
DELETE FROM `trainer_spell` WHERE `TrainerId` = 1005513 AND `SpellId` = 2018;
-- Safe to run again.
