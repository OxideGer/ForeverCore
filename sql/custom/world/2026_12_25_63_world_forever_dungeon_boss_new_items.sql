-- Classic 1.60: four new Forever items that live dungeon bosses drop and ours did not.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (EG Link loot rolls and kill windows, wowf builds
-- 71139-71619), matching LibForeverLoot by Danpiel (MIT) 1718dedeb. All four items are in the client Item.db2 (71427).
-- Chances are the live share of kills (few kills each, so INFERRED in size, not in being there). Safe to run again.

-- Plugger Spazzring 9499 (BRD): Brewmancer Nightcap 276877 dropped in 1 of 2 live kills, in the same roll as the items of his
-- reference 30250 (54 %, one of 12791 / 12793 / 18653; only Plugger uses it), so it joins that pick.
DELETE FROM `reference_loot_template` WHERE `Entry` = 30250 AND `Item` = 276877;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(30250,0,276877,0,0,1,1,1,1,'EG live: Brewmancer Nightcap, Plugger Spazzring 1 of 2 kills (share INFERRED)');

-- Marduk Blackpool 10433 (Scholomance): The Black Helm 276071, 1 of 9 live kills, beside his reference 30278 roll.
DELETE FROM `creature_loot_template` WHERE `Entry` = 10433 AND `Item` = 276071;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(10433,0,276071,11.1,0,1,0,1,1,'EG live: The Black Helm, 1 of 9 kills');

-- Malor the Zealous 11032 and Crimson Hammersmith 11120 (Stratholme): the third item of their one-item pick (group 20, from
-- 2026_12_12_32). Live: Malor 5 / 5 / 1 of 12 kills, Hammersmith 4 / 2 / 1 of 7; the rare third item takes its live share.
DELETE FROM `creature_loot_template` WHERE (`Entry` = 11032 AND `Item` = 276398) OR (`Entry` = 11120 AND `Item` = 276403);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(11032,0,276398,8.3,0,1,20,1,1,'EG live: Scarlet Malice, 1 of 12 kills'),
(11120,0,276403,14.3,0,1,20,1,1,'EG live: Scarlet Bonebreaker, 1 of 7 kills');
