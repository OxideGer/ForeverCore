-- City of Dalaran (map 2959): nobody could leave through the sewers (Discord bug report 2026-12-23).
-- The exit trigger (areatrigger 2959, 2026_11_29_50) was at 315.0 388.9 67.81, which cannot be walked to: on the navmesh the
-- closest floor that connects to the landing spot is 5.6 yd away, and the trigger reaches 2.5 yd plus the player's own size.
-- It moves to the outer end of the sewer pipe. The navmesh has one unbroken way from the landing spot (309.8 384.0 67.5) down the
-- pipe to 387.5 532.5 43.6, right behind the Sewer Grate, which stands at 388.8 537.4 45.8 on map 0 (both maps use the same
-- coordinates there). It still sends players to safe location 1104148 in front of the grate.
-- INFERRED: the exact spot and the radius of 3 yd (no live capture of a player walking out).
-- Safe to run again.
UPDATE `areatrigger` SET `PosX` = 387.0, `PosY` = 532.0, `PosZ` = 43.6,
    `Comment` = 'City of Dalaran (dungeon) - exit (the end of the sewer pipe, behind the Sewer Grate)'
WHERE `SpawnId` = 2959 AND `MapId` = 2959;
UPDATE `areatrigger_create_properties` SET `ShapeData0` = 3, `ShapeData1` = 3 WHERE `Id` = 2959 AND `IsCustom` = 1;
