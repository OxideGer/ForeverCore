-- Zones against the December 2026 live captures (35 sessions): where a released ghost appears (SMSG_DEATH_RELEASE_LOC, the
-- graveyard's own position) and which graveyards the server lists for a zone (SMSG_REQUEST_CEMETERY_LIST_RESPONSE), and the weather
-- live sends per zone (SMSG_WEATHER).

-- Riverglades: live releases put the ghost at -9175.0, -4895.0, 56.0 (Farholde Keep, 4 sessions) and -8230.0, -5577.0, 6.0
-- (Powderfuse Port, 4 sessions). Ours stood 105 and 58 yards off (spots inferred from probes). The spirit healers keep their place
-- next to their graveyard (Farholde on the spot, Powderfuse 4 yards east, as before).
UPDATE `world_safe_locs` SET `LocX`=-9175.0, `LocY`=-4895.0, `LocZ`=56.0,
`Comment`='Forever: Riverglades, Farholde Keep GY (live release spot)' WHERE `ID`=1101200;
UPDATE `world_safe_locs` SET `LocX`=-8230.0, `LocY`=-5577.0, `LocZ`=6.0,
`Comment`='Forever: Riverglades, Powderfuse Port GY (live release spot)' WHERE `ID`=1101202;
UPDATE `creature` SET `position_x`=-9175.0, `position_y`=-4895.0, `position_z`=56.0 WHERE `guid`=47220000 AND `id`=6491;
UPDATE `creature` SET `position_x`=-8226.0, `position_y`=-5577.0, `position_z`=6.0 WHERE `guid`=47220002 AND `id`=6491;

-- Krol'dok Stronghold (zone 16842): live sends a dead player to graveyard 11024 at -7948.2, -4845.9, 26.9 on the Riverglades map
-- (17 releases in 2 sessions); a spirit healer stands there at -7941.0, -4842.1, 27.0 (static spot seen in 20 creates). Ours sent
-- them to Turner's Logging Camp, a thousand yards away. Facing is not in the release message: 0.
DELETE FROM `world_safe_locs` WHERE `ID`=11024;
INSERT INTO `world_safe_locs` (`ID`,`MapID`,`LocX`,`LocY`,`LocZ`,`Facing`,`TransportSpawnId`,`Comment`) VALUES
(11024,0,-7948.2,-4845.9,26.9,0,NULL,'Forever: Krol''dok Stronghold GY, Riverglades (live release spot)');
DELETE FROM `graveyard_zone` WHERE `GhostZone`=16842 AND `ID` IN (1101203,11024);
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Comment`) VALUES
(11024,16842,'Krol''dok Stronghold (dungeon) - Krol''dok Stronghold GY (live)');
DELETE FROM `creature` WHERE `guid`=48208000;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,
`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48208000,6491,0,0,0,'0',0,0,0,-1,0,0,-7941.0,-4842.1,27.0,0,490,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);

-- Razorfen Kraul and Razorfen Downs: live releases from inside Razorfen Downs go to Camp Taurajo (-2518, -1973), and both dungeons
-- list only Camp Taurajo (229). Ours linked them to the old Great Lift graveyard 39 only.
DELETE FROM `graveyard_zone` WHERE `GhostZone` IN (491,722) AND `ID` IN (39,229);
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Comment`) VALUES
(229,491,'Razorfen Kraul - The Barrens, Camp Taurajo GY (live)'),
(229,722,'Razorfen Downs - The Barrens, Camp Taurajo GY (live)');

-- Maraudon: live releases from the instance and from its outer caves (3 times, 2 sessions) go to Ghost Walker Post (1421).
DELETE FROM `graveyard_zone` WHERE `GhostZone`=2100 AND `ID`=1421;
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Comment`) VALUES (1421,2100,'Maraudon - Desolace, Ghost Walker Post GY (live)');

-- Graveyards live lists for a zone that ours does not link: Razor Hill for the Barrens, Twilight Vale for Ashenvale.
DELETE FROM `graveyard_zone` WHERE (`ID`,`GhostZone`) IN ((32,17),(469,331));
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Comment`) VALUES
(32,17,'The Barrens - Durotar, Razor Hill GY (live list)'),
(469,331,'Ashenvale - Darkshore, Twilight Vale GY (live list)');

-- The Barrens: live rains there (rain 579 at intensity 0.6-0.8 for 11% of 164 minutes in December); ours had no weather. Winter
-- chance like Arathi Highlands (23 here, 12% of the time live). Other seasons are not measured: left at 0.
DELETE FROM `game_weather` WHERE `zone`=17;
INSERT INTO `game_weather` (`zone`,`spring_rain_chance`,`spring_snow_chance`,`spring_storm_chance`,`summer_rain_chance`,`summer_snow_chance`,
`summer_storm_chance`,`fall_rain_chance`,`fall_snow_chance`,`fall_storm_chance`,`winter_rain_chance`,`winter_snow_chance`,`winter_storm_chance`,`ScriptName`) VALUES
(17,0,0,0,0,0,0,0,0,0,20,0,0,'');
