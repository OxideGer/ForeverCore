-- WoW Forever: Searing Gorge, the Searing Lava Spiders 5857 around the Slag Pit and the Cauldron rim become live's Famished
-- Blackworg 269254. Live captures (13 sessions, 71139-71619) show Blackworg standing on 12 of our 5857 spots (1-16 yd) and never
-- a 5857 there; EG Link never recorded 5857 in any build (it does record the other spider, 5858, which we keep and which the
-- captures show where we spawn it). Nothing hangs on these spawns: no quest giver, quest item or reachable objective (27980 is a
-- later-expansion quest nobody offers), no reputation. Only the 12 spots the captures watched are changed; the 14 other 5857
-- spawns lie where no capture looked and stay. Added: Famished Blackworg at the captured spots none of our 8 covers (15 yd
-- clusters of 159 captured units, 28 in all; up to 20 were seen at once in one session), captured height and facing, wandering like ours.
-- Guarded on guid + entry. Undo: ow2-1225-UNDO-2026_12_28_51.sql (library). Safe to run again.
DELETE FROM `spawn_group` WHERE `spawnType`=0 AND `spawnId` IN (SELECT `guid` FROM `creature` WHERE `guid` IN (20005611,20005651,20005652,20005667,20005704,20005705,20005706,20005707,20005708,20005709,20005790,20006220) AND `id`=5857);
DELETE FROM `creature` WHERE `guid` IN (20005611,20005651,20005652,20005667,20005704,20005705,20005706,20005707,20005708,20005709,20005790,20006220) AND `id`=5857;
DELETE FROM `creature` WHERE `guid` BETWEEN 48198400 AND 48198419;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`VerifiedBuild`) VALUES
(48198400,269254,0,0,0,'0',0,0,0,-1,0,0,-7348.08,-1608.69,294.99,1.268,300,5,0,NULL,1,0),
(48198401,269254,0,0,0,'0',0,0,0,-1,0,0,-7334.25,-1661.55,288.69,0.59,300,5,0,NULL,1,0),
(48198402,269254,0,0,0,'0',0,0,0,-1,0,0,-7167.35,-1609.61,245.8,0.78,300,5,0,NULL,1,0),
(48198403,269254,0,0,0,'0',0,0,0,-1,0,0,-7125.44,-1567.17,244.42,1.146,300,5,0,NULL,1,0),
(48198404,269254,0,0,0,'0',0,0,0,-1,0,0,-7035.16,-1432.82,242.69,5.75,300,5,0,NULL,1,0),
(48198405,269254,0,0,0,'0',0,0,0,-1,0,0,-7032.14,-1400.21,240.36,3.113,300,5,0,NULL,1,0),
(48198406,269254,0,0,0,'0',0,0,0,-1,0,0,-7354.13,-1639.68,293.95,1.239,300,5,0,NULL,1,0),
(48198407,269254,0,0,0,'0',0,0,0,-1,0,0,-7000.68,-1463.91,242.79,5.903,300,5,0,NULL,1,0),
(48198408,269254,0,0,0,'0',0,0,0,-1,0,0,-7136.68,-1549.47,242.11,2.305,300,5,0,NULL,1,0),
(48198409,269254,0,0,0,'0',0,0,0,-1,0,0,-7019.84,-1381.16,242.19,2.323,300,5,0,NULL,1,0),
(48198410,269254,0,0,0,'0',0,0,0,-1,0,0,-7045.72,-1570.12,243.73,2.373,300,5,0,NULL,1,0),
(48198411,269254,0,0,0,'0',0,0,0,-1,0,0,-6984.81,-1460.41,242.39,3.35,300,5,0,NULL,1,0),
(48198412,269254,0,0,0,'0',0,0,0,-1,0,0,-7061.43,-1417.69,240.34,3.326,300,5,0,NULL,1,0),
(48198413,269254,0,0,0,'0',0,0,0,-1,0,0,-7040.7,-1414.07,240.54,5.118,300,5,0,NULL,1,0),
(48198414,269254,0,0,0,'0',0,0,0,-1,0,0,-7046.89,-1465.49,242.66,3.637,300,5,0,NULL,1,0),
(48198415,269254,0,0,0,'0',0,0,0,-1,0,0,-7020.35,-1466.17,241.62,3.179,300,5,0,NULL,1,0),
(48198416,269254,0,0,0,'0',0,0,0,-1,0,0,-7198.52,-1575.02,238.86,4.027,300,5,0,NULL,1,0),
(48198417,269254,0,0,0,'0',0,0,0,-1,0,0,-7104.02,-1534.02,244.8,0.68,300,5,0,NULL,1,0),
(48198418,269254,0,0,0,'0',0,0,0,-1,0,0,-7183.51,-1612.08,241.14,4.685,300,5,0,NULL,1,0),
(48198419,269254,0,0,0,'0',0,0,0,-1,0,0,-6992.52,-1482.46,242.09,5.395,300,5,0,NULL,1,0);
