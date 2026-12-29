-- Goblin Rocket Boots (8892) and Gnomish Rocket Boots (13141) can fail again, as their tooltips say.
-- Chances and sources are at the script in classic_item_effects.cpp.
DELETE FROM `spell_script_names` WHERE `ScriptName`='classic_spell_item_rocket_boots_malfunction';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(8892,'classic_spell_item_rocket_boots_malfunction'),
(13141,'classic_spell_item_rocket_boots_malfunction');
