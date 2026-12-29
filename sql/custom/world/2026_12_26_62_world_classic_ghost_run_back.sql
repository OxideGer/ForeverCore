-- Classic 1.60: dying in a dungeon and running back in as a ghost.
--
-- 1) The Forever dungeons are entered through server-side area triggers (the official server's own are server-side too: Ruins of
--    Lordaeron uses area trigger 42348, live 2026-10-11). An area trigger only acts on a ghost when its action set allows it
--    (AreaTriggerActionSetFlag::AllowWhileGhost 0x8, AreaTrigger::UnitFitToActionRequirement). Ours had no flags, so a player who
--    died inside released to the graveyard outside, ran back as a ghost and the entrance did nothing: the corpse inside could not
--    be reached, and the only way back was the spirit healer. A ghost walks into a dungeon on every live server, and the retail
--    dungeon entrances and exits in this table carry the same flag (ActionSetFlags 10); the live flags of these Forever triggers
--    are not known (INFERRED). The exits get it too, so a ghost that went in can also walk out. City of Dalaran is entered through its Sewer Grate, which already lets ghosts through; its exit
--    trigger 2959 gets the flag like the others.
UPDATE `areatrigger_template` SET `ActionSetFlags` = `ActionSetFlags` | 0x8
WHERE `IsCustom` = 1 AND `Id` IN (300,301,302,303,304,305,320,321,322,323,324,325,326,327,328,329,2959,48197900,48197901);

-- 2) Three vanilla graveyards kept retail coordinates. The classic graveyard links (2026_09_30_01, from VMaNGOS game_graveyard_zone)
--    use the vanilla safe location ids, but our world_safe_locs rows for 31, 99 and 510 hold the retail spots of those ids, where no
--    spirit healer stands (our healers stand at the vanilla spots: 20040568 Ghost Walker Post, 20040537 Arathi, 20040548 Light's
--    Hope). A ghost from Maraudon (zone 2100 has only graveyard 31) was sent 1,100 yards from any spirit healer, and open-world
--    deaths in Desolace, Arathi Highlands and Eastern Plaguelands could land the same way. The vanilla positions are from the
--    cMaNGOS classic-db world_safe_locs table (GPL-3, positions only); Facing is in degrees here.
--    Old values: 31 (-448.311, 2512.65, 93.0773, 172) Ethel Rethor; 99 (-1307.66, -3192.15, 37.7853, 129) Eastern Road;
--    510 (2054.92, -5021.54, 74.3608, 207.05) Pestilent Scar.
UPDATE `world_safe_locs` SET `LocX` = -1443.49, `LocY` = 1973.37, `LocZ` = 85.4907, `Facing` = 0,
    `Comment` = 'Desolace, Ghost Walker Post GY (vanilla spot of 31)' WHERE `ID` = 31 AND `MapID` = 1;
UPDATE `world_safe_locs` SET `LocX` = -1472.29, `LocY` = -2617.96, `LocZ` = 49.2765, `Facing` = 319,
    `Comment` = 'Arathi Highlands GY (vanilla spot of 99)' WHERE `ID` = 99 AND `MapID` = 0;
UPDATE `world_safe_locs` SET `LocX` = 2116.79, `LocY` = -5287.34, `LocZ` = 81.132, `Facing` = 0,
    `Comment` = 'Eastern Plaguelands, Light''s Hope Chapel GY (vanilla spot of 510)' WHERE `ID` = 510 AND `MapID` = 0;
