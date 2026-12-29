-- Lunar Festival details from VMaNGOS creature_ai_events 1546601 / 1589101 / 1589201 and broadcast_text 11008 (rows in the
-- library, owtalk1225-holiday-rows.tsv):
--   Minion of Omen: "%s is stunned by Elune's Candle!" when the candle hits (it already cast Firework Dazzled).
--   Lunar Festival Herald (15891) and Emissary (15892): cast Green Channeling (13540) when a Lunar Festival Invitation (26373) hits.
--   Left out: their fireworks generic script and flag changes (conditions 260/261 not in the rows we have), the night elf
--   Harbinger/Vendor spells (conditions 15895/15898 unknown).
--   (The Source Revealed scene with Staffron and Annalise is in "Fix more broken quests" kit endq22-1225, world 2026_12_28_31/_32.)
DELETE FROM `creature_text` WHERE `CreatureID` = 15466 AND `GroupID` = 0;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(15466,0,0,'%s is stunned by Elune''s Candle!',16,0,100,0,0,0,0,11008,0,'Minion of Omen - stunned');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (15891, 15892) AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE (`source_type` = 0 AND `entryorguid` IN (15891, 15892)) OR (`source_type` = 0 AND `entryorguid` = 15466 AND `id` = 1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(15466,0,1,0,8,0,100,0,26636,0,0,0,1,0,0,0,1,0,0,0,0,0,0,'Minion of Omen - On Spellhit Elune''s Candle - Say 0'),
(15891,0,0,0,8,0,100,0,26373,0,0,0,11,13540,0,0,1,0,0,0,0,0,0,'Lunar Festival Herald - On Spellhit Lunar Festival Invitation - Cast Green Channeling'),
(15892,0,0,0,8,0,100,0,26373,0,0,0,11,13540,0,0,1,0,0,0,0,0,0,'Lunar Festival Emissary - On Spellhit Lunar Festival Invitation - Cast Green Channeling');
