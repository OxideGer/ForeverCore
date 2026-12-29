-- WoW Forever: shaman base Agility at levels 14 and 15. 2026_12_26_22 filled these two unread levels between the live readings at
-- level 13 (25) and 16 (26) (EG Link character_stats, Tauren shamans), but the rounding gave 26 at 14 and 25 at 15, so Agility fell on
-- the level-up to 15. Linear between the two readings: 25.33 and 25.67.
UPDATE `player_classlevelstats` SET `agi` = 25 WHERE `class` = 7 AND `level` = 14 AND `agi` = 26;
UPDATE `player_classlevelstats` SET `agi` = 26 WHERE `class` = 7 AND `level` = 15 AND `agi` = 25;
