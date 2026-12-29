-- Quel'Shalla 276786 (reward of quest 97273), chance on hit: Avatar of Vengeance 1309318. We had no rate, so the weapon-speed fallback was
-- used. About 2 procs a minute in either hand from one warrior's live logs (wowsims/forever, MIT, EV-0338, not yet validated): INFERRED.
-- Safe to run again.
INSERT INTO `item_template_addon` (`Id`,`SpellPPMChance`) VALUES (276786,2) ON DUPLICATE KEY UPDATE `SpellPPMChance`=2;
