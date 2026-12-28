-- Hyjal Summit: Gharalis the Abyssal 250075 and Ala'ro 250073 get their live health (health modifiers from Efficient Games,
-- https://efficient.games, CC BY 4.0, build 71619; health = modifier * 4775). Safe to run again (absolute values).

-- 1. Gharalis still had the guess of 10 December (world 2026_12_10_92: multiplier 400, 1.33 million), 2.2 times live. Live: modifier 126 =
-- 602 thousand; the world first video shows 600.1K (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=3390). He gets up at full health each
-- time the raid misses Kathris's spirit, so the fight took far too long. 180.6 * 3331 (level 63 base health) = 602 thousand.
UPDATE `creature_classic_stats` SET `health_multiplier` = 180.6 WHERE `entry` = 250075;

-- 2. Ala'ro has to be healed from a quarter to full health before Elder Minderel fights. She had 400 thousand, a guess.
-- Modifier 55.2 = 264 thousand. The world first video, recorded before that build, shows about 360 thousand (342.4K at 95%, second 7470);
-- the newer data is used, as for the trash of 2027_01_08_08.
UPDATE `creature_classic_stats` SET `health_multiplier` = 79.2 WHERE `entry` = 250073;
