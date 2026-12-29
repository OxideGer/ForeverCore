-- Class spells whose tables named only some of their ranks. Most class spells have no rank chain in the client data, so a row for rank 1 does
-- not reach the higher ranks and every rank needs a row of its own. Safe to run again.

-- Extra threat: Searing Pain ("Causes a high amount of threat") and Earth Shock (the same words) had it at rank 1 only, Holy Shield ("Damage
-- caused by Holy Shield causes 20% additional threat") at rank 1 only. 456544 is the strike Shieldsworn deals with the active Holy Shield.
DELETE FROM `spell_threat` WHERE `entry` IN (17919,17920,17921,17922,17923,8044,8045,8046,10412,10413,10414,20927,20928,1239570,456544);
INSERT INTO `spell_threat` (`entry`,`flatMod`,`pctMod`,`apPctMod`) VALUES
(17919,0,2,0),(17920,0,2,0),(17921,0,2,0),(17922,0,2,0),(17923,0,2,0),
(8044,0,2,0),(8045,0,2,0),(8046,0,2,0),(10412,0,2,0),(10413,0,2,0),(10414,0,2,0),
(20927,0,1.2,0),(20928,0,1.2,0),(1239570,0,1.2,0),(456544,0,1.2,0);

-- Same groups as the other ranks: Holy Shield rank 4, Trueshot Aura's two Forever ranks (levels 25 and 32), Counterattack's Forever rank
DELETE FROM `spell_group` WHERE (`id` = 1400171 AND `spell_id` = 1239570) OR (`id` = 1400163 AND `spell_id` IN (1299346,1299348))
    OR (`id` = 1400162 AND `spell_id` = 1242634);
INSERT INTO `spell_group` (`id`,`spell_id`) VALUES
(1400171,1239570),(1400163,1299346),(1400163,1299348),(1400162,1242634);

-- Hunter's Mark ranks 2 to 4: does not end Shadowmeld, as rank 1
DELETE FROM `spell_custom_attr` WHERE `entry` IN (14323,14324,14325);
INSERT INTO `spell_custom_attr` (`entry`,`attributes`) VALUES
(14323,64),(14324,64),(14325,64);
