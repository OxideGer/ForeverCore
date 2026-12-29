-- Quest items live says these creatures drop (EG Link live creature data, questItems; CC BY 4.0, Efficient Games) where ours had
-- no drop at all and the quest had no other source, or only one far from where the quest sends you.
-- Live data names the item, not the rate: every chance below is INFERRED, with its basis on the line. Safe to run again.
-- 99019/99020 Heart of Flesh, Heart of Stone: Direhorn Matriarch 262127. INFERRED: one named creature, one heart; no other source
DELETE FROM `creature_loot_template` WHERE `Entry`=262127 AND `ItemType`=0 AND `Item`=285951;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (262127,0,285951,100,1,1,0,1,1,'Direhorn Matriarch - quest item, live drop, inferred rate');
-- 99019/99020 Heart of Flesh, Heart of Stone: Nanaya 261809. INFERRED: one named creature, one heart; no other source
DELETE FROM `creature_loot_template` WHERE `Entry`=261809 AND `ItemType`=0 AND `Item`=285952;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (261809,0,285952,100,1,1,0,1,1,'Nanaya - quest item, live drop, inferred rate');
-- 78091 Earning Your Salt: Gath'Ilzogg 334. INFERRED: as the other named source, Incinerator Gar'im 214519 (100)
DELETE FROM `creature_loot_template` WHERE `Entry`=334 AND `ItemType`=0 AND `Item`=209778;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (334,0,209778,100,1,1,0,1,1,'Gath''Ilzogg - quest item, live drop, inferred rate');
-- 78091 Earning Your Salt: Blackrock Summoner 4463. INFERRED: no source has a rate for trash; 30 is a guess for a collect-14 drop
DELETE FROM `creature_loot_template` WHERE `Entry`=4463 AND `ItemType`=0 AND `Item`=209778;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (4463,0,209778,30,1,1,0,1,1,'Blackrock Summoner - quest item, live drop, inferred rate');
-- 78091 Earning Your Salt: Blackrock Champion 435. INFERRED: no source has a rate for trash; 30 is a guess for a collect-14 drop
DELETE FROM `creature_loot_template` WHERE `Entry`=435 AND `ItemType`=0 AND `Item`=209778;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (435,0,209778,30,1,1,0,1,1,'Blackrock Champion - quest item, live drop, inferred rate');
-- 78091 Earning Your Salt: Blackrock Tracker 615. INFERRED: no source has a rate for trash; 30 is a guess for a collect-14 drop
DELETE FROM `creature_loot_template` WHERE `Entry`=615 AND `ItemType`=0 AND `Item`=209778;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (615,0,209778,30,1,1,0,1,1,'Blackrock Tracker - quest item, live drop, inferred rate');
-- 78091 Earning Your Salt: Blackrock Sentry 4065. INFERRED: no source has a rate for trash; 30 is a guess for a collect-14 drop
DELETE FROM `creature_loot_template` WHERE `Entry`=4065 AND `ItemType`=0 AND `Item`=209778;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (4065,0,209778,30,1,1,0,1,1,'Blackrock Sentry - quest item, live drop, inferred rate');
-- 78091 Earning Your Salt: Blackrock Shadowcaster 436. INFERRED: no source has a rate for trash; 30 is a guess for a collect-14 drop
DELETE FROM `creature_loot_template` WHERE `Entry`=436 AND `ItemType`=0 AND `Item`=209778;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (436,0,209778,30,1,1,0,1,1,'Blackrock Shadowcaster - quest item, live drop, inferred rate');
-- 78091 Earning Your Salt: Blackrock Hunter 4462. INFERRED: no source has a rate for trash; 30 is a guess for a collect-14 drop
DELETE FROM `creature_loot_template` WHERE `Entry`=4462 AND `ItemType`=0 AND `Item`=209778;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (4462,0,209778,30,1,1,0,1,1,'Blackrock Hunter - quest item, live drop, inferred rate');
-- 78091 Earning Your Salt: Blackrock Gladiator 4464. INFERRED: no source has a rate for trash; 30 is a guess for a collect-14 drop
DELETE FROM `creature_loot_template` WHERE `Entry`=4464 AND `ItemType`=0 AND `Item`=209778;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (4464,0,209778,30,1,1,0,1,1,'Blackrock Gladiator - quest item, live drop, inferred rate');
UPDATE `creature_template_difficulty` SET `LootID`=267439 WHERE `Entry`=267439 AND `DifficultyID`=0 AND `LootID`=0; -- Doomguard Xarkul had no loot table
-- 91794 Flags of Our Forebears: Doomguard Xarkul 267439. INFERRED: sister source Felguard Sentinel 249229 (9; Mazzogore 252457 has 1.376)
DELETE FROM `creature_loot_template` WHERE `Entry`=267439 AND `ItemType`=0 AND `Item`=274949;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (267439,0,274949,9,1,1,0,1,1,'Doomguard Xarkul - quest item, live drop, inferred rate');
-- 91794 Flags of Our Forebears: Bethra'zel 263394. INFERRED: sister source Felguard Sentinel 249229 (9; Mazzogore 252457 has 1.376)
DELETE FROM `creature_loot_template` WHERE `Entry`=263394 AND `ItemType`=0 AND `Item`=274949;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (263394,0,274949,9,1,1,0,1,1,'Bethra''zel - quest item, live drop, inferred rate');
UPDATE `creature_template_difficulty` SET `LootID`=260969 WHERE `Entry`=260969 AND `DifficultyID`=0 AND `LootID`=0; -- Twilight Instigator had no loot table
-- 94961 Biting the Hand: Twilight Instigator 260969. INFERRED: sister sources Twilight Shadowmancer/Neophyte/Raider (25)
DELETE FROM `creature_loot_template` WHERE `Entry`=260969 AND `ItemType`=0 AND `Item`=267073;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (260969,0,267073,25,1,1,0,1,1,'Twilight Instigator - quest item, live drop, inferred rate');
-- 84319 Oh No Ye Don't!: Abomination 8545. INFERRED: sister source Stitched Horror 8543 (1.64)
DELETE FROM `creature_loot_template` WHERE `Entry`=8545 AND `ItemType`=0 AND `Item`=227689;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (8545,0,227689,1.64,1,1,0,1,1,'Abomination - quest item, live drop, inferred rate');
-- 86574 Stonetalon Supply Run: Young Pridewing 4011. INFERRED: sister sources Pridewing Wyvern/Skyhunter/Consort (40)
DELETE FROM `creature_loot_template` WHERE `Entry`=4011 AND `ItemType`=0 AND `Item`=277917;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (4011,0,277917,40,1,1,0,1,1,'Young Pridewing - quest item, live drop, inferred rate');
-- 3882/24730 Roll the Bones: Young Diemetradon 279811. INFERRED: classic Young Diemetradon 9162 (80; VMaNGOS 80 quest chance)
DELETE FROM `creature_loot_template` WHERE `Entry`=279811 AND `ItemType`=0 AND `Item`=11114;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (279811,0,11114,80,1,1,0,1,1,'Young Diemetradon - quest item, live drop, inferred rate');
