-- Torwa's Pouch and four pickpocket lists.
-- Facts from the cMaNGOS classic-db project (GPL-3.0): commits ac81ce5, 82e3439, 9d51bcb, 9c338f0 and b80cc2f, cMaNGOS issues 4248, 4261, 4270, 4271.

-- 1. Torwa's Pouch (11568, Un'Goro) holds only the Preserved Threshadon Meat and the Preserved
--    Pheromone Mixture. Ours could also give Briarthorn, Stranglekelp, Sungrass, Un'Goro Soil and Illusion Dust (1% each), and left the
--    Pheromone Mixture out 4 times in 1,000, which leaves the player without an item the quest needs.
DELETE FROM `item_loot_template` WHERE `Entry` = 11568 AND `Item` IN (2450, 3820, 8838, 11018, 16204);
UPDATE `item_loot_template` SET `Chance` = 100 WHERE `Entry` = 11568 AND `Item` IN (11569, 11570);

-- 2. Pickpocket loot players got in Classic that our lists do not have. The chances are the cMaNGOS project's estimates (creatures of the same
--    level and kind).
DELETE FROM `pickpocketing_loot_template` WHERE (`Entry` = 2386 AND `Item` IN (3927, 3928, 4601, 7909)) OR (`Entry` = 7307 AND `Item` IN (1206, 1705))
    OR (`Entry` = 391 AND `Item` = 6289) OR (`Entry` = 448 AND `Item` = 818);
INSERT INTO `pickpocketing_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(2386, 0, 3927, 2.5, 0, 1, 0, 1, 1, 'Southshore Guard: Fine Aged Cheddar'),
(2386, 0, 3928, 3,   0, 1, 0, 1, 1, 'Southshore Guard: Superior Healing Potion'),
(2386, 0, 4601, 3,   0, 1, 0, 1, 1, 'Southshore Guard: Soft Banana Bread'),
(2386, 0, 7909, 0.3, 0, 1, 0, 1, 1, 'Southshore Guard: Aquamarine'),
(7307, 0, 1206, 0.3, 0, 1, 0, 1, 1, 'Venture Co. Lookout: Moss Agate'),
(7307, 0, 1705, 0.3, 0, 1, 0, 1, 1, 'Venture Co. Lookout: Lesser Moonstone'),
(391,  0, 6289, 8,   0, 1, 0, 1, 2, 'Old Murk-Eye: Raw Longjaw Mud Snapper'),
(448,  0, 818,  1,   0, 1, 0, 1, 1, 'Hogger: Tigerseye');
