-- Open-world creatures as live, part 2 (12-25): groups that pull together, patrols, camp counts, standing spots.
-- Positions, routes and pauses come from 35 live sessions (1-16 Dec 2026). Safe to run again.
-- Groups that pull together, from VMaNGOS 1.12 creature_groups (GPL-2.0, vmangos/core world DB 2021-06-14; our classic spawn
-- guid = VMaNGOS guid + 20,000,000, same entry). 30 members of 12 open-world groups had no group here: the elemental
-- invasion bosses' invaders, Princess Tempestria's Watery Invaders, the Call to Arms emissary pairs in the capitals,
-- Achellios' two Galak Packhounds, Twilight Marauder Morna's third guard and the Expeditionary Mountaineer/Priest pairs
-- in Dun Morogh. Groups that walk together in VMaNGOS (formation move, members standing) follow the leader
-- (groupAI 515); the rest only aggro together (groupAI 3) and keep their own wandering. Angles in degrees.
DELETE FROM `creature_formations` WHERE `memberGUID` IN (20021678, 20021679, 20054001, 20054003, 20058000, 20058032, 20058033, 20058034, 20058100, 20058130, 20058131, 20058132, 20058300, 20058313, 20058314, 20058315, 20190496, 20190497, 20190498, 20190499, 20190500, 20190501, 20190512, 20190513, 20190514, 20190515, 20190516, 20190517, 20190520, 20190521, 20190522, 20190523, 20190524, 20190525, 20190532, 20190533, 20190548, 20190549, 20190556, 20190557, 20301237, 20301305, 20301306, 20301307, 20301308, 20301309, 20301770, 20301771);
INSERT INTO `creature_formations` (`leaderGUID`, `memberGUID`, `dist`, `angle`, `groupAI`, `point_1`, `point_2`) VALUES
(20054001, 20054001, 0, 0, 3, 0, 0),
(20058000, 20058000, 0, 0, 3, 0, 0),
(20058100, 20058100, 0, 0, 3, 0, 0),
(20058300, 20058300, 0, 0, 3, 0, 0),
(20190496, 20190496, 0, 0, 515, 0, 0),
(20190498, 20190498, 0, 0, 515, 0, 0),
(20190500, 20190500, 0, 0, 515, 0, 0),
(20190512, 20190512, 0, 0, 515, 0, 0),
(20190514, 20190514, 0, 0, 515, 0, 0),
(20190516, 20190516, 0, 0, 515, 0, 0),
(20190520, 20190520, 0, 0, 515, 0, 0),
(20190522, 20190522, 0, 0, 515, 0, 0),
(20190524, 20190524, 0, 0, 515, 0, 0),
(20190532, 20190532, 0, 0, 515, 0, 0),
(20190548, 20190548, 0, 0, 515, 0, 0),
(20190556, 20190556, 0, 0, 515, 0, 0),
(20301305, 20301305, 0, 0, 515, 0, 0),
(20301771, 20301771, 0, 0, 3, 0, 0),
(20021388, 20021678, 6.00, 0.00, 515, 0, 0),
(20021388, 20021679, 3.00, 270.00, 515, 0, 0),
(20043201, 20301237, 5.20, 179.91, 515, 0, 0),
(20054001, 20054003, 0.00, 0.00, 3, 0, 0),
(20058000, 20058032, 0.00, 0.00, 3, 0, 0),
(20058000, 20058033, 0.00, 0.00, 3, 0, 0),
(20058000, 20058034, 0.00, 0.00, 3, 0, 0),
(20058100, 20058130, 0.00, 0.00, 3, 0, 0),
(20058100, 20058131, 0.00, 0.00, 3, 0, 0),
(20058100, 20058132, 0.00, 0.00, 3, 0, 0),
(20058300, 20058313, 0.00, 0.00, 3, 0, 0),
(20058300, 20058314, 0.00, 0.00, 3, 0, 0),
(20058300, 20058315, 0.00, 0.00, 3, 0, 0),
(20190496, 20190497, 3.00, 0.00, 515, 0, 0),
(20190498, 20190499, 3.00, 0.00, 515, 0, 0),
(20190500, 20190501, 3.00, 0.00, 515, 0, 0),
(20190512, 20190513, 3.00, 0.00, 515, 0, 0),
(20190514, 20190515, 3.00, 0.00, 515, 0, 0),
(20190516, 20190517, 3.00, 0.00, 515, 0, 0),
(20190520, 20190521, 3.00, 0.00, 515, 0, 0),
(20190522, 20190523, 3.00, 0.00, 515, 0, 0),
(20190524, 20190525, 3.00, 0.00, 515, 0, 0),
(20190532, 20190533, 3.00, 0.00, 515, 0, 0),
(20190548, 20190549, 3.00, 0.00, 515, 0, 0),
(20190556, 20190557, 3.00, 0.00, 515, 0, 0),
(20301305, 20301306, 8.82, 275.51, 515, 0, 0),
(20301305, 20301307, 7.06, 87.87, 515, 0, 0),
(20301305, 20301308, 8.93, 3.72, 515, 0, 0),
(20301305, 20301309, 8.90, 182.94, 515, 0, 0),
(20301771, 20301770, 0.00, 0.00, 3, 0, 0);

