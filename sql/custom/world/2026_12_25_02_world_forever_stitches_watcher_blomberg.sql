-- Duskwood, Stitches event (quest 401 Wait for Sirra to Finish): Stitches summons the Darkshire watchmen, and one of them,
-- Watcher Blomberg, came out as "Unkillable Test Dummy" (faction 2000). His vanilla entry 1000 is a test dummy in the current
-- data; the current data has him as 28987 (Watcher Blomberg, The Night Watch, display 2381, faction 56, with locales). The
-- script now summons 28987 (classic_duskwood.cpp); his script and his vanilla level (20, as entry 1000 had) move with him.
-- Safe to run again.
UPDATE `creature_template` SET `ScriptName`='' WHERE `entry`=1000 AND `ScriptName`='classic_watcher_blomberg';
UPDATE `creature_template` SET `ScriptName`='classic_watcher_blomberg' WHERE `entry`=28987;
DELETE FROM `creature_classic_level` WHERE `entry`=28987;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (28987,20,20);
