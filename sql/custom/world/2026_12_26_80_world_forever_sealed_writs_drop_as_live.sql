-- Classic 1.60 (Forever): Sealed Writs drop from the creatures that drop Waylaid Crates, as on live. Only about a hundred
-- creatures had them, two thirds of those at a few thousandths of a percent.
-- Sources: Efficient Games' EG Link loot windows ("Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0",
-- github.com/JIVESCORP/eg-link-output-wowf, builds 70205-71619; changed: counted and converted) and public Forever data
-- (players' recordings, GPL-3.0; counted).
--
-- What live does:
--  * 191 writs from 150 different creatures of every kind (humanoids, beasts, elementals, undead, open world and dungeon), and
--    never two tiers mixed beyond the hand-over levels. The tiers follow the creature's level at the same places as the crates:
--    Journeyman from 22-24 to 32, Expert 33 to 46, Artisan from 47. None from the levels of the Apprentice crates.
--  * Blizzard's 8 December change made writs "slightly more common" than crates were before. In the builds since then: 50 writs
--    to 120 crates in 11,797 loot windows of creatures of level 24 and up (0.42 % and 1.02 %), so 0.42 writs for each crate.
-- So each creature gets 0.42 times its own crate chance (both colours together, 2026_12_03_67), per tier.
-- A creature that already has a higher rate of its own keeps it. The raid creatures' own rows are not touched.
-- Safe to run again.

DROP TEMPORARY TABLE IF EXISTS `tmp_sealed_writ`;
CREATE TEMPORARY TABLE `tmp_sealed_writ` (`Entry` INT UNSIGNED NOT NULL, `Item` INT UNSIGNED NOT NULL, `Chance` FLOAT NOT NULL, PRIMARY KEY (`Entry`,`Item`));
INSERT INTO `tmp_sealed_writ` (`Entry`,`Item`,`Chance`)
SELECT `Entry`, CASE WHEN `Item` < 9248630 THEN 262888 WHEN `Item` < 9248640 THEN 262889 ELSE 262890 END AS `writ`, ROUND(SUM(`Chance`) * 0.42, 4)
FROM `creature_loot_template`
WHERE `ItemType` = 1 AND `Item` IN (9248621,9248622,9248631,9248632,9248641,9248642)
GROUP BY `Entry`, `writ`;
DELETE FROM `tmp_sealed_writ` WHERE `Chance` < 0.001;

-- Rows of an earlier run of this file, then the old rows with a lower rate.
DELETE FROM `creature_loot_template` WHERE `ItemType` = 0 AND `Item` IN (262888,262889,262890) AND `Comment` LIKE 'Sealed Writ, 0.42 x %';
DELETE l FROM `creature_loot_template` l JOIN `tmp_sealed_writ` w ON w.`Entry` = l.`Entry`
WHERE l.`ItemType` = 0 AND l.`Item` IN (262888,262889,262890) AND l.`Chance` < 0.1;
DELETE l FROM `creature_loot_template` l JOIN `tmp_sealed_writ` w ON w.`Entry` = l.`Entry` AND w.`Item` = l.`Item`
WHERE l.`ItemType` = 0 AND l.`Chance` < w.`Chance`;
DELETE w FROM `tmp_sealed_writ` w JOIN `creature_loot_template` l ON l.`Entry` = w.`Entry` AND l.`Item` = w.`Item` AND l.`ItemType` = 0;

INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT `Entry`, 0, `Item`, `Chance`, 0, 1, 0, 1, 1, 'Sealed Writ, 0.42 x the creature''s crate chance' FROM `tmp_sealed_writ`;
DROP TEMPORARY TABLE `tmp_sealed_writ`;
