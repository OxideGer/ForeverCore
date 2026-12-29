-- Stratholme main gate: the two front exits work, and coming in no longer lands on them (GitHub #520 and PR #522, D4rd0).
-- The exits are the client's teleports 6210 (Front Right Exit) and 6211 (Front Left Exit), whose landings are world_safe_locs 3962
-- and 3963, but the 1.60 client has no trigger for them, so nothing sent players out. These are server-side triggers at the points
-- D4rd0 took in game inside the gate (where the client draws the exit portals): flat discs, radius 4 and 2 yd high (Z - 1 to Z + 1).
-- The entrance landings 1102216/1102217 stood on those spots (a player coming in would have been sent straight out again), so they
-- move 5 yd off them, to D4rd0's points. Ids from this thread's block 48197900-48197901. Safe to run again.
DELETE FROM `areatrigger_template` WHERE `Id` IN (48197900,48197901) AND `IsCustom`=1;
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES
(48197900,1,0,0,0,0),
(48197901,1,0,0,0,0);
DELETE FROM `areatrigger_template_actions` WHERE `AreaTriggerId` IN (48197900,48197901) AND `IsCustom`=1;
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`,`IsCustom`,`ActionType`,`ActionParam`,`TargetType`) VALUES
(48197900,1,2,3962,5),
(48197901,1,2,3963,5);
DELETE FROM `areatrigger_create_properties` WHERE `Id` IN (48197900,48197901) AND `IsCustom`=1;
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Flags`,`AnimId`,`AnimKitId`,`Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`,`VerifiedBuild`) VALUES
(48197900,1,48197900,1,0,-1,0,4,4,4,2,2,-1,-1,0),
(48197901,1,48197901,1,0,-1,0,4,4,4,2,2,-1,-1,0);
DELETE FROM `areatrigger` WHERE `SpawnId` IN (48197900,48197901) AND `IsCustom`=1;
INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`) VALUES
(48197900,48197900,1,329,'1,201',3392.518,-3396.645,143.083,0,1,0,0,'','Stratholme (dungeon) - front right exit (teleport 6210), in-game point by D4rd0',0),
(48197901,48197901,1,329,'1,201',3392.913,-3362.072,142.803,0,1,0,0,'','Stratholme (dungeon) - front left exit (teleport 6211), in-game point by D4rd0',0);
UPDATE `world_safe_locs` SET `LocY`=-3391.77 WHERE `ID`=1102216;
UPDATE `world_safe_locs` SET `LocY`=-3366.78 WHERE `ID`=1102217;
