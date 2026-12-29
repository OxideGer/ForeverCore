-- Class buffs, heals and a few leftovers take the client's values, as live does (the damage spells did so with 2026_12_19_20). A vanilla 1.12
-- row still replaced them: Battle Shout rank 7 gave 232 attack power (live 139), Prayer of Healing rank 5 healed 1070 (649), Flash of Light
-- ranks 1-3, Rejuvenation 2091/3627, Renew 6076-6078, Blessing of Might rank 1 20 (14), Cat Form 148 attack power at level 60 (120, two per
-- level), Frostbrand rank 5, Magma Totem, the boar's Charge. Thorns and Retribution Aura keep their damage but take no spell power (client
-- coefficient 0; the vanilla table had 0.06). Also eight talent effects (Cruelty, Enrage, Remorseless,
-- Meditation, Reflection, Arcane Meditation, wand and ranged specialization), whose amount comes from the rank curve or the script. Values
-- checked against the live spell data of wowsims/forever (MIT, sim/core/spelldata).
-- The rows go to the backup table of 2026_12_19_20. Safe to run again.
CREATE TABLE IF NOT EXISTS `classic_spell_value_holds_1219` LIKE `classic_spell_value`;
INSERT IGNORE INTO `classic_spell_value_holds_1219` SELECT * FROM `classic_spell_value` WHERE (`spell_id`,`effect_index`) IN
((596,0),(996,0),(10960,0),(10961,0),(25316,0),(2091,0),(3627,0),(6076,0),(6077,0),(6078,0),(19750,0),(19939,0),(19940,0),(6673,0),
(5242,0),(6192,0),(11549,0),(11550,0),(11551,0),(25289,0),(19740,0),(3025,0),(10580,0),(10581,0),(16353,1),(7371,1),(26177,1),(26178,1),
(26179,1),(26201,1),(27685,1),(467,0),(782,0),(1075,0),(8914,0),(9756,0),(9910,0),(7294,0),(10298,0),(10299,0),(10300,0),(10301,0),
(12320,0),(12880,0),(14143,0),(14521,0),(14524,0),(17106,0),(18462,0),(19507,0));
DELETE FROM `classic_spell_value` WHERE (`spell_id`,`effect_index`) IN
((596,0),(996,0),(10960,0),(10961,0),(25316,0),(2091,0),(3627,0),(6076,0),(6077,0),(6078,0),(19750,0),(19939,0),(19940,0),(6673,0),
(5242,0),(6192,0),(11549,0),(11550,0),(11551,0),(25289,0),(19740,0),(3025,0),(10580,0),(10581,0),(16353,1),(7371,1),(26177,1),(26178,1),
(26179,1),(26201,1),(27685,1),(467,0),(782,0),(1075,0),(8914,0),(9756,0),(9910,0),(7294,0),(10298,0),(10299,0),(10300,0),(10301,0),
(12320,0),(12880,0),(14143,0),(14521,0),(14524,0),(17106,0),(18462,0),(19507,0));

-- Holy Shield ranks 2 and 3 cost 150 and 195 mana on live, as the tooltip says (vanilla 195 and 240)
DELETE FROM `classic_spell_cost` WHERE `spell_id` IN (20927,20928);

-- 19169 Nightfall: the client's item row gives its Spell Vulnerability 2 procs per minute (VMaNGOS 1.375)
UPDATE `item_template_addon` SET `SpellPPMChance`=2 WHERE `Id`=19169;
