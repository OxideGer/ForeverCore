-- WoW Forever: map marks for the Craftsman's Writs, and two writs we lacked (player report: 94004, 94215, 94217, 94317 show no
-- hand-in on the map).
-- 1) Every writ says "deliver them to the location marked on your map", but none of the 138 writ quests had a hand-in area
--    (quest_poi ObjectiveIndex -1), so the map stayed empty. Each gets one point at its customer's spawn in our world; the map id
--    is the one live players stood on around that spot. Safe to run again.
-- 2) 94325 Radiant Circlet (Rayan Dawnrisen 11705, Azshara) and 94343 Wicked Leather Pants (Ziv'al 257425, Azshara): live hand-ins
--    now show who takes them, so they join the other Artisan writs (copied from 94326, which has the same rewards and flags on live).
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0. Source: eg-link-output-wowf
-- quests/texts/npcs/loot/objectives, builds 1.60.1.70790 to 1.60.1.71619.

-- 94325 Craftsman's Writ: Radiant Circlet
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_template` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94325,`LogTitle`='Craftsman''s Writ: Radiant Circlet',`QuestDescription`=REPLACE(`QuestDescription`,'Radiant Belt','Radiant Circlet'),`StartItem`=IF(`StartItem`=264126,264125,`StartItem`);
DELETE FROM `quest_template` WHERE `ID`=94325;
INSERT INTO `quest_template` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_template_addon` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94325;
DELETE FROM `quest_template_addon` WHERE `ID`=94325;
INSERT INTO `quest_template_addon` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_classic_level` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94325;
DELETE FROM `quest_classic_level` WHERE `ID`=94325;
INSERT INTO `quest_classic_level` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_template_classic_level` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94325;
DELETE FROM `quest_template_classic_level` WHERE `ID`=94325;
INSERT INTO `quest_template_classic_level` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_treasure_pickers` WHERE `QuestID`=94326;
UPDATE `writ_copy` SET `QuestID`=94325;
DELETE FROM `quest_treasure_pickers` WHERE `QuestID`=94325;
INSERT INTO `quest_treasure_pickers` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_offer_reward` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94325,`RewardText`='Ah! The Radiant Circlet. A pleasant surprise, even if its arrival is astonishingly late.$B$BI have already acquired a stockpile of replacement helms, courtesy of a recent influx of would-be heroes getting cut down when they adventure through Azshara.$B$BNonetheless, I find your efforts to deliver my humble request to such a remote location to be quite admirable. I will put in a good word to Xylem for you.$B$BOh. You wanted payment instead? Disregard the former statement, payment will suffice.';
DELETE FROM `quest_offer_reward` WHERE `ID`=94325;
INSERT INTO `quest_offer_reward` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_request_items` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94325,`CompletionText`='I have not seen you wandering Xylem''s domain before, and I am sure I would recognize your incessant stomping up those stairs. What business do you have?';
DELETE FROM `quest_request_items` WHERE `ID`=94325;
INSERT INTO `quest_request_items` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_objectives` WHERE `QuestID`=94326;
UPDATE `writ_copy` SET `QuestID`=94325,`ObjectID`=IF(`ObjectID`=264126,264125,12417),`ID`=IF(`ID`=468363,468361,468362);
DELETE FROM `quest_objectives` WHERE `QuestID`=94325;
INSERT INTO `quest_objectives` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
DELETE FROM `creature_questender` WHERE `quest`=94325;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (11705,94325);
DELETE FROM `reference_loot_template` WHERE `Entry`=9500003 AND `Item`=264125;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(9500003,0,264125,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94325)');
-- 94343 Craftsman's Writ: Wicked Leather Pants
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_template` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94343,`LogTitle`='Craftsman''s Writ: Wicked Leather Pants',`QuestDescription`=REPLACE(`QuestDescription`,'Radiant Belt','Wicked Leather Pants'),`StartItem`=IF(`StartItem`=264126,264143,`StartItem`);
DELETE FROM `quest_template` WHERE `ID`=94343;
INSERT INTO `quest_template` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_template_addon` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94343;
DELETE FROM `quest_template_addon` WHERE `ID`=94343;
INSERT INTO `quest_template_addon` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_classic_level` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94343;
DELETE FROM `quest_classic_level` WHERE `ID`=94343;
INSERT INTO `quest_classic_level` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_template_classic_level` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94343;
DELETE FROM `quest_template_classic_level` WHERE `ID`=94343;
INSERT INTO `quest_template_classic_level` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_treasure_pickers` WHERE `QuestID`=94326;
UPDATE `writ_copy` SET `QuestID`=94343;
DELETE FROM `quest_treasure_pickers` WHERE `QuestID`=94343;
INSERT INTO `quest_treasure_pickers` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_offer_reward` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94343,`RewardText`='As you are the first to not lash out in a murderous rampage, I can only assume you read my note. Likely then, your backpack holds the trousers I requested.$B$BWhat could a satyr like myself want with a nice pair of pants, you might wonder? I am simply a man of vanity, unlike the other Legashi.$B$BNow, about that exchange...';
DELETE FROM `quest_offer_reward` WHERE `ID`=94343;
INSERT INTO `quest_offer_reward` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_request_items` WHERE `ID`=94326;
UPDATE `writ_copy` SET `ID`=94343,`CompletionText`='Now, now, no need to be so suspicious. Some of us can behave civilly once in a while, hmm?';
DELETE FROM `quest_request_items` WHERE `ID`=94343;
INSERT INTO `quest_request_items` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
CREATE TEMPORARY TABLE `writ_copy` AS SELECT * FROM `quest_objectives` WHERE `QuestID`=94326;
UPDATE `writ_copy` SET `QuestID`=94343,`ObjectID`=IF(`ObjectID`=264126,264143,15087),`ID`=IF(`ID`=468363,468397,468398);
DELETE FROM `quest_objectives` WHERE `QuestID`=94343;
INSERT INTO `quest_objectives` SELECT * FROM `writ_copy`;
DROP TEMPORARY TABLE IF EXISTS `writ_copy`;
DELETE FROM `creature_questender` WHERE `quest`=94343;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (257425,94343);
DELETE FROM `reference_loot_template` WHERE `Entry`=9500003 AND `Item`=264143;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(9500003,0,264143,0,0,1,1,1,1,'Craftsman''s Writ, Artisan (quest 94343)');

-- hand-in marks. Each writ that has no hand-in area yet gets one, after the areas it already has (2026_12_20_15 and
-- 2026_12_26_16 give some writs their own areas and hand-ins, and either may have run before or after this file). Points left
-- with no area row are cleared first. Nothing that is already there is changed.
DROP TEMPORARY TABLE IF EXISTS `writ_mark`;
CREATE TEMPORARY TABLE `writ_mark` (`QuestID` INT UNSIGNED NOT NULL PRIMARY KEY, `MapID` INT NOT NULL, `UiMapID` INT NOT NULL,
  `X` INT NOT NULL, `Y` INT NOT NULL, `Z` INT NOT NULL, `Idx1` INT NOT NULL DEFAULT 0);
INSERT INTO `writ_mark` (`QuestID`,`MapID`,`UiMapID`,`X`,`Y`,`Z`) VALUES
(94004,0,1416,358,-293,172),
(94212,0,1417,-1463,-2623,48),
(94213,1,1440,1882,-1760,61),
(94214,0,1431,-10072,-1376,30),
(94215,0,1424,-1076,-924,49),
(94216,1,1442,878,365,23),
(94217,0,1434,-13184,333,40),
(94218,1,1441,-6237,-3831,-58),
(94219,0,1437,-3188,-2466,10),
(94220,0,1416,361,-74,146),
(94221,0,1417,-1463,-2623,48),
(94222,1,1440,2028,-2821,113),
(94223,0,1431,-10370,126,2),
(94224,0,1424,-633,-1493,65),
(94225,1,1442,878,365,23),
(94226,0,1434,-14447,448,16),
(94227,1,1441,-6185,-3936,-59),
(94228,0,1437,-3188,-2466,10),
(94229,0,1416,361,-74,146),
(94230,0,1417,-690,-2091,59),
(94231,1,1440,2713,-3040,155),
(94232,0,1431,-10072,-1376,30),
(94233,0,1424,-633,-1493,65),
(94234,1,1442,878,365,23),
(94235,0,1434,-14465,460,15),
(94236,1,1441,-6199,-3968,-59),
(94237,0,1437,-3188,-2466,10),
(94238,0,1416,358,-293,172),
(94239,0,1417,-690,-2091,59),
(94240,1,1440,1598,-2025,120),
(94241,0,1431,-10072,-1376,30),
(94242,0,1424,-430,-1498,88),
(94243,1,1442,878,365,23),
(94244,0,1434,-14335,426,7),
(94245,1,1441,-6218,-3949,-59),
(94246,0,1437,-3188,-2466,10),
(94247,0,1416,361,-74,146),
(94248,0,1417,-690,-2091,59),
(94249,1,1440,2028,-2821,113),
(94250,0,1431,-10072,-1376,30),
(94251,0,1416,251,-1471,55),
(94252,1,1442,878,365,23),
(94253,0,1434,-11986,-995,77),
(94254,1,1441,-6187,-3878,-59),
(94255,0,1437,-3188,-2466,10),
(94256,0,1418,-6634,-2725,243),
(94257,1,1443,-2146,1963,84),
(94258,1,1445,-3372,-2821,34),
(94259,1,1448,3986,-1303,251),
(94260,1,1444,-4798,409,13),
(94261,1,1450,8020,-2679,525),
(94262,0,2548,-8226,-5626,6),
(94263,0,1427,-6969,-1238,181),
(94264,0,1435,-10425,-3645,23),
(94265,1,1446,-7115,-3730,9),
(94266,0,1425,45,-4663,13),
(94267,1,1449,-6150,-1076,-199),
(94268,0,1418,-6079,-3189,256),
(94269,1,1443,-717,1431,90),
(94270,1,1445,-3009,-3127,40),
(94271,1,1448,4005,-1284,254),
(94272,1,1444,-4798,409,13),
(94273,1,1450,7840,-2563,489),
(94274,0,2548,-8226,-5626,6),
(94275,0,1427,-6524,-1189,309),
(94276,0,1435,-10425,-3645,23),
(94277,1,1446,-7183,-3840,9),
(94278,0,1425,219,-2603,160),
(94279,1,1449,-7840,-2117,-254),
(94280,0,1418,-6752,-3766,255),
(94281,1,1443,-717,1431,90),
(94282,1,1445,-4010,-3810,38),
(94283,1,1448,3990,-1311,254),
(94284,1,1444,-4798,409,13),
(94285,1,1450,7834,-2613,489),
(94286,0,2548,-8226,-5626,6),
(94287,0,1427,-6969,-1238,181),
(94288,0,1435,-10257,-3824,18),
(94289,1,1446,-7112,-3827,10),
(94290,0,1425,220,-2612,160),
(94291,1,1449,-6144,-1099,-203),
(94292,0,1418,-6789,-3620,244),
(94293,1,1443,-362,2485,75),
(94294,1,1445,-4010,-3810,38),
(94295,1,1448,4006,-1288,254),
(94296,1,1444,-4798,409,13),
(94297,1,1450,7834,-2613,489),
(94298,0,2548,-8226,-5626,6),
(94299,0,1427,-6513,-1179,309),
(94300,0,1435,-10425,-3645,23),
(94301,1,1446,-6903,-4841,8),
(94302,0,1425,45,-4663,13),
(94303,1,1449,-6157,-1068,-195),
(94304,0,1418,-6767,-3134,241),
(94305,1,1443,-736,1437,91),
(94306,1,1445,-4032,-3393,39),
(94307,1,1448,4009,-1311,255),
(94308,1,1448,5408,-737,344),
(94309,1,1450,7990,-2576,503),
(94310,0,2548,-8226,-5626,6),
(94311,0,1427,-6495,-1165,309),
(94312,0,1435,-10257,-3824,18),
(94313,1,1446,-7134,-3739,8),
(94314,0,1425,-464,-2874,97),
(94315,1,1449,-6145,-1083,-198),
(94316,1,1447,3982,-4760,305),
(94317,0,1419,-11363,-2983,1),
(94318,0,1428,-7649,-631,201),
(94319,0,1430,-11117,-2013,13),
(94320,0,1423,3363,-4447,128),
(94321,1,1452,4255,-4149,946),
(94322,1,1451,-6378,-321,-1),
(94323,0,1422,1843,-2145,68),
(94324,1,1452,6962,-4917,694),
(94325,1,1447,3983,-4799,305),
(94326,0,1419,-11363,-2983,1),
(94327,0,1428,-7714,-1386,132),
(94328,0,1430,-11003,-2033,41),
(94329,0,1423,2442,-4958,63),
(94333,1,1452,6706,-4634,722),
(94334,1,1447,3983,-4799,305),
(94335,0,1419,-11363,-2983,1),
(94336,0,1428,-7714,-1386,132),
(94337,0,1430,-11117,-2013,13),
(94338,0,1423,2152,-5265,96),
(94340,1,1451,-6818,842,49),
(94341,0,1422,1188,-2396,60),
(94343,1,1447,4596,-5941,142),
(94346,0,1430,-11117,-2013,13),
(94347,0,1423,2251,-5345,87),
(94348,1,1452,4255,-4149,946),
(94350,0,1422,1285,-1217,63),
(94351,1,1452,6743,-4695,721),
(94352,1,1447,3984,-4799,305),
(94353,0,1419,-11363,-2983,1),
(94354,0,1428,-7649,-631,201),
(94355,0,1430,-11117,-2013,13),
(94356,0,1423,2929,-2745,110),
(94358,1,1451,-7579,197,12),
(94360,1,1452,4359,-4406,897);
DELETE `pp` FROM `quest_poi_points` `pp` LEFT JOIN `quest_poi` `p` ON `p`.`QuestID` = `pp`.`QuestID` AND `p`.`Idx1` = `pp`.`Idx1`
 WHERE `p`.`QuestID` IS NULL AND `pp`.`QuestID` IN (94004,94212,94213,94214,94215,94216,94217,94218,94219,94220,94221,94222,94223,94224,94225,94226,94227,94228,94229,94230,94231,94232,94233,94234,94235,94236,94237,94238,94239,94240,94241,94242,94243,94244,94245,94246,94247,94248,94249,94250,94251,94252,94253,94254,94255,94256,94257,94258,94259,94260,94261,94262,94263,94264,94265,94266,94267,94268,94269,94270,94271,94272,94273,94274,94275,94276,94277,94278,94279,94280,94281,94282,94283,94284,94285,94286,94287,94288,94289,94290,94291,94292,94293,94294,94295,94296,94297,94298,94299,94300,94301,94302,94303,94304,94305,94306,94307,94308,94309,94310,94311,94312,94313,94314,94315,94316,94317,94318,94319,94320,94321,94322,94323,94324,94325,94326,94327,94328,94329,94333,94334,94335,94336,94337,94338,94340,94341,94343,94346,94347,94348,94350,94351,94352,94353,94354,94355,94356,94358,94360);
DELETE `w` FROM `writ_mark` `w` JOIN `quest_poi` `p` ON `p`.`QuestID` = `w`.`QuestID` AND `p`.`ObjectiveIndex` = -1;
UPDATE `writ_mark` `w` LEFT JOIN (SELECT `QuestID`, MAX(`Idx1`) + 1 AS `n` FROM `quest_poi` GROUP BY `QuestID`) `m` ON `m`.`QuestID` = `w`.`QuestID`
   SET `w`.`Idx1` = COALESCE(`m`.`n`, 0);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`)
SELECT `QuestID`,0,`Idx1`,-1,0,0,`MapID`,`UiMapID`,0,1,0,0,0,0,0,0 FROM `writ_mark`;
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`)
SELECT `QuestID`,`Idx1`,0,`X`,`Y`,`Z`,0 FROM `writ_mark`;
DROP TEMPORARY TABLE IF EXISTS `writ_mark`;
