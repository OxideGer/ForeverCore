-- Quest items that could not do their job.
--
-- 3123 Testing the Vessel: the Wildkin Muisek Vessel (9618, spell 11886) only took dead Ironfur Bears and Longtooth
-- Runners from Feralas, but the quest sends the player to the owlbeasts of the Hinterlands. Live players fill it on
-- Vicious, Primitive and Savage Owlbeasts (2927-2929); VMaNGOS also allows the Marauding Owlbeast (7808).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=17 AND `SourceGroup`=0 AND `SourceEntry`=11886;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(17,0,11886,0,0,31,1,3,2927,0,'',0,0,0,'','Wildkin Muisek Vessel - target Vicious Owlbeast'),
(17,0,11886,0,0,36,1,0,0,0,'',1,0,0,'','Wildkin Muisek Vessel - target must be dead'),
(17,0,11886,0,1,31,1,3,2928,0,'',0,0,0,'','Wildkin Muisek Vessel - target Primitive Owlbeast'),
(17,0,11886,0,1,36,1,0,0,0,'',1,0,0,'','Wildkin Muisek Vessel - target must be dead'),
(17,0,11886,0,2,31,1,3,2929,0,'',0,0,0,'','Wildkin Muisek Vessel - target Savage Owlbeast'),
(17,0,11886,0,2,36,1,0,0,0,'',1,0,0,'','Wildkin Muisek Vessel - target must be dead'),
(17,0,11886,0,3,31,1,3,7808,0,'',0,0,0,'','Wildkin Muisek Vessel - target Marauding Owlbeast'),
(17,0,11886,0,3,36,1,0,0,0,'',1,0,0,'','Wildkin Muisek Vessel - target must be dead');

-- 95925 Mapping the Way Forward: the Explorers' League Drawing Kit (1289422) needs spell focus 2291 "Must be near an
-- Interesting Landmark in Shaper's Terrace", and no object on the realm gave it, so the kit could never be used. One
-- focus sits on each of the five landmarks that the quest script draws (same 30 yards the script looks for).
DELETE FROM `gameobject_template` WHERE `entry`=8380311;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`VerifiedBuild`) VALUES
(8380311,8,299,'Interesting Landmark (spell focus)','','','',1,2291,30,0,0,'','',0);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 838031100 AND 838031104;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(838031100,8380311,3001,16667,16930,'1,201',0,0,0,-1,-5841.56,-1598.26,37.073,0,0,0,0,1,300,255,1,'',NULL,0), -- Titan Panel, Pillar of Assimilation
(838031101,8380311,3001,16667,16930,'1,201',0,0,0,-1,-5912.03,-860.622,113.393,0,0,0,0,1,300,255,1,'',NULL,0), -- The Achromatic Crystal
(838031102,8380311,3001,16667,16930,'1,201',0,0,0,-1,-5935.51,-1221.01,9.503,0,0,0,0,1,300,255,1,'',NULL,0), -- The Western Gates
(838031103,8380311,3001,16667,16930,'1,201',0,0,0,-1,-5439.08,-785.523,21.589,0,0,0,0,1,300,255,1,'',NULL,0), -- The Regrowth Vestibule
(838031104,8380311,3001,16667,16930,'1,201',0,0,0,-1,-5510.3,-1330.03,32.571,0,0,0,0,1,300,255,1,'',NULL,0); -- The Unearthed Stone Watcher

-- 1370 Stealing Supplies: the Silver Star choice (3463) gave 200, but Silver Stars no longer stack, so picking them could
-- never fit in the bags. Live gives one.
UPDATE `quest_template` SET `RewardChoiceItemQuantity1`=1 WHERE `ID`=1370 AND `RewardChoiceItemID1`=3463 AND `RewardChoiceItemQuantity1`=200;
