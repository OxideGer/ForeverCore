-- Hyjal Summit way in (Summit of Eternity, map 1): the trigger now sits on the client's own portal swirl.
-- Bayshorian (Discord 21 Dec, 0.1.44) found a green swirl drawn by the client map itself at Mount Hyjal 84.9, 33.2: walking into it
-- did nothing and an invisible wall stopped him, while our portal object at 89, 32 worked. The dev server's vmaps (PC scan 21 Dec)
-- show it as a thin upright model (FILE0077A17B, about 14 yd wide and 15 yd high) at 5539.12 -3877.90 with collision walls behind
-- it (y -3891 to -3901). That is the map's built-in raid entrance (also the DungeonJournal pin, 85.0 33.0), so the trigger moves
-- there (ground 1620.9; the 8 yd cylinder covers the whole swirl) and our own portal object 48181110 goes, since the map already
-- draws the swirl. The way out / .tele HyjalSummitEntrance stand in front of it (PC ground check), facing the swirl.
-- Replaces the spots of 2026_12_12_82/84, 2026_12_17_83 and 2026_12_20_81. INFERRED: that live uses this swirl (no live data).
-- Safe to run again (absolute values).
DELETE FROM `gameobject` WHERE `guid` = 48181110 AND `id` = 620184;
UPDATE `areatrigger` SET `PosX` = 5539.12, `PosY` = -3877.9, `PosZ` = 1620.9,
    `Comment` = 'Hyjal Summit - raid entrance, the client map''s portal swirl at Mount Hyjal 84.9 33.2 (Summit of Eternity)'
WHERE `SpawnId` = 48181904 AND `IsCustom` = 1;
UPDATE `world_safe_locs` SET `LocX` = 5546.0, `LocY` = -3860.0, `LocZ` = 1616.3, `Facing` = 4.345,
    `Comment` = 'Hyjal Summit (raid) - exit outside, in front of the portal swirl (Mount Hyjal 84.9 33.2), ground checked 21 Dec'
WHERE `ID` = 1104150 AND `MapID` = 1;
UPDATE `game_tele` SET `position_x` = 5546.0, `position_y` = -3860.0, `position_z` = 1616.3, `orientation` = 4.345, `map` = 1
WHERE `id` = 2363 AND `name` = 'HyjalSummitEntrance';
