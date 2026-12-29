-- Quest map areas drawn on a zone map that does not hold them, so the mark never showed. Found by checking every quest_poi area on a
-- zone map against that map's own region in the client (UiMapAssignment, build 71346): these are the areas whose points all lie
-- outside it. Each moves to the zone the client puts its points in, the one the quest text or its target names. Safe to run again.
-- Sweet Amber 48: the Holy Spring Water spot (-13803 373, the Holy Spring object) is in Stranglethorn Vale, not Westfall.
UPDATE `quest_poi` SET `UiMapID` = 1434 WHERE `QuestID` = 48 AND `BlobIndex` = 0 AND `Idx1` = 0 AND `MapID` = 0 AND `UiMapID` = 1436;
-- Sweet Amber 53: The Charred Oak (-6851 -1539) is in the Searing Gorge, not Westfall.
UPDATE `quest_poi` SET `UiMapID` = 1427 WHERE `QuestID` = 53 AND `BlobIndex` = 0 AND `Idx1` = 0 AND `MapID` = 0 AND `UiMapID` = 1436;
-- Heartswood 1738: the Heartswood object stands in Ashenvale (map 1, 3461 -118); the area was on map 0 and the Elwynn Forest map.
UPDATE `quest_poi` SET `MapID` = 1, `UiMapID` = 1440 WHERE `QuestID` = 1738 AND `BlobIndex` = 0 AND `Idx1` = 0 AND `MapID` = 0 AND `UiMapID` = 1429;
-- Trial of the Sea Lion 30: the hand-in at Dendrite Starblaze (8020 -2679) is in Moonglade; it was on the Badlands map (1418).
UPDATE `quest_poi` SET `UiMapID` = 1450 WHERE `QuestID` = 30 AND `BlobIndex` = 0 AND `Idx1` = 0 AND `MapID` = 1 AND `UiMapID` = 1418;
-- Your Fortune Awaits You... 7944: the hand-in at the Wailing Caverns (-732 -2219) is in the Barrens; it was on the Badlands map.
UPDATE `quest_poi` SET `UiMapID` = 1413 WHERE `QuestID` = 7944 AND `BlobIndex` = 0 AND `Idx1` = 0 AND `MapID` = 1 AND `UiMapID` = 1418;
-- A Noble Brew 335: the Tear of Tilloa area (Garden of Stalvan, -10364 -1282) is in Duskwood, not Elwynn Forest.
UPDATE `quest_poi` SET `UiMapID` = 1431 WHERE `QuestID` = 335 AND `BlobIndex` = 0 AND `Idx1` = 0 AND `MapID` = 0 AND `UiMapID` = 1429;
-- Stop the Screeching 98070: two harpy areas in the Screeching Canyon (around -5600 -1590) are in Thousand Needles, like the quest's
-- other areas, not Un'Goro Crater.
UPDATE `quest_poi` SET `UiMapID` = 1441 WHERE `QuestID` = 98070 AND `BlobIndex` = 0 AND `Idx1` IN (3,5) AND `MapID` = 1 AND `UiMapID` = 1449;
