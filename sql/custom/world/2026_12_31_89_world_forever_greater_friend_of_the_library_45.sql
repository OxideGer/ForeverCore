-- Greater Friend of the Library, level 45 (82208, min level 35): it was offered with no condition at all, so a player of 35+ took it
-- and got the reward on the spot, without a single book. The two lower ranks are held back until enough book quests are handed in
-- (Friend 78150: 10, Greater 79536: 20; Player::SatisfyQuestLibraryBooks, 0.1.41). All three come from Garion Wendell and Owen Thadd.
-- Live lists the three ranks at levels 20, 35 and 45 with the same flags (EG Link, CC BY 4.0, build 71619).
-- INFERRED: the level 45 rank comes after the level 35 rank, so it needs Greater Friend of the Library (79536) done, which in turn
-- needs 20 books. How many books live asks for this rank is not known. Safe to run again.
UPDATE `quest_template_addon` SET `PrevQuestID`=79536 WHERE `ID`=82208 AND `PrevQuestID`=0;
