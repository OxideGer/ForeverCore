-- WoW Forever: Gol'Bolar Quarry quest map marks for Never Saddle on Quality 95212 and Stolen Blasting Powder 95214, written again as
-- 2026_12_21_52 has them (live layout: ender -1, objective area Flags 2 on the quarry hull, turn-in 32). 2026_12_20_15 (quest map areas
-- from live spots) carries older, inferred 3-point areas for these two quests, and because it is dated before 21_52 it ran after it on
-- servers updated from 0.1.44 but before it on fresh installs. This file comes after both, so every server ends with the 21_52 marks.
-- Rows copied unchanged from 2026_12_21_52. Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID` IN (95212,95214);
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (95212,95214);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(95212,0,0,-1,0,0,0,1426,0,0,0,0,0,0,0,0),
(95212,0,1,0,470156,267414,0,1426,0,2,0,0,0,0,0,0),
(95212,0,2,32,0,0,0,1426,0,0,0,0,0,0,0,0),
(95214,0,0,-1,0,0,0,1426,0,0,0,0,0,0,0,0),
(95214,0,1,0,470162,267415,0,1426,0,2,0,0,0,0,0,0),
(95214,0,2,32,0,0,0,1426,0,0,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(95212,0,0,-5537,-1324,399,0),
(95212,1,0,-5922,-1702,405,0),
(95212,1,1,-5920,-1896,405,0),
(95212,1,2,-5915,-2034,405,0),
(95212,1,3,-5765,-2192,405,0),
(95212,1,4,-5702,-2232,405,0),
(95212,1,5,-5681,-2242,405,0),
(95212,1,6,-5653,-2241,405,0),
(95212,1,7,-5520,-1833,405,0),
(95212,1,8,-5521,-1803,405,0),
(95212,1,9,-5633,-1681,405,0),
(95212,2,0,-5537,-1324,399,0),
(95214,0,0,-5676,-1604,383,0),
(95214,1,0,-5853,-2010,401,0),
(95214,1,1,-5756,-2177,401,0),
(95214,1,2,-5662,-2135,401,0),
(95214,1,3,-5652,-2122,401,0),
(95214,1,4,-5556,-1831,401,0),
(95214,1,5,-5550,-1803,401,0),
(95214,1,6,-5590,-1649,401,0),
(95214,1,7,-5658,-1696,401,0),
(95214,1,8,-5714,-1759,401,0),
(95214,1,9,-5821,-1931,401,0),
(95214,2,0,-5676,-1604,383,0);
