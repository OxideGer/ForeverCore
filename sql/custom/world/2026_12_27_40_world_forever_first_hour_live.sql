-- First hour of every character as live (25 Dec 2026, raids thread, kit firsthour-1225). Safe to run twice.
--
-- 1) The race/class pairs the character screen offers. The server sends this list in the auth response and the client's character
--    creator offers the classes listed for each race. The official realm sends 10 races and 56 pairs (live 1.60.1.71427,
--    2026-12-16, SMSG_AUTH_RESPONSE): Skyborne 95/96, the 8 vanilla races with the vanilla classes,
--    plus Human Hunter, Orc Mage, Dwarf Shaman, Gnome Priest, Undead Paladin, Troll Warlock. Ours still sent the retail TDB list
--    (32 races, death knights, monks, Tauren Paladins, Gnome Hunters and so on), without Undead Paladin. Nothing else changes:
--    characters that exist keep loading (this table is only read for the character screen and at character creation).
DELETE FROM `class_expansion_requirement`;
INSERT INTO `class_expansion_requirement` (`ClassID`,`RaceID`,`ActiveExpansionLevel`,`AccountExpansionLevel`) VALUES
(1,95,0,0),
(3,95,0,0),
(4,95,0,0),
(8,95,0,0),
(11,95,0,0),
(1,96,0,0),
(3,96,0,0),
(4,96,0,0),
(7,96,0,0),
(11,96,0,0),
(1,1,0,0),
(2,1,0,0),
(3,1,0,0),
(4,1,0,0),
(5,1,0,0),
(8,1,0,0),
(9,1,0,0),
(1,2,0,0),
(3,2,0,0),
(4,2,0,0),
(7,2,0,0),
(8,2,0,0),
(9,2,0,0),
(1,3,0,0),
(2,3,0,0),
(3,3,0,0),
(4,3,0,0),
(5,3,0,0),
(7,3,0,0),
(1,4,0,0),
(3,4,0,0),
(4,4,0,0),
(5,4,0,0),
(11,4,0,0),
(1,5,0,0),
(2,5,0,0),
(4,5,0,0),
(5,5,0,0),
(8,5,0,0),
(9,5,0,0),
(1,6,0,0),
(3,6,0,0),
(7,6,0,0),
(11,6,0,0),
(1,7,0,0),
(4,7,0,0),
(5,7,0,0),
(8,7,0,0),
(9,7,0,0),
(1,8,0,0),
(3,8,0,0),
(4,8,0,0),
(5,8,0,0),
(7,8,0,0),
(8,8,0,0),
(9,8,0,0);
DELETE FROM `race_unlock_requirement` WHERE `raceID` NOT IN (1,2,3,4,5,6,7,8,95,96);
INSERT IGNORE INTO `race_unlock_requirement` (`raceID`,`expansion`,`achievementId`) VALUES
(1,0,0),(2,0,0),(3,0,0),(4,0,0),(5,0,0),(6,0,0),(7,0,0),(8,0,0),(95,0,0),(96,0,0);

-- 2) Troll Mage: the first action bar. The 2026_10_06_00 start data had every live pair but this one, so ours kept the retail bar
--    (Frostbolt, retail Berserking 26297, 1231411). Live layout of every other mage (Auto Attack, Fireball, Frost Armor, water, food)
--    with the troll racials in 8/9 as on the other live troll classes (Berserking 20554, 1260270). Food Tough Jerky 117 as the Orc
--    Mage data and VMaNGOS. INFERRED from those, not from live troll mage data.
DELETE FROM `playercreateinfo_action` WHERE `race` = 8 AND `class` = 8;
INSERT INTO `playercreateinfo_action` (`race`,`class`,`button`,`action`,`type`) VALUES
(8,8,0,6603,0),(8,8,1,133,0),(8,8,2,168,0),(8,8,8,20554,0),(8,8,9,1260270,0),(8,8,10,159,128),(8,8,11,117,128);

-- 3) Belandiel Farflight 254360 (Trade Supplies, Skyborne start): live dropped Fine Thread 2321, Green Dye 2605, Hot Spices 2692
--    and Nightcrawler Bait 6530 after build 70790 (EG Link vendors 70959, 71139 and 71346: 18 items without them, CC BY 4.0).
DELETE FROM `npc_vendor` WHERE `entry` = 254360 AND `item` IN (2321,2605,2692,6530) AND `type` = 1;
