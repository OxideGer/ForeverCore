-- Dire Maul arena (The Maul, Feralas): Griniblix the Spectator 14395 calls the fights from the ledge, as in VMaNGOS
-- src/scripts/kalimdor/feralas/feralas.cpp (boss_mushgog / boss_therazza / boss_skarrtheunbreakable). Ours runs the three
-- arena bosses on SmartAI, which kept their spells but dropped his lines, so he never said a word.
--   Mushgog 11447 pulled            -> 9502 "Look at that!  Someone is fighting Mushgog!"
--   The Razza 11497 pulled          -> 9504 "Woohoo! They are into it now!"
--   The Razza 11497 dies            -> 9505 "The Razza just made more fertilizer for Mushgog!"
--   Skarr the Unbreakable 11498 pulled -> 9507 "Looks like Skarr has found his next challenger! ..."
-- VMaNGOS has him MonsterYell every line (he stands on the ledge, about 40 yards above the arena floor), so they are yells here
-- too. Text by BroadcastText id, so every client language gets its own text. He must be alive and within 120 yards, as in VMaNGOS.
-- His spawn announcements (9501, 9503, 9506, VMaNGOS event_scripts 9531-9533) are not used by anything in VMaNGOS either: left out.
-- Safe to run again.
DELETE FROM `creature_text` WHERE `CreatureID` = 14395 AND `GroupID` IN (0, 1, 2, 3);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(14395, 0, 0, 'Look at that!  Someone is fighting Mushgog!', 14, 0, 100, 0, 0, 0, 0, 9502, 0, 'Griniblix the Spectator - Mushgog pulled (VMaNGOS)'),
(14395, 1, 0, 'Woohoo! They are into it now!', 14, 0, 100, 0, 0, 0, 0, 9504, 0, 'Griniblix the Spectator - The Razza pulled (VMaNGOS)'),
(14395, 2, 0, 'The Razza just made more fertilizer for Mushgog!', 14, 0, 100, 0, 0, 0, 0, 9505, 0, 'Griniblix the Spectator - The Razza died (VMaNGOS)'),
(14395, 3, 0, 'Looks like Skarr has found his next challenger!  Wouldn''t want to be in that poor fool''s shoes!', 14, 0, 100, 0, 0, 0, 0, 9507, 0, 'Griniblix the Spectator - Skarr pulled (VMaNGOS)');

DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 11447 AND `id` = 10) OR (`entryorguid` = 11497 AND `id` IN (10, 11)) OR (`entryorguid` = 11498 AND `id` = 10));
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(11447, 0, 10, 0, '', 4, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 19, 14395, 120, 0, 0, NULL, 0, 0, 0, 0, 'Mushgog - On Aggro - Griniblix the Spectator Say Line 0 (VMaNGOS)'),
(11497, 0, 10, 0, '', 4, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, NULL, 19, 14395, 120, 0, 0, NULL, 0, 0, 0, 0, 'The Razza - On Aggro - Griniblix the Spectator Say Line 1 (VMaNGOS)'),
(11497, 0, 11, 0, '', 6, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 2, 0, 0, 0, 0, 0, 0, NULL, 19, 14395, 120, 0, 0, NULL, 0, 0, 0, 0, 'The Razza - On Just Died - Griniblix the Spectator Say Line 2 (VMaNGOS)'),
(11498, 0, 10, 0, '', 4, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 3, 0, 0, 0, 0, 0, 0, NULL, 19, 14395, 120, 0, 0, NULL, 0, 0, 0, 0, 'Skarr the Unbreakable - On Aggro - Griniblix the Spectator Say Line 3 (VMaNGOS)');
