-- Barkskin Burrow, Mount Hyjal (dev check of fixes-1221e, 12-21): the five quest NPCs from 2026_11_23_33 stood 75-95 yards above
-- the burrow (map pins carry no height; the z came from the top surface). Live data of 2 December (client 71139) has all five:
-- each gets live's spot, height and facing as first seen. Their burrow floor is at 1284-1295, beside Thobon Sapclaw and Elder
-- Mistpaw (2026_12_21_59). The Burrow Beetles 256714 of the same file have no live data: unchanged here.
UPDATE `creature` SET `position_x`=4447.53, `position_y`=-1655.19, `position_z`=1293.09, `orientation`=6.2602 WHERE `guid`=47611389 AND `id`=256646; -- Osi Mistpaw (was z 1381.47)
UPDATE `creature` SET `position_x`=4457.38, `position_y`=-1645.88, `position_z`=1294.77, `orientation`=3.4502 WHERE `guid`=47611390 AND `id`=260661; -- Suma Mossmane (was z 1369.19)
UPDATE `creature` SET `position_x`=4466.52, `position_y`=-1678.78, `position_z`=1285.92, `orientation`=0.3725 WHERE `guid`=47611391 AND `id`=256650; -- Elder Pinespeaker (was z 1393.22)
UPDATE `creature` SET `position_x`=4498.55, `position_y`=-1623.34, `position_z`=1284.41, `orientation`=0.2287 WHERE `guid`=47611392 AND `id`=256626; -- Fennar Mossmane (was z 1382.74)
UPDATE `creature` SET `position_x`=4486.54, `position_y`=-1654.78, `position_z`=1284.62, `orientation`=2.1104 WHERE `guid`=47611000 AND `id`=256629; -- Dala Fairmaw (was z 1376.76)