-- Patrols as live (live sessions 1-16 Dec 2026): these walk a fixed route live but stood still here. Nodes are the live
-- destinations in order; Delay = median live pause at that node (ms). The spawn sits on the route start.
DELETE FROM `waypoint_path` WHERE `PathId` IN (48204030, 48204031, 48204032, 48204033, 48204034);
DELETE FROM `waypoint_path_node` WHERE `PathId` IN (48204030, 48204031, 48204032, 48204033, 48204034);
INSERT INTO `waypoint_path` (`PathId`, `MoveType`, `Flags`, `Velocity`, `Comment`) VALUES
(48204030, 0, 0, NULL, 'Corbett Schneider, Stormwind trade district loop (live)'),
(48204031, 0, 0, NULL, 'Sentry Drevan, Farholde road (live)'),
(48204032, 0, 0, NULL, 'Sentry Wolthrup, Farholde wall (live)'),
(48204033, 0, 0, NULL, 'Sandra Bartan, Dalaran square (live)'),
(48204034, 0, 0, NULL, 'Afsaneh Asrar, Dalaran upper ring (live)');
-- Corbett Schneider, Stormwind trade district loop: 54 nodes, 625 yd a lap, 19 sessions; spawn was 87.4 yd from the route start (height -5.3).
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(48204030, 0, -8828.89, 622.52, 94.01, NULL, 0),
(48204030, 1, -8840.16, 612.72, 92.98, NULL, 0),
(48204030, 2, -8847.14, 604.38, 92.44, NULL, 0),
(48204030, 3, -8852.72, 595.45, 92.54, NULL, 0),
(48204030, 4, -8863.15, 582.97, 93.61, NULL, 0),
(48204030, 5, -8852.89, 572.99, 94.80, NULL, 15000),
(48204030, 6, -8859.68, 580.58, 94.67, NULL, 0),
(48204030, 7, -8861.16, 583.52, 93.66, NULL, 0),
(48204030, 8, -8859.56, 586.50, 93.26, NULL, 0),
(48204030, 9, -8846.18, 599.44, 92.85, NULL, 0),
(48204030, 10, -8837.18, 617.14, 93.09, NULL, 0),
(48204030, 11, -8845.29, 644.36, 96.36, NULL, 0),
(48204030, 12, -8849.15, 651.58, 96.55, NULL, 0),
(48204030, 13, -8851.61, 661.08, 97.13, NULL, 0),
(48204030, 14, -8845.61, 665.97, 97.67, NULL, 0),
(48204030, 15, -8837.40, 671.14, 98.27, NULL, 0),
(48204030, 16, -8825.11, 679.12, 97.52, NULL, 0),
(48204030, 17, -8830.59, 690.74, 97.39, NULL, 0),
(48204030, 18, -8841.90, 715.21, 97.63, NULL, 0),
(48204030, 19, -8842.83, 723.28, 97.28, NULL, 0),
(48204030, 20, -8834.74, 728.97, 97.88, NULL, 0),
(48204030, 21, -8819.05, 738.30, 98.06, NULL, 0),
(48204030, 22, -8803.79, 745.31, 97.60, NULL, 0),
(48204030, 23, -8787.08, 745.69, 98.57, NULL, 0),
(48204030, 24, -8773.18, 740.57, 99.43, NULL, 0),
(48204030, 25, -8764.43, 735.38, 98.86, NULL, 0),
(48204030, 26, -8757.78, 726.12, 98.30, NULL, 0),
(48204030, 27, -8754.10, 724.63, 98.13, NULL, 0),
(48204030, 28, -8749.65, 718.21, 98.05, NULL, 0),
(48204030, 29, -8741.54, 707.21, 98.60, NULL, 0),
(48204030, 30, -8738.54, 702.14, 98.72, NULL, 0),
(48204030, 31, -8738.86, 698.34, 98.78, NULL, 0),
(48204030, 32, -8744.42, 693.81, 99.44, NULL, 0),
(48204030, 33, -8752.06, 687.86, 100.45, NULL, 0),
(48204030, 34, -8762.08, 680.54, 101.78, NULL, 0),
(48204030, 35, -8772.76, 671.89, 103.18, NULL, 0),
(48204030, 36, -8767.88, 657.76, 103.60, NULL, 0),
(48204030, 37, -8761.15, 647.22, 104.02, NULL, 0),
(48204030, 38, -8759.45, 638.89, 103.52, NULL, 0),
(48204030, 39, -8758.04, 628.08, 102.20, NULL, 0),
(48204030, 40, -8761.17, 620.69, 100.12, NULL, 0),
(48204030, 41, -8767.15, 612.28, 97.50, NULL, 0),
(48204030, 42, -8777.32, 603.80, 97.34, NULL, 0),
(48204030, 43, -8793.57, 591.52, 97.72, NULL, 0),
(48204030, 44, -8798.20, 590.02, 97.48, NULL, 0),
(48204030, 45, -8803.46, 592.61, 97.35, NULL, 0),
(48204030, 46, -8808.24, 598.10, 97.05, NULL, 0),
(48204030, 47, -8813.24, 605.86, 96.18, NULL, 0),
(48204030, 48, -8819.14, 613.82, 95.23, NULL, 0),
(48204030, 49, -8821.69, 620.98, 94.40, NULL, 0),
(48204030, 50, -8820.77, 625.85, 93.99, NULL, 0),
(48204030, 51, -8816.41, 628.67, 94.21, NULL, 0),
(48204030, 52, -8809.80, 631.78, 94.39, NULL, 0),
(48204030, 53, -8801.11, 634.48, 94.39, NULL, 0);
UPDATE `creature` SET `position_x`=-8801.11, `position_y`=634.48, `position_z`=94.39, `orientation`=3.548, `MovementType`=2, `wander_distance`=0 WHERE `guid`=48166048 AND `id`=1433;
INSERT INTO `creature_addon` (`guid`, `PathId`) VALUES (48166048, 48204030) ON DUPLICATE KEY UPDATE `PathId`=48204030;
-- Sentry Drevan, Farholde road: 2 nodes, 138 yd a lap, 9 sessions; spawn was 7.4 yd from the route start (height -0.0).
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(48204031, 0, -9134.08, -4943.96, 36.26, NULL, 7000),
(48204031, 1, -9087.22, -4893.08, 24.81, NULL, 8000);
UPDATE `creature` SET `position_x`=-9087.22, `position_y`=-4893.08, `position_z`=24.81, `orientation`=3.968, `MovementType`=2, `wander_distance`=0 WHERE `guid`=26006800 AND `id`=260068;
INSERT INTO `creature_addon` (`guid`, `PathId`) VALUES (26006800, 48204031) ON DUPLICATE KEY UPDATE `PathId`=48204031;
-- Sentry Wolthrup, Farholde wall: 2 nodes, 123 yd a lap, 6 sessions; spawn was 62.2 yd from the route start (height +19.4).
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(48204032, 0, -9161.02, -5125.22, 60.84, NULL, 13000),
(48204032, 1, -9205.37, -5082.86, 60.83, NULL, 15000);
UPDATE `creature` SET `position_x`=-9205.37, `position_y`=-5082.86, `position_z`=60.83, `orientation`=5.521, `MovementType`=2, `wander_distance`=0 WHERE `guid`=26007900 AND `id`=260079;
INSERT INTO `creature_addon` (`guid`, `PathId`) VALUES (26007900, 48204032) ON DUPLICATE KEY UPDATE `PathId`=48204032;
-- Sandra Bartan, Dalaran square: 4 nodes, 65 yd a lap, 3 sessions; spawn was 13.1 yd from the route start (height -0.0).
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(48204033, 0, 262.49, 284.83, 96.22, NULL, 8000),
(48204033, 1, 282.78, 280.68, 96.22, NULL, 20000),
(48204033, 2, 272.76, 269.07, 96.22, NULL, 7000),
(48204033, 3, 257.42, 272.70, 96.22, NULL, 7000);
UPDATE `creature` SET `position_x`=257.42, `position_y`=272.70, `position_z`=96.22, `orientation`=1.175, `MovementType`=2, `wander_distance`=0 WHERE `guid`=3240300 AND `id`=32403;
INSERT INTO `creature_addon` (`guid`, `PathId`) VALUES (3240300, 48204033) ON DUPLICATE KEY UPDATE `PathId`=48204033;
-- Afsaneh Asrar, Dalaran upper ring: 4 nodes, 68 yd a lap, 3 sessions; spawn was 18.3 yd from the route start (height +9.6).
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(48204034, 0, 261.55, 285.13, 107.11, NULL, 25000),
(48204034, 1, 261.09, 263.62, 107.13, NULL, 10000),
(48204034, 2, 275.06, 261.97, 107.08, NULL, 27000),
(48204034, 3, 269.98, 285.61, 107.11, NULL, 12000);
UPDATE `creature` SET `position_x`=269.98, `position_y`=285.61, `position_z`=107.11, `orientation`=3.199, `MovementType`=2, `wander_distance`=0 WHERE `guid`=3241100 AND `id`=32411;
INSERT INTO `creature_addon` (`guid`, `PathId`) VALUES (3241100, 48204034) ON DUPLICATE KEY UPDATE `PathId`=48204034;

