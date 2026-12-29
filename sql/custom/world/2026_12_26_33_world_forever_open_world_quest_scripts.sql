-- Open-world quest scripts (VMaNGOS scripts that had no counterpart here), checked one by one against live (EG Link) and ported
-- where the quest was broken or its scene was missing. Safe to run again.

-- 924 The Demon Seed: Flags 2 (completion event) made the quest wait for an "explored" mark that nothing sets, so it could never be
-- completed (its only objective, using the Altar of Fire, is a normal GO objective). Live: flags 0 (EG Link quest info 70862-71427,
-- hand-ins at level 14 seen).
UPDATE `quest_template` SET `Flags` = `Flags` & ~2 WHERE `ID` = 924;

-- Event 510 (Altar of Fire 3525 used with the Flawed Power Stone): the Demon Seed 3524 above it activates and the Circle of Flame
-- 3523 goes out (VMaNGOS event_scripts 510: command 13 activate object, command 81 despawn guid 15128 one second later).
UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI', `ScriptName` = '' WHERE `entry` = 3525;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 3525 AND `source_type` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(3525, 1, 0, 1, 71, 0, 100, 0, 510, 0, 0, 0, 9, 0, 0, 0, 15, 3524, 30, 0, 0, 0, 0, 0, 'The Altar of Fire - On Event 510 - Activate The Demon Seed'),
(3525, 1, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 41, 1000, 0, 0, 15, 3523, 30, 0, 0, 0, 0, 0, 'The Altar of Fire - On Event 510 - Despawn Circle of Flame');

-- 1150 Test of Endurance: the Harpy Foodstuffs (event 747) called Grenka Bloodscreech straight away, with no waves and as often as
-- the food was burnt. Now classic_event_test_of_endurance calls her once (none alive within 100 yd) and classic_npc_grenka_bloodscreech
-- sends three waves of Screeching Harpies before she shows herself and attacks (VMaNGOS npc_grenka_bloodscreech).
DELETE FROM `event_scripts` WHERE `id` = 747;
DELETE FROM `event_script_names` WHERE `Id` = 747;
INSERT INTO `event_script_names` (`Id`, `ScriptName`) VALUES
(747, 'classic_event_test_of_endurance');
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_npc_grenka_bloodscreech' WHERE `entry` = 4490;

-- 6134 Ghost-o-plasm Round Up: the Ghost Magnet placed from the Crate of Ghost Magnets had no script, and the Magrami Spectres that
-- drop the Ghost-o-plasm have no spawns, so the quest could not be done. classic_go_ghost_magnet calls them as VMaNGOS go_ghost_magnet
-- does; classic_npc_magrami_spectre walks them in neutral and turns them hostile at the magnet (live: "Centaur Spectre", seen both
-- neutral and hostile to Horde, combat logs show them as spawned summons). Its SmartAI rows (curse, Chilling Touch) are in the C++ script.
UPDATE `gameobject_template` SET `AIName` = '', `ScriptName` = 'classic_go_ghost_magnet' WHERE `entry` = 177746;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 11560 AND `source_type` = 0;
UPDATE `creature_template` SET `name` = 'Centaur Spectre', `AIName` = '', `ScriptName` = 'classic_npc_magrami_spectre' WHERE `entry` = 11560;

-- 7636 Stave of the Ancients (Simone): Simone the Seductress and Precious the Devourer had no script (no spells, no hunter-only rule, no
-- The Cleaner). VMaNGOS npc_simone_seductress / npc_precious_the_devourer ported.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_npc_simone_seductress' WHERE `entry` = 14533;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_npc_precious_the_devourer' WHERE `entry` = 14538;

-- 1265 The Missing Diplomat: Archmage Tervosh's Sentry Point scene (teleport in, guards salute, he leaves after a minute) was ported
-- but never started; area trigger 1667 now starts it (VMaNGOS at_sentry_point). The quest credit stays with
-- areatrigger_involvedrelation.
DELETE FROM `areatrigger_scripts` WHERE `entry` = 1667;
INSERT INTO `areatrigger_scripts` (`entry`, `ScriptName`) VALUES
(1667, 'classic_at_sentry_point');

-- Event 663 (Tome of Mel'Thandris, Ashenvale): the Tome summons Velinde Starsong, but she stood silent. VMaNGOS event_scripts 663:
-- she kneels 1 s after she appears and says her three prayers at 4, 7 and 14 s (broadcast texts 1356-1358 = her creature_text 0-2).
DELETE FROM `smart_scripts` WHERE `entryorguid` = 3946 AND `source_type` = 0 AND `id` = 3;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 394600 AND `source_type` = 9;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(3946, 0, 3, 0, 54, 0, 100, 0, 0, 0, 0, 0, 80, 394600, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Velinde Starsong - Just Summoned - Run Script'),
(394600, 9, 0, 0, 0, 0, 100, 0, 1000, 1000, 0, 0, 90, 8, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Velinde Starsong - On Script - Kneel'),
(394600, 9, 1, 0, 0, 0, 100, 0, 3000, 3000, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Velinde Starsong - On Script - Say Line 0'),
(394600, 9, 2, 0, 0, 0, 100, 0, 3000, 3000, 0, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Velinde Starsong - On Script - Say Line 1'),
(394600, 9, 3, 0, 0, 0, 100, 0, 7000, 7000, 0, 0, 1, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Velinde Starsong - On Script - Say Line 2');
