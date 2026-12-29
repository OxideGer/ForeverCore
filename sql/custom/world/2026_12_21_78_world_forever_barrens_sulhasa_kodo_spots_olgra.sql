-- The Barrens, three Discord reports (dreamcye, 2026-12-22).
--
-- Sulhasa (14242, 47.9 77.6) is not a flight master. Live's Sulhasa is a quest giver only (Field to Clear 98093; EG Link builds
-- 70862 and 70959 list QuestGiver and nothing else, while the real wind rider masters Omusa Thunderhorn 10378 and Shardi 11899 list
-- TaxiNode). Ours still carried the old template's <Wind Rider Master> title and the flight master and gossip flags, so she opened
-- a flight map away from any flight point.
UPDATE `creature_template` SET `npcflag` = 2, `subname` = '' WHERE `entry` = 14242;
--
-- Four kodos standing still at 44.0 80.1 (-3803 -1845). They were a copy of the Barrens kodo herd: the restore of 2026-11-02 brought
-- back the herd's spawn points from AnoCore (guids 15135, 15141, 15142, 15144 and their alternatives 9100499-9100504, pools
-- 1700017-1700020 in mother pool 1700001), with no path and no formation. The same herd is already in the world from VMaNGOS (guids
-- 20015135-20015144, leader 20015144 on path 800151440 with its formation), and that one walks. The standing copy goes.
DELETE FROM `creature` WHERE `guid` IN (15135,15141,15142,15144,9100499,9100500,9100501,9100502,9100503,9100504);
DELETE FROM `creature_addon` WHERE `guid` IN (15135,15141,15142,15144,9100499,9100500,9100501,9100502,9100503,9100504);
DELETE FROM `pool_members` WHERE `type` = 0 AND `spawnId` IN (15135,15141,15142,15144,9100499,9100500,9100501,9100502,9100503,9100504);
DELETE FROM `pool_members` WHERE `type` = 2 AND `spawnId` IN (1700017,1700018,1700019,1700020);
DELETE FROM `pool_template` WHERE `entry` IN (1700001,1700017,1700018,1700019,1700020);
--
-- Ghost of Olgra (268614, Crossroads, Her Name Is Olgra 95774) could be attacked: the restored template had faction 32, which has no
-- friend group, so every player saw her as neutral and attackable. She is the spirit of a Horde healer standing by Mankrik; live
-- data has no row for her, so she takes 35 (friendly to all). INFERRED.
UPDATE `creature_template` SET `faction` = 35 WHERE `entry` = 268614;
-- Safe to run again.