-- Spots as live (live sessions 1-16 Dec 2026): standing NPCs on the wrong spot, guessed camp spots, and NPCs that walk or
-- wander here but stand still live. Each move is guarded on the old position.
-- Brown Horse: live in the Southshore stable pen (6 sessions); ours stood on the Forever horse 276788
UPDATE `creature` SET `position_x`=-915.03, `position_y`=-571.74, `position_z`=3.71, `orientation`=5.91 WHERE `guid`=20014805 AND `id`=12376 AND ABS(`position_x`-(-786.32))<0.5 AND ABS(`position_y`-(-607.03))<0.5;
-- Pinto: same pen (6 sessions); ours stood on the Forever Pinto 276789
UPDATE `creature` SET `position_x`=-913.39, `position_y`=-566.60, `position_z`=4.24, `orientation`=3.03 WHERE `guid`=20014803 AND `id`=5405 AND ABS(`position_x`-(-779.29))<0.5 AND ABS(`position_y`-(-610.00))<0.5;
-- First Mate Snellig (3 sessions), 13 yd
UPDATE `creature` SET `position_x`=-2974.51, `position_y`=-971.51, `position_z`=-6.67, `orientation`=1.48 WHERE `guid`=20010044 AND `id`=1159 AND ABS(`position_x`-(-2979.71))<0.5 AND ABS(`position_y`-(-959.73))<0.5;
-- Avala (3 sessions), 76 yd and 17 yd up; stands live
UPDATE `creature` SET `position_x`=-5257.88, `position_y`=-1071.27, `position_z`=405.75, `orientation`=1.23, `MovementType`=0, `wander_distance`=0 WHERE `guid`=27600900 AND `id`=276009 AND ABS(`position_x`-(-5308.62))<0.5 AND ABS(`position_y`-(-1015.02))<0.5;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid`=27600900;
-- Scout Bolain (10 sessions), 12 yd
UPDATE `creature` SET `position_x`=-8657.87, `position_y`=-3036.64, `position_z`=204.54, `orientation`=4.61 WHERE `guid`=26002600 AND `id`=260026 AND ABS(`position_x`-(-8665.33))<0.5 AND ABS(`position_y`-(-3045.97))<0.5;
-- Executioner Morg (4 sessions), 60 yd
UPDATE `creature` SET `position_x`=-7811.57, `position_y`=-3344.02, `position_z`=179.59, `orientation`=0.65 WHERE `guid`=920002002 AND `id`=256891 AND ABS(`position_x`-(-7759.68))<0.5 AND ABS(`position_y`-(-3313.20))<0.5;
-- Snargl (6 sessions), 47 yd; stands live
UPDATE `creature` SET `position_x`=-8836.72, `position_y`=-2671.59, `position_z`=201.42, `orientation`=5.66, `MovementType`=0, `wander_distance`=0 WHERE `guid`=47221029 AND `id`=255906 AND ABS(`position_x`-(-8789.30))<0.5 AND ABS(`position_y`-(-2671.20))<0.5;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid`=47221029;
-- Brother Lowley among the cots (6 sessions), 9 yd
UPDATE `creature` SET `position_x`=-9020.19, `position_y`=-5070.51, `position_z`=41.00, `orientation`=4.69 WHERE `guid`=26361300 AND `id`=263613 AND ABS(`position_x`-(-9014.53))<0.5 AND ABS(`position_y`-(-5063.57))<0.5;
-- Pack Mule (11 sessions), 11 yd
UPDATE `creature` SET `position_x`=-9615.68, `position_y`=-1877.60, `position_z`=58.73, `orientation`=0.60 WHERE `guid`=25639300 AND `id`=256393 AND ABS(`position_x`-(-9605.92))<0.5 AND ABS(`position_y`-(-1872.28))<0.5;
-- Pack Mule (11 sessions), 5 yd
UPDATE `creature` SET `position_x`=-9598.34, `position_y`=-1887.39, `position_z`=59.34, `orientation`=1.56 WHERE `guid`=25639301 AND `id`=256393 AND ABS(`position_x`-(-9603.02))<0.5 AND ABS(`position_y`-(-1889.65))<0.5;
-- Iron Kingsguard ring: 12 guards stand live (6 sessions each), ours had 8 on guessed spots
UPDATE `creature` SET `position_x`=-4854.64, `position_y`=-1010.24, `position_z`=502.27, `orientation`=4.82 WHERE `guid`=27478100 AND `id`=274781 AND ABS(`position_x`-(-4858.42))<0.5 AND ABS(`position_y`-(-1015.78))<0.5;
-- Iron Kingsguard
UPDATE `creature` SET `position_x`=-4838.84, `position_y`=-1018.82, `position_z`=502.19, `orientation`=4.17 WHERE `guid`=27478101 AND `id`=274781 AND ABS(`position_x`-(-4840.43))<0.5 AND ABS(`position_y`-(-1021.93))<0.5;
-- Iron Kingsguard
UPDATE `creature` SET `position_x`=-4833.88, `position_y`=-1035.62, `position_z`=502.19, `orientation`=3.39 WHERE `guid`=27478102 AND `id`=274781 AND ABS(`position_x`-(-4840.43))<0.5 AND ABS(`position_y`-(-1037.75))<0.5;
-- Iron Kingsguard
UPDATE `creature` SET `position_x`=-4878.57, `position_y`=-1040.00, `position_z`=502.27, `orientation`=0.25 WHERE `guid`=27478103 AND `id`=274781 AND ABS(`position_x`-(-4874.20))<0.5 AND ABS(`position_y`-(-1039.33))<0.5;
-- Iron Kingsguard
UPDATE `creature` SET `position_x`=-4859.06, `position_y`=-1056.06, `position_z`=502.19, `orientation`=1.15 WHERE `guid`=27478104 AND `id`=274781 AND ABS(`position_x`-(-4858.37))<0.5 AND ABS(`position_y`-(-1051.98))<0.5;
-- Iron Kingsguard (wandered here, stands live)
UPDATE `creature` SET `position_x`=-4826.26, `position_y`=-1064.85, `position_z`=502.21, `orientation`=5.48, `MovementType`=0, `wander_distance`=0 WHERE `guid`=27478105 AND `id`=274781 AND ABS(`position_x`-(-4824.60))<0.5 AND ABS(`position_y`-(-1066.21))<0.5;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid`=27478105;
-- Iron Kingsguard
UPDATE `creature` SET `position_x`=-4832.27, `position_y`=-1069.64, `position_z`=502.21, `orientation`=5.41 WHERE `guid`=27478106 AND `id`=274781 AND ABS(`position_x`-(-4840.43))<0.5 AND ABS(`position_y`-(-1064.63))<0.5;
-- Shady Smuggler (4 sessions), 12 yd
UPDATE `creature` SET `position_x`=-8189.48, `position_y`=-5591.68, `position_z`=4.75, `orientation`=5.43 WHERE `guid`=26056900 AND `id`=260569 AND ABS(`position_x`-(-8178.27))<0.5 AND ABS(`position_y`-(-5595.66))<0.5;
-- Shady Smuggler (4 sessions), 12 yd
UPDATE `creature` SET `position_x`=-8163.79, `position_y`=-5595.21, `position_z`=4.12, `orientation`=5.86 WHERE `guid`=26056901 AND `id`=260569 AND ABS(`position_x`-(-8160.93))<0.5 AND ABS(`position_y`-(-5606.77))<0.5;
-- Shady Smuggler (4 sessions), 4 yd
UPDATE `creature` SET `position_x`=-8111.78, `position_y`=-5628.12, `position_z`=3.82, `orientation`=4.41 WHERE `guid`=26056902 AND `id`=260569 AND ABS(`position_x`-(-8115.67))<0.5 AND ABS(`position_y`-(-5626.17))<0.5;
-- Shady Smuggler (5 sessions), 4 yd
UPDATE `creature` SET `position_x`=-8246.76, `position_y`=-5727.00, `position_z`=5.79, `orientation`=4.41 WHERE `guid`=26056903 AND `id`=260569 AND ABS(`position_x`-(-8245.00))<0.5 AND ABS(`position_y`-(-5723.17))<0.5;
-- Shady Smuggler: stood 1.7 yd from 48165179 (one live smuggler there); live has one at this spot (5 sessions)
UPDATE `creature` SET `position_x`=-8238.51, `position_y`=-5709.83, `position_z`=3.65, `orientation`=1.01 WHERE `guid`=48165178 AND `id`=260569 AND ABS(`position_x`-(-8134.62))<0.5 AND ABS(`position_y`-(-5768.54))<0.5;
-- Steamwheedle Bruiser: walked a path here, stands live (3 sessions)
UPDATE `creature` SET `position_x`=2062.18, `position_y`=263.48, `position_z`=97.45, `orientation`=3.02, `MovementType`=0, `wander_distance`=0 WHERE `guid`=20038248 AND `id`=16096 AND ABS(`position_x`-(2057.77))<0.5 AND ABS(`position_y`-(241.07))<0.5;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid`=20038248;
-- Guard Parker: walked a path with a 300 s stop here; live stands on this spot in all 19 sightings over 11 sessions
UPDATE `creature` SET `position_x`=-9606.83, `position_y`=-1906.39, `position_z`=61.19, `orientation`=2.75, `MovementType`=0, `wander_distance`=0 WHERE `guid`=20006174 AND `id`=464 AND ABS(`position_x`-(-9609.64))<0.5 AND ABS(`position_y`-(-1902.40))<0.5;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid`=20006174;
-- Naela Trance: walked a short path here; live stands (16 sightings, 10 sessions)
UPDATE `creature` SET `position_x`=-3758.38, `position_y`=-855.14, `position_z`=9.90, `orientation`=4.08, `MovementType`=0, `wander_distance`=0 WHERE `guid`=20009563 AND `id`=1459 AND ABS(`position_x`-(-3758.33))<0.5 AND ABS(`position_y`-(-855.73))<0.5;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid`=20009563;
-- Lady Jaina Proudmoore: wandered 1.5 yd here; live stands (16 sightings, 7 sessions)
UPDATE `creature` SET `position_x`=-3748.90, `position_y`=-4453.90, `position_z`=65.07, `orientation`=3.50, `MovementType`=0, `wander_distance`=0 WHERE `guid`=20007895 AND `id`=4968 AND ABS(`position_x`-(-3749.69))<0.5 AND ABS(`position_y`-(-4454.15))<0.5;
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid`=20007895;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 48204100 AND 48204118;
DELETE FROM `creature` WHERE `guid` BETWEEN 48204100 AND 48204118;
-- Chestnut Mare, the third horse of the Southshore pen (6 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204100, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -912.10, -562.27, 4.45, 5.94, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=20009469 AND `id`=12375;
-- Iron Kingsguard (6 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204101, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -4879.81, -1031.88, 502.27, 6.00, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=27478101 AND `id`=274781;
-- Iron Kingsguard (6 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204102, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -4874.56, -1047.95, 502.19, 0.33, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=27478101 AND `id`=274781;
-- Iron Kingsguard (6 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204103, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -4867.63, -1052.93, 502.19, 1.13, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=27478101 AND `id`=274781;
-- Iron Kingsguard (6 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204104, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -4835.10, -1027.66, 502.19, 3.43, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=27478101 AND `id`=274781;
-- Wounded Soldier, Farholde cots: live has two rows of cots, nine soldiers; ours had the first row only (4 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204105, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9034.08, -5071.92, 41.74, 1.56, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=26361400 AND `id`=263614;
-- Wounded Soldier (3 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204106, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9030.86, -5071.96, 41.74, 1.56, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=26361400 AND `id`=263614;
-- Wounded Soldier (4 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204107, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9026.04, -5071.85, 41.74, 1.64, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=26361400 AND `id`=263614;
-- Wounded Soldier (3 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204108, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9022.81, -5071.98, 41.74, 1.64, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=26361400 AND `id`=263614;
-- Wounded Soldier, first row (4 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204109, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9028.46, -5057.85, 41.44, 4.86, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=26361400 AND `id`=263614;
-- Wounded Soldier, first row (3 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204110, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9023.80, -5057.93, 41.74, 4.68, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=26361400 AND `id`=263614;
-- Diseased Soldier: three live, ours had one (9 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204111, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9158.39, -4891.69, 56.33, 0.89, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=26361100 AND `id`=263611;
-- Diseased Soldier (9 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204112, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9155.73, -4884.42, 56.33, 3.94, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=26361100 AND `id`=263611;
-- Farholde Laborer: six live, ours had three (9 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204113, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9073.60, -4982.95, 42.48, 5.31, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=25939000 AND `id`=259390;
-- Farholde Laborer (8 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204114, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9036.96, -4993.66, 39.66, 0.82, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=25939000 AND `id`=259390;
-- Farholde Laborer (9 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204115, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -9034.77, -4988.63, 39.88, 5.40, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=25939000 AND `id`=259390;
-- Stormwind Dock Worker on the harbour upper deck (3 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204116, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -8593.36, 1149.28, 19.14, 2.81, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=24921501 AND `id`=249215;
-- Stormwind Dock Worker (3 sessions)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204117, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -8538.18, 1149.43, 19.14, 0.93, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=24921501 AND `id`=249215;
-- Camp Tent by the Dun Morogh camp (15 sessions); ours had only the Elwynn one
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204118, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, -5651.40, -501.04, 396.65, 0.74, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 71346 FROM `creature` WHERE `guid`=48169328 AND `id`=263398;

-- Rot Hide Bruiser 1944, Fenris Isle (Silverpine Forest): one at a time among ten spawn points, the one we had by Fenris
-- Keep and nine more on the isle (spawn points and the one-at-a-time pool from the cMaNGOS classic-db, update 4907;
-- facts only). Our respawn time (5.5 h) is kept; the new points stand still as in that source.
-- Pool 48204000.
DELETE FROM `pool_members` WHERE `type`=0 AND `poolSpawnId`=48204000;
DELETE FROM `pool_template` WHERE `entry`=48204000;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 48204130 AND 48204138;
DELETE FROM `creature` WHERE `guid` BETWEEN 48204130 AND 48204138;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204130, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, 956.789, 613.776, 59.617, 2.082, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 0 FROM `creature` WHERE `guid`=20018032 AND `id`=1944;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204131, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, 948.450, 608.302, 59.625, 0.500, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 0 FROM `creature` WHERE `guid`=20018032 AND `id`=1944;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204132, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, 979.932, 626.846, 53.625, 3.221, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 0 FROM `creature` WHERE `guid`=20018032 AND `id`=1944;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204133, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, 987.805, 637.789, 55.261, 5.852, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 0 FROM `creature` WHERE `guid`=20018032 AND `id`=1944;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204134, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, 991.894, 603.957, 54.951, 2.763, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 0 FROM `creature` WHERE `guid`=20018032 AND `id`=1944;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204135, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, 973.523, 594.333, 53.739, 2.094, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 0 FROM `creature` WHERE `guid`=20018032 AND `id`=1944;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204136, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, 953.745, 589.790, 54.518, 4.518, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 0 FROM `creature` WHERE `guid`=20018032 AND `id`=1944;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204137, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, 949.806, 622.527, 54.861, 5.220, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 0 FROM `creature` WHERE `guid`=20018032 AND `id`=1944;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) SELECT 48204138, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, 950.346, 606.834, 54.850, 0.851, `spawntimesecs`, 0, 0, NULL, 0, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, 0 FROM `creature` WHERE `guid`=20018032 AND `id`=1944;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES (48204000, 1, 'Rot Hide Bruiser 1944, Fenris Isle, one at a time');
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`) VALUES
(0, 20018032, 48204000, 0, 'Rot Hide Bruiser'),
(0, 48204130, 48204000, 0, 'Rot Hide Bruiser'),
(0, 48204131, 48204000, 0, 'Rot Hide Bruiser'),
(0, 48204132, 48204000, 0, 'Rot Hide Bruiser'),
(0, 48204133, 48204000, 0, 'Rot Hide Bruiser'),
(0, 48204134, 48204000, 0, 'Rot Hide Bruiser'),
(0, 48204135, 48204000, 0, 'Rot Hide Bruiser'),
(0, 48204136, 48204000, 0, 'Rot Hide Bruiser'),
(0, 48204137, 48204000, 0, 'Rot Hide Bruiser'),
(0, 48204138, 48204000, 0, 'Rot Hide Bruiser');
