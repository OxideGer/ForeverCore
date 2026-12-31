-- The dummies outside Stormwind and Orgrimmar, 176443 Dummy (level 7) and 177469 Boss Dummy (level 9, elite), died to a few hits
-- and were gone until their respawn (5 and 10 minutes).
-- HealthModifier 10000: live's health multiplier (Icy Veins), left out by 2026_11_29_50_world_forever_everlake_world_1129.sql, which
-- kept both killable.
-- StaticFlags1: NO_XP 0x2, UNKILLABLE 0x8 (full damage counts, health stops at 1), SESSILE 0x100 (rooted in place).
-- INFERRED: the three flags, no capture of a fight with these dummies is known. Safe to run again.
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10000, `StaticFlags1` = `StaticFlags1` | 0x10A WHERE `Entry` IN (176443, 177469) AND `DifficultyID` = 0;
