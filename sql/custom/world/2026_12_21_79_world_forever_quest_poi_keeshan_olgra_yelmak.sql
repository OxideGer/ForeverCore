-- Quest map marks (dreamcye, Discord 2026-12-22): three quests showed nothing on the map while the objective was open.
--   219 Missing In Action (Redridge): only the turn-in point (Idx1 1) was there, and the client hides that until the escort is done.
--       Live escort quests carry their destination as ObjectiveIndex 30 with Flags 3 (live 9212, 9375); ours gets the same,
--       on Corporal Keeshan's last escort waypoint by Marshal Marris (EG Link 70938/71309/71346 log the credit there, -9268..-9282
--       -2292..-2296).
--   95774 Her Name Is Olgra (The Barrens): no quest_poi rows at all. Area for Olgra's Adornments 277277 around the 42 Razormane Raider
--       268624 spawns (two groups); EG Link drop positions fall inside them. Turn-in on Mankrik 3432.
--   97242 Yelmak's Medley (Orgrimmar): no quest_poi rows. Areas for the cuttings around the 15 Cattail 661093 and 13 Speargrass
--       661092 spawns in the Valley of Honor. Turn-in on Kor'geld 3348.
-- Layout as live Forever quests (turn-in -1, one Flags 2 area per objective, closing point 32), as in 2026_12_19_57. Areas are the
-- convex hull of the spawns, 15 yards wider. INFERRED: live's own points for 95774 and 97242 are not known.
-- Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID` IN (95774,97242) OR (`QuestID`=219 AND `Idx1`=2);
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (95774,97242) OR (`QuestID`=219 AND `Idx1`=2);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(95774,0,0,-1,0,0,1,1413,0,0,0,0,0,0,0,0),
(95774,0,1,0,475545,277277,1,1413,0,2,0,0,0,0,0,0),
(95774,1,2,0,475545,277277,1,1413,0,2,0,0,0,0,0,0),
(95774,0,3,32,0,0,1,1413,0,0,0,0,0,0,0,0),
(97242,0,0,-1,0,0,1,1454,0,0,0,0,0,0,0,0),
(97242,0,1,0,475531,277278,1,1454,0,2,0,0,0,0,0,0),
(97242,0,2,1,475546,277279,1,1454,0,2,0,0,0,0,0,0),
(97242,0,3,32,0,0,1,1454,0,0,0,0,0,0,0,0),
(219,0,2,30,0,0,0,1433,0,3,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(95774,0,0,-521,-2641,96,0),
(95774,1,0,-2227,-2445,93,0),
(95774,1,1,-2212,-2509,93,0),
(95774,1,2,-1802,-2722,93,0),
(95774,1,3,-1774,-2721,93,0),
(95774,1,4,-1644,-2510,93,0),
(95774,1,5,-1629,-2467,93,0),
(95774,1,6,-1702,-2210,93,0),
(95774,1,7,-1773,-2166,93,0),
(95774,1,8,-1959,-2166,93,0),
(95774,1,9,-2088,-2252,93,0),
(95774,2,0,-1543,-2329,92,0),
(95774,2,1,-1524,-2418,92,0),
(95774,2,2,-1481,-2387,92,0),
(95774,3,0,-521,-2641,96,0),
(97242,0,0,1955,-4467,26,0),
(97242,1,0,1930,-4646,24,0),
(97242,1,1,1963,-4690,24,0),
(97242,1,2,1974,-4696,24,0),
(97242,1,3,2007,-4700,24,0),
(97242,1,4,2019,-4689,24,0),
(97242,1,5,2023,-4605,24,0),
(97242,1,6,2012,-4590,24,0),
(97242,1,7,1963,-4613,24,0),
(97242,2,0,1933,-4652,24,0),
(97242,2,1,1940,-4679,24,0),
(97242,2,2,1947,-4684,24,0),
(97242,2,3,1972,-4696,24,0),
(97242,2,4,1987,-4700,24,0),
(97242,2,5,2009,-4703,24,0),
(97242,2,6,2021,-4686,24,0),
(97242,2,7,2033,-4583,24,0),
(97242,2,8,2009,-4591,24,0),
(97242,3,0,1955,-4467,26,0),
(219,2,0,-9277,-2294,68,0);
