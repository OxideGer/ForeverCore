-- WoW Forever: rows of ours that the world server skips at start (DBErrors.log of 25 Dec, batch 2 start). Safe to run again.

-- 1. Blackfathom Deeps, Altar of the Deeps: the live button 94485 (spawn 46130100, live data of 21 Nov) was added with
--    difficulty 0, which a dungeon map does not have, so it was never spawned ("unsupported difficulty 0 for map 48") and the
--    altar teleport (8735) was missing. Every other Blackfathom Deeps object of ours uses difficulty 1 (Normal).
UPDATE `gameobject` SET `spawnDifficulties` = '1' WHERE `guid` = 46130100 AND `id` = 94485 AND `map` = 48;

-- 2. Sentinel Lynessa Duskblossom: the Escaping Ban'ethil escort (2026_12_21_57) replaced her three old spots 27574400-27574402
--    with one spawn and an entry script, but left their pool 1302288 and their per-spawn scripts behind. Both are skipped at start.
DELETE FROM `pool_members` WHERE `type` = 0 AND `spawnId` IN (27574400,27574401,27574402) AND `poolSpawnId` = 1302288;
DELETE FROM `pool_template` WHERE `entry` = 1302288 AND NOT EXISTS (SELECT 1 FROM `pool_members` WHERE `poolSpawnId` = 1302288);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-27574400,-27574401,-27574402) AND `source_type` = 0;

-- 3. Six spawns marked random movement with a wander distance of 0; the server already turns them into standing spawns.
--    Same in game, one warning less each.
UPDATE `creature` SET `MovementType` = 0
WHERE `guid` IN (43000216,43000251,43000390,43000391,43000402,43000425) AND `MovementType` = 1 AND `wander_distance` = 0;
