-- Open-world spawns that batch 6 now places twice (found by the batch 6 combined check, 12-25).
--
-- 1. Deepscar Yeti 274259, Winterspring Deepscar caves: ow-1225 (world 2026_12_26_38) spawns the 5 live spots on the
--    lowest cave floor (guids 48198317-48198321). Our 3 older spots 27425900-27425902 (heights inferred in owc-1225c)
--    stand on the same x/y, one of them exactly on 48198320, so 8 yetis stood where live shows 5.
--    Removed only while all 5 live spots are there, so nothing changes on a world without ow-1225.
-- 2. Twilight Forgemaster 258032 and Gul'gash 259758: spawned by owc-1225i (48204001, 48204003, batch 5) and again by
--    rares-1225 (48198200, 48198201, world 2026_12_26_37, with loot and Gul'gash's walk from the same capture).
--    Ours are removed while rares-1225's are there. Mosh'gra 259801 (48204002) is not in rares-1225 and stays.
DELETE FROM `creature`
WHERE `guid` IN (27425900, 27425901, 27425902) AND `id` = 274259
  AND 5 = (SELECT `n` FROM (SELECT COUNT(*) AS `n` FROM `creature` WHERE `guid` BETWEEN 48198317 AND 48198321 AND `id` = 274259) AS `t`);

DELETE FROM `creature_addon`
WHERE `guid` = 48204003
  AND 1 = (SELECT `n` FROM (SELECT COUNT(*) AS `n` FROM `creature` WHERE `guid` = 48198201 AND `id` = 259758) AS `t`);
DELETE FROM `waypoint_path_node`
WHERE `PathId` = 48204020
  AND 1 = (SELECT `n` FROM (SELECT COUNT(*) AS `n` FROM `creature` WHERE `guid` = 48198201 AND `id` = 259758) AS `t`);
DELETE FROM `waypoint_path`
WHERE `PathId` = 48204020
  AND 1 = (SELECT `n` FROM (SELECT COUNT(*) AS `n` FROM `creature` WHERE `guid` = 48198201 AND `id` = 259758) AS `t`);
DELETE FROM `creature`
WHERE `guid` = 48204003 AND `id` = 259758
  AND 1 = (SELECT `n` FROM (SELECT COUNT(*) AS `n` FROM `creature` WHERE `guid` = 48198201 AND `id` = 259758) AS `t`);
DELETE FROM `creature`
WHERE `guid` = 48204001 AND `id` = 258032
  AND 1 = (SELECT `n` FROM (SELECT COUNT(*) AS `n` FROM `creature` WHERE `guid` = 48198200 AND `id` = 258032) AS `t`);
