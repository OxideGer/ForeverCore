-- 96241 Talkin' bout Toxins, Mon: the four Gnawed Corpses (264096) lie dead (stand state 7, 2026_12_20_16) but kept the
-- 5-yard random walk of their 2026_11_05_99 spawns, so they slid about on the ground and the Toxin Extractor (1291549, a
-- 5-yard nearby-entry dummy) found none within its range. A corpse does not walk: they stay on their spawn spot.
UPDATE `creature` SET `wander_distance`=0, `MovementType`=0 WHERE `id`=264096 AND `guid` BETWEEN 26409600 AND 26409603;
