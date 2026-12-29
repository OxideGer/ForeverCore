-- WoW Forever: 95925 Mapping the Way Forward (Curator Thorius, Ironforge), the Alliance Shaper's Terrace map quest live has
-- and ours lacked. Its mechanics were already in (2026_11_29_43: spell script classic_spell_forever_drawing_kit on the
-- Explorers' League Cartographer's Kit 271770 / spell 1289422) and live's five kill credit markers stand in the dungeon
-- (2026_11_25_82, from live), but the quest itself was never added, so nobody could take it.
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS (build
-- 1.60.1.70888: title, level 60/55, zone 16985, flags, race mask, XP 5 x2.675, objectives with ids and credit entries,
-- start item 271770, choice rewards 279908/279910/279912, reputation Ironforge tier 5 + Stormwind tier 3) and texts.enUS
-- (1.60.1.71427: details and objective text, spoken by Curator Thorius 8256). Changed: converted to our tables.
-- Client data: spell 1289422 puts a dummy aura on units of an entry within 30 yards (targets 73/8, radius index 10).
-- INFERRED: the reward text (live's is not known; same short line as Thorius's other quest 95924), no request text, no
-- money, no previous quest (live data shows none). The objective descriptions are live's; without them the client would
-- show the markers' "[DNT] Kill Credit" names.
-- Safe to run again.
DELETE FROM `quest_template` WHERE `ID`=95925;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`;
CREATE TEMPORARY TABLE `tmp_q` AS SELECT * FROM `quest_template` WHERE `ID`=95926;
UPDATE `tmp_q` SET `ID`=95925, `Flags`=33554688, `AllowableRaces`=6130900294268439629, `StartItem`=271770,
    `RewardFactionID1`=47, `RewardFactionValue1`=5, `RewardFactionID2`=72, `RewardFactionValue2`=3,
    `LogTitle`='Mapping the Way Forward',
    `LogDescription`='Find Interesting Landmarks in Shaper''s Terrace and fill out the explorer''s map at each.',
    `QuestDescription`='$C, we''ve made the discovery of a lifetime! I can''t believe it; the ruins in Un''Goro are open!$B$BWe''ve already sent a team but they have encountered... trouble. If you''re headed in there anyway would ya be able to finish this map?$B$BIt sounds like there''s an Achromatic Crystal in there and an unearthed watcher somewhere near a giant Western Gate that sounds interesting.$B$BThe other landmarks that would be helpful are the Pillar of Assimilation, the Western Gate and the Regrowth Vestibule.',
    `VerifiedBuild`=71427;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DELETE FROM `quest_template_addon` WHERE `ID`=95925;
INSERT INTO `quest_template_addon` (`ID`,`ProvidedItemCount`) VALUES (95925,1);
DELETE FROM `quest_classic_level` WHERE `ID`=95925;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95925,60,55,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=95925;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(471744,95925,0,0,0,263458,1,0,0,0,0,0,1,'Pillar of Assimilation',70888),
(471746,95925,0,1,1,263277,1,0,0,0,0,0,1,'The Achromatic Crystal',70888),
(471870,95925,0,2,4,263461,1,0,0,0,0,0,1,'The Western Gates',70888),
(471871,95925,0,3,5,263460,1,0,0,0,0,0,1,'The Regrowth Vestibule',70888),
(471872,95925,0,4,6,263462,1,0,0,0,0,0,1,'The Unearthed Stone Watcher',70888);
DELETE FROM `quest_offer_reward` WHERE `ID`=95925;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (95925,'Well done, $n. Thank you.',0);
DELETE FROM `creature_queststarter` WHERE `quest`=95925;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (8256,95925);
DELETE FROM `creature_questender` WHERE `quest`=95925;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (8256,95925);
-- The kit's aura lands on live's credit markers (spell target entry list), as the client spell asks for.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=1289422;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,2,1289422,0,0,31,0,3,263458,0,'',0,0,0,'','Explorers'' League Cartographer''s Kit - Pillar of Assimilation marker'),
(13,2,1289422,0,1,31,0,3,263277,0,'',0,0,0,'','Explorers'' League Cartographer''s Kit - Achromatic Crystal marker'),
(13,2,1289422,0,2,31,0,3,263461,0,'',0,0,0,'','Explorers'' League Cartographer''s Kit - Western Gates marker'),
(13,2,1289422,0,3,31,0,3,263460,0,'',0,0,0,'','Explorers'' League Cartographer''s Kit - Regrowth Vestibule marker'),
(13,2,1289422,0,4,31,0,3,263462,0,'',0,0,0,'','Explorers'' League Cartographer''s Kit - Unearthed Stone Watcher marker');
