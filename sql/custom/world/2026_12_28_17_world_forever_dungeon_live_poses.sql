-- Classic 1.60 (WoW Forever): how creatures stand in Shaper's Terrace, Ruins of Lordaeron, the Excavation and Krol'dok as live
-- shows them in the 1-8 Dec captures (each spot seen the same way in every run there): Dwarf Miners and Daewyn Songblade in the
-- Excavation stand (ours lay them dead), the Ravasaur Matriarch and juveniles sit, ravasaur hunters, trappers and Ironhide
-- Ravasaurs and the Redridge Prisoners in Krol'dok play their work emote, Terrace Thunderers their idle, the Spectral Cat lies.
-- Only the pose columns change. Safe to run again.
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48110037,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Redridge Prisoner (map 3039)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48110034,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Redridge Prisoner (map 3039)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (26138500,0,0) ON DUPLICATE KEY UPDATE `StandState`=0,`emote`=0; -- Dwarf Miner (map 2998)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (26138501,0,0) ON DUPLICATE KEY UPDATE `StandState`=0,`emote`=0; -- Dwarf Miner (map 2998)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (26138502,0,0) ON DUPLICATE KEY UPDATE `StandState`=0,`emote`=0; -- Dwarf Miner (map 2998)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (26138503,0,0) ON DUPLICATE KEY UPDATE `StandState`=0,`emote`=0; -- Dwarf Miner (map 2998)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (26138504,0,0) ON DUPLICATE KEY UPDATE `StandState`=0,`emote`=0; -- Dwarf Miner (map 2998)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (26138505,0,0) ON DUPLICATE KEY UPDATE `StandState`=0,`emote`=0; -- Dwarf Miner (map 2998)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (26246500,0,0) ON DUPLICATE KEY UPDATE `StandState`=0,`emote`=0; -- Daewyn Songblade (map 2998)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (48141373,1,0) ON DUPLICATE KEY UPDATE `StandState`=1,`emote`=0; -- Ravasaur Juvenile (map 3001)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (48141376,1,0) ON DUPLICATE KEY UPDATE `StandState`=1,`emote`=0; -- Ravasaur Juvenile (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141164,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Ironhide Ravasaur (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141166,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Ironhide Ravasaur (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141177,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Ironhide Ravasaur (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141047,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Ravasaur Hunter (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141050,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Ravasaur Hunter (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141052,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Ravasaur Hunter (map 3001)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (48141068,1,0) ON DUPLICATE KEY UPDATE `StandState`=1,`emote`=0; -- Ravasaur Matriarch (map 3001)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (48141071,1,0) ON DUPLICATE KEY UPDATE `StandState`=1,`emote`=0; -- Ravasaur Matriarch (map 3001)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (48141074,1,0) ON DUPLICATE KEY UPDATE `StandState`=1,`emote`=0; -- Ravasaur Matriarch (map 3001)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (48141077,1,0) ON DUPLICATE KEY UPDATE `StandState`=1,`emote`=0; -- Ravasaur Matriarch (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141241,1130) ON DUPLICATE KEY UPDATE `emote`=1130; -- Terrace Thunderer (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141238,1130) ON DUPLICATE KEY UPDATE `emote`=1130; -- Terrace Thunderer (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141392,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Ravasaur Trapper (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141393,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Ravasaur Trapper (map 3001)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (48141356,1,0) ON DUPLICATE KEY UPDATE `StandState`=1,`emote`=0; -- Ravasaur Juvenile (map 3001)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (48141354,1,0) ON DUPLICATE KEY UPDATE `StandState`=1,`emote`=0; -- Ravasaur Juvenile (map 3001)
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (48141334,173) ON DUPLICATE KEY UPDATE `emote`=173; -- Ravasaur Trapper (map 3001)
INSERT INTO `creature_addon` (`guid`,`StandState`,`emote`) VALUES (21300273,3,0) ON DUPLICATE KEY UPDATE `StandState`=3,`emote`=0; -- Spectral Cat (map 2999)
-- every spawn of the miners and Daewyn stands live, so their creature default stands as well
UPDATE `creature_template_addon` SET `StandState`=0 WHERE `entry` IN (261385,262465);
