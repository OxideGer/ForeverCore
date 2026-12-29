-- Creatures that call their friends from further away while a fight draws them from home (VMaNGOS creature_template
-- call_for_help_range, world database to 2026-12-25). In VMaNGOS an engaged creature more than 10 yards from its spawn point calls
-- every friend in this range each second; the core only had the one call at the pull (CreatureFamilyAssistanceRadius, 10 yards).
-- 78 of these are town and city guards (30 yards: a guard pulled out of a town brings the guards nearby), and four are the
-- Gordok Warlock / Reaver in Dire Maul and the Horde Defender / Darkspear Hunter summons (10 yards). Read by ObjectMgr with the other classic creature data; the core change is in Creature::Update.
CREATE TABLE IF NOT EXISTS `creature_classic_call_for_help` (
  `entry` int(10) unsigned NOT NULL,
  `call_for_help_range` float NOT NULL DEFAULT 0 COMMENT 'yards; every second while engaged and more than 10 yards from home',
  PRIMARY KEY (`entry`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Classic 1.60: creature call for help ranges (VMaNGOS)';

DELETE FROM `creature_classic_call_for_help` WHERE `entry` IN (68,727,853,866,1064,1423,1434,1475,1642,1735,1738,1742,1743,1744,1745,1746,1756,1976,2209,2210,2386,2405,2621,3084,3212,3215,3217,3218,3219,3220,3221,3222,3223,3224,3296,3501,3502,3571,4262,4624,4979,5595,5624,5725,5952,5953,6086,6087,6766,7489,7730,7865,7939,7975,7980,8017,8055,8096,8147,8155,9457,9458,9460,9525,10036,10037,10038,10696,11190,11448,11450,11822,12160,13076,14304,14730,15136,15137,15138,15184,15961,16378);
INSERT INTO `creature_classic_call_for_help` (`entry`, `call_for_help_range`) VALUES
(68, 30), (727, 30), (853, 30), (866, 30), (1064, 30), (1423, 30), (1434, 30), (1475, 30),
(1642, 30), (1735, 30), (1738, 30), (1742, 30), (1743, 30), (1744, 30), (1745, 30), (1746, 30),
(1756, 30), (1976, 30), (2209, 30), (2210, 30), (2386, 30), (2405, 30), (2621, 30), (3084, 30),
(3212, 30), (3215, 30), (3217, 30), (3218, 30), (3219, 30), (3220, 30), (3221, 30), (3222, 30),
(3223, 30), (3224, 30), (3296, 30), (3501, 30), (3502, 30), (3571, 30), (4262, 30), (4624, 30),
(4979, 30), (5595, 30), (5624, 30), (5725, 30), (5952, 30), (5953, 30), (6086, 30), (6087, 30),
(6766, 30), (7489, 30), (7730, 30), (7865, 30), (7939, 30), (7975, 30), (7980, 30), (8017, 30),
(8055, 30), (8096, 30), (8147, 30), (8155, 30), (9457, 10), (9458, 10), (9460, 30), (9525, 30),
(10036, 30), (10037, 30), (10038, 30), (10696, 30), (11190, 30), (11448, 10), (11450, 10), (11822, 30),
(12160, 30), (13076, 30), (14304, 30), (14730, 30), (15136, 30), (15137, 30), (15138, 30), (15184, 30),
(15961, 30), (16378, 30);
