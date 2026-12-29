-- Creature auras as live (12-25 live captures: aura lists of every creature seen, 34 sessions).
-- Part 1: auras that came in with the 70124 beta import (2026_10_01_03) but were cast on the creatures by players there
-- (Hunter's Mark, Corruption, Shadow Word: Pain, Arcane Intellect, campfire buffs). Live shows none of them on these creatures
-- (5 to 100 creatures each, 3 to 26 sessions), so they come off. The Stormwind City Patroller detection aura is the same case.

UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=113 AND `auras`='1130'; -- Hunter's Mark
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=735 AND `auras`='172'; -- Corruption
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20081033 AND `auras`='172';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20081066 AND `auras`='172';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=1126 AND `auras`='19677'; -- Tame Large Crag Boar
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2351 AND `auras`='970'; -- Shadow Word: Pain
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=3367 AND `auras`='1459'; -- Arcane Intellect
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20004683 AND `auras`='1459';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=5774 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=6086 AND `auras`='1230587'; -- Boosted Mana Regeneration
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20038992 AND `auras`='1230587';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20038996 AND `auras`='1230587';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20038997 AND `auras`='1230587';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=7380 AND `auras`='1229519'; -- Boosted Critical Chance
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=7389 AND `auras`='1229736'; -- Campfire
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=7392 AND `auras`='1229736'; -- Campfire
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20012088 AND `auras`='18950';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20012093 AND `auras`='18950';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20079670 AND `auras`='18950';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20079675 AND `auras`='18950';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20079690 AND `auras`='18950';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20079792 AND `auras`='18950';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20079807 AND `auras`='18950';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20079814 AND `auras`='18950';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20090438 AND `auras`='18950';

-- Part 2: auras every live creature of the entry carries (at least 90 %% of 5 or more creatures, in 2 or more sessions)
-- and none of ours do. Entries whose script already casts the spell on spawn are left alone.
-- Added to the template row and to each spawn's own addon row (a spawn's addon row replaces the template row).

