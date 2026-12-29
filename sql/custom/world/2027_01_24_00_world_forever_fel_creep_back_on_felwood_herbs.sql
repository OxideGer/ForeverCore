-- Fel Creep (11514) back in the herb loot, so Salve via Gathering (5884, 5889 and the classic 4105, 4110: 4 Fel Creep each)
-- can be done again. 2026_12_28_27 took it out of herb loot 6150, 6313, 13948, 13966, 13970 and 13971 and herb reference loot
-- 12010 and 12012-12014, because no live pick gave it. But it never drops for everyone: the conditions of 2026_10_11_17
-- (unchanged) let it drop only in Felwood (area 361) and only while the player carries a Cenarion Beacon (11511), and the
-- live picks counted there had neither. The rows are put back exactly as before 2026_12_28_27 (50 %, 1-3).
-- Safe to run again.
DELETE FROM `gameobject_loot_template` WHERE `Item`=11514 AND `ItemType`=0 AND `Entry` IN (6150,6313,13948,13966,13970,13971);
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(6150,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12'),
(6313,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12'),
(13948,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12'),
(13966,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12'),
(13970,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12'),
(13971,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12');
DELETE FROM `reference_loot_template` WHERE `Item`=11514 AND `ItemType`=0 AND `Entry` IN (12010,12012,12013,12014);
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(12010,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12'),
(12012,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12'),
(12013,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12'),
(12014,0,11514,50,0,1,0,1,3,'VMaNGOS 1.12');
