-- The dummies outside Stormwind and Orgrimmar, 176443 Dummy (level 7) and 177469 Boss Dummy (level 9, elite), died to a few hits
-- and were gone until their respawn (reported in game 31 Dec 2026).
-- HealthModifier 10000: live's own multiplier, left out on purpose by 2026_11_29_50_world_forever_everlake_world_1129.sql.
-- StaticFlags1: NO_XP 0x2, UNKILLABLE 0x8 (full damage counts, health stops at 1), SESSILE 0x100 (rooted in place).
-- They keep the default AI and hit back at whoever attacks them in melee range. INFERRED: the three flags and the hitting back
-- (as remembered from live); no capture of a fight with them is known. Safe to run again.
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10000, `StaticFlags1` = `StaticFlags1` | 0x10A WHERE `Entry` IN (176443, 177469) AND `DifficultyID` = 0;
