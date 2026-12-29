-- Hyjal Summit way in (Summit of Eternity, map 1): the portal now stands inside the stone arch. The dev server's own vmaps (PC
-- scan 21 Dec) show a green ruin arch (azrelfruin_green01, scale 1.35, about 24 yd wide and 23 yd high) at 5526.31 -4034.67
-- 1671.35 with the two torches in front of it. Live guides put the way in at Mount Hyjal 89, 32 (this spot). Since 0.1.44 the
-- portal stood about 3.4 yd in front of the arch, between the torches; in 0.1.43 about 23 yd away. The portal object and its
-- trigger move together into the arch, facing out of it (0.2, PC measured). The way out / .tele spot (1104150, 2363) stays
-- where it is and now faces the arch. Safe to run again (absolute values).
UPDATE `gameobject` SET `position_x` = 5526.31, `position_y` = -4034.67, `position_z` = 1671.4, `orientation` = 0.2,
    `rotation0` = 0, `rotation1` = 0, `rotation2` = 0.0998, `rotation3` = 0.995
WHERE `guid` = 48181110 AND `id` = 620184;
UPDATE `areatrigger` SET `PosX` = 5526.31, `PosY` = -4034.67, `PosZ` = 1671.9 WHERE `SpawnId` = 48181904 AND `IsCustom` = 1;
UPDATE `world_safe_locs` SET `Facing` = 4.264 WHERE `ID` = 1104150 AND `MapID` = 1;
UPDATE `game_tele` SET `orientation` = 4.264 WHERE `id` = 2363 AND `name` = 'HyjalSummitEntrance';
