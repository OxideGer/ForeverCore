-- WoW Forever: the race stat modifiers and the mage and priest base mana as the main realm has them. Safe to run again.

-- Race stat modifiers (strength, agility, stamina, intellect, spirit). The small values of 2026_10_06_00 came from new
-- characters on the beta (builds 70425 to 70532). From build 70790 on, every character pane of the realm (EG Link
-- character_stats, builds 70790 to 71619, about 1,400 readings of 9 classes) has the base stats of the class plus the vanilla
-- modifiers: an Undead has +5 Spirit, a Tauren +5 Strength, a Night Elf +5 Agility, a Troll +1 Spirit. The Gnome Intellect is
-- +3 (vanilla +4). The two Skyborne races differ: High Order -3/+4/-1/+4/-3 (mage, druid readings), Windshaper -4/+3/0/-1/+3
-- (druid, hunter, rogue, shaman readings). Humans stay 0.
DELETE FROM `player_racestats` WHERE `race` IN (2, 3, 4, 5, 6, 7, 8, 95, 96);
INSERT INTO `player_racestats` (`race`, `str`, `agi`, `sta`, `inte`, `spi`) VALUES
(2, 3, -3, 2, -3, 3),
(3, 2, -4, 3, -1, -1),
(4, -3, 5, -1, 0, 0),
(5, -1, -2, 1, -2, 5),
(6, 5, -5, 2, -5, 2),
(7, -5, 3, -1, 3, 0),
(8, 1, 2, 1, -4, 1),
(95, -3, 4, -1, 4, -3),
(96, -4, 3, 0, -1, 3);

