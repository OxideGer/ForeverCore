-- Hyjal Summit, from the method.gg Forever guides (facts only); guesses in RAID-GUESSES-1216.md ("12-25 Hyjal r76"):
-- * Ancient of Decay 250076: a dispelled Mycosis 1258971 leaves a mushroom patch (area trigger 48181918, 4 yd, 60 s, INFERRED);
--   walking in adds a stack of Spore-Scarred 1258753 (script classic_aura_hyjal_decay_mycosis + classic_at_hyjal_fight_ground).
-- * Kathris the Haunted 250077: Tortured Mind 1289435 (curse on 7 players, 12 s) every 30-35 s, first 18-22 s (INFERRED); not
--   decursed, the player is mind controlled by Cause Insanity 1289434 for 15 s (INFERRED; script classic_aura_hyjal_kathris_tortured_mind).
--   Each Soul Rip that runs out gives her a stack of Soul Vigor 1270187 (+2% Shadow damage per ghost spawned).
-- Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1258971,1289435) AND `ScriptName` IN ('classic_aura_hyjal_decay_mycosis','classic_aura_hyjal_kathris_tortured_mind');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1258971,'classic_aura_hyjal_decay_mycosis'),
(1289435,'classic_aura_hyjal_kathris_tortured_mind');
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250077 AND `id` = 29;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(250077,0,29,0,'',0,0,100,0,18000,22000,30000,35000,0,'',11,1289435,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - Tortured Mind on 7 players (method.gg; timer INFERRED)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 1289435;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,3,1289435,0,0,31,0,4,0,0,0,0,0,'','Tortured Mind - players only');
DELETE FROM `areatrigger_template` WHERE `Id` = 48181918 AND `IsCustom` = 1;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `ActionSetId`, `ActionSetFlags`, `VerifiedBuild`) VALUES
(48181918, 1, 0, 0, 0, 0);
DELETE FROM `areatrigger_create_properties` WHERE `Id` = 48181918 AND `IsCustom` = 1;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `Flags`, `MoveCurveId`,
`ScaleCurveId`, `MorphCurveId`, `FacingCurveId`, `AnimId`, `AnimKitId`, `DecalPropertiesId`, `SpellForVisuals`, `PositionalSoundKitId`,
`TimeToTargetScale`, `Speed`, `SpeedIsTime`, `Shape`, `ShapeData0`, `ShapeData1`, `ShapeData2`, `ShapeData3`, `ShapeData4`,
`ShapeData5`, `ShapeData6`, `ShapeData7`, `Roll`, `Pitch`, `Yaw`, `TargetRoll`, `TargetPitch`, `TargetYaw`, `ScriptName`,
`VerifiedBuild`) VALUES
(48181918, 1, 48181918, 1, 0, 0, 0, 0, 0, -1, -1, 0, 1258772, 0, 0, 0, 0, 0, 4, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'classic_at_hyjal_fight_ground', 0) /* Mycosis mushroom patch, 4 yd INFERRED */;
