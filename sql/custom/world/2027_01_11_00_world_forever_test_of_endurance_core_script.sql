-- Test of Endurance event 747 back to the core script (script and database cross-check, 12-25). This file must sort after
-- 2026_12_31_93, which adds the smart script rows; run before it (as world 2026_12_29_74 did) they came straight back.
-- Safe to run again: every row is replaced or removed by key.

-- Test of Endurance (1150, Thousand Needles): two files ported the same VMaNGOS script. 2026_12_26_33 bound event 747 (Harpy
--    Foodstuffs) to classic_event_test_of_endurance and Grenka Bloodscreech 4490 to classic_npc_grenka_bloodscreech; the later
--    2026_12_31_93 moved event 747 to SmartAI waves that also summon Grenka. Both ran: the smart script sent four harpies and
--    Grenka, then her own script hid her and sent three more waves with no player to attack, and she showed up 35 s late and idle.
--    Event 747 goes back to the core script, which sends the waves through Grenka and gives her the player; the smart script
--    rows for the event go.
DELETE FROM `event_script_names` WHERE `Id` = 747;
INSERT INTO `event_script_names` (`Id`, `ScriptName`) VALUES
(747, 'classic_event_test_of_endurance');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 747 AND `source_type` = 3;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 950090189 AND `source_type` = 9;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceGroup` = 1 AND `SourceEntry` = 747 AND `SourceId` = 3;
