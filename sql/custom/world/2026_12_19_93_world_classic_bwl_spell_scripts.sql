-- Blackwing Lair: two spell effects handled the way VMaNGOS does them.
-- 23620 Burning Adrenaline (Vaelastrasz): a player who dies with it explodes (23478).
-- 23170 Brood Affliction: Bronze (Chromaggus): 25% chance of Time Stop 23171 every tick (the core fix stunned on every tick).
DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('classic_spell_bwl_burning_adrenaline', 'classic_spell_bwl_brood_affliction_bronze');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(23620, 'classic_spell_bwl_burning_adrenaline'),
(23170, 'classic_spell_bwl_brood_affliction_bronze');
