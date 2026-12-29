-- Champions' Hall (Stormwind) and Hall of Legends (Orgrimmar): ordinary rooms of their city, as on live and as 2026_12_14_00 made them.
-- 2026_12_27_47 (never in a release) brought the 1.12 doors back: walking in loaded the old separate copy of the hall (maps 449 and
-- 450), away from the vendors who stand in the room itself (live spawns on maps 0 and 1). This takes the doors out again on a server
-- that ran it. The vendors ask for their ranks item by item, so the room needs no rank check. Safe to run again.
DELETE FROM `areatrigger_teleport` WHERE `ID` IN (2527, 2532);
DELETE FROM `areatrigger_scripts` WHERE `entry` IN (2527, 2532) AND `ScriptName` IN ('classic_at_hall_of_legends', 'classic_at_champions_hall');
