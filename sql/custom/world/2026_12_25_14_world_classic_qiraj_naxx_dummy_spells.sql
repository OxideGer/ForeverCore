-- Ahn'Qiraj and Naxxramas creature spells that are only dummies in the client data, so they did nothing:
-- Eye of C'Thun Dark Glare (Rotate Trigger 26137, Rotate 360 26009 / -360 26136), Ayamiss's hornets Stinger Charge Primer 24150,
-- Grobbulus's Fallout Slimes Random Aggro 25680.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (26137, 26009, 26136, 24150, 25680);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(26137, 'classic_spell_cthun_rotate_trigger'),
(26009, 'classic_aura_cthun_rotate'),
(26136, 'classic_aura_cthun_rotate'),
(24150, 'classic_spell_stinger_charge_primer'),
(25680, 'classic_spell_random_aggro');
