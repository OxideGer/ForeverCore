-- ForeverCore #669 (DeadDreams86): Kagil 267327 <Junior Skinning Trainer> stood in the rock above the Burning Blade Coven floor in the
-- Valley of Trials. His spawn came from a map pin (x/y kept) with a guessed height of 50.46, a rock surface the navmesh doesn't reach.
-- The cave floor under that spot is 46.03 (the ground surfaces there are 74.34 hill top, 50.46 rock, 46.03 floor; the walkable path
-- from the valley ends next to him at 44.2). Norzsh 267328 already stands on the floor and is left as he is.
UPDATE `creature` SET `position_z` = 46.03 WHERE `guid` = 26732700 AND `id` = 267327;
-- Quest 335 A Noble Brew: its Musquash Root area (Idx1 1, objective 5, point -4224 -3069) was drawn on the Elwynn Forest map (UiMapID
-- 1429). The quest text puts the root "at the very base of the falls far beneath the Stonewrought Dam in the Wetlands", and in the
-- client's UiMapAssignment the point lies in Wetlands, UiMapID 1437 (AreaID 11). Also corrects the row if an earlier copy of this
-- file had moved it to 2548. Safe to run again.
UPDATE `quest_poi` SET `UiMapID` = 1437
 WHERE `QuestID` = 335 AND `BlobIndex` = 0 AND `Idx1` = 1 AND `MapID` = 0 AND `UiMapID` IN (1429,2548);
