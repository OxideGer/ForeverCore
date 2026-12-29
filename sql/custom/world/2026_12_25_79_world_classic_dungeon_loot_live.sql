-- Classic dungeon loot to live, from EG Link live loot windows and boss loot rolls over every 1.60 build (EG Link, CC BY 4.0).
-- Only differences with a big enough sample are changed. The old value stands in each comment, for undo.

-- Deadmines: Goblin Craftsman (1731) and Defias Squallshaper (1732) dropped ore and stone from their corpses on almost every kill.
-- Live shows none in 21 and 19 loot windows. (old: 1731 Copper Ore 99.32 %, Rough Stone 45.91 %; 1732 Tin Ore 99.345 %, Coarse Stone 45.108 %)
DELETE FROM `creature_loot_template` WHERE `Entry` = 1731 AND `ItemType` = 0 AND `Item` IN (2770, 2835);
DELETE FROM `creature_loot_template` WHERE `Entry` = 1732 AND `ItemType` = 0 AND `Item` IN (2771, 2836);

-- Wailing Caverns: Evolving Ectoplasm (3640) junk that live never shows in 51 loot windows (its Goo, Bone, Boot and Ichor stay).
-- (old: Lifeless Skull 3671 24.88 %, Broken Arrow 3673 25.12 %, Extinguished Torch 7296 26.06 %)
DELETE FROM `creature_loot_template` WHERE `Entry` = 3640 AND `ItemType` = 0 AND `Item` IN (3671, 3673, 7296);

-- Maraudon: Creeping Sludge (12222) junk that live never shows in 14 loot windows (its Lifeless Skull and Broken Weapon stay).
-- (old: Gelatinous Goo 3669 39.8 %, Large Slimy Bone 3670 41.94 %, Broken Arrow 3673 41.6 %, Decomposed Boot 3674 44 %, Extinguished Torch 7296 42.28 %)
DELETE FROM `creature_loot_template` WHERE `Entry` = 12222 AND `ItemType` = 0 AND `Item` IN (3669, 3670, 3673, 3674, 7296);

-- Stratholme and Scholomance ghouls and corpses: Nightcrawlers at about half the kills; live is 6 to 18 % (loot windows in brackets).
UPDATE `creature_loot_template` SET `Chance` = 18.1 WHERE `Entry` = 10381 AND `ItemType` = 0 AND `Item` = 6530; -- Ravaged Cadaver 13/72, old 47.64
UPDATE `creature_loot_template` SET `Chance` = 14.6 WHERE `Entry` = 10382 AND `ItemType` = 0 AND `Item` = 6530; -- Mangled Cadaver 13/89, old 47.16
UPDATE `creature_loot_template` SET `Chance` = 12.3 WHERE `Entry` = 10405 AND `ItemType` = 0 AND `Item` = 6530; -- Plague Ghoul 15/122, old 49.18
UPDATE `creature_loot_template` SET `Chance` = 12.9 WHERE `Entry` = 10406 AND `ItemType` = 0 AND `Item` = 6530; -- Ghoul Ravener 11/85, old 48.66
UPDATE `creature_loot_template` SET `Chance` = 10.7 WHERE `Entry` = 10407 AND `ItemType` = 0 AND `Item` = 6530; -- Fleshflayer Ghoul 6/56, old 49.5
UPDATE `creature_loot_template` SET `Chance` = 9.3 WHERE `Entry` = 10480 AND `ItemType` = 0 AND `Item` = 6530;  -- Unstable Corpse 10/107, old 35.78
UPDATE `creature_loot_template` SET `Chance` = 5.8 WHERE `Entry` = 10481 AND `ItemType` = 0 AND `Item` = 6530;  -- Reanimated Corpse 4/69, old 35.14
UPDATE `creature_loot_template` SET `Chance` = 13.2 WHERE `Entry` = 10495 AND `ItemType` = 0 AND `Item` = 6530; -- Diseased Ghoul 10/76, old 27.21

-- Stratholme: Archivist Galford (10811) drops a Righteous Orb in 10 of 12 live loot windows (old 18 %).
UPDATE `creature_loot_template` SET `Chance` = 83.3 WHERE `Entry` = 10811 AND `ItemType` = 0 AND `Item` = 12811;

-- Scholomance: Jandice Barov's item group (reference 30290, hers alone) shared seven items evenly. Live rolls over 14 kills gave
-- Dreadmist Mantle 7 times and the Barovian Family Sword 4 times (8 of 17 and 4 of 17 loot windows); the other five share the rest.
-- (old: every item 0 = an even share, 14.3 %)
UPDATE `reference_loot_template` SET `Chance` = 47 WHERE `Entry` = 30290 AND `ItemType` = 0 AND `Item` = 16701 AND `GroupId` = 1;
UPDATE `reference_loot_template` SET `Chance` = 24 WHERE `Entry` = 30290 AND `ItemType` = 0 AND `Item` = 14541 AND `GroupId` = 1;

-- Scholomance: Essence of Undeath from Lady Illucia Barov and Jandice Barov (live 3 of 24 and 3 of 17 loot windows; ours had none).
-- Ras Frostwhisper's Mote of Unstable Magic (live 3 of 19 loot windows; the other Scholomance bosses already have it).
DELETE FROM `creature_loot_template` WHERE `Entry` IN (10502, 10503) AND `ItemType` = 0 AND `Item` = 12808;
DELETE FROM `creature_loot_template` WHERE `Entry` = 10508 AND `ItemType` = 0 AND `Item` = 274964;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(10502, 0, 12808, 14.6, 0, 1, 0, 1, 1, 'Lady Illucia Barov: Essence of Undeath, EG Link live 6 of 41 Barov loots'),
(10503, 0, 12808, 14.6, 0, 1, 0, 1, 1, 'Jandice Barov: Essence of Undeath, EG Link live 6 of 41 Barov loots'),
(10508, 0, 274964, 15.8, 0, 1, 0, 1, 3, 'Ras Frostwhisper: Mote of Unstable Magic, EG Link live 3 of 19 loots');
