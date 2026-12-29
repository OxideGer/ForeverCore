-- Umbrinoth (259913, loot list 48181822): wowsims/forever e0ac8be07 (25 Dec, MIT; tools/database/overrides/raid_boss_drops.go, credit
-- in NOTICE.md) adds a 23rd item, 278989 Worldbreaker Belt. It goes in group 1, which then holds 12 items to group 2's 11 (each
-- group gives one item a kill, as before). Its Item and ItemSparse rows come with hotfixes 2026_12_25_80. Safe to run again.
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181822 AND `ItemType` = 0 AND `Item` = 278989;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181822,0,278989,0,0,1,1,1,1,'Umbrinoth: Worldbreaker Belt (wowsims)');
