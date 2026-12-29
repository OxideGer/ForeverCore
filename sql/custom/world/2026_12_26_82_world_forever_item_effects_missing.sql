-- WoW Forever: items that did nothing, or only part of what the tooltip says (classic_item_effects.cpp).
-- Spell ids and numbers from the client data; the Shrink Ray's backfires from cMaNGOS mangos-classic (GPL-2.0). Safe to run again.
DELETE FROM `spell_script_names` WHERE `ScriptName` IN (
'classic_spell_item_lifestone',
'classic_spell_item_devilsaur_eye',
'classic_spell_item_flamebreak_talisman',
'classic_spell_item_hurd_smasher',
'classic_spell_item_discolored_healing_potion',
'classic_spell_item_forever_shrink_ray',
'classic_spell_item_gigaflux_reactivator',
'classic_spell_item_tinker',
'classic_spell_item_tinker_teleport',
'classic_spell_item_magnetic_displacer',
'classic_spell_item_black_qiraji_crystal');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(17712,'classic_spell_item_lifestone'),                     -- Lifestone 833
(24352,'classic_spell_item_devilsaur_eye'),                 -- Devilsaur Eye 19991
(1315878,'classic_spell_item_flamebreak_talisman'),         -- Flamebreak Talisman 280071
(17308,'classic_spell_item_hurd_smasher'),                  -- Hurd Smasher 13198
(1244863,'classic_spell_item_discolored_healing_potion'),   -- Minor Discolored Healing Potion 4596
(1244864,'classic_spell_item_discolored_healing_potion'),   -- Lesser 247239
(1244865,'classic_spell_item_discolored_healing_potion'),   -- Discolored Healing Potion 247240
(1244866,'classic_spell_item_discolored_healing_potion'),   -- Greater 247241
(1244867,'classic_spell_item_discolored_healing_potion'),   -- Superior 247242
(1231578,'classic_spell_item_discolored_healing_potion'),   -- Major 241650
(13006,'classic_spell_item_forever_shrink_ray'),            -- Gnomish Shrink Ray 10716
(11826,'classic_spell_item_gigaflux_reactivator'),          -- Electromagnetic Gigaflux Reactivator 9492
(1225951,'classic_spell_item_tinker'),                      -- SAF-T Teleport 260830
(1225982,'classic_spell_item_tinker'),                      -- SAF-T Nitro Boosts 260828
(1225960,'classic_spell_item_tinker_teleport'),
(1226001,'classic_spell_item_magnetic_displacer'),          -- EZ-Thro Magnetic Displacer 260829
(26656,'classic_spell_item_black_qiraji_crystal');          -- Black Qiraji Resonating Crystal 21176
