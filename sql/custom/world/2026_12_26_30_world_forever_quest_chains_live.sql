-- Quest chains as live (EG Link quest_prerequisites, CC BY 4.0, builds 1.60.1.71346 and 71427: the quests each character had
-- finished when it accepted a quest; a quest that is missing there was not needed). Safe to run again.
--
-- 639 Sigil of Strom (Zengu 2703, Hammerfall): live characters took it without 638 Trollbane (5 characters at 71346/71427).
-- LibForeverQuests (MIT) lists 638 as the breadcrumb of 639, not as its earlier quest. 638 stays the way in (RewardNextQuest).
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 639;
UPDATE `quest_template_addon` SET `BreadcrumbForQuestId` = 639 WHERE `ID` = 638;
-- 677 Call to Arms (Drum Fel 2771): live characters took it without 676 The Hammer May Fall (6 characters at 71346/71427; up to
-- 71309 all 4 seen had done 676, so this changed on live). 676 still leads to it (RewardNextQuest).
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 677;
-- 1123 Rabine Saturna: 1000, 1004 and 1018 are one exclusive group (one of the three Moonglade breadcrumbs) and all three name
-- 1123 as NextQuestID, which already asks for any one of them. PrevQuestID 1000 asked for that one only, so players who came by
-- 1004 or 1018 were never offered 1123; the live characters who took it had done 1004 (VMaNGOS PrevQuestId 0 too).
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 1123;
-- 2926 Gnogaine (Ozzie Togglevolt 1268, Kharanos): live characters took it without 2927 The Day After (71346); LibForeverQuests
-- lists 2927 as its breadcrumb.
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 2926;
UPDATE `quest_template_addon` SET `BreadcrumbForQuestId` = 2926 WHERE `ID` = 2927;
-- 95350 Welcome to Azeroth (Skyborne Horde only, Alaana Stormwalker 259119): live Skyborne took it without 95349 The Earthen Ring
-- (3 characters at 71346), which is a Horde quest that ends at Alaana. 95349 still leads to it (RewardNextQuest).
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 95350;
-- 79365 With Wind Beneath Your Wings: live has had minimum level 100 since build 1.60.1.70959 (30 before; a level 38 hand-in was seen
-- at 70888 only), so live no longer offers it at the level 60 cap.
UPDATE `quest_classic_level` SET `MinLevel` = 100 WHERE `ID` = 79365;
