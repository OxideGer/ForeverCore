-- NPCs facing north (orientation 0), Discord 12-21 (MrGM, Mount Hyjal Nordrassil inn): 179 Kalimdor NPCs with an npc flag face
-- orientation 0. Most came from map pins (AnoCore port, guid = entry x 100, and our own pin spawns), which carry no facing and
-- sit on a 0.1 % map grid, so their height is often the wrong floor or level too.
-- Live positions: live data (client 71139-71427, 1 to 16 December) was read for these NPCs. 41 of them
-- were seen on live within 15 yards of our spawn; each gets live's position, height and facing as first seen (stationary NPCs,
-- same spot in all live data that has them). Biggest height fixes: Elder Mistpaw 256627 and Thobon Sapclaw 256660 (90-98 yards
-- too high), Quolga the Wise 255678 (36 too high), Sulhasa 14242 and Pherry Leftee 263644 (10 too low), Fizbuz Mithril 220984
-- (9 too high). Curious Crow 257753 and Lorekeeper Nok 249853 face 0 on live too; only their spot moves.
-- Left out: Skunk 249476, Gelkis Captive 253431 and Theramore Guard 261485 (many of the same kind walk about; no sure match).
-- The other NPCs, the Nordrassil inn among them, have no live data: unchanged until live data exists.
-- Guarded by orientation 0, so a spawn someone already turned keeps its place. Safe to run again.
UPDATE `creature` SET `position_x`=-3834.13, `position_y`=-4395.26, `position_z`=10.96, `orientation`=4.8695 WHERE `guid`=9953239 AND `id`=270542 AND `orientation`=0; -- Brown Horse (moved 3.3 yd, live 2026-12-01)
UPDATE `creature` SET `position_x`=-3846.23, `position_y`=-4391.04, `position_z`=10.27, `orientation`=5.5152 WHERE `guid`=9953240 AND `id`=270543 AND `orientation`=0; -- Chestnut Mare (moved 7.0 yd, live 2026-12-01)
UPDATE `creature` SET `position_x`=-3852.84, `position_y`=-4397.24, `position_z`=10.12, `orientation`=5.4105 WHERE `guid`=9953241 AND `id`=270544 AND `orientation`=0; -- Pinto (moved 6.6 yd, live 2026-12-01)
UPDATE `creature` SET `position_x`=10129.96, `position_y`=2532.67, `position_z`=1323.91, `orientation`=3.1882 WHERE `guid`=9953281 AND `id`=276730 AND `orientation`=0; -- Swift Stormsaber (moved 3.5 yd, live 2026-12-06)
UPDATE `creature` SET `position_x`=10130.75, `position_y`=2535.40, `position_z`=1322.90, `orientation`=4.1190 WHERE `guid`=9953283 AND `id`=276732 AND `orientation`=0; -- Swift Frostsaber (moved 4.0 yd, live 2026-12-06)
UPDATE `creature` SET `position_x`=2725.60, `position_y`=-3916.40, `position_z`=96.40, `orientation`=0.1422 WHERE `guid`=24048200 AND `id`=240482 AND `orientation`=0; -- Berdun Cliffbrew (moved 12.0 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=4351.23, `position_y`=-2799.54, `position_z`=1102.28, `orientation`=3.7306 WHERE `guid`=24836700 AND `id`=248367 AND `orientation`=0; -- Hyacinth (moved 10.4 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=-1916.31, `position_y`=2278.51, `position_z`=59.54, `orientation`=3.1290 WHERE `guid`=25306600 AND `id`=253066 AND `orientation`=0; -- Umarak (moved 12.6 yd, live 2026-12-13)
UPDATE `creature` SET `position_x`=4319.86, `position_y`=-2599.15, `position_z`=1120.37, `orientation`=0.0000 WHERE `guid`=25775300 AND `id`=257753 AND `orientation`=0; -- Curious Crow (moved 4.9 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=-6940.01, `position_y`=-4882.59, `position_z`=5.54, `orientation`=0.7679 WHERE `guid`=26040500 AND `id`=260405 AND `orientation`=0; -- Wharfmaster Steamfizzle (moved 15.0 yd, live 2026-12-13)
UPDATE `creature` SET `position_x`=-6978.29, `position_y`=-4866.41, `position_z`=5.40, `orientation`=5.4978 WHERE `guid`=26085700 AND `id`=260857 AND `orientation`=0; -- Tazzik (moved 9.0 yd, live 2026-12-13)
UPDATE `creature` SET `position_x`=-4797.59, `position_y`=409.05, `position_z`=13.30, `orientation`=2.7402 WHERE `guid`=26214300 AND `id`=262143 AND `orientation`=0; -- Scout Raroul (moved 12.3 yd, live 2026-12-04)
UPDATE `creature` SET `position_x`=9996.22, `position_y`=2318.86, `position_z`=1330.87, `orientation`=2.3562 WHERE `guid`=26364400 AND `id`=263644 AND `orientation`=0; -- Pherry Leftee (moved 1.6 yd, live 2026-12-01)
UPDATE `creature` SET `position_x`=4518.65, `position_y`=-2633.86, `position_z`=1123.39, `orientation`=4.6426 WHERE `guid`=26375700 AND `id`=263757 AND `orientation`=0; -- Felflick (moved 9.3 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=-7198.07, `position_y`=-3787.27, `position_z`=8.78, `orientation`=0.7505 WHERE `guid`=26557600 AND `id`=265576 AND `orientation`=0; -- Rettrick (moved 11.0 yd, live 2026-12-04)
UPDATE `creature` SET `position_x`=4346.58, `position_y`=-2827.03, `position_z`=1095.82, `orientation`=2.8168 WHERE `guid`=26558600 AND `id`=265586 AND `orientation`=0; -- Thylaen (moved 8.8 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=4668.43, `position_y`=-3698.57, `position_z`=952.27, `orientation`=2.1817 WHERE `guid`=26680200 AND `id`=266802 AND `orientation`=0; -- Thark Gorax (moved 8.1 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=4667.82, `position_y`=-3695.53, `position_z`=952.84, `orientation`=3.8223 WHERE `guid`=26680300 AND `id`=266803 AND `orientation`=0; -- Quintus Wainworth (moved 6.1 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=-7127.05, `position_y`=-3799.51, `position_z`=8.68, `orientation`=2.6704 WHERE `guid`=26752500 AND `id`=267525 AND `orientation`=0; -- Wizzik Dustfizz (moved 12.0 yd, live 2026-12-04)
UPDATE `creature` SET `position_x`=4993.18, `position_y`=76.00, `position_z`=52.69, `orientation`=4.3462 WHERE `guid`=27026900 AND `id`=270269 AND `orientation`=0; -- Arbal (moved 10.7 yd, live 2026-12-01)
UPDATE `creature` SET `position_x`=7361.05, `position_y`=-2395.08, `position_z`=488.73, `orientation`=6.0912 WHERE `guid`=27205400 AND `id`=272054 AND `orientation`=0; -- Avatar of Saeyleenan (moved 3.1 yd, live 2026-12-13)
UPDATE `creature` SET `position_x`=-745.89, `position_y`=-3968.27, `position_z`=23.03, `orientation`=1.3439 WHERE `guid`=27527600 AND `id`=275276 AND `orientation`=0; -- Nizook Boof (moved 8.5 yd, live 2026-12-01)
UPDATE `creature` SET `position_x`=-2536.93, `position_y`=1304.34, `position_z`=154.05, `orientation`=3.9582 WHERE `guid`=41001900 AND `id`=253471 AND `orientation`=0; -- Mordent Evenshade (moved 6.4 yd, live 2026-12-05)
UPDATE `creature` SET `position_x`=-3632.25, `position_y`=-2234.06, `position_z`=102.51, `orientation`=0.2094 WHERE `guid`=46000000 AND `id`=14242 AND `orientation`=0; -- Sulhasa (moved 3.6 yd, live 2026-12-04)
UPDATE `creature` SET `position_x`=4681.10, `position_y`=-5389.93, `position_z`=112.01, `orientation`=4.1189 WHERE `guid`=47600057 AND `id`=235906 AND `orientation`=0; -- Elder Bramblesnap (moved 5.9 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=4584.78, `position_y`=-5574.58, `position_z`=99.30, `orientation`=1.0641 WHERE `guid`=47600058 AND `id`=235909 AND `orientation`=0; -- Furze (moved 8.4 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=4662.46, `position_y`=-5372.10, `position_z`=108.41, `orientation`=0.0000 WHERE `guid`=47600063 AND `id`=249853 AND `orientation`=0; -- Lorekeeper Nok (moved 5.1 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=4729.86, `position_y`=-5465.98, `position_z`=109.25, `orientation`=3.0314 WHERE `guid`=47600064 AND `id`=249855 AND `orientation`=0; -- Unele (moved 3.8 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=-3515.07, `position_y`=-4306.45, `position_z`=6.34, `orientation`=3.1765 WHERE `guid`=47600071 AND `id`=260271 AND `orientation`=0; -- Sully McCleary (moved 3.7 yd, live 2026-12-16)
UPDATE `creature` SET `position_x`=4617.11, `position_y`=-6472.12, `position_z`=116.14, `orientation`=1.4996 WHERE `guid`=47600072 AND `id`=236770 AND `orientation`=0; -- Korsa (moved 1.1 yd, live 2026-12-16)
UPDATE `creature` SET `position_x`=-3622.57, `position_y`=-4467.27, `position_z`=14.33, `orientation`=1.1160 WHERE `guid`=47600421 AND `id`=221575 AND `orientation`=0; -- Elrick (moved 6.4 yd, live 2026-12-01)
UPDATE `creature` SET `position_x`=-7155.17, `position_y`=-3782.78, `position_z`=8.62, `orientation`=0.2487 WHERE `guid`=47610006 AND `id`=220984 AND `orientation`=0; -- Fizbuz Mithril (moved 3.9 yd, live 2026-12-04)
UPDATE `creature` SET `position_x`=6786.47, `position_y`=-4670.48, `position_z`=725.59, `orientation`=4.2379 WHERE `guid`=47610008 AND `id`=228216 AND `orientation`=0; -- Nami (moved 9.7 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=2692.44, `position_y`=-3875.86, `position_z`=107.60, `orientation`=4.9742 WHERE `guid`=47610041 AND `id`=239822 AND `orientation`=0; -- Commander Truesong (moved 5.1 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=4476.19, `position_y`=-1679.24, `position_z`=1286.07, `orientation`=2.2254 WHERE `guid`=47610190 AND `id`=256627 AND `orientation`=0; -- Elder Mistpaw (moved 9.9 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=4480.20, `position_y`=-1635.69, `position_z`=1286.09, `orientation`=4.9031 WHERE `guid`=47610191 AND `id`=256660 AND `orientation`=0; -- Thobon Sapclaw (moved 2.8 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=4026.89, `position_y`=-5406.75, `position_z`=116.92, `orientation`=4.1035 WHERE `guid`=47620000 AND `id`=235903 AND `orientation`=0; -- Ekkal (moved 2.8 yd, live 2026-12-16)
UPDATE `creature` SET `position_x`=-4009.81, `position_y`=-3809.53, `position_z`=37.84, `orientation`=4.9916 WHERE `guid`=920006047 AND `id`=262072 AND `orientation`=0; -- The Ravenous (moved 0.6 yd, live 2026-12-01)
UPDATE `creature` SET `position_x`=4661.19, `position_y`=-5420.81, `position_z`=107.86, `orientation`=4.0902 WHERE `guid`=920010001 AND `id`=236573 AND `orientation`=0; -- Gatekeeper Rageroar (moved 0.3 yd, live 2026-12-02)
UPDATE `creature` SET `position_x`=-1658.92, `position_y`=1065.03, `position_z`=89.21, `orientation`=0.9200 WHERE `guid`=920010002 AND `id`=253097 AND `orientation`=0; -- Mirda (moved 0.8 yd, live 2026-12-05)
UPDATE `creature` SET `position_x`=-2102.36, `position_y`=833.25, `position_z`=155.58, `orientation`=3.2327 WHERE `guid`=920010014 AND `id`=255678 AND `orientation`=0; -- Quolga the Wise (moved 0.5 yd, live 2026-12-05)