-- 422: Consume Flesh
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (422,'3394') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '3394', IF(FIND_IN_SET('3394', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','3394')));
-- 712: Thrash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (712,'3417') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '3417', IF(FIND_IN_SET('3417', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','3417')));
-- 1027: Battle Stance Passive
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (1027,'21156') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','21156')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','21156'))) WHERE c.`id`=1027;
-- 1795: Fire Shield
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (1795,'13377') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '13377', IF(FIND_IN_SET('13377', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','13377')));
-- 2569: Thrash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (2569,'3417') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '3417', IF(FIND_IN_SET('3417', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','3417')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '3417', IF(FIND_IN_SET('3417', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','3417'))) WHERE c.`id`=2569;
-- 4140: Withering Poison Proc
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (4140,'13886') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '13886', IF(FIND_IN_SET('13886', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','13886')));
-- 4423: Thorns
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (4423,'21335') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '21335', IF(FIND_IN_SET('21335', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','21335')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '21335', IF(FIND_IN_SET('21335', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','21335'))) WHERE c.`id`=4423;
-- 4624: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (4624,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=4624;
-- 4636: Battle Stance Passive
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (4636,'21156') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','21156')));
-- 4952: Pacified
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (4952,'7056') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '7056', IF(FIND_IN_SET('7056', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','7056')));
-- 5091: Battle Stance Passive
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (5091,'21156') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','21156')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','21156'))) WHERE c.`id`=5091;
-- 5094: Battle Stance Passive
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (5094,'21156') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','21156')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','21156'))) WHERE c.`id`=5094;
-- 5202: Pacified
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (5202,'7056') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '7056', IF(FIND_IN_SET('7056', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','7056')));
-- 5856: Poison Proc
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (5856,'3616') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '3616', IF(FIND_IN_SET('3616', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','3616')));
-- 5858: Immolate
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (5858,'11984') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '11984', IF(FIND_IN_SET('11984', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','11984')));
-- 6073: Fire Shield
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (6073,'11966') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '11966', IF(FIND_IN_SET('11966', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','11966')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '11966', IF(FIND_IN_SET('11966', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','11966'))) WHERE c.`id`=6073;
-- 6190: Spitelash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (6190,'12546') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12546', IF(FIND_IN_SET('12546', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12546')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '12546', IF(FIND_IN_SET('12546', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','12546'))) WHERE c.`id`=6190;
-- 6193: Spitelash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (6193,'12546') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12546', IF(FIND_IN_SET('12546', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12546')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '12546', IF(FIND_IN_SET('12546', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','12546'))) WHERE c.`id`=6193;
-- 6194: Spitelash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (6194,'12546') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12546', IF(FIND_IN_SET('12546', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12546')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '12546', IF(FIND_IN_SET('12546', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','12546'))) WHERE c.`id`=6194;
-- 7045: Fire Shield
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7045,'11966') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '11966', IF(FIND_IN_SET('11966', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','11966')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '11966', IF(FIND_IN_SET('11966', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','11966'))) WHERE c.`id`=7045;
-- 7048: Fire Shield
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7048,'13377') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '13377', IF(FIND_IN_SET('13377', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','13377')));
-- 7329: Withered Touch
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7329,'11441') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '11441', IF(FIND_IN_SET('11441', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','11441')));
-- 7347: Ghoul Rot
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7347,'12539') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12539', IF(FIND_IN_SET('12539', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12539')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '12539', IF(FIND_IN_SET('12539', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','12539'))) WHERE c.`id`=7347;
-- 7348: Ghoul Rot
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7348,'12539') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12539', IF(FIND_IN_SET('12539', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12539')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '12539', IF(FIND_IN_SET('12539', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','12539'))) WHERE c.`id`=7348;
-- 7352: Chilling Touch
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7352,'12529') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12529', IF(FIND_IN_SET('12529', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12529')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '12529', IF(FIND_IN_SET('12529', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','12529'))) WHERE c.`id`=7352;
-- 7352: Invisibility Detection
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7352,'8278') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '8278', IF(FIND_IN_SET('8278', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','8278')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '8278', IF(FIND_IN_SET('8278', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','8278'))) WHERE c.`id`=7352;
-- 7353: Chilling Touch
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7353,'12529') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12529', IF(FIND_IN_SET('12529', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12529')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '12529', IF(FIND_IN_SET('12529', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','12529'))) WHERE c.`id`=7353;
-- 7353: Invisibility Detection
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7353,'8278') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '8278', IF(FIND_IN_SET('8278', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','8278')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '8278', IF(FIND_IN_SET('8278', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','8278'))) WHERE c.`id`=7353;
-- 7843: Battle Stance Passive
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (7843,'21156') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','21156')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','21156'))) WHERE c.`id`=7843;
-- 8762: Poison Proc
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (8762,'3616') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '3616', IF(FIND_IN_SET('3616', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','3616')));
-- 9460: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (9460,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=9460;
-- 11782: Thrash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (11782,'3417') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '3417', IF(FIND_IN_SET('3417', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','3417')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '3417', IF(FIND_IN_SET('3417', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','3417'))) WHERE c.`id`=11782;
-- 11793: Slowing Poison
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (11793,'8601') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '8601', IF(FIND_IN_SET('8601', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','8601')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '8601', IF(FIND_IN_SET('8601', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','8601'))) WHERE c.`id`=11793;
-- 12207: Deadly Poison
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (12207,'21788') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '21788', IF(FIND_IN_SET('21788', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','21788')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '21788', IF(FIND_IN_SET('21788', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','21788'))) WHERE c.`id`=12207;
-- 12218: Poison Proc
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (12218,'7276') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '7276', IF(FIND_IN_SET('7276', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','7276')));
-- 12219: Barbs
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (12219,'9464') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '9464', IF(FIND_IN_SET('9464', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','9464')));
-- 12219: Thrash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (12219,'8876') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '8876', IF(FIND_IN_SET('8876', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','8876')));
-- 12220: Thrash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (12220,'8876') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '8876', IF(FIND_IN_SET('8876', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','8876')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '8876', IF(FIND_IN_SET('8876', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','8876'))) WHERE c.`id`=12220;
-- 12778: Defensive State (DND)
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (12778,'5301') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '5301', IF(FIND_IN_SET('5301', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','5301')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '5301', IF(FIND_IN_SET('5301', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','5301'))) WHERE c.`id`=12778;
-- 12786: Defensive State (DND)
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (12786,'5301') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '5301', IF(FIND_IN_SET('5301', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','5301')));
-- 12787: Defensive State (DND)
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (12787,'5301') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '5301', IF(FIND_IN_SET('5301', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','5301')));
-- 14284: Shield Spike
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14284,'12782') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12782', IF(FIND_IN_SET('12782', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12782')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '12782', IF(FIND_IN_SET('12782', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','12782'))) WHERE c.`id`=14284;
-- 14285: Shield Spike
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14285,'12782') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12782', IF(FIND_IN_SET('12782', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12782')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '12782', IF(FIND_IN_SET('12782', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','12782'))) WHERE c.`id`=14285;
-- 14363: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14363,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=14363;
-- 14365: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14365,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=14365;
-- 14367: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14367,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=14367;
-- 14375: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14375,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=14375;
-- 14376: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14376,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=14376;
-- 14377: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14377,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=14377;
-- 14423: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14423,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=14423;
-- 14438: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14438,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=14438;
-- 14439: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (14439,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=14439;
-- 16096: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (16096,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310595'))) WHERE c.`id`=16096;
-- 253431: Ball and Chain
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (253431,'1263356') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1263356', IF(FIND_IN_SET('1263356', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1263356')));
-- 255272: Root Self
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (255272,'23973') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '23973', IF(FIND_IN_SET('23973', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','23973')));
-- 255273: Root Self
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (255273,'23973') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '23973', IF(FIND_IN_SET('23973', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','23973')));
-- 255890: Vigilant
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (255890,'1310595') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310595', IF(FIND_IN_SET('1310595', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310595')));
-- 255890: Invisibility and Stealth Detection
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (255890,'18950') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '18950', IF(FIND_IN_SET('18950', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','18950')));
-- 255906: Thrash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (255906,'3417') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '3417', IF(FIND_IN_SET('3417', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','3417')));
-- 256795: Immolation
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (256795,'12743') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '12743', IF(FIND_IN_SET('12743', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','12743')));
-- 256891: Thrash
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (256891,'8876') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '8876', IF(FIND_IN_SET('8876', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','8876')));
-- 257885: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (257885,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
-- 257888: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (257888,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
-- 257900: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (257900,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1264628'))) WHERE c.`id`=257900;
-- 258038: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (258038,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1264628'))) WHERE c.`id`=258038;
-- 258040: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (258040,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
-- 258042: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (258042,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
-- 258100: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (258100,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
-- 258102: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (258102,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
-- 258104: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (258104,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
-- 258687: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (258687,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1264628'))) WHERE c.`id`=258687;
-- 259158: Battle Stance Passive
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (259158,'21156') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '21156', IF(FIND_IN_SET('21156', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','21156')));
-- 259158: Battle Stance
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (259158,'7165') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '7165', IF(FIND_IN_SET('7165', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','7165')));
-- 260026: Set Health % (Uses Override Points) (No Health Regen)
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (260026,'1310193') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1310193', IF(FIND_IN_SET('1310193', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1310193')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1310193', IF(FIND_IN_SET('1310193', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1310193'))) WHERE c.`id`=260026;
-- 261208: Permanent Feign Death
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (261208,'445187') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '445187', IF(FIND_IN_SET('445187', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','445187')));
-- 262067: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (262067,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1264628'))) WHERE c.`id`=262067;
-- 263611: Illness
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (263611,'1290235') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1290235', IF(FIND_IN_SET('1290235', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1290235')));
UPDATE `creature_addon` a JOIN `creature` c ON c.`guid`=a.`guid` SET a.`auras`=IF(a.`auras` IS NULL OR a.`auras`='', '1290235', IF(FIND_IN_SET('1290235', REPLACE(a.`auras`,' ',','))>0, a.`auras`, CONCAT(a.`auras`,' ','1290235'))) WHERE c.`id`=263611;
-- 268423: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (268423,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
-- 273286: Stealth
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (273286,'1326175') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1326175', IF(FIND_IN_SET('1326175', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1326175')));
-- 276078: Mod Scale 90-110%
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (276078,'1264628') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1264628', IF(FIND_IN_SET('1264628', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1264628')));
-- 276752: Arcane Animation
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (276752,'1268813') ON DUPLICATE KEY UPDATE `auras`=IF(`auras` IS NULL OR `auras`='', '1268813', IF(FIND_IN_SET('1268813', REPLACE(`auras`,' ',','))>0, `auras`, CONCAT(`auras`,' ','1268813')));
