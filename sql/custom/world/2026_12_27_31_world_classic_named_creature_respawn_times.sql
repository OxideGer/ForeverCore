-- Open-world spawns whose respawn time is outside the range VMaNGOS gives the same spawn (world database to 2026-12-25). Out of
-- 63,000 matched spawns these seven were the only ones; each takes VMaNGOS's shortest time (the core has one time per spawn).
--   Stranglethorn's Big Game Hunter cats King Bangalash 731, Bhag'thera 728, Tethis 730: 4 -> 10 minutes; Mai'Zoth 818: 4 -> 30
--   minutes; Mother Fang 471: 5 minutes -> 1 hour (VMaNGOS 1-2 hours); Deathstalker Erland 1978: 1 -> 5 minutes;
--   The Abominable Greench 13602 (Winter Veil): 10 -> 3 minutes.
-- The Classic.Respawn level settings apply to them as before (rares are left out there). Each row changes only while it
-- still has the old time, so running it again changes nothing.
UPDATE `creature` SET `spawntimesecs` = 600 WHERE `guid` = 20002169 AND `id` = 731 AND `spawntimesecs` = 240;
UPDATE `creature` SET `spawntimesecs` = 600 WHERE `guid` = 20001348 AND `id` = 728 AND `spawntimesecs` = 240;
UPDATE `creature` SET `spawntimesecs` = 600 WHERE `guid` = 20001342 AND `id` = 730 AND `spawntimesecs` = 240;
UPDATE `creature` SET `spawntimesecs` = 1800 WHERE `guid` = 20000523 AND `id` = 818 AND `spawntimesecs` = 240;
UPDATE `creature` SET `spawntimesecs` = 3600 WHERE `guid` = 20080989 AND `id` = 471 AND `spawntimesecs` = 300;
UPDATE `creature` SET `spawntimesecs` = 300 WHERE `guid` = 20019107 AND `id` = 1978 AND `spawntimesecs` = 60;
UPDATE `creature` SET `spawntimesecs` = 180 WHERE `guid` = 20089424 AND `id` = 13602 AND `spawntimesecs` = 600;
