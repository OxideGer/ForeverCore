-- Hyjal Summit, Tracker Stillwind 250074: the whole fight as a boss script (classic_boss_hyjal_tracker_stillwind) instead of four
-- timed casts. Sources: the method.gg and warcrafttavern Forever boss guides (facts only), DBM-Vanilla 4e8e90068 timers, and
-- client 71427 spell data. The script header lists each timer and what is INFERRED (also in RAID-GUESSES-1216.md):
-- Fiery Armaments / Frosted Armaments phases of 46.15 s, Multi-Shot pairs in the Fiery phase (DBM), Pierce Armor, Freezing
-- Arrow and Howling Wind in the Frosted phase, Serrated Barb, Biting Chill on the raid and Enrage at 15% in both.
-- New: Freezing Trap 8387110 (our entry, invisible; arms after 3 s) and the ice patch area trigger 48181915 (aura 1294444,
-- 6 yd, 30 s, INFERRED). Replaces smart rows 20-23 (2026_12_12_81, 2026_12_13_81, 2026_12_20_86). Also the Battalion ground
-- effects (below). Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250074;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_hyjal_tracker_stillwind' WHERE `entry` = 250074;

-- Freezing Trap
DELETE FROM `creature_template` WHERE `entry` = 8387110;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(8387110,0,0,'Freezing Trap',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,33554434,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,2,'classic_npc_hyjal_freezing_trap',NULL,0);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 8387110;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(8387110,0,0,0,6773,0,1.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 8387110;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(8387110,0,11686,1.0,1,0);
DELETE FROM `creature_classic_level` WHERE `entry` = 8387110;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (8387110,63,63);

-- ice patch: the script puts Freezing Trap 1294444 on players inside and takes it off when they leave
DELETE FROM `areatrigger_template` WHERE `Id` = 48181915 AND `IsCustom` = 1;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `ActionSetId`, `ActionSetFlags`, `VerifiedBuild`) VALUES
(48181915, 1, 0, 0, 0, 0);
DELETE FROM `areatrigger_create_properties` WHERE `Id` = 48181915 AND `IsCustom` = 1;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `Flags`, `MoveCurveId`,
`ScaleCurveId`, `MorphCurveId`, `FacingCurveId`, `AnimId`, `AnimKitId`, `DecalPropertiesId`, `SpellForVisuals`, `PositionalSoundKitId`,
`TimeToTargetScale`, `Speed`, `SpeedIsTime`, `Shape`, `ShapeData0`, `ShapeData1`, `ShapeData2`, `ShapeData3`, `ShapeData4`,
`ShapeData5`, `ShapeData6`, `ShapeData7`, `Roll`, `Pitch`, `Yaw`, `TargetRoll`, `TargetPitch`, `TargetYaw`, `ScriptName`,
`VerifiedBuild`) VALUES
(48181915, 1, 48181915, 1, 0, 0, 0, 0, 0, -1, -1, 0, 1294444, 0, 0, 0, 0, 0, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'classic_at_hyjal_fight_ground', 0) /* Freezing Trap ice patch, 6 yd INFERRED */;

-- Time-Lost Battalion ground effects (method.gg guide, DBM-Vanilla 4e8e90068 ids; sizes and times INFERRED):
-- Fel Fire 1313148 under Vaelorian's Chaos Brand target (48181916, 3 yd, 20 s) and Astraea's Arcane Bloom 1313330 bursting into
-- an Arcane Bloom 1291383 patch (48181917, 5 yd, 30 s). Both patches go when their caster leaves the fight.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1290793,1313330) AND `ScriptName` IN ('classic_aura_hyjal_vaelorian_chaos_brand','classic_aura_hyjal_astraea_arcane_bloom');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1290793,'classic_aura_hyjal_vaelorian_chaos_brand'),
(1313330,'classic_aura_hyjal_astraea_arcane_bloom');
DELETE FROM `areatrigger_template` WHERE `Id` IN (48181916,48181917) AND `IsCustom` = 1;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `ActionSetId`, `ActionSetFlags`, `VerifiedBuild`) VALUES
(48181916, 1, 0, 0, 0, 0),
(48181917, 1, 0, 0, 0, 0);
DELETE FROM `areatrigger_create_properties` WHERE `Id` IN (48181916,48181917) AND `IsCustom` = 1;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `Flags`, `MoveCurveId`,
`ScaleCurveId`, `MorphCurveId`, `FacingCurveId`, `AnimId`, `AnimKitId`, `DecalPropertiesId`, `SpellForVisuals`, `PositionalSoundKitId`,
`TimeToTargetScale`, `Speed`, `SpeedIsTime`, `Shape`, `ShapeData0`, `ShapeData1`, `ShapeData2`, `ShapeData3`, `ShapeData4`,
`ShapeData5`, `ShapeData6`, `ShapeData7`, `Roll`, `Pitch`, `Yaw`, `TargetRoll`, `TargetPitch`, `TargetYaw`, `ScriptName`,
`VerifiedBuild`) VALUES
(48181916, 1, 48181916, 1, 0, 0, 0, 0, 0, -1, -1, 0, 1313148, 0, 0, 0, 0, 0, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'classic_at_hyjal_fight_ground', 0) /* Fel Fire, 3 yd INFERRED */,
(48181917, 1, 48181917, 1, 0, 0, 0, 0, 0, -1, -1, 0, 1291383, 0, 0, 0, 0, 0, 5, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'classic_at_hyjal_fight_ground', 0) /* Arcane Bloom patch, 5 yd INFERRED */;
