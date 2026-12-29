-- Classic 1.60: boss items of Scholomance and Stratholme that live's loot tables hold but ours had no source for.
-- LibForeverLoot (github.com/Danpiel/LibForeverLoot, MIT; built from the Forever client's journal tables and EG Link data,
-- CC BY 4.0) lists them in the bosses' loot. The live sample is small and has not seen them drop yet (EG Link: Marduk 9 kills,
-- Vectus 10, Ezra Grimm 4 to 7), so each one shares its boss's existing blue pool, and the pool's rate stays as live shows it.
-- The other items in that request already had a live source here (276071 Marduk, 276398 Malor, 276403 Crimson Hammersmith,
-- 276877 Plugger Spazzring, from earlier loot kits).

-- Marduk Blackpool 10433: live blues 2 of 9 kills (Death Knight Sabatons 18692, The Black Helm 276071); journal also lists
-- Ebon Hilt of Marduk 14576 and Gravetoll Gavel 276069. One pool of four at 24 % (was ref 30278 at 13 % + 276071 at 11.1 %).
DELETE FROM `reference_loot_template` WHERE `Entry` = 30278 AND `Item` IN (276069,276071);
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(30278,0,276069,0,0,1,1,1,1,'Forever journal: Gravetoll Gavel, Marduk Blackpool (live 0 of 9 kills, share INFERRED)'),
(30278,0,276071,0,0,1,1,1,1,'EG live: The Black Helm, Marduk Blackpool 1 of 9 kills');
DELETE FROM `creature_loot_template` WHERE `Entry` = 10433 AND `ItemType` = 0 AND `Item` = 276071;
UPDATE `creature_loot_template` SET `Chance` = 24, `Comment` = 'Marduk blues: live 2 of 9 kills (was 13 %)' WHERE `Entry` = 10433 AND `ItemType` = 1 AND `Item` = 30278;

-- Vectus 10432: live blues 1 of 10 kills (Skullsmoke Pants 14577); journal also lists Dark Advisor's Pendant 18691,
-- Soulwoven Drape 276072 and Band of the Damned 276073. One pool of four, rate unchanged (ref 30277 at 14 %).
DELETE FROM `reference_loot_template` WHERE `Entry` = 30277 AND `Item` IN (276072,276073);
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(30277,0,276072,0,0,1,1,1,1,'Forever journal: Soulwoven Drape, Vectus (live 0 of 10 kills, share INFERRED)'),
(30277,0,276073,0,0,1,1,1,1,'Forever journal: Band of the Damned, Vectus (live 0 of 10 kills, share INFERRED)');

-- Ezra Grimm 11058: one blue every kill on live (Luxurious Smoking Jacket 276394, Grimm's Packing Gloves 276395, group 20);
-- journal also lists Ezra's Seal of Authenticity 276396 (joins group 20) and Blueprint: Anarchist's Workbench 273117
-- (a green blueprint like Vectus's Blueprint: Sewing Machine 273121, at the same 5.88 %, INFERRED).
DELETE FROM `creature_loot_template` WHERE `Entry` = 11058 AND `ItemType` = 0 AND `Item` IN (276396,273117);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(11058,0,276396,0,0,1,20,1,1,'Forever journal: Ezra''s Seal of Authenticity (live 0 of 4 kills, share INFERRED)'),
(11058,0,273117,5.88,0,1,0,1,1,'Forever journal: Blueprint: Anarchist''s Workbench (rate INFERRED, like 273121 on Vectus)');
