-- Onyxia's Flame Breath 18435 and Wing Buffet 18500 hit at live strength (classic_boss_onyxia.cpp, wowsims/forever EV-0294).
-- The script scales only Onyxia's own casts; Narillasanz keeps the vanilla Flame Breath. Safe to run again.
DELETE FROM `spell_script_names` WHERE `ScriptName`='classic_spell_onyxia_breath_and_buffet';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(18435,'classic_spell_onyxia_breath_and_buffet'),
(18500,'classic_spell_onyxia_breath_and_buffet');
