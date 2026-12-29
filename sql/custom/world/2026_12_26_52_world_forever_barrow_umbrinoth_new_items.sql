-- Barrow Deeps: four Umbrinoth epics that had no loot source. 278972 Hood of Fractured Halls, 278974 Dreadbound Sabatons and
-- 278987 Doomwarden Spaulders come with the item data of 25 December (live 71619 records); 278989 Worldbreaker Belt has had its
-- item rows since 19 December. The soft reserve catalog of the SideQuest guild (softres raid_loot.json and its Barrow Deeps
-- guide) lists all four under Umbrinoth 259913, next to the 24 items his list 48181822 already holds. One other catalog put
-- 278987 with Sonya Darkhallow; the 28-item Umbrinoth list is the fuller one, so they go to Umbrinoth (INFERRED).
-- Two items to each of his two groups, so each still gives one item a kill. Safe to run again.
DELETE FROM `reference_loot_template` WHERE `Entry`=48181822 AND `ItemType`=0 AND `Item` IN (278972,278974,278987,278989);
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181822,0,278972,0,0,1,1,1,1,'Umbrinoth: Hood of Fractured Halls (softres catalog, INFERRED)'),
(48181822,0,278974,0,0,1,1,1,1,'Umbrinoth: Dreadbound Sabatons (softres catalog, INFERRED)'),
(48181822,0,278987,0,0,1,2,1,1,'Umbrinoth: Doomwarden Spaulders (softres catalog, INFERRED)'),
(48181822,0,278989,0,0,1,2,1,1,'Umbrinoth: Worldbreaker Belt (softres catalog, INFERRED)');
