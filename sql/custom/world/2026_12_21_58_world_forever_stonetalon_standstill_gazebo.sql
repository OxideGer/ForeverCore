-- Stonetalon Standstill (25, Discord 12-21, DreamCye): the gazebo objective (385521, area trigger 2926) showed no text in the quest
-- log and had no map mark. Its line is the quest's area description, empty on ours; live text from EG Link (build 71139/71542).
-- Map mark: a box around the trigger (client AreaTrigger 2926 at 1999.15 -1121.28 97.35, radius 9) in the free slot Idx1 1, next to
-- the elemental area (Idx1 0) and the turn-in (Idx1 2) we already have.
UPDATE `quest_template` SET `AreaDescription` = 'Scout the gazebo on Mystral Lake that overlooks the nearby Alliance outpost.' WHERE `ID` = 25;
DELETE FROM `quest_poi` WHERE `QuestID` = 25 AND `Idx1` = 1;
DELETE FROM `quest_poi_points` WHERE `QuestID` = 25 AND `Idx1` = 1;
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(25,0,1,1,385521,2926,1,1440,0,1,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(25,1,0,1984,-1136,97,0),
(25,1,1,2014,-1136,97,0),
(25,1,2,2014,-1106,97,0),
(25,1,3,1984,-1106,97,0);
