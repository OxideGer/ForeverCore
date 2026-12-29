-- Quests nobody could take or finish, found by a reachability run over our quest data (every playable race and class from level 1
-- to 60, doing everything on offer), each checked against the live realm: EG Link quest_prerequisites (which quests the characters
-- who handed a quest in had done before; builds 1.60.1.71346-71619) and the quest givers EG Link saw (LibForeverQuests, CC BY 4.0,
-- Data from Efficient Games, https://efficient.games). Only rows that still hold the old value are changed. Safe to run again.
SET NAMES utf8mb4;

-- 1. More Glowing Scorpid Blood (8223) needed itself done first, so nobody could ever take it. Live: it follows Glowing Scorpid
--    Blood (8222), which already names 8223 as its next quest.
UPDATE `quest_template_addon` SET `PrevQuestID`=8222 WHERE `ID`=8223 AND `PrevQuestID`=8223;

-- 2. Lead-in quests that live no longer requires (live characters hand the quest in without them; until 71346 they all had them).
--    Wolves Across the Border (33) no longer needs Eagan Peltskinner (5261), which becomes its lead-in as on live.
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=33 AND `PrevQuestID`=5261;
UPDATE `quest_template_addon` SET `BreadcrumbForQuestID`=33 WHERE `ID`=5261 AND `BreadcrumbForQuestID`=0;
--    Burning Blade Medallion (794) without Vile Familiars (792, warlock copy 1499): no live character in any build had either.
UPDATE `quest_template_addon` SET `NextQuestID`=0 WHERE `ID` IN (792,1499) AND `NextQuestID`=794;
--    The Criminal Element (92517) without Welcome to Shen'dar Village (92514 Horde, 93461 Alliance), like the five other
--    Shen'dar quests already are.
UPDATE `quest_template_addon` SET `NextQuestID`=0 WHERE `ID` IN (92514,93461) AND `NextQuestID`=92517;
--    Tower Defense (93320) without In Service of Zephras (92860 Alliance, 92871 Horde): not needed on live since 71139.
UPDATE `quest_template_addon` SET `NextQuestID`=0 WHERE `ID` IN (92860,92871) AND `NextQuestID`=93320;

-- 3. Quest givers live has and ours lacked.
--    Amongst the Ruins (908, Horde, Blackfathom Deeps): Je'neu Sancrea (12736) in Zoram'gar gives it and takes it back.
INSERT INTO `creature_queststarter` (`id`,`quest`) SELECT 12736,908 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id`=12736 AND `quest`=908);
INSERT INTO `creature_questender` (`id`,`quest`) SELECT 12736,908 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id`=12736 AND `quest`=908);
--    Dutiful Steps (92872): Caretaker Alaric (2782) gives it (he already takes it back).
INSERT INTO `creature_queststarter` (`id`,`quest`) SELECT 2782,92872 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id`=2782 AND `quest`=92872);
--    The Eye of Bhossca (78699, rogues): the Dead Drop (410369) gives it (it already takes it back).
INSERT INTO `gameobject_queststarter` (`id`,`quest`) SELECT 410369,78699 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `gameobject_queststarter` WHERE `id`=410369 AND `quest`=78699);

-- 4. Lord Valthalak's chain (An Earnest Proposition, Just Compensation, Anthion's Parting Words, Saving the Best for Last). Live
--    offers the 84147-84210 and 974xx copies. In ours they did not lead on: an Alliance shaman (97447) could never go further,
--    and anyone who took a 84xxx copy was stuck. Some Just Compensation and Saving the Best for Last copies were open without
--    their step before, and 14 Anthion's Parting Words copies were open to every class from the start. Links, steps and classes
--    as live has them.

UPDATE `quest_template_addon` SET `NextQuestID`=8922 WHERE `ID` IN (84147,84148,84149,84150,84151,84152,84153,84154,97447) AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `NextQuestID`=8923 WHERE `ID` IN (84155,84156,84157,84158,84159,84160,84161,84162) AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `NextQuestID`=8929, `PrevQuestID`=8977 WHERE `ID` IN (84163,84164,84165,84166,84167,84168,84169,84170) AND `NextQuestID`=0 AND `PrevQuestID`=0;
UPDATE `quest_template_addon` SET `NextQuestID`=8930, `PrevQuestID`=8978 WHERE `ID` IN (84171,84172,84173,84174,84175,84176,84177,84178) AND `NextQuestID`=0 AND `PrevQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=1024, `PrevQuestID`=9015, `NextQuestID`=8960 WHERE `ID`=84179 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=4, `PrevQuestID`=9015, `NextQuestID`=8960 WHERE `ID`=84180 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=128, `PrevQuestID`=9015, `NextQuestID`=8960 WHERE `ID`=84181 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=2, `PrevQuestID`=9015, `NextQuestID`=8960 WHERE `ID`=84182 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=16, `PrevQuestID`=9015, `NextQuestID`=8960 WHERE `ID`=84183 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=8, `PrevQuestID`=9015, `NextQuestID`=8960 WHERE `ID`=84184 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=1, `PrevQuestID`=9015, `NextQuestID`=8960 WHERE `ID`=84186 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=1024, `PrevQuestID`=9015, `NextQuestID`=9032 WHERE `ID`=84187 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=4, `PrevQuestID`=9015, `NextQuestID`=9032 WHERE `ID`=84188 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=128, `PrevQuestID`=9015, `NextQuestID`=9032 WHERE `ID`=84189 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=16, `PrevQuestID`=9015, `NextQuestID`=9032 WHERE `ID`=84190 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=8, `PrevQuestID`=9015, `NextQuestID`=9032 WHERE `ID`=84191 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=64, `PrevQuestID`=9015, `NextQuestID`=9032 WHERE `ID`=84192 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=256, `PrevQuestID`=9015, `NextQuestID`=9032 WHERE `ID`=84193 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `AllowableClasses`=1, `PrevQuestID`=9015, `NextQuestID`=9032 WHERE `ID`=84194 AND `AllowableClasses`=0 AND `PrevQuestID`=0 AND `NextQuestID`=0;
UPDATE `quest_template_addon` SET `NextQuestID`=9032 WHERE `ID`=97413 AND `NextQuestID`=8960; -- Horde paladin copy pointed at the Alliance follow-up
UPDATE `quest_template_addon` SET `PrevQuestID`=8997 WHERE `ID` IN (84200,84202) AND `PrevQuestID`=0;
UPDATE `quest_template_addon` SET `PrevQuestID`=8998 WHERE `ID` IN (84203,84207,84208,84210) AND `PrevQuestID`=0;
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID` IN (84147,84148,84149,84150,84151,84152,84153,84154) AND `AllowableRaces`=18446744073709551615; -- Alliance giver Deliana
--    One copy a step: the giver offers an old and a new copy of each step to the same class. On live, handing one in marks every
--    copy of that step done (EG Link: characters who reached A Supernatural Device had all copies of An Earnest Proposition done),
--    so a character gets one reward a step. Each step and side becomes one exclusive group, named after its first old quest.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=8905 WHERE `ID` IN (8905,8906,8907,8908,8909,8910,8911,8912,84147,84148,84149,84150,84151,84152,84153,84154,97447) AND `ExclusiveGroup`=0;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=8913 WHERE `ID` IN (8913,8914,8915,8916,8917,8918,8919,8920,84155,84156,84157,84158,84159,84160,84161,84162,97411) AND `ExclusiveGroup`=0;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=8926 WHERE `ID` IN (8926,8931,8932,8933,8934,8935,8936,8937,84163,84164,84165,84166,84167,84168,84169,84170,97448) AND `ExclusiveGroup`=0;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=8927 WHERE `ID` IN (8927,8938,8939,8940,8941,8942,8943,8944,84171,84172,84173,84174,84175,84176,84177,84178,97412) AND `ExclusiveGroup`=0;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=8951 WHERE `ID` IN (8951,8952,8953,8954,8955,8956,8958,8959,84179,84180,84181,84182,84183,84184,84185,84186,97449) AND `ExclusiveGroup`=0;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=9016 WHERE `ID` IN (8957,9016,9017,9018,9019,9020,9021,9022,84187,84188,84189,84190,84191,84192,84193,84194,97413) AND `ExclusiveGroup`=0;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=8999 WHERE `ID` IN (8999,9000,9001,9002,9003,9004,9005,9006,84195,84196,84197,84198,84199,84200,84201,84202,97450) AND `ExclusiveGroup`=0;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=9007 WHERE `ID` IN (9007,9008,9009,9010,9011,9012,9013,9014,84203,84204,84205,84206,84207,84208,84209,84210,97414) AND `ExclusiveGroup`=0;
