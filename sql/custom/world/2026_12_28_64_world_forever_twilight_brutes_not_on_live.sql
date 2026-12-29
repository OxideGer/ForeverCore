-- WoW Forever: three Twilight Brutes 261710 on the ground above the Twilight ritual cave (920019200, 920019204, 920019208, from
-- 2026_11_26_70) are not there on live: in 7 live capture sessions the creatures standing around these spots (Shadowmancers,
-- Neophytes, Raiders) were seen every time, but never a Brute. Live has its Brute down in the cave, which we already have
-- (48151220, same spot). No pool, spawn group, formation, path, addon or script uses these three. Safe to run again.
DELETE FROM `creature` WHERE `guid` IN (920019200,920019204,920019208) AND `id`=261710;
DELETE FROM `creature_addon` WHERE `guid` IN (920019200,920019204,920019208);
