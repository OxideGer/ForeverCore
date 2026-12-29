-- Ruins of Ahn'Qiraj: remove base-database spawns that VMaNGOS does not have and that break two fights. Safe to run again.
-- 1. Buru Egg 15514 x6 (guids 1551400-1551405): Buru summons his own six eggs on every reset (classic_boss_buru), so these made
--    twelve, and the extra six were not his to track or respawn.
-- 2. Ossirian Crystal Trigger 15590 x11 (guids 1559000-1559010): they stand on the crystal spots, and a crystal counts as used while
--    a trigger is within 5 yd (classic_ossirian_crystal), so the crystals did nothing and Ossirian kept Strength of Ossirian.
--    The script summons its own trigger for 8 s when a crystal is used.
DELETE FROM `creature` WHERE `map` = 509 AND `id` = 15514 AND `guid` BETWEEN 1551400 AND 1551405;
DELETE FROM `creature` WHERE `map` = 509 AND `id` = 15590 AND `guid` BETWEEN 1559000 AND 1559010;
