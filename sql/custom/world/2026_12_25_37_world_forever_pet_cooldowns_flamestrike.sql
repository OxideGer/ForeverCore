-- Flamestrike's burning ground keeps burning while the mage is out of sight (classic_spell_mage_flamestrike_ground checks the targets)
DELETE FROM `spell_script_names` WHERE `ScriptName`='classic_spell_mage_flamestrike_ground';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1279983,'classic_spell_mage_flamestrike_ground'),
(1279985,'classic_spell_mage_flamestrike_ground'),
(1279987,'classic_spell_mage_flamestrike_ground'),
(1279988,'classic_spell_mage_flamestrike_ground'),
(1279989,'classic_spell_mage_flamestrike_ground'),
(1279990,'classic_spell_mage_flamestrike_ground');

-- Hunter pet abilities take the client's cooldowns, as live does (client data 71139 and wowsims/forever, MIT, sim/core/spelldata agree). The
-- vanilla 1.12 rows replaced them: Screech had no cooldown at all (live 10 s), so a pet with it on autocast used it on every global cooldown;
-- Furious Howl had 10 s (live 30 s). Prowl (10 s), Scorpid Poison (4 s), Shell Shield (180 s), Thunderstomp (60 s), Flare, Recklessness and
-- Feral Charge already ran for the right time through the half of the row that was left; they go too, so nothing replaces the client's row.
DELETE FROM `classic_spell_info` WHERE `spell_id` IN (24423,24577,24578,24579,24597,24603,24604,24605,24450,24452,24453,24583,24586,24587,24640,
26064,26090,26187,26188,1543,1719,16979);
