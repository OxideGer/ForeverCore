-- Raid loot from the 25 Dec sources: LibForeverLoot 1718dedeb (Danpiel, MIT) and wowsims/forever HEAD (MIT)
-- tools/database/overrides/raid_boss_drops.go; credit for both in NOTICE.md. Safe to run again.
-- 1. Dreamless Sky Epaulets 278441 drops from Nythus the Dreambound's Dreambound Cache (GO 651024), not Gharalis: LibForeverLoot
--    moved it on 24 Dec and wowsims lists it under Nythus. World 2026_12_19_88 kept it on Gharalis while the two disagreed.
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181808 AND `ItemType` = 0 AND `Item` = 278441;
DELETE FROM `gameobject_loot_template` WHERE `Entry` = 651024 AND `ItemType` = 0 AND `Item` = 278441;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(651024,0,278441,0,0,1,1,1,1,'Dreambound Cache: Dreamless Sky Epaulets (LibForeverLoot 24 Dec, wowsims)');
-- 2. Umbrinoth: 278655 Felclaw Gauntlets and 278956 Doomseer Breastplate were our own best guesses (world 2026_12_16_87); neither source lists them now
--    (wowsims has 22 items, all on our list), so they come off. One group-2 item moves to group 1 to keep 11/11.
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181822 AND `ItemType` = 0 AND `Item` IN (278655,278956);
UPDATE `reference_loot_template` SET `GroupId` = 1 WHERE `Entry` = 48181822 AND `ItemType` = 0 AND `Item` = 278925;
-- 3. Mossmane Groverunner 280603 is on The Wild King / Valdrus (creature_loot 8387015, world 2026_12_19_88): no change.
