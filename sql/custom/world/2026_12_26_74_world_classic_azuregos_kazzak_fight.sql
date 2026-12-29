-- Azuregos 6109 and Lord Kazzak 12397: the parts of their VMaNGOS fights that 2026_12_25_12 (spell scripts for Arcane Vacuum,
-- Mark of Frost, Aura of Frost, Mark of Kazzak + the out-of-combat Aura of Frost row) leaves out. Both stay off as on live
-- (game event 66, 2026_12_11_93); this is for an operator who turns them on.
-- Azuregos (VMaNGOS EventAI 610900/610901): Mark of Frost 23184 (every 10 s it marks the players around him, 23183) only while
--   he fights: cast on aggro, removed on evade. Our template addon carried it all the time (VMaNGOS has no addon aura), so a
--   player who died near him out of combat was marked too. Arcane Vacuum 21147: he says its line (9071). Our import cast the
--   vacuum's teleport 21150 on his victim once at the start of every fight; that row goes (VMaNGOS has no such list entry).
-- Lord Kazzak (VMaNGOS EventAI 1239703 + spell lists 123970/123971): after 3 minutes "Kazzak is supreme!" and Shadow Bolt
--   Volley every second (the enraged list); before that every 4-6 s.
-- Safe to run again.

UPDATE `creature_template_addon` SET `auras` = '' WHERE `entry` = 6109 AND `auras` = '23184';

-- Azuregos
DELETE FROM `creature_text` WHERE `CreatureID` = 6109 AND `GroupID` = 3;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(6109, 3, 0, 'Come, little ones. Face me!', 14, 0, 100, 0, 0, 0, 0, 9071, 2, 'VMaNGOS 21147 Arcane Vacuum');

DELETE FROM `smart_scripts` WHERE `entryorguid` = 6109 AND `source_type` = 0 AND `id` = 9 AND `action_type` = 11 AND `action_param1` = 21150;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 6109 AND `source_type` = 0 AND `id` IN (13, 14, 15);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
  `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `target_type`, `comment`) VALUES
(6109, 0, 13, 0, 61, 0, 100, 0,    0,    0,    0,    0, 11, 23184, 2, 1, 'Azuregos - Aggro - Cast Mark of Frost (VMaNGOS 610900)'),
(6109, 0, 14, 0,  7, 0, 100, 0,    0,    0,    0,    0, 28, 23184, 0, 1, 'Azuregos - Evade - Remove Mark of Frost (VMaNGOS 610901)'),
(6109, 0, 15, 0, 61, 0, 100, 0,    0,    0,    0,    0,  1,     3, 0, 1, 'Azuregos - Arcane Vacuum - Say (VMaNGOS 21147)');
UPDATE `smart_scripts` SET `link` = 13 WHERE `entryorguid` = 6109 AND `source_type` = 0 AND `id` = 0 AND `event_type` = 4 AND `link` = 0;
UPDATE `smart_scripts` SET `link` = 15 WHERE `entryorguid` = 6109 AND `source_type` = 0 AND `id` = 3 AND `action_param1` = 21147 AND `link` = 0;

-- Lord Kazzak: phase 1 from the pull, phase 2 after the enrage line; the normal volley only in phase 1
DELETE FROM `smart_scripts` WHERE `entryorguid` = 12397 AND `source_type` = 0 AND `id` IN (11, 12, 13);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
  `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `target_type`, `comment`) VALUES
(12397, 0, 11, 0, 61, 0, 100, 0,    0,    0,    0,    0, 22,     1, 0, 1, 'Lord Kazzak - Aggro - Set Phase 1'),
(12397, 0, 12, 0, 61, 0, 100, 0,    0,    0,    0,    0, 22,     2, 0, 1, 'Lord Kazzak - Enraged - Set Phase 2 (VMaNGOS 1239703 spell list 123971)'),
(12397, 0, 13, 0,  0, 2, 100, 0, 1000, 1000, 1000, 1000, 11, 21341, 2, 1, 'Lord Kazzak - Enraged - Shadow Bolt Volley every 1 s (VMaNGOS spell list 123971)');
UPDATE `smart_scripts` SET `link` = 11 WHERE `entryorguid` = 12397 AND `source_type` = 0 AND `id` = 0 AND `event_type` = 4 AND `link` = 0;
UPDATE `smart_scripts` SET `link` = 12 WHERE `entryorguid` = 12397 AND `source_type` = 0 AND `id` = 3 AND `event_param1` = 180000 AND `link` = 0;
UPDATE `smart_scripts` SET `event_phase_mask` = 1 WHERE `entryorguid` = 12397 AND `source_type` = 0 AND `id` = 4 AND `action_param1` = 21341;
