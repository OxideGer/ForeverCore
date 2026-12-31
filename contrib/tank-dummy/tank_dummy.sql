-- Optional: the Tank Dummy, a training dummy that hits like a raid boss. Not Blizzlike, so it is no part of the core's own SQL.
-- One stands beside the Boss Dummies outside Stormwind and one outside Orgrimmar. Safe to run again; undo: tank_dummy_uninstall.sql.

-- Damage of one hit before armor, and the time between two hits. The values are Garr's (Molten Core).
-- For comparison, all every 2 s: Baron Geddon 1538-2039, Broodlord Lashlayer 2746-3640, Nefarian 3844-5096.
SET @DMG_MIN := 1977;
SET @DMG_MAX := 2621;
SET @SWING_MS := 2000;

SET @ENTRY := 8387300;
SET @GUID := 17747700;

-- Elite, not a world boss: bots answer world bosses with a raid. Faction 7 (neutral): attacks nobody by itself, both sides can hit it.
-- 5012057: Garr's immunities (stun, fear, polymorph and the like).
DELETE FROM `creature_template` WHERE `entry` = @ENTRY;
INSERT INTO `creature_template` (`entry`, `name`, `subname`, `faction`, `speed_walk`, `speed_run`, `scale`, `Classification`, `BaseAttackTime`, `RangeAttackTime`, `unit_class`, `unit_flags2`, `type`, `RegenHealth`, `CreatureImmunitiesId`) VALUES
(@ENTRY, 'Tank Dummy', 'Hits like a raid boss', 7, 1, 1.14286, 1, 1, @SWING_MS, 2000, 1, 2048, 9, 1, 5012057);

-- StaticFlags1: NO_XP 0x2, NO_LOOT 0x4, UNKILLABLE 0x8, SESSILE 0x100 (rooted in place)
DELETE FROM `creature_template_difficulty` WHERE `Entry` = @ENTRY;
INSERT INTO `creature_template_difficulty` (`Entry`, `DifficultyID`, `HealthModifier`, `StaticFlags1`) VALUES (@ENTRY, 0, 10000, 0x10E);

-- 3019: the wooden post with sword and shield, as the Theramore Combat Dummy; half as big again
DELETE FROM `creature_template_model` WHERE `CreatureID` = @ENTRY;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`) VALUES (@ENTRY, 0, 3019, 1.5, 1);

-- Level, health and armor of a level 63 boss (3731 armor), health times 10000
DELETE FROM `creature_classic_level` WHERE `entry` = @ENTRY;
INSERT INTO `creature_classic_level` (`entry`, `level_min`, `level_max`) VALUES (@ENTRY, 63, 63);

DELETE FROM `creature_classic_stats` WHERE `entry` = @ENTRY;
INSERT INTO `creature_classic_stats` (`entry`, `health_multiplier`, `health_multiplier_forever`) VALUES (@ENTRY, 10000, 10000);

DELETE FROM `creature_classic_melee` WHERE `entry` = @ENTRY;
INSERT INTO `creature_classic_melee` (`entry`, `dmg_min`, `dmg_max`, `attack_ms`, `ranged_attack_ms`) VALUES (@ENTRY, @DMG_MIN, @DMG_MAX, @SWING_MS, 2000);

-- Heights are the terrain height from the server's map files
DELETE FROM `creature` WHERE `guid` IN (@GUID, @GUID + 1) AND `id` = @ENTRY;
INSERT INTO `creature` (`guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`) VALUES
(@GUID, @ENTRY, 0, -9122, 408, 93.21, 0, 60),
(@GUID + 1, @ENTRY, 1, 1357, -4344, 27.25, 0, 60);
