-- Library books where live has them (Discord teran 12-23, RU books post: "Demons and You" in Desolace can't be found).
--
-- Mysterious Book 423898 (Desolace) sat at z 125.74, just above the terrain under the building, about 15 yd below the room it
-- belongs in (floor 139.52). 2026_12_19_67 had listed it as fine. Live data holds the spawns of four of the six
-- library book objects, with their exact spots:
--   423898 Mysterious Book  -331.36 1756.93 140.62  (live 2026-12-13, build 71346; on a table 1.1 yd above the floor)
--   423895 Scrolls          -5144.10 -1949.17 89.19 (live 2026-12-03 and 2026-12-05; ours was 2.5 yd off)
--   423899 Scrolls          -6549.59 -3491.08 292.68 (live 2026-12-08; height already right since 2026_12_19_67, 2.3 yd off)
--   423900 Waterlogged Book -2762.06 -3976.20 35.02 (live 2026-12-01; ours was 2 yd off and 0.3 yd high)
-- Manual 423896 (Alterac, put on its floor by 2026_12_19_67) and Scrolls 423897 have no live data and stay as they are.
UPDATE `gameobject` SET `position_x` = -331.36, `position_y` = 1756.93, `position_z` = 140.62 WHERE `id` = 423898 AND ABS(`position_x` + 333.37) < 3 AND ABS(`position_y` - 1756.13) < 3;
UPDATE `gameobject` SET `position_x` = -5144.10, `position_y` = -1949.17, `position_z` = 89.19 WHERE `id` = 423895 AND ABS(`position_x` + 5142.93) < 3 AND ABS(`position_y` + 1946.93) < 3;
UPDATE `gameobject` SET `position_x` = -6549.59, `position_y` = -3491.08, `position_z` = 292.68 WHERE `id` = 423899 AND ABS(`position_x` + 6551.26) < 3 AND ABS(`position_y` + 3489.58) < 3;
UPDATE `gameobject` SET `position_x` = -2762.06, `position_y` = -3976.20, `position_z` = 35.02 WHERE `id` = 423900 AND ABS(`position_x` + 2761.33) < 3 AND ABS(`position_y` + 3978.00) < 3;
-- Each row is found by its entry within 3 yd of the old spot (the 423899 guid may differ between databases). Safe to run again.
