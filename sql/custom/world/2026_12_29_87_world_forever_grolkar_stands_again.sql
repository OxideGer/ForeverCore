-- Grolkar 253163 gives and takes Big, No, MASSIVE Iron Axes 92818 (Forever quest, giver and ender rows from
-- 2026_11_05_99), but stands nowhere: that file put him at guid 25316300, and the Stockade's Defias spawn holds that guid now,
-- so his row is gone on our world and the quest cannot be taken. He comes back at the same spot under a guid of our own block,
-- only while no Grolkar stands anywhere. Spot and height as 2026_11_05_99 (public Forever data); not seen in live captures.
-- Safe to run again.
DELETE FROM `creature` WHERE `guid`=48198590 AND `id`=253163;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT 48198590,253163,1,0,0,'0',0,0,0,-1,0,0,-1874.3,1095.24,91.958,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=253163) AND NOT EXISTS (SELECT 1 FROM `creature` WHERE `guid`=48198590);
