-- Six Stranglethorn quests had no map marks at all (Discord, Russian players, 12-21): Weed Whacked 97453, Anything of Value 97328,
-- Where's the Key? 97329, The Gurubashi Legends of Old 95748, Locating the Lost City 95770 and Enemies in the Water 95773 had no
-- quest_poi row, so neither the quest log nor the map showed anything. Each quest now gets the layout of live's Forever quests:
-- a point on the giver (ObjectiveIndex -1), one area per objective (Flags 2) and the turn-in point (ObjectiveIndex 32), all on the
-- Stranglethorn Vale map (UiMap 1434, as our other Stranglethorn quests). The areas are drawn around where the objective is in
-- our world: the spawns of the creature to kill, of the creatures that drop the item or of the object it comes from (Stolen
-- Shipment 661518, Fall of Gurubashi 52), and the Vile Reef cavern trigger (2026_11_22_82) for the Lost City. Areas are the
-- convex hull of the spawns, 15 yards wider; one spot gets a 40-yard square; spawns more than 150 yards from the rest make a
-- second area.
-- INFERRED: live's points for these quests are not in any live data we have; ours follow live's layout.
-- Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID` IN (97453,97328,97329,95748,95770,95773);
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (97453,97328,97329,95748,95770,95773);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(97453,0,0,-1,0,0,0,1434,0,0,0,0,0,0,0,0),
(97453,0,1,0,475953,269175,0,1434,0,2,0,0,0,0,0,0),
(97453,0,2,32,0,0,0,1434,0,0,0,0,0,0,0,0),
(97328,0,0,-1,0,0,0,1434,0,0,0,0,0,0,0,0),
(97328,0,1,0,475815,277953,0,1434,0,2,0,0,0,0,0,0),
(97328,0,2,32,0,0,0,1434,0,0,0,0,0,0,0,0),
(97329,0,0,-1,0,0,0,1434,0,0,0,0,0,0,0,0),
(97329,0,1,0,475819,277957,0,1434,0,2,0,0,0,0,0,0),
(97329,0,2,32,0,0,0,1434,0,0,0,0,0,0,0,0),
(95748,0,0,-1,0,0,0,1434,0,0,0,0,0,0,0,0),
(95748,0,1,2,471188,2007,0,1434,0,2,0,0,0,0,0,0),
(95748,0,2,32,0,0,0,1434,0,0,0,0,0,0,0,0),
(95770,0,0,-1,0,0,0,1434,0,0,0,0,0,0,0,0),
(95770,0,1,4,471235,42153,0,1434,0,2,0,0,0,0,0,0),
(95770,0,2,32,0,0,0,1434,0,0,0,0,0,0,0,0),
(95773,0,0,-1,0,0,0,1434,0,0,0,0,0,0,0,0),
(95773,0,1,4,471244,270305,0,1434,0,2,0,0,0,0,0,0),
(95773,1,2,4,471244,270305,0,1434,0,2,0,0,0,0,0,0),
(95773,0,3,32,0,0,0,1434,0,0,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(97453,0,0,-12377,128,15,0),
(97453,1,0,-12528,78,3,0),
(97453,1,1,-12403,39,3,0),
(97453,1,2,-12328,78,3,0),
(97453,2,0,-12412,134,4,0),
(97328,0,0,-11719,203,41,0),
(97328,1,0,-11744,674,50,0),
(97328,1,1,-11739,623,50,0),
(97328,1,2,-11721,574,50,0),
(97328,1,3,-11718,569,50,0),
(97328,1,4,-11668,521,50,0),
(97328,1,5,-11543,550,50,0),
(97328,1,6,-11532,565,50,0),
(97328,1,7,-11636,791,50,0),
(97328,1,8,-11701,769,50,0),
(97328,1,9,-11706,761,50,0),
(97328,2,0,-14298,540,9,0),
(97329,0,0,-11713,724,51,0),
(97329,1,0,-11834,900,43,0),
(97329,1,1,-11746,531,43,0),
(97329,1,2,-11666,445,43,0),
(97329,1,3,-11636,446,43,0),
(97329,1,4,-11514,539,43,0),
(97329,1,5,-11501,736,43,0),
(97329,1,6,-11512,789,43,0),
(97329,1,7,-11654,999,43,0),
(97329,1,8,-11719,1000,43,0),
(97329,2,0,-11713,724,51,0),
(95748,0,0,-12347,161,3,0),
(95748,1,0,-11700,736,51,0),
(95748,1,1,-11660,736,51,0),
(95748,1,2,-11660,776,51,0),
(95748,1,3,-11700,776,51,0),
(95748,2,0,-12347,161,3,0),
(95770,0,0,-12347,161,3,0),
(95770,1,0,-12364,782,-73,0),
(95770,1,1,-12324,782,-73,0),
(95770,1,2,-12324,822,-73,0),
(95770,1,3,-12364,822,-73,0),
(95770,2,0,-12347,161,3,0),
(95773,0,0,-12398,168,3,0),
(95773,1,0,-12204,747,-32,0),
(95773,1,1,-12139,729,-32,0),
(95773,1,2,-12100,739,-32,0),
(95773,1,3,-12015,837,-32,0),
(95773,1,4,-11975,917,-32,0),
(95773,2,0,-12456,756,-32,0),
(95773,2,1,-12325,818,-32,0),
(95773,2,2,-12266,970,-32,0),
(95773,3,0,-12398,168,3,0);
