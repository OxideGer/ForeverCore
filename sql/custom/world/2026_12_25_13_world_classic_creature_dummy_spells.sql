-- Creature spells whose client data is only a dummy, so they did nothing:
-- Curse of the Eye 3360 (Cursed Sailors), Curse of the Mountain 1313152 (Basaltus, Hyjal Summit),
-- Embrine 1282842 / bubble 1282843 with the Abyssal Bubble 260150 (Captain Dreadrise, The Drowned City).
-- Fengus' Ferocity 22817 (Dire Maul tribute) is fixed in SpellMgr.cpp.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (3360, 1313152, 1282842, 1282843);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(3360, 'classic_spell_curse_of_the_eye'),
(1313152, 'classic_aura_hyjal_curse_of_the_mountain'),
(1282842, 'classic_spell_tdc_embrine'),
(1282843, 'classic_aura_tdc_embrine_bubble');

UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_npc_tdc_abyssal_bubble' WHERE `entry` = 260150;
