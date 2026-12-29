-- Hyjal Summit, Nythus the Dreambound (list 48181815): Warplate of Burden 278452 from wowsims/forever 9e10e93c3 "Raid loot from
-- Nythus the Dreambound" (tools/database/overrides/raid_boss_drops.go, MIT, credit wowsims). Its other new drop, 278395 Band of the
-- Bound Wyrm, has been on the list since 2026_12_11_82. Item row exists (hotfixes 2026_12_13_84). Safe to run again.
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181815 AND `Item` = 278452;
INSERT INTO `reference_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(48181815,0,278452,0,0,1,1,1,1,'Nythus the Dreambound: Warplate of Burden (wowsims)');
