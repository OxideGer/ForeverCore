-- Forever dungeons: unit class and mana as on live (EG Link creature_details unitClass / energyMultiplier, all builds,
-- and combat log maxPower; data CC BY 4.0, EG Link).
-- Shaper's Terrace: Izha'Rel, Nanaya, King Op, Cinder and Snowtalon are warriors on live (no mana), ours had paladin.
UPDATE `creature_template` SET `unit_class`=1 WHERE `entry` IN (253218,261809,261993,261974,262297) AND `unit_class`=2;
-- Lyn the Ignored (map 2959, ritual summon): live 21950 mana at level 31 = power modifier 25 (ours 1, 878 mana).
-- Festering Swarmer (Blackmaw Hold) live power modifier 3, Creeping Sludge (Shaper's Terrace) 1.5.
UPDATE `creature_template_difficulty` SET `ManaModifier`=25 WHERE `Entry`=247032 AND `ManaModifier`=1;
UPDATE `creature_template_difficulty` SET `ManaModifier`=3 WHERE `Entry`=268865 AND `ManaModifier`=1;
UPDATE `creature_template_difficulty` SET `ManaModifier`=1.5 WHERE `Entry`=262682 AND `ManaModifier`=1;
