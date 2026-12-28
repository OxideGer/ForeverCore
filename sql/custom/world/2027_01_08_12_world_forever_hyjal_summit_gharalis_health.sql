-- Hyjal Summit: Gharalis the Abyssal 250075 gets his live health.
-- He still had the guess of 10 December (world 2026_12_10_92: multiplier 400, 1.33 million), 2.2 times live. Live: health modifier 126
-- (Efficient Games, https://efficient.games, CC BY 4.0, build 71619) = 602 thousand; the world first video shows 600.1K
-- (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=3390). He gets up at full health each time the raid misses Kathris's spirit, so the
-- fight took far too long. 180.6 * 3331 (level 63 base health) = 602 thousand. Safe to run again (absolute value).
UPDATE `creature_classic_stats` SET `health_multiplier` = 180.6 WHERE `entry` = 250075;
