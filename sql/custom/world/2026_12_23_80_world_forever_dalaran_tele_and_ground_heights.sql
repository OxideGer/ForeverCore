-- Dalaran (map 0), ForeverCore #523.
-- 1) `.tele dalaran` went to the Northrend city (map 571). It now goes to the street of the Forever city, next to Applebough
--    (spawn 21200033, live capture build 70170, z 92.12).
-- 2) Nine creatures stood on the terrain under the city. Their x and y come from 2026_11_05_99 and 2026_11_02_29 without a height
--    from live (VerifiedBuild 0), so they were put on the lowest floor. They move up to the first floor of the city above that
--    spot. INFERRED: the heights are read from the navmesh (mmaps of map 0), which agrees within about 1.2 yards with four captured
--    spawns there (21200033, 21200035, 21200038, 48176015). Image of Archmage Modera (26912700) is outside
--    the city, on the ground, and stays.
-- Safe to run again.
UPDATE `game_tele` SET `map` = 0, `position_x` = 272, `position_y` = 380, `position_z` = 92.6, `orientation` = 1.64 WHERE `id` = 1398 AND `name` = 'Dalaran';

UPDATE `creature` SET `position_z` = 100.8 WHERE `guid` = 3245400 AND `id` = 32454 AND `position_z` < 60;    -- Dalaran Citizen
UPDATE `creature` SET `position_z` = 99.4 WHERE `guid` = 3266900 AND `id` = 32669 AND `position_z` < 60;     -- Colin
UPDATE `creature` SET `position_z` = 90.4 WHERE `guid` = 27467600 AND `id` = 274676 AND `position_z` < 60;   -- Tailypo
UPDATE `creature` SET `position_z` = 91.1 WHERE `guid` = 25253200 AND `id` = 252532 AND `position_z` < 60;   -- Princess Nana
UPDATE `creature` SET `position_z` = 92.9 WHERE `guid` = 25253700 AND `id` = 252537 AND `position_z` < 60;   -- Misifus
UPDATE `creature` SET `position_z` = 103.0 WHERE `guid` = 25627300 AND `id` = 256273 AND `position_z` < 60;  -- Sairuh Maryla
UPDATE `creature` SET `position_z` = 90.5 WHERE `guid` = 26876100 AND `id` = 268761 AND `position_z` < 60;   -- Randal
UPDATE `creature` SET `position_z` = 90.4 WHERE `guid` = 27478600 AND `id` = 274786 AND `position_z` < 60;   -- Pollero Rene
UPDATE `creature` SET `position_z` = 128.9 WHERE `guid` = 9200837 AND `id` = 265675 AND `position_z` < 60;   -- High Order Mage
