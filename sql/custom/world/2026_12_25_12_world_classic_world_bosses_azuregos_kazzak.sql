-- World bosses Azuregos (6109, Azshara) and Lord Kazzak (12397, Blasted Lands), checked against VMaNGOS (world DB 14 June 2021 +
-- core SpellEffects.cpp / SpellAuras.cpp). Both stay off as on live (game event 66, 2026_12_11_93); this makes them work as in
-- vanilla when an operator turns the event on.
-- * Arcane Vacuum 21147, Mark of Frost 23183, Aura of Frost 23185 and Mark of Kazzak 21056 are dummy/drain spells whose effect
--   the server has to supply: spell scripts (classic_spell_scripts.cpp).
-- * Aura of Frost also out of combat, every 3-5 s (VMaNGOS creature_ai_events 610903): a player marked by dying to Azuregos is
--   frozen when they run back, also after a reset.
-- Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (21147,23183,23185,21056) AND `ScriptName` IN
('classic_spell_azuregos_arcane_vacuum','classic_spell_azuregos_mark_of_frost','classic_spell_azuregos_aura_of_frost','classic_spell_kazzak_mark_of_kazzak');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(21147,'classic_spell_azuregos_arcane_vacuum'),
(23183,'classic_spell_azuregos_mark_of_frost'),
(23185,'classic_spell_azuregos_aura_of_frost'),
(21056,'classic_spell_kazzak_mark_of_kazzak');
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 6109 AND `id` = 12;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(6109,0,12,0,'',1,0,100,0,3000,5000,3000,5000,0,'',11,23185,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Azuregos - Out of combat - Aura of Frost (VMaNGOS EventAI 610903)');
