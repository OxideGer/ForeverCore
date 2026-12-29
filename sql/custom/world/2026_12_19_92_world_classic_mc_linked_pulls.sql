-- Molten Core: two Lava Annihilator + Firelord pairs pull together, as in VMaNGOS (creature_groups flags 2 = aggro together).
-- Every other VMaNGOS group in Molten Core is already in creature_formations; these two pairs were left out.
-- groupAI 3 = members assist the leader and the leader assists the members. Rerun-safe.
DELETE FROM `creature_formations` WHERE `memberGUID` IN (20056800, 20091256, 20091282, 20091285);
INSERT INTO `creature_formations` (`leaderGUID`, `memberGUID`, `dist`, `angle`, `groupAI`, `point_1`, `point_2`) VALUES
(20056800, 20056800, 0, 0, 3, 0, 0),
(20056800, 20091256, 0, 0, 3, 0, 0),
(20091282, 20091282, 0, 0, 3, 0, 0),
(20091282, 20091285, 0, 0, 3, 0, 0);
