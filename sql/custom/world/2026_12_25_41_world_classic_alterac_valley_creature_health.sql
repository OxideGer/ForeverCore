-- Alterac Valley: 30% more health for every creature there (Blizzard's changes of November 25 2026, "Damage and health are increased for
-- all enemy creatures"). Official realm, December 11 2026: health = the Forever curve x the vanilla multiplier x 1.3 for all 60 kinds of
-- creature in live data, level 50 to 63 (Stormpike Defender 2134, captains 233760, Vanndar 309550 without his buff). Only creatures
-- that stand in Alterac Valley and nowhere else, and the two world bosses the battle summons. Safe to run again.
UPDATE `creature_classic_stats` s
JOIN (SELECT `id` FROM `creature` GROUP BY `id` HAVING SUM(`map` <> 30) = 0) av ON av.`id` = s.`entry`
SET s.`health_multiplier_forever` = s.`health_multiplier` * 1.3;
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = `health_multiplier` * 1.3 WHERE `entry` IN (13256, 13419); -- Lokholar, Ivus
