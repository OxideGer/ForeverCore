-- Open-world doubles from the 2026-11-05 restore (2026_11_05_99_world_forever_restore_forever_quest_data). Safe to run again.
-- 1) Mount vendors: the restore put the Forever display mounts (Brown Horse 267674/270542, Chestnut Mare 270543/276790, Pinto
--    267678/268318/270544, Brown Ram 267473, Swift Brown Ram 276779, Swift White Ram 276783, Swift Brown Steed 276785, Swift
--    Frostsaber 276732, Swift Stormsaber 276730) 0-12 yd from the classic display mounts of the same name, three of them on the very
--    same spot. Live shows the Forever entries at the vendors (EG Link: Pinto 268318 at Wetlands 4 yd, Swift Frostsaber 276732
--    0.7 yd and Swift Stormsaber 276730 3.6 yd from our Forever spawns); the classic entries 12372, 14546, 14547, 14561 and 14602
--    were never seen on live at all. The classic twins go, the Forever ones stay.
--    Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0, EG Link (github.com/JIVESCORP/eg-link-output-wowf).
DELETE FROM `creature_addon` WHERE `guid` IN (20095116,20095126);
DELETE FROM `creature` WHERE (`guid`,`id`) IN
 ((20081392,12376),(20008466,12376),(20004147,12372),(20023965,12375),(20014804,12375),(20081394,5405),(20009530,5405),
  (20024015,5405),(20095107,14546),(20095125,14561),(20095116,14556),(20095126,14602),(20095108,14547));

-- 2) Darnassus, Temple of the Moon: live's Temple Highguards stand on the temple floors (z 1335 and 1355, 46120003-46120013);
--    the restore added one more at the foot of the stairs (z 1324), 11 yd under live's pair 46120004/46120007.
DELETE FROM `creature_addon` WHERE `guid`=27475700;
DELETE FROM `creature` WHERE `guid`=27475700 AND `id`=274757;
