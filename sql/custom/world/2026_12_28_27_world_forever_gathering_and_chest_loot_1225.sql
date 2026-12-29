-- Herb and chest loot as live.
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0. Source: EG Link loot, all 1.60.1 builds
-- to 71619.
--
-- 1. Fel Creep (11514). Our Sungrass, Golden Sansam, Dreamfoil, Mountain Silversage, Arthas' Tears, Gromsblood, Plaguebloom,
--    Demonsage and Marefoil gave it in half of all picks (1-3 each, from the VMaNGOS 1.12 tables). Live gave none in 157 picks of
--    these herbs, and no loot of any kind gave it. Removed from the herb loot and from the herb reference loot 12010, 12012-12014.
-- 2. Battered Chest 106318 (the level 1-10 chest of Elwynn, Durotar, Westfall and the other starting zones), 30 opened live:
--    - money in 29 of 30, 30 copper on average; ours gave none (the other Battered Chests already have money).
--      Range 20-40 copper is INFERRED around the live average, in the shape of the other chests.
--    - Minor Healing Potion in 24 of 30; ours 21 %.
--    Food, drink, trade goods and the grey, white and green items (18 of 30 live, ours 45 %) are left as they are.
-- Safe to run again.

-- 1. Fel Creep
DELETE FROM `gameobject_loot_template` WHERE `Item`=11514 AND `ItemType`=0 AND `Entry` IN (6150,6313,13948,13966,13970,13971);
DELETE FROM `reference_loot_template` WHERE `Entry` IN (12010,12012,12013,12014) AND `Item`=11514 AND `ItemType`=0;

-- 2. Battered Chest 106318 (loot 2277)
UPDATE `gameobject_template_addon` SET `mingold`=20, `maxgold`=40 WHERE `entry`=106318;
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`,`mingold`,`maxgold`)
SELECT 106318,94,0,20,40 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `gameobject_template_addon` WHERE `entry`=106318);
UPDATE `gameobject_loot_template` SET `Chance`=80 WHERE `Entry`=2277 AND `Item`=118 AND `ItemType`=0 AND `GroupId`=0;