-- Mage and priest base mana: the realm's is 60 less than the vanilla table of 2026_10_10_23 at every level read (mage 5 to 58,
-- priest 10 to 41, character_stats baseMana). A mage levelling from 1 to 11 on the realm (SMSG_LEVEL_UP_INFO, 12 Dec) gained
-- 10 mana for level 2 without Intellect, so level 1 stays 100 and the 60 goes from level 2 on. Priest levels 2 to 9 were not
-- read and follow the mage.
UPDATE `player_classlevelstats` SET `basemana` = 110 WHERE `class` = 8 AND `level` = 2;
UPDATE `player_classlevelstats` SET `basemana` = 121 WHERE `class` = 8 AND `level` = 3;
UPDATE `player_classlevelstats` SET `basemana` = 118 WHERE `class` = 8 AND `level` = 4;
UPDATE `player_classlevelstats` SET `basemana` = 131 WHERE `class` = 8 AND `level` = 5;
UPDATE `player_classlevelstats` SET `basemana` = 145 WHERE `class` = 8 AND `level` = 6;
UPDATE `player_classlevelstats` SET `basemana` = 160 WHERE `class` = 8 AND `level` = 7;
UPDATE `player_classlevelstats` SET `basemana` = 161 WHERE `class` = 8 AND `level` = 8;
UPDATE `player_classlevelstats` SET `basemana` = 178 WHERE `class` = 8 AND `level` = 9;
UPDATE `player_classlevelstats` SET `basemana` = 196 WHERE `class` = 8 AND `level` = 10;
UPDATE `player_classlevelstats` SET `basemana` = 215 WHERE `class` = 8 AND `level` = 11;
UPDATE `player_classlevelstats` SET `basemana` = 220 WHERE `class` = 8 AND `level` = 12;
UPDATE `player_classlevelstats` SET `basemana` = 241 WHERE `class` = 8 AND `level` = 13;
UPDATE `player_classlevelstats` SET `basemana` = 263 WHERE `class` = 8 AND `level` = 14;
UPDATE `player_classlevelstats` SET `basemana` = 271 WHERE `class` = 8 AND `level` = 15;
UPDATE `player_classlevelstats` SET `basemana` = 295 WHERE `class` = 8 AND `level` = 16;
UPDATE `player_classlevelstats` SET `basemana` = 305 WHERE `class` = 8 AND `level` = 17;
UPDATE `player_classlevelstats` SET `basemana` = 331 WHERE `class` = 8 AND `level` = 18;
UPDATE `player_classlevelstats` SET `basemana` = 343 WHERE `class` = 8 AND `level` = 19;
UPDATE `player_classlevelstats` SET `basemana` = 371 WHERE `class` = 8 AND `level` = 20;
UPDATE `player_classlevelstats` SET `basemana` = 385 WHERE `class` = 8 AND `level` = 21;
UPDATE `player_classlevelstats` SET `basemana` = 415 WHERE `class` = 8 AND `level` = 22;
UPDATE `player_classlevelstats` SET `basemana` = 431 WHERE `class` = 8 AND `level` = 23;
UPDATE `player_classlevelstats` SET `basemana` = 463 WHERE `class` = 8 AND `level` = 24;
UPDATE `player_classlevelstats` SET `basemana` = 481 WHERE `class` = 8 AND `level` = 25;
UPDATE `player_classlevelstats` SET `basemana` = 515 WHERE `class` = 8 AND `level` = 26;
UPDATE `player_classlevelstats` SET `basemana` = 535 WHERE `class` = 8 AND `level` = 27;
UPDATE `player_classlevelstats` SET `basemana` = 556 WHERE `class` = 8 AND `level` = 28;
UPDATE `player_classlevelstats` SET `basemana` = 592 WHERE `class` = 8 AND `level` = 29;
UPDATE `player_classlevelstats` SET `basemana` = 613 WHERE `class` = 8 AND `level` = 30;
UPDATE `player_classlevelstats` SET `basemana` = 634 WHERE `class` = 8 AND `level` = 31;
UPDATE `player_classlevelstats` SET `basemana` = 670 WHERE `class` = 8 AND `level` = 32;
UPDATE `player_classlevelstats` SET `basemana` = 691 WHERE `class` = 8 AND `level` = 33;
UPDATE `player_classlevelstats` SET `basemana` = 712 WHERE `class` = 8 AND `level` = 34;
UPDATE `player_classlevelstats` SET `basemana` = 733 WHERE `class` = 8 AND `level` = 35;
UPDATE `player_classlevelstats` SET `basemana` = 754 WHERE `class` = 8 AND `level` = 36;
UPDATE `player_classlevelstats` SET `basemana` = 790 WHERE `class` = 8 AND `level` = 37;
UPDATE `player_classlevelstats` SET `basemana` = 811 WHERE `class` = 8 AND `level` = 38;
UPDATE `player_classlevelstats` SET `basemana` = 832 WHERE `class` = 8 AND `level` = 39;
UPDATE `player_classlevelstats` SET `basemana` = 853 WHERE `class` = 8 AND `level` = 40;
UPDATE `player_classlevelstats` SET `basemana` = 874 WHERE `class` = 8 AND `level` = 41;
UPDATE `player_classlevelstats` SET `basemana` = 895 WHERE `class` = 8 AND `level` = 42;
UPDATE `player_classlevelstats` SET `basemana` = 916 WHERE `class` = 8 AND `level` = 43;
UPDATE `player_classlevelstats` SET `basemana` = 937 WHERE `class` = 8 AND `level` = 44;
UPDATE `player_classlevelstats` SET `basemana` = 958 WHERE `class` = 8 AND `level` = 45;
UPDATE `player_classlevelstats` SET `basemana` = 979 WHERE `class` = 8 AND `level` = 46;
UPDATE `player_classlevelstats` SET `basemana` = 1000 WHERE `class` = 8 AND `level` = 47;
UPDATE `player_classlevelstats` SET `basemana` = 1021 WHERE `class` = 8 AND `level` = 48;
UPDATE `player_classlevelstats` SET `basemana` = 1042 WHERE `class` = 8 AND `level` = 49;
UPDATE `player_classlevelstats` SET `basemana` = 1048 WHERE `class` = 8 AND `level` = 50;
UPDATE `player_classlevelstats` SET `basemana` = 1069 WHERE `class` = 8 AND `level` = 51;
UPDATE `player_classlevelstats` SET `basemana` = 1090 WHERE `class` = 8 AND `level` = 52;
UPDATE `player_classlevelstats` SET `basemana` = 1111 WHERE `class` = 8 AND `level` = 53;
UPDATE `player_classlevelstats` SET `basemana` = 1117 WHERE `class` = 8 AND `level` = 54;
UPDATE `player_classlevelstats` SET `basemana` = 1138 WHERE `class` = 8 AND `level` = 55;
UPDATE `player_classlevelstats` SET `basemana` = 1159 WHERE `class` = 8 AND `level` = 56;
UPDATE `player_classlevelstats` SET `basemana` = 1165 WHERE `class` = 8 AND `level` = 57;
UPDATE `player_classlevelstats` SET `basemana` = 1186 WHERE `class` = 8 AND `level` = 58;
UPDATE `player_classlevelstats` SET `basemana` = 1192 WHERE `class` = 8 AND `level` = 59;
UPDATE `player_classlevelstats` SET `basemana` = 1213 WHERE `class` = 8 AND `level` = 60;
UPDATE `player_classlevelstats` SET `basemana` = 105 WHERE `class` = 5 AND `level` = 2;
UPDATE `player_classlevelstats` SET `basemana` = 129 WHERE `class` = 5 AND `level` = 3;
UPDATE `player_classlevelstats` SET `basemana` = 140 WHERE `class` = 5 AND `level` = 4;
UPDATE `player_classlevelstats` SET `basemana` = 137 WHERE `class` = 5 AND `level` = 5;
UPDATE `player_classlevelstats` SET `basemana` = 150 WHERE `class` = 5 AND `level` = 6;
UPDATE `player_classlevelstats` SET `basemana` = 164 WHERE `class` = 5 AND `level` = 7;
UPDATE `player_classlevelstats` SET `basemana` = 179 WHERE `class` = 5 AND `level` = 8;
UPDATE `player_classlevelstats` SET `basemana` = 195 WHERE `class` = 5 AND `level` = 9;
UPDATE `player_classlevelstats` SET `basemana` = 212 WHERE `class` = 5 AND `level` = 10;
UPDATE `player_classlevelstats` SET `basemana` = 215 WHERE `class` = 5 AND `level` = 11;
UPDATE `player_classlevelstats` SET `basemana` = 234 WHERE `class` = 5 AND `level` = 12;
UPDATE `player_classlevelstats` SET `basemana` = 254 WHERE `class` = 5 AND `level` = 13;
UPDATE `player_classlevelstats` SET `basemana` = 260 WHERE `class` = 5 AND `level` = 14;
UPDATE `player_classlevelstats` SET `basemana` = 282 WHERE `class` = 5 AND `level` = 15;
UPDATE `player_classlevelstats` SET `basemana` = 305 WHERE `class` = 5 AND `level` = 16;
UPDATE `player_classlevelstats` SET `basemana` = 329 WHERE `class` = 5 AND `level` = 17;
UPDATE `player_classlevelstats` SET `basemana` = 339 WHERE `class` = 5 AND `level` = 18;
UPDATE `player_classlevelstats` SET `basemana` = 365 WHERE `class` = 5 AND `level` = 19;
UPDATE `player_classlevelstats` SET `basemana` = 377 WHERE `class` = 5 AND `level` = 20;
UPDATE `player_classlevelstats` SET `basemana` = 405 WHERE `class` = 5 AND `level` = 21;
UPDATE `player_classlevelstats` SET `basemana` = 434 WHERE `class` = 5 AND `level` = 22;
UPDATE `player_classlevelstats` SET `basemana` = 449 WHERE `class` = 5 AND `level` = 23;
UPDATE `player_classlevelstats` SET `basemana` = 480 WHERE `class` = 5 AND `level` = 24;
UPDATE `player_classlevelstats` SET `basemana` = 497 WHERE `class` = 5 AND `level` = 25;
UPDATE `player_classlevelstats` SET `basemana` = 530 WHERE `class` = 5 AND `level` = 26;
UPDATE `player_classlevelstats` SET `basemana` = 549 WHERE `class` = 5 AND `level` = 27;
UPDATE `player_classlevelstats` SET `basemana` = 584 WHERE `class` = 5 AND `level` = 28;
UPDATE `player_classlevelstats` SET `basemana` = 605 WHERE `class` = 5 AND `level` = 29;
UPDATE `player_classlevelstats` SET `basemana` = 627 WHERE `class` = 5 AND `level` = 30;
UPDATE `player_classlevelstats` SET `basemana` = 665 WHERE `class` = 5 AND `level` = 31;
UPDATE `player_classlevelstats` SET `basemana` = 689 WHERE `class` = 5 AND `level` = 32;
UPDATE `player_classlevelstats` SET `basemana` = 728 WHERE `class` = 5 AND `level` = 33;
UPDATE `player_classlevelstats` SET `basemana` = 752 WHERE `class` = 5 AND `level` = 34;
UPDATE `player_classlevelstats` SET `basemana` = 776 WHERE `class` = 5 AND `level` = 35;
UPDATE `player_classlevelstats` SET `basemana` = 800 WHERE `class` = 5 AND `level` = 36;
UPDATE `player_classlevelstats` SET `basemana` = 839 WHERE `class` = 5 AND `level` = 37;
UPDATE `player_classlevelstats` SET `basemana` = 863 WHERE `class` = 5 AND `level` = 38;
UPDATE `player_classlevelstats` SET `basemana` = 887 WHERE `class` = 5 AND `level` = 39;
UPDATE `player_classlevelstats` SET `basemana` = 911 WHERE `class` = 5 AND `level` = 40;
UPDATE `player_classlevelstats` SET `basemana` = 950 WHERE `class` = 5 AND `level` = 41;
UPDATE `player_classlevelstats` SET `basemana` = 974 WHERE `class` = 5 AND `level` = 42;
UPDATE `player_classlevelstats` SET `basemana` = 998 WHERE `class` = 5 AND `level` = 43;
UPDATE `player_classlevelstats` SET `basemana` = 1022 WHERE `class` = 5 AND `level` = 44;
UPDATE `player_classlevelstats` SET `basemana` = 1046 WHERE `class` = 5 AND `level` = 45;
UPDATE `player_classlevelstats` SET `basemana` = 1070 WHERE `class` = 5 AND `level` = 46;
UPDATE `player_classlevelstats` SET `basemana` = 1094 WHERE `class` = 5 AND `level` = 47;
UPDATE `player_classlevelstats` SET `basemana` = 1118 WHERE `class` = 5 AND `level` = 48;
UPDATE `player_classlevelstats` SET `basemana` = 1142 WHERE `class` = 5 AND `level` = 49;
UPDATE `player_classlevelstats` SET `basemana` = 1166 WHERE `class` = 5 AND `level` = 50;
UPDATE `player_classlevelstats` SET `basemana` = 1190 WHERE `class` = 5 AND `level` = 51;
UPDATE `player_classlevelstats` SET `basemana` = 1214 WHERE `class` = 5 AND `level` = 52;
UPDATE `player_classlevelstats` SET `basemana` = 1238 WHERE `class` = 5 AND `level` = 53;
UPDATE `player_classlevelstats` SET `basemana` = 1262 WHERE `class` = 5 AND `level` = 54;
UPDATE `player_classlevelstats` SET `basemana` = 1271 WHERE `class` = 5 AND `level` = 55;
UPDATE `player_classlevelstats` SET `basemana` = 1295 WHERE `class` = 5 AND `level` = 56;
UPDATE `player_classlevelstats` SET `basemana` = 1319 WHERE `class` = 5 AND `level` = 57;
UPDATE `player_classlevelstats` SET `basemana` = 1343 WHERE `class` = 5 AND `level` = 58;
UPDATE `player_classlevelstats` SET `basemana` = 1352 WHERE `class` = 5 AND `level` = 59;
UPDATE `player_classlevelstats` SET `basemana` = 1376 WHERE `class` = 5 AND `level` = 60;
