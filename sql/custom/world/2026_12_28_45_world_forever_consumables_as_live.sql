-- WoW Forever: consumables as on live (cooldowns, bandages, what stacks) and the creatures some items summon.
-- Safe to run again.

-- 1. Cooldowns, cast times and durations that differ from the live client (build 71619). NULL = the client's own value counts.
-- Food and drink share a 1 sec cooldown on live, not 60 sec (Slice of Carrie's Apple Pie, Gustberry Pie, Dig Rat Stew, Hyjal Berries ...).
UPDATE `classic_spell_info` SET `category_recovery_ms` = NULL WHERE `category_recovery_ms` = 60000 AND `spell_id` IN
(430,431,432,433,434,435,1127,1129,1131,1133,1135,1137,2639,5004,5005,5006,5007,6410,7737,10250,10256,10257,18071,18124,18140,18229,18230,18231,18232,18233,18234,21149,22731,22734,23540,23541,23542,23692,23698,24005,24355,24384,24409,24410,24411,24707,24800,24869,25660,25696,25697,25990,26030,26261,26263,26402,26473,26475,28616,29007,29008,29055,29073,29220);
UPDATE `classic_spell_info` SET `category_recovery_ms` = NULL, `recovery_ms` = NULL WHERE `spell_id` = 15852; -- Dragonbreath Chili: none
UPDATE `classic_spell_info` SET `category_recovery_ms` = NULL WHERE `spell_id` = 11406;     -- Elixir of Demonslaying: 2 min with the potions
UPDATE `classic_spell_info` SET `category_recovery_ms` = NULL WHERE `spell_id` = 13049;     -- Dragon's Call: 45 sec, was 60
UPDATE `classic_spell_info` SET `recovery_ms` = NULL WHERE `spell_id` IN (17567, 24347);    -- First Mate Hat, Hook of the Master Angler: 5 sec
UPDATE `classic_spell_info` SET `cast_ms` = NULL WHERE `spell_id` IN (21954, 12766);        -- Heart of Noxxion, Chained Essence: instant
UPDATE `classic_spell_info` SET `duration_ms` = NULL WHERE `spell_id` = 24353;              -- Devilsaur Tooth: 30 sec, was until cancelled

-- 2. Every bandage gives and respects Recently Bandaged (11196). The row -746 means "746 and its ranks", but bandages have no rank chain, so
-- only the Linen Bandage did and all others could be used one after another.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_gen_bandage';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(746, 'spell_gen_bandage'),
(1159, 'spell_gen_bandage'),
(3267, 'spell_gen_bandage'),
(3268, 'spell_gen_bandage'),
(7926, 'spell_gen_bandage'),
(7927, 'spell_gen_bandage'),
(10838, 'spell_gen_bandage'),
(10839, 'spell_gen_bandage'),
(18608, 'spell_gen_bandage'),
(18610, 'spell_gen_bandage'),
(23567, 'spell_gen_bandage'),
(23568, 'spell_gen_bandage'),
(23569, 'spell_gen_bandage'),
(23696, 'spell_gen_bandage'),
(24412, 'spell_gen_bandage'),
(24413, 'spell_gen_bandage'),
(24414, 'spell_gen_bandage'),
(30020, 'spell_gen_bandage'),
(470345, 'spell_gen_bandage'),
(1290863, 'spell_gen_bandage'),
(1290865, 'spell_gen_bandage'),
(1290867, 'spell_gen_bandage');

-- 3. What stacks (wowsims/forever, MIT: docs/consumables.md, docs/rulings R-0054, docs/evidence EV-0185 and EV-0329).
-- The two new arcane elixirs do not add to Arcane Elixir and Greater Arcane Elixir.
DELETE FROM `spell_group` WHERE `id` = 1400191 AND `spell_id` IN (1245244, 1250971);
INSERT INTO `spell_group` (`id`, `spell_id`) VALUES
(1400191, 1245244), -- Minor Arcane Elixir
(1400191, 1250971); -- Lesser Arcane Elixir

DELETE FROM `spell_group` WHERE `id` IN (1400932, 1400933, 1400934, 1400935);
DELETE FROM `spell_group_stack_rules` WHERE `group_id` IN (1400932, 1400933, 1400934, 1400935);
INSERT INTO `spell_group` (`id`, `spell_id`) VALUES
-- Troll's Blood potions: only the strongest
(1400932, 3219), (1400932, 3222), (1400932, 3223), (1400932, 24361), (1400932, 1250932),
-- Holy Protection potions: only the strongest, as the other schools (1400214 to 1400217)
(1400933, 7245), (1400933, 17545),
-- the two foods with hit chance: one at a time (Dark Desire, Fire-toasted Bun)
(1400934, 27723), (1400934, 29332),
-- familiars: a new one replaces the old one
(1400935, 1296202), (1400935, 1302285), (1400935, 1302303);
INSERT INTO `spell_group_stack_rules` (`group_id`, `stack_rule`) VALUES
(1400932, 4), (1400933, 4), (1400934, 1), (1400935, 1);

-- Rum works beside a Well Fed food; the rums still replace each other (group 1400203).
DELETE FROM `spell_group` WHERE `id` = 1001 AND `spell_id` IN (20875, 25037, 25722, 25804);

-- 4. The creatures items summon get their behaviour (classic_player_summons.cpp, beside the six of 2026_12_26_71).
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (2673, 2674, 8937, 12426);
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_npc_target_dummy' WHERE `entry` IN (2673, 2674, 12426);
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_npc_explosive_sheep' WHERE `entry` = 8937;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_npc_lesser_dragonling' WHERE `entry` IN (2678, 8615);
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_npc_vanquished_tentacle' WHERE `entry` = 15901;

-- Defender of the Barkskin (spell 1294063) summons creature 265155, which did not exist, so nothing came. Nobody has logged it on live: this is
-- the Timbermaw Ancestor (15720) under its new number, look included.
DELETE FROM `creature_template` WHERE `entry` = 265155;
INSERT INTO `creature_template` (`entry`, `KillCredit1`, `KillCredit2`, `name`, `femaleName`, `subname`, `TitleAlt`, `IconName`, `RequiredExpansion`, `VignetteID`,
`faction`, `npcflag`, `speed_walk`, `speed_run`, `scale`, `Classification`, `dmgschool`, `BaseAttackTime`, `RangeAttackTime`,
`BaseVariance`, `RangeVariance`, `unit_class`, `unit_flags`, `unit_flags2`, `unit_flags3`, `family`, `trainer_class`, `type`,
`VehicleId`, `AIName`, `MovementType`, `ExperienceModifier`, `RacialLeader`, `movementId`, `WidgetSetID`, `WidgetSetUnitConditionID`,
`RegenHealth`, `CreatureImmunitiesId`, `flags_extra`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT 265155, `KillCredit1`, `KillCredit2`, 'Barkskin Ancestor', `femaleName`, `subname`, `TitleAlt`, `IconName`, `RequiredExpansion`,
`VignetteID`, `faction`, `npcflag`, `speed_walk`, `speed_run`, `scale`, `Classification`, `dmgschool`, `BaseAttackTime`,
`RangeAttackTime`, `BaseVariance`, `RangeVariance`, `unit_class`, `unit_flags`, `unit_flags2`, `unit_flags3`, `family`,
`trainer_class`, `type`, `VehicleId`, `AIName`, `MovementType`, `ExperienceModifier`, `RacialLeader`, `movementId`, `WidgetSetID`,
`WidgetSetUnitConditionID`, `RegenHealth`, `CreatureImmunitiesId`, `flags_extra`, `ScriptName`, `StringId`, `VerifiedBuild`
FROM `creature_template` WHERE `entry` = 15720;
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 265155;
INSERT INTO `creature_template_difficulty` (`Entry`, `DifficultyID`, `LevelScalingDeltaMin`, `LevelScalingDeltaMax`, `ContentTuningID`, `HealthScalingExpansion`,
`HealthModifier`, `ManaModifier`, `ArmorModifier`, `DamageModifier`, `CreatureDifficultyID`, `TypeFlags`, `TypeFlags2`, `TypeFlags3`,
`LootID`, `PickPocketLootID`, `SkinLootID`, `GoldMin`, `GoldMax`, `StaticFlags1`, `StaticFlags2`, `StaticFlags3`, `StaticFlags4`,
`StaticFlags5`, `StaticFlags6`, `StaticFlags7`, `StaticFlags8`, `VerifiedBuild`)
SELECT 265155, `DifficultyID`, `LevelScalingDeltaMin`, `LevelScalingDeltaMax`, `ContentTuningID`, `HealthScalingExpansion`, `HealthModifier`,
`ManaModifier`, `ArmorModifier`, `DamageModifier`, `CreatureDifficultyID`, `TypeFlags`, `TypeFlags2`, `TypeFlags3`, `LootID`,
`PickPocketLootID`, `SkinLootID`, `GoldMin`, `GoldMax`, `StaticFlags1`, `StaticFlags2`, `StaticFlags3`, `StaticFlags4`,
`StaticFlags5`, `StaticFlags6`, `StaticFlags7`, `StaticFlags8`, `VerifiedBuild`
FROM `creature_template_difficulty` WHERE `Entry` = 15720;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 265155;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`)
SELECT 265155, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`
FROM `creature_template_model` WHERE `CreatureID` = 15720;
