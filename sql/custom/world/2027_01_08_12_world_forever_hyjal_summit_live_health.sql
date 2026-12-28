-- Hyjal Summit: Gharalis the Abyssal 250075 and Ala'ro 250073 get their live health (health modifiers from Efficient Games,
-- https://efficient.games, CC BY 4.0, build 71619; health = modifier * 4775), and players can heal Ala'ro. Safe to run again.
-- Both have unit class 2: level 63 base health 2665.

-- 1. Gharalis still had the guess of 10 December (world 2026_12_10_92: multiplier 400 = 1.07 million), 1.8 times live. Live: modifier 126 =
-- 602 thousand; the world first video shows 600.1K (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=3390). He gets up at full health each
-- time the raid misses Kathris's spirit.
UPDATE `creature_classic_stats` SET `health_multiplier` = 225.9 WHERE `entry` = 250075;

-- 2. Ala'ro has to be healed to full before Elder Minderel fights. She had 320 thousand, a guess. Modifier 55.2 = 264 thousand. The world
-- first video, recorded before that build, shows about 360 thousand (342.4K at 95%, second 7470); the newer data is used, as for the trash of
-- 2027_01_08_08.
UPDATE `creature_classic_stats` SET `health_multiplier` = 99.1 WHERE `entry` = 250073;

-- 3. No player could heal her (SPELL_FAILED_BAD_TARGETS): a creature needs CREATURE_TYPE_FLAG_CAN_ASSIST 0x1000 for it. With
-- CREATURE_TYPE_FLAG_TREAT_AS_RAID_UNIT 0x4000000 raid heals reach her too, as Valithria Dreamwalker 36789 has both.
UPDATE `creature_template_difficulty` SET `TypeFlags` = `TypeFlags` | 0x4001000 WHERE `Entry` = 250073;

-- 4. Debilitate of the Druids of the Talon on Ala'ro: script with the damage DBM's numbers point to (see the script).
DELETE FROM `spell_script_names` WHERE `spell_id` = 1307882;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1307882,'classic_spell_hyjal_debilitate_alaro');

-- 5. The adds of Elder Minderel had the health of the trash they were copied from (world 2026_12_17_87, INFERRED there), up to 12 times
-- live, so every wave stayed alive until the raid was overrun. Read in the world first video (seconds 7140-7630): level 62, Blackthorne
-- Sentinel 8.8K, Druid of the Talon 18.5K, Druid of the Claw 46.2K.
UPDATE `creature_template_difficulty` SET `HealthModifier` = 1.9 WHERE `Entry` = 270731;
UPDATE `creature_template_difficulty` SET `HealthModifier` = 4 WHERE `Entry` = 270764;
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10 WHERE `Entry` = 270765;
UPDATE `creature_classic_level` SET `level_min` = 62, `level_max` = 62 WHERE `entry` IN (270731,270764,270765);
