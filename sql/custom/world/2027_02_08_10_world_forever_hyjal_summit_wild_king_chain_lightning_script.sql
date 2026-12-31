-- Hyjal Summit (raid 2981): a Grounding Totem takes the whole Chain Lightning 1269904 of the Wild King, it does not jump on from the totem
-- (mobalytics.gg and method.gg, read 31 Dec 2026). Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` = 1269904 AND `ScriptName` = 'classic_spell_hyjal_wild_king_chain_lightning';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1269904,'classic_spell_hyjal_wild_king_chain_lightning');
