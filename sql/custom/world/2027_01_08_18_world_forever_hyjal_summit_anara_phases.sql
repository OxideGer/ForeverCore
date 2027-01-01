-- Hyjal Summit (raid 2981): Anara Chillwind changes between moon and shadow by time, not by health, and casts Astral Bulwark and Singularity.
-- Source: world first video (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=5803), measured on the kill: Astral Bulwark 59 s after the pull
-- with 61% health; on the try before it was 59 s too, with 58%. After it come Lunar Cascade, the shadow half from 80 s, Singularity at 138 s,
-- and then Lunar Mark and Starfall again as at the start. That is one round of 141.8 s; before this the shadow half began at 50% and stayed.
-- The gaps between the casts are the ones DBM has. The second Umbral Fire follows DBM, it was not on screen.
-- Left out: Umbral Bulwark 1288387 (never on her cast bar in the video).
-- Singularity: script classic_at_hyjal_anara_singularity, 25 yd INFERRED (her stone platform), its middle is her spawn. Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 249787 AND (`id` BETWEEN 20 AND 28 OR `id` BETWEEN 40 AND 56);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(249787,0,40,0,'',0,0,100,0,4900,4900,141800,141800,0,'',11,1271351,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Mark (video, 141.8 s cycle)'),
(249787,0,41,0,'',0,0,100,0,26700,26700,141800,141800,0,'',11,1271351,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Mark (video, 141.8 s cycle)'),
(249787,0,42,0,'',0,0,100,0,49000,49000,141800,141800,0,'',11,1271351,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Mark (video, 141.8 s cycle)'),
(249787,0,43,0,'',0,0,100,0,9500,9500,141800,141800,0,'',11,1270650,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Fire on the tank (video, 141.8 s cycle)'),
(249787,0,44,0,'',0,0,100,0,41000,41000,141800,141800,0,'',11,1270650,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Fire on the tank (video, 141.8 s cycle)'),
(249787,0,45,0,'',0,0,100,0,14600,14600,141800,141800,0,'',11,1286114,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Starfall (video, 141.8 s cycle)'),
(249787,0,46,0,'',0,0,100,0,32800,32800,141800,141800,0,'',11,1286114,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Starfall (video, 141.8 s cycle)'),
(249787,0,47,0,'',0,0,100,0,50800,50800,141800,141800,0,'',11,1286114,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Starfall (video, 141.8 s cycle)'),
(249787,0,48,0,'',0,0,100,0,58800,58800,141800,141800,0,'',11,1271632,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Astral Bulwark (video, 141.8 s cycle)'),
(249787,0,49,0,'',0,0,100,0,62500,62500,141800,141800,0,'',11,1288388,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Cascade (video, 141.8 s cycle)'),
(249787,0,50,0,'',0,0,100,0,80000,80000,141800,141800,0,'',11,1271352,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Umbral Mark (video, 141.8 s cycle)'),
(249787,0,51,0,'',0,0,100,0,112000,112000,141800,141800,0,'',11,1271352,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Umbral Mark (video, 141.8 s cycle)'),
(249787,0,52,0,'',0,0,100,0,89700,89700,141800,141800,0,'',11,1270651,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Umbral Fire on the tank (video, 141.8 s cycle)'),
(249787,0,53,0,'',0,0,100,0,121300,121300,141800,141800,0,'',11,1270651,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Umbral Fire on the tank (DBM repeat) (video, 141.8 s cycle)'),
(249787,0,54,0,'',0,0,100,0,137700,137700,141800,141800,0,'',11,1293989,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Singularity (video, 141.8 s cycle)'),
(249787,0,55,0,'',0,0,100,0,76500,76500,141800,141800,0,'',28,1271632,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Astral Bulwark ends with the Lunar Cascade (video, 141.8 s cycle)'),
(249787,0,56,0,'',0,0,100,0,135000,135000,141800,141800,0,'',1,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Umbral shadow line (video, 141.8 s cycle)');
DELETE FROM `creature_text` WHERE `CreatureID` = 249787;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`comment`) VALUES
(249787,0,0,'Umbral shadow, heed my call!',14,0,100,'Anara Chillwind - before Singularity');
DELETE FROM `spell_target_position` WHERE `ID` = 1293989;
INSERT INTO `spell_target_position` (`ID`,`EffectIndex`,`OrderIndex`,`MapID`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`VerifiedBuild`) VALUES
(1293989,0,0,2981,-5314.69,5006.17,1251.75,NULL,0),(1293989,1,0,2981,-5314.69,5006.17,1251.75,NULL,0);
DELETE FROM `areatrigger_template` WHERE `Id` IN (48181921,48181922);
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES (48181921,1,0,0,0,0),(48181922,1,0,0,0,0);
DELETE FROM `areatrigger_create_properties` WHERE `Id` IN (42814,42815) AND `IsCustom` = 0;
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`AnimId`,`AnimKitId`,`Shape`,`ShapeData0`,`ShapeData1`,`ScriptName`,`VerifiedBuild`) VALUES
(42815,0,48181921,1,-1,-1,0,25,25,'classic_at_hyjal_anara_singularity',0) /* damage */,
(42814,0,48181922,1,-1,-1,0,25,25,'classic_at_hyjal_anara_singularity',0) /* pull */;
