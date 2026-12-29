-- WoW Forever: You're Hired! (100361) and Special Deliveries (100363), the Horde copies of Marcy Baker's Durotar Supply and
-- Logistics quests (100360/100362), at Dokimi (256386, the Barrens), as on the live realm (build 1.60.1.71619). Ours had only the
-- Alliance pair, so Horde players could not take them.
-- Quest records, objectives and their live ids, race mask, reputation (Durotar Supply and Logistics 2587) and log text: Data from
-- Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source:
-- github.com/JIVESCORP/eg-link-output-wowf quests.enUS. Changed: copied onto our Alliance rows, which match live in every other
-- field. Giver and taker: LibForeverQuests by Danpiel (MIT). Request and reward texts are the Alliance ones (same words, no name).
-- Zone: live files 100361 under the Barrens (17) and 100363 under Redridge (44), like the Alliance pair; kept as live.
-- Safe to run again.

-- 100361 from 100360
DELETE FROM `quest_template` WHERE `ID`=100361;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_template` WHERE `ID`=100360; UPDATE `tmp_q` SET `ID`=100361;
UPDATE `tmp_q` SET `AllowableRaces`=12261800583900083122, `RewardFactionID1`=2587, `QuestSortID`=17, `LogDescription`='Complete $1oa shipments by delivering stocked crates to Dokimi at the Durotar Supply and Logistics trade hub near the Crossroads in the Barrens.', `VerifiedBuild`=71619;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DELETE FROM `quest_template_addon` WHERE `ID`=100361;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_template_addon` WHERE `ID`=100360; UPDATE `tmp_q` SET `ID`=100361;
INSERT INTO `quest_template_addon` SELECT * FROM `tmp_q`;
DELETE FROM `quest_offer_reward` WHERE `ID`=100361;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_offer_reward` WHERE `ID`=100360; UPDATE `tmp_q` SET `ID`=100361;
INSERT INTO `quest_offer_reward` SELECT * FROM `tmp_q`;
DELETE FROM `quest_request_items` WHERE `ID`=100361;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_request_items` WHERE `ID`=100360; UPDATE `tmp_q` SET `ID`=100361;
INSERT INTO `quest_request_items` SELECT * FROM `tmp_q`;
DELETE FROM `quest_classic_level` WHERE `ID`=100361;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_classic_level` WHERE `ID`=100360; UPDATE `tmp_q` SET `ID`=100361;
INSERT INTO `quest_classic_level` SELECT * FROM `tmp_q`;
DELETE FROM `quest_objectives` WHERE `QuestID`=100361 OR `ID`=481842;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_objectives` WHERE `QuestID`=100360; UPDATE `tmp_q` SET `ID`=481842, `QuestID`=100361, `VerifiedBuild`=71619;
INSERT INTO `quest_objectives` SELECT * FROM `tmp_q`;
DELETE FROM `creature_queststarter` WHERE `quest`=100361;
DELETE FROM `gameobject_queststarter` WHERE `quest`=100361;
DELETE FROM `creature_questender` WHERE `quest`=100361;
DELETE FROM `gameobject_questender` WHERE `quest`=100361;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256386,100361,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256386,100361,0);

-- 100363 from 100362
DELETE FROM `quest_template` WHERE `ID`=100363;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_template` WHERE `ID`=100362; UPDATE `tmp_q` SET `ID`=100363;
UPDATE `tmp_q` SET `AllowableRaces`=12261800583900083122, `RewardFactionID1`=2587, `LogDescription`='Fulfill $1oa Craftsman''s Writs for customers across the world, then return to Dokimi at the Durotar Supply and Logistics trade hub near the Crossroads in the Barrens.', `VerifiedBuild`=71619;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DELETE FROM `quest_template_addon` WHERE `ID`=100363;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_template_addon` WHERE `ID`=100362; UPDATE `tmp_q` SET `ID`=100363;
UPDATE `tmp_q` SET `PrevQuestID`=100361;
INSERT INTO `quest_template_addon` SELECT * FROM `tmp_q`;
DELETE FROM `quest_offer_reward` WHERE `ID`=100363;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_offer_reward` WHERE `ID`=100362; UPDATE `tmp_q` SET `ID`=100363;
INSERT INTO `quest_offer_reward` SELECT * FROM `tmp_q`;
DELETE FROM `quest_request_items` WHERE `ID`=100363;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_request_items` WHERE `ID`=100362; UPDATE `tmp_q` SET `ID`=100363;
INSERT INTO `quest_request_items` SELECT * FROM `tmp_q`;
DELETE FROM `quest_classic_level` WHERE `ID`=100363;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_classic_level` WHERE `ID`=100362; UPDATE `tmp_q` SET `ID`=100363;
INSERT INTO `quest_classic_level` SELECT * FROM `tmp_q`;
DELETE FROM `quest_objectives` WHERE `QuestID`=100363 OR `ID`=481847;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_objectives` WHERE `QuestID`=100362; UPDATE `tmp_q` SET `ID`=481847, `QuestID`=100363, `VerifiedBuild`=71619;
INSERT INTO `quest_objectives` SELECT * FROM `tmp_q`;
DELETE FROM `creature_queststarter` WHERE `quest`=100363;
DELETE FROM `gameobject_queststarter` WHERE `quest`=100363;
DELETE FROM `creature_questender` WHERE `quest`=100363;
DELETE FROM `gameobject_questender` WHERE `quest`=100363;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256386,100363,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256386,100363,0);

DROP TEMPORARY TABLE IF EXISTS `tmp_q`;
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=256386;
