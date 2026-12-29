-- Warlock demons: the Infernal of Inferno, the Doomguard of Ritual of Doom and Bane of Doom (scripts in classic_talents_warlock_druid.cpp and
-- classic_spell_scripts.cpp). What the two demons can do is from cMaNGOS classic-db (facts only, credit cMaNGOS). Safe to run again.

-- Infernal: goes under the warlock's control when it appears, burns (Immolation 19483) all the time, resists Fire
UPDATE `creature_template` SET `ScriptName` = 'classic_npc_warl_infernal' WHERE `entry` = 89;
INSERT IGNORE INTO `creature_template_addon` (`entry`) VALUES (89);
UPDATE `creature_template_addon` SET `auras` = '19483' WHERE `entry` = 89;
DELETE FROM `creature_template_resistance` WHERE `CreatureID` = 89 AND `School` = 2;
INSERT INTO `creature_template_resistance` (`CreatureID`, `School`, `Resistance`, `VerifiedBuild`) VALUES
(89, 2, 300, 0);

-- Doomguard: Rain of Fire 19474, War Stomp 19482 (both reworked by the 1.60 client with the damage of its tooltips), Cripple 89 and Rend 21949
-- on the bar of a warlock who subjugates it, in place of a creature's Rain of Fire 4629, the tauren racial 20549 and another Cripple 20812.
-- Left alone it opens a fight with Cripple, then every 30 sec.
DELETE FROM `creature_template_spell` WHERE `CreatureID` = 11859;
INSERT INTO `creature_template_spell` (`CreatureID`, `Index`, `Spell`, `VerifiedBuild`) VALUES
(11859, 0, 19474, 0),
(11859, 1, 19482, 0),
(11859, 2, 89, 0),
(11859, 3, 21949, 0);
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 11859;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 11859 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `event_param1`, `event_param2`,
`event_param3`, `event_param4`, `action_type`, `action_param1`, `target_type`, `comment`) VALUES
(11859, 0, 0, 0, 0, 100, 0, 0, 30000, 30000, 11, 89, 2, 'Doomguard - In combat - Cast Cripple');

-- The Doomguard's Rain of Fire: its ground (areatrigger 41454) and its ticks, as the warlock's own ranks have them
DELETE FROM `areatrigger_template` WHERE `Id` = 41454 AND `IsCustom` = 1;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `ActionSetId`, `ActionSetFlags`, `VerifiedBuild`) VALUES
(41454, 1, 0, 0, 0, 0);
DELETE FROM `areatrigger_create_properties` WHERE `Id` = 41454 AND `IsCustom` = 0;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `AnimId`, `AnimKitId`, `Speed`, `Shape`,
`ShapeData0`, `ShapeData1`, `TargetRoll`, `TargetPitch`, `TargetYaw`, `ScriptName`, `VerifiedBuild`) VALUES
(41454, 0, 41454, 1, -1, -1, 0, 0, 8, 8, 0, 0, 0, '', 0);

DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_warl_bane_of_doom';
DELETE FROM `spell_script_names` WHERE `spell_id` = 19474 AND `ScriptName` = 'classic_spell_ground_area_damage';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(603, 'classic_spell_warl_bane_of_doom'),
(19474, 'classic_spell_ground_area_damage');
