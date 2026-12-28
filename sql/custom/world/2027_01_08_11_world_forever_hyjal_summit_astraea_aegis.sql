-- Hyjal Summit, Time-Lost Battalion: Astraea's Prismatic Aegis can be broken again.
-- The shield 1291149 absorbed far more than the 60000 of the client data (the creature scaling multiplied it), so Astraea could not
-- be hurt any more once she had it up. The scripts are in classic_instance_forever_raids.cpp.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1291149,1291150);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1291149,'classic_aura_hyjal_astraea_prismatic_aegis'),
(1291150,'classic_spell_hyjal_astraea_prismatic_missile');
