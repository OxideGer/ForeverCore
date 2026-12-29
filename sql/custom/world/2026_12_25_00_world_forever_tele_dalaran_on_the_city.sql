-- .tele Dalaran (player report 2026-12-24, BUGS-ALL row 972): the GM teleport put the player at 272 380 92.6 on map 0, under the
-- floating city, so they fell to their death. In the base data the name "Dalaran" is the Northrend city (map 571), which this
-- client has no map for. Point it at the platform where the Skyborne Portal to Dalaran lands players (spell 1278902, world
-- 2026_11_08_45), half a yard above the floor there: live's creatures on that platform stand at z 110.829.
-- Other "Dalaran..." names (DalaranCrater, CityOfDalaran, DalaranCityForever, ...) are left alone. Safe to run again.
UPDATE `game_tele` SET `position_x`=455.13, `position_y`=444.87, `position_z`=111.35, `orientation`=1.10, `map`=0 WHERE `name`='Dalaran';
SET @tele_id := (SELECT COALESCE(MAX(`id`),0)+1 FROM `game_tele`);
INSERT INTO `game_tele` (`id`,`position_x`,`position_y`,`position_z`,`orientation`,`map`,`name`)
SELECT @tele_id, 455.13, 444.87, 111.35, 1.10, 0, 'Dalaran' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `game_tele` WHERE `name`='Dalaran');
