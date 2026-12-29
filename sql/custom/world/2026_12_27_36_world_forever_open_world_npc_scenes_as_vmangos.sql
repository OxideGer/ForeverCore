-- Open-world NPC scenes imported from VMaNGOS scripts: lines that never play and steps run by the wrong NPC.
--
-- 1. A VMaNGOS script that starts another script on a second NPC (START_SCRIPT with a target and data flag 2, so the
--    target runs it) came in as a timed action list on the caller itself (target_type 1). The caller then said the
--    other NPC's lines, walked the other NPC's path or attacked in its place. 26 of these calls now name the NPC by
--    spawn guid (VMaNGOS guid + 20000000) or by entry within the VMaNGOS radius. Where the started list talks, the
--    target gets copies of the text rows (same client text ids) under the group the list uses, and NPCs with no
--    script engine get the smart script one so they can run a list at all.
-- 2. Talk steps inside action lists came in with target_type 7 (action invoker). A list run from a waypoint or an
--    out-of-combat timer has no invoker, so SMART_ACTION_TALK finds no talker and nothing is said. Where the
--    VMaNGOS command spoke as its own source (target_type 0), the step now talks as the NPC running the list.
--    Live captures show these lines spoken (John Turner, Privateer Groy, Overlord Runthak, Razzle Sprysprocket,
--    Aedis Brom, Christoph Faral). Lists inside dungeons are left to the dungeon work.
-- Safe to run again.

-- 1. Started scripts run by the NPC VMaNGOS names.
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20079817,`target_param2`=1370 WHERE `entryorguid`=950001139 AND `source_type`=9 AND `id`=0 AND `action_type`=87 AND `target_type`=1; -- generic_scripts 136803: Brandon (guid 20079817)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20079816,`target_param2`=1371 WHERE `entryorguid`=950001139 AND `source_type`=9 AND `id`=1 AND `action_type`=87 AND `target_type`=1; -- generic_scripts 136803: Roman (guid 20079816)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20079753,`target_param2`=1477 WHERE `entryorguid`=950001155 AND `source_type`=9 AND `id`=1 AND `action_type`=87 AND `target_type`=1; -- generic_scripts 147807: Christoph Faral (guid 20079753)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20079753,`target_param2`=1477 WHERE `entryorguid`=950001156 AND `source_type`=9 AND `id`=0 AND `action_type`=87 AND `target_type`=1; -- generic_scripts 147808: Christoph Faral (guid 20079753)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20079753,`target_param2`=1477 WHERE `entryorguid`=950001156 AND `source_type`=9 AND `id`=2 AND `action_type`=87 AND `target_type`=1; -- generic_scripts 147808: Christoph Faral (guid 20079753)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20038111,`target_param2`=5699 WHERE `entryorguid`=950001227 AND `source_type`=9 AND `id`=5 AND `action_type`=87 AND `target_type`=1; -- generic_scripts 569602: Leona Tharpe (guid 20038111)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20038112,`target_param2`=5698 WHERE `entryorguid`=950001227 AND `source_type`=9 AND `id`=9 AND `action_type`=87 AND `target_type`=1; -- generic_scripts 569602: Joanna Whitehall (guid 20038112)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20024781,`target_param2`=10599 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=15 AND `action_type`=80 AND `target_type`=1; -- generic_scripts 306301: Hulfnar Stonetotem (guid 20024781)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20024784,`target_param2`=10600 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=16 AND `action_type`=80 AND `target_type`=1; -- generic_scripts 306301: Thontek Rumblehoof (guid 20024784)
UPDATE `smart_scripts` SET `target_type`=19,`target_param1`=1268,`target_param2`=25 WHERE `entryorguid`=950001309 AND `source_type`=9 AND `id`=3 AND `action_type`=87 AND `target_type`=1; -- creature_movement_scripts 126903: nearest Ozzie Togglevolt within 25 yd
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20009583,`target_param2`=1482 WHERE `entryorguid`=950001028 AND `source_type`=9 AND `id`=2 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 144625: Andrea Halloran (guid 20009583)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20045521,`target_param2`=6670 WHERE `entryorguid`=950000629 AND `source_type`=9 AND `id`=2 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 8986102: Westfall Woodworker (guid 20045521)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20045524,`target_param2`=842 WHERE `entryorguid`=950000629 AND `source_type`=9 AND `id`=0 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 8986102: Lumberjack (guid 20045524)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20045521,`target_param2`=6670 WHERE `entryorguid`=950000607 AND `source_type`=9 AND `id`=1 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 4552402: Westfall Woodworker (guid 20045521)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20045477,`target_param2`=842 WHERE `entryorguid`=950000607 AND `source_type`=9 AND `id`=2 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 4552402: Lumberjack (guid 20045477)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20045521,`target_param2`=6670 WHERE `entryorguid`=950000637 AND `source_type`=9 AND `id`=2 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 4547702: Westfall Woodworker (guid 20045521)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20044296,`target_param2`=842 WHERE `entryorguid`=950000637 AND `source_type`=9 AND `id`=0 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 4547702: Lumberjack (guid 20044296)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20045521,`target_param2`=6670 WHERE `entryorguid`=950000641 AND `source_type`=9 AND `id`=1 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 4429602: Westfall Woodworker (guid 20045521)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20081249,`target_param2`=11328 WHERE `entryorguid`=950000808 AND `source_type`=9 AND `id`=4 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 8134803: Eastvale Peasant (guid 20081249)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20081250,`target_param2`=11328 WHERE `entryorguid`=950000813 AND `source_type`=9 AND `id`=5 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 8124903: Eastvale Peasant (guid 20081250)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20081349,`target_param2`=11328 WHERE `entryorguid`=950000905 AND `source_type`=9 AND `id`=5 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 8125003: Eastvale Peasant (guid 20081349)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20081348,`target_param2`=11328 WHERE `entryorguid`=950000804 AND `source_type`=9 AND `id`=5 AND `action_type`=80 AND `target_type`=1; -- creature_movement_scripts 8125203: Eastvale Peasant (guid 20081348)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20048190,`target_param2`=1836 WHERE `entryorguid`=950000252 AND `source_type`=9 AND `id`=0 AND `action_type`=80 AND `target_type`=1; -- quest_end_scripts 5862: Scarlet Cavalier (guid 20048190)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20048188,`target_param2`=1836 WHERE `entryorguid`=950000252 AND `source_type`=9 AND `id`=1 AND `action_type`=80 AND `target_type`=1; -- quest_end_scripts 5862: Scarlet Cavalier (guid 20048188)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20049594,`target_param2`=1836 WHERE `entryorguid`=950000252 AND `source_type`=9 AND `id`=2 AND `action_type`=80 AND `target_type`=1; -- quest_end_scripts 5862: Scarlet Cavalier (guid 20049594)
UPDATE `smart_scripts` SET `target_type`=10,`target_param1`=20052005,`target_param2`=1836 WHERE `entryorguid`=950000252 AND `source_type`=9 AND `id`=3 AND `action_type`=80 AND `target_type`=1; -- quest_end_scripts 5862: Scarlet Cavalier (guid 20052005)

-- Text rows for the NPC that now speaks (copied from the caller's rows, same client text ids).
DELETE FROM `creature_text` WHERE `CreatureID`=1370 AND `GroupID`=1;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1370,1,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Brandon' FROM `creature_text` WHERE `CreatureID`=1368 AND `GroupID`=1; -- texts 147,157,158,166
DELETE FROM `creature_text` WHERE `CreatureID`=1370 AND `GroupID`=2;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1370,2,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Brandon' FROM `creature_text` WHERE `CreatureID`=1368 AND `GroupID`=2; -- texts 167,168,169,170
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=1 WHERE `entryorguid`=950001135 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Brandon says group 1
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=2 WHERE `entryorguid`=950001136 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Brandon says group 2
DELETE FROM `creature_text` WHERE `CreatureID`=1371 AND `GroupID`=3;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1371,3,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Roman' FROM `creature_text` WHERE `CreatureID`=1368 AND `GroupID`=3; -- texts 171,172,173,174
DELETE FROM `creature_text` WHERE `CreatureID`=1371 AND `GroupID`=4;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1371,4,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Roman' FROM `creature_text` WHERE `CreatureID`=1368 AND `GroupID`=4; -- texts 175,176,177
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=3 WHERE `entryorguid`=950001137 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Roman says group 3
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=4 WHERE `entryorguid`=950001138 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Roman says group 4
DELETE FROM `creature_text` WHERE `CreatureID`=1477 AND `GroupID`=1;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1477,1,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Christoph Faral' FROM `creature_text` WHERE `CreatureID`=1478 AND `GroupID`=1; -- texts 399,400,401,402
DELETE FROM `creature_text` WHERE `CreatureID`=1477 AND `GroupID`=2;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1477,2,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Christoph Faral' FROM `creature_text` WHERE `CreatureID`=1478 AND `GroupID`=2; -- texts 403,405,406,407
DELETE FROM `creature_text` WHERE `CreatureID`=1477 AND `GroupID`=3;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1477,3,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Christoph Faral' FROM `creature_text` WHERE `CreatureID`=1478 AND `GroupID`=3; -- texts 408,409,410,411
DELETE FROM `creature_text` WHERE `CreatureID`=1477 AND `GroupID`=4;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1477,4,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Christoph Faral' FROM `creature_text` WHERE `CreatureID`=1478 AND `GroupID`=4; -- texts 413,414,415,416
DELETE FROM `creature_text` WHERE `CreatureID`=1477 AND `GroupID`=5;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1477,5,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Christoph Faral' FROM `creature_text` WHERE `CreatureID`=1478 AND `GroupID`=5; -- texts 417,418,419,420
DELETE FROM `creature_text` WHERE `CreatureID`=1477 AND `GroupID`=6;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1477,6,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Christoph Faral' FROM `creature_text` WHERE `CreatureID`=1478 AND `GroupID`=6; -- texts 421,422,423,424
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=1 WHERE `entryorguid`=950001149 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Christoph Faral says group 1
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=2 WHERE `entryorguid`=950001150 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Christoph Faral says group 2
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=3 WHERE `entryorguid`=950001151 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Christoph Faral says group 3
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=4 WHERE `entryorguid`=950001152 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Christoph Faral says group 4
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=5 WHERE `entryorguid`=950001153 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Christoph Faral says group 5
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=6 WHERE `entryorguid`=950001154 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Christoph Faral says group 6
DELETE FROM `creature_text` WHERE `CreatureID`=5699 AND `GroupID`=6;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 5699,6,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Leona Tharpe' FROM `creature_text` WHERE `CreatureID`=5696 AND `GroupID`=6; -- texts 2017,2013,2014
DELETE FROM `creature_text` WHERE `CreatureID`=5699 AND `GroupID`=7;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 5699,7,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Leona Tharpe' FROM `creature_text` WHERE `CreatureID`=5696 AND `GroupID`=7; -- texts 2016,2012
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=6 WHERE `entryorguid`=950001221 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Leona Tharpe says group 6
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=7 WHERE `entryorguid`=950001222 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Leona Tharpe says group 7
DELETE FROM `creature_text` WHERE `CreatureID`=5698 AND `GroupID`=10;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 5698,10,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Joanna Whitehall' FROM `creature_text` WHERE `CreatureID`=5696 AND `GroupID`=10; -- texts 2018,2019,2024
DELETE FROM `creature_text` WHERE `CreatureID`=5698 AND `GroupID`=11;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 5698,11,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Joanna Whitehall' FROM `creature_text` WHERE `CreatureID`=5696 AND `GroupID`=11; -- texts 2027,2023
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=10 WHERE `entryorguid`=950001225 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Joanna Whitehall says group 10
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=11 WHERE `entryorguid`=950001226 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Joanna Whitehall says group 11
DELETE FROM `creature_text` WHERE `CreatureID`=1268 AND `GroupID`=10;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1268,10,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Ozzie Togglevolt' FROM `creature_text` WHERE `CreatureID`=1269 AND `GroupID`=10; -- texts 1891,1892,1893
DELETE FROM `creature_text` WHERE `CreatureID`=1268 AND `GroupID`=11;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1268,11,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Ozzie Togglevolt' FROM `creature_text` WHERE `CreatureID`=1269 AND `GroupID`=11; -- texts 1894,1895
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=10 WHERE `entryorguid`=950001307 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Ozzie Togglevolt says group 10
UPDATE `smart_scripts` SET `target_type`=1,`action_param1`=11 WHERE `entryorguid`=950001308 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Ozzie Togglevolt says group 11
DELETE FROM `creature_text` WHERE `CreatureID`=1836 AND `GroupID`=10;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1836,10,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Scarlet Cavalier' FROM `creature_text` WHERE `CreatureID`=1842 AND `GroupID`=0; -- texts 7321
DELETE FROM `creature_text` WHERE `CreatureID`=1836 AND `GroupID`=11;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1836,11,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Scarlet Cavalier' FROM `creature_text` WHERE `CreatureID`=1842 AND `GroupID`=1; -- texts 7319
DELETE FROM `creature_text` WHERE `CreatureID`=1836 AND `GroupID`=12;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1836,12,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Scarlet Cavalier' FROM `creature_text` WHERE `CreatureID`=1842 AND `GroupID`=2; -- texts 7320
DELETE FROM `creature_text` WHERE `CreatureID`=1836 AND `GroupID`=13;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1836,13,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Scarlet Cavalier' FROM `creature_text` WHERE `CreatureID`=1842 AND `GroupID`=3; -- texts 7323
DELETE FROM `creature_text` WHERE `CreatureID`=1836 AND `GroupID`=14;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
SELECT 1836,14,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,'Scarlet Cavalier' FROM `creature_text` WHERE `CreatureID`=1842 AND `GroupID`=4; -- texts 7322
UPDATE `smart_scripts` SET `action_param1`=10 WHERE `entryorguid`=950000248 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `action_param1`=0; -- Scarlet Cavalier says its own line
UPDATE `smart_scripts` SET `action_param1`=11 WHERE `entryorguid`=950000249 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `action_param1`=1; -- Scarlet Cavalier says its own line
UPDATE `smart_scripts` SET `action_param1`=12 WHERE `entryorguid`=950000249 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `action_param1`=2; -- Scarlet Cavalier says its own line
UPDATE `smart_scripts` SET `action_param1`=13 WHERE `entryorguid`=950000250 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `action_param1`=3; -- Scarlet Cavalier says its own line
UPDATE `smart_scripts` SET `action_param1`=14 WHERE `entryorguid`=950000251 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `action_param1`=4; -- Scarlet Cavalier says its own line

-- These had no script engine, so a list started on them did nothing.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (1370,1371,1477,5698,5699) AND `AIName`='' AND `ScriptName`=''; -- Brandon, Roman, Christoph Faral, Joanna Whitehall, Leona Tharpe

-- 2. Talk steps in waypoint and timer lists speak as the NPC running the list (229 steps).
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001116 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Corporal Keeshan 349 group 3 (texts 28)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001117 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Corporal Keeshan 349 group 4 (texts 29)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001110 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- The Defias Traitor 467 group 1 (texts 10)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000831 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Private Thorsen 738 group 0 (texts 103)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000832 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Private Thorsen 738 group 1 (texts 102)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000917 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Private Thorsen 738 group 2 (texts 23)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000918 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Private Thorsen 738 group 3 (texts 105)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000920 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Private Thorsen 738 group 4 (texts 106)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000928 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Matt 794 group 2 (texts 894)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001038 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Matt 794 group 3 (texts 893)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000930 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 17 (texts 714)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000931 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 18 (texts 704,712,713)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000932 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 19 (texts 702)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000933 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 20 (texts 692)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000934 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 21 (texts 691)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000935 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 22 (texts 688,689,690)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000935 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 23 (texts 685,686,687)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000936 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 24 (texts 683)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000936 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 25 (texts 684)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000937 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 26 (texts 729,730)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000938 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 27 (texts 726,727,728)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000939 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 28 (texts 725)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000940 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 29 (texts 724)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000941 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 30 (texts 721,722,723)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000942 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 31 (texts 716)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000942 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 32 (texts 717)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000942 AND `source_type`=9 AND `id`=4 AND `action_type`=1 AND `target_type`=7; -- Antonio Perelli 844 group 33 (texts 720)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001305 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Razzle Sprysprocket 1269 group 6 (texts 1884)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001306 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Razzle Sprysprocket 1269 group 7 (texts 1885)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001306 AND `source_type`=9 AND `id`=5 AND `action_type`=1 AND `target_type`=7; -- Razzle Sprysprocket 1269 group 8 (texts 1887)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001309 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Razzle Sprysprocket 1269 group 9 (texts 1888,1889,1890)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001020 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Mountaineer Brokk 1276 group 0 (texts 114)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001014 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Miner Grumnal 1360 group 0 (texts 124)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000648 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Justin 1368 group 0 (texts 1090)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001146 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Janey Anship 1413 group 0 (texts 201,203,204,205)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001147 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Janey Anship 1413 group 1 (texts 222,223,224,225)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001310 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Grimand Elmore 1416 group 7 (texts 9777)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001311 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Grimand Elmore 1416 group 8 (texts 9778)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001311 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Grimand Elmore 1416 group 9 (texts 9779)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001030 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Jesse Halloran 1445 group 0 (texts 3329)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001024 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Regina Halloran 1446 group 0 (texts 279)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001025 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Regina Halloran 1446 group 1 (texts 280)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001026 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Regina Halloran 1446 group 2 (texts 281)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001028 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Regina Halloran 1446 group 3 (texts 302)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001022 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Hargin Mundar 1476 group 2 (texts 320,319,321,318)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001023 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Hargin Mundar 1476 group 3 (texts 397)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000993 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Aedis Brom 1478 group 0 (texts 431)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001032 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Andrea Halloran 1482 group 0 (texts 307)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001032 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Andrea Halloran 1482 group 3 (texts 308)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001112 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Derina Rumdnul 1484 group 0 (texts 394,395,396)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001317 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Highlord Taelan Fordring 1842 group 9 (texts 7313)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001317 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Highlord Taelan Fordring 1842 group 10 (texts 7314)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001318 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Highlord Taelan Fordring 1842 group 11 (texts 7315)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001318 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Highlord Taelan Fordring 1842 group 12 (texts 7316)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001319 AND `source_type`=9 AND `id`=6 AND `action_type`=1 AND `target_type`=7; -- Highlord Taelan Fordring 1842 group 14 (texts 7370)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001319 AND `source_type`=9 AND `id`=9 AND `action_type`=1 AND `target_type`=7; -- Highlord Taelan Fordring 1842 group 15 (texts 7371)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001033 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Farrin Daris 2112 group 1 (texts 963,966,964,965)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001034 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Farrin Daris 2112 group 2 (texts 962,961,963,966)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001082 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Grel'borg the Miser 2417 group 0 (texts 596)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001083 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Grel'borg the Miser 2417 group 1 (texts 597)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000995 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Privateer Groy 2616 group 0 (texts 737,738,739)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000996 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Privateer Groy 2616 group 1 (texts 737,738,739)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Krang Stonehoof 3063 group 0 (texts 6005)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Krang Stonehoof 3063 group 1 (texts 6020)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=10 AND `action_type`=1 AND `target_type`=7; -- Krang Stonehoof 3063 group 2 (texts 6025)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=18 AND `action_type`=1 AND `target_type`=7; -- Krang Stonehoof 3063 group 3 (texts 6072,6073,6074)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=20 AND `action_type`=1 AND `target_type`=7; -- Krang Stonehoof 3063 group 4 (texts 6072,6073,6074)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=22 AND `action_type`=1 AND `target_type`=7; -- Krang Stonehoof 3063 group 5 (texts 6091)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=24 AND `action_type`=1 AND `target_type`=7; -- Krang Stonehoof 3063 group 6 (texts 6098)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=27 AND `action_type`=1 AND `target_type`=7; -- Krang Stonehoof 3063 group 7 (texts 6099)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001165 AND `source_type`=9 AND `id`=32 AND `action_type`=1 AND `target_type`=7; -- Krang Stonehoof 3063 group 8 (texts 6100)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001322 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Junder Brokk 3182 group 1 (texts 4307)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000820 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Greishan Ironstove 3291 group 1 (texts 996,995,997,998)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000820 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Greishan Ironstove 3291 group 2 (texts 996,995,997,998)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000820 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Greishan Ironstove 3291 group 3 (texts 996,995,997,998)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000820 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Greishan Ironstove 3291 group 4 (texts 996,995,997,998)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000820 AND `source_type`=9 AND `id`=4 AND `action_type`=1 AND `target_type`=7; -- Greishan Ironstove 3291 group 5 (texts 996,995,997,998)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000820 AND `source_type`=9 AND `id`=5 AND `action_type`=1 AND `target_type`=7; -- Greishan Ironstove 3291 group 6 (texts 996,995,997,998)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000848 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Zixil 3537 group 0 (texts 1122)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000849 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Zixil 3537 group 1 (texts 1119)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000850 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Zixil 3537 group 2 (texts 1123)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000964 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Falfindel Waywarder 4048 group 1 (texts 1398)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000964 AND `source_type`=9 AND `id`=10 AND `action_type`=1 AND `target_type`=7; -- Falfindel Waywarder 4048 group 2 (texts 1400)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001084 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Zamek 4709 group 1 (texts 1540)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001086 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Rizzle Brassbolts 4720 group 4 (texts 1542)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001086 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Rizzle Brassbolts 4720 group 5 (texts 1543)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001213 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Smiling Jim 4895 group 0 (texts 1632)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001213 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Smiling Jim 4895 group 1 (texts 1633)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001213 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Smiling Jim 4895 group 2 (texts 1634)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001213 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Smiling Jim 4895 group 3 (texts 1635)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000967 AND `source_type`=9 AND `id`=5 AND `action_type`=1 AND `target_type`=7; -- Kagoro 4972 group 1 (texts 1649)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000823 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Guard Lasiter 4973 group 0 (texts 1790,1791,1792)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000892 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Guard Lasiter 4973 group 1 (texts 1789,1791,1792)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001004 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Nurse Lillian 5042 group 1 (texts 1679,1680,1681,1682)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001005 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Nurse Lillian 5042 group 2 (texts 1683,1684,1685)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001218 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Roger 5607 group 0 (texts 1924)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001220 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Brother Malach 5661 group 7 (texts 1978)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001220 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Brother Malach 5661 group 8 (texts 1977)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001220 AND `source_type`=9 AND `id`=10 AND `action_type`=1 AND `target_type`=7; -- Brother Malach 5661 group 9 (texts 1980)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001220 AND `source_type`=9 AND `id`=11 AND `action_type`=1 AND `target_type`=7; -- Brother Malach 5661 group 10 (texts 8306)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001220 AND `source_type`=9 AND `id`=19 AND `action_type`=1 AND `target_type`=7; -- Brother Malach 5661 group 11 (texts 1984)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001220 AND `source_type`=9 AND `id`=20 AND `action_type`=1 AND `target_type`=7; -- Brother Malach 5661 group 12 (texts 8307)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001220 AND `source_type`=9 AND `id`=27 AND `action_type`=1 AND `target_type`=7; -- Brother Malach 5661 group 13 (texts 1985)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000643 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Sergeant Houser 5662 group 1 (texts 1964,1965,1966,1967)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000644 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Sergeant Houser 5662 group 2 (texts 1968,1969,1970,1971)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000645 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Sergeant Houser 5662 group 3 (texts 1963)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000901 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Sergeant Houser 5662 group 4 (texts 1963)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001223 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Gerard Abernathy 5696 group 8 (texts 2007,2008,2004)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001224 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Gerard Abernathy 5696 group 9 (texts 2009,2005,2006)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001227 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Gerard Abernathy 5696 group 4 (texts 1995)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001227 AND `source_type`=9 AND `id`=4 AND `action_type`=1 AND `target_type`=7; -- Gerard Abernathy 5696 group 5 (texts 2003,2002,1994,2000)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001342 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Theresa 5697 group 3 (texts 1997)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001342 AND `source_type`=9 AND `id`=4 AND `action_type`=1 AND `target_type`=7; -- Theresa 5697 group 4 (texts 1998)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001343 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Theresa 5697 group 5 (texts 1999)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 12 (texts 2049)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 13 (texts 2050)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=6 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 14 (texts 2051)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=11 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 15 (texts 2052)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=15 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 16 (texts 2053)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=19 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 17 (texts 2054)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=22 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 18 (texts 2055)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=27 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 19 (texts 2056)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=31 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 20 (texts 2057)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=35 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 21 (texts 2058)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=38 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 22 (texts 2059)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001232 AND `source_type`=9 AND `id`=43 AND `action_type`=1 AND `target_type`=7; -- Jezelle Pruitt 5702 group 23 (texts 2060)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 15 (texts 2061)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 16 (texts 2062)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=4 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 17 (texts 2075)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=7 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 18 (texts 2064)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=9 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 19 (texts 2063)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=11 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 20 (texts 2065)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=15 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 21 (texts 2066)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=17 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 22 (texts 2067)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=19 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 23 (texts 2068)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=23 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 24 (texts 2069)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=25 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 25 (texts 2070)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=27 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 26 (texts 2071)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=31 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 27 (texts 2072)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=32 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 28 (texts 2073)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001233 AND `source_type`=9 AND `id`=35 AND `action_type`=1 AND `target_type`=7; -- Apothecary Keever 5734 group 29 (texts 2074)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000575 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- John Turner 6175 group 1 (texts 2403,2401,2404,2402)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000576 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- John Turner 6175 group 2 (texts 2403,2401,2404,2402)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000577 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- John Turner 6175 group 3 (texts 2403,2401,2404,2402)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000851 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- John Turner 6175 group 4 (texts 2403,2401,2404,2402)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000852 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- John Turner 6175 group 5 (texts 2403,2401,2404,2402)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001021 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Bingles Blastenheimer 6577 group 0 (texts 2633)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000707 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Defias Dockmaster 6846 group 0 (texts 2874)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001101 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Sethir the Ancient 6909 group 0 (texts 3001)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001102 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Sethir the Ancient 6909 group 1 (texts 3002)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001103 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Sethir the Ancient 6909 group 2 (texts 2982)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001344 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Tiev Mordune 7007 group 1 (texts 3070)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001346 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Tiev Mordune 7007 group 2 (texts 3071)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001346 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Tiev Mordune 7007 group 3 (texts 3072)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001347 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Tiev Mordune 7007 group 4 (texts 3073)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000603 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Defias Tower Patroller 7052 group 1 (texts 3127)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000603 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Defias Tower Patroller 7052 group 3 (texts 3129)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000998 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Klaven Mortwake 7053 group 6 (texts 3094)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000998 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Klaven Mortwake 7053 group 7 (texts 3095)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000998 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Klaven Mortwake 7053 group 8 (texts 3093)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000998 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Klaven Mortwake 7053 group 9 (texts 3097)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000998 AND `source_type`=9 AND `id`=4 AND `action_type`=1 AND `target_type`=7; -- Klaven Mortwake 7053 group 10 (texts 3098)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000957 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Sprinkle 7583 group 5 (texts 6308)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000959 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Sprinkle 7583 group 6 (texts 6307)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001349 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Homing Robot OOX-17/TN 7784 group 2 (texts 3821)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001350 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Homing Robot OOX-17/TN 7784 group 3 (texts 3821)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001351 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Homing Robot OOX-09/HL 7806 group 2 (texts 3797)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001352 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Homing Robot OOX-09/HL 7806 group 3 (texts 3797)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001353 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Homing Robot OOX-22/FE 7807 group 2 (texts 3822)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001354 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Homing Robot OOX-22/FE 7807 group 3 (texts 3822)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001355 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Homing Robot OOX-22/FE 7807 group 4 (texts 3822)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001095 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Dorius Stonetender 8284 group 0 (texts 4345)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001097 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Dorius Stonetender 8284 group 2 (texts 4355)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001098 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Dorius Stonetender 8284 group 3 (texts 4356)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001099 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Dorius Stonetender 8284 group 4 (texts 4357)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001100 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Dorius Stonetender 8284 group 5 (texts 4363)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001100 AND `source_type`=9 AND `id`=5 AND `action_type`=1 AND `target_type`=7; -- Dorius Stonetender 8284 group 6 (texts 4359)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001100 AND `source_type`=9 AND `id`=6 AND `action_type`=1 AND `target_type`=7; -- Dorius Stonetender 8284 group 7 (texts 5944)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001364 AND `source_type`=9 AND `id`=5 AND `action_type`=1 AND `target_type`=7; -- Donova Snowden 9298 group 8 (texts 6233)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000595 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Opus 10262 group 0 (texts 5539)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000596 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Opus 10262 group 1 (texts 5540)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000597 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Opus 10262 group 2 (texts 5544)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000598 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Opus 10262 group 3 (texts 5546)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000599 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Opus 10262 group 4 (texts 5542)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000600 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Opus 10262 group 5 (texts 5545)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000601 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Opus 10262 group 6 (texts 5541)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000602 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Opus 10262 group 7 (texts 5543)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000649 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Raider Jhash 10676 group 0 (texts 5986)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001105 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- High Chief Winterfall 10738 group 0 (texts 6168)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000953 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Quixxil 10977 group 5 (texts 6320)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000954 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Quixxil 10977 group 6 (texts 6322)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000955 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Quixxil 10977 group 7 (texts 6317)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000956 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Quixxil 10977 group 8 (texts 6318)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000951 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Legacki 10978 group 5 (texts 6303)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000951 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Legacki 10978 group 6 (texts 6304)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000951 AND `source_type`=9 AND `id`=3 AND `action_type`=1 AND `target_type`=7; -- Legacki 10978 group 7 (texts 6305)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000952 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Legacki 10978 group 8 (texts 6302)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000646 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Caretaker Alen 11038 group 0 (texts 6406,6404,6408,6409)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000647 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Caretaker Alen 11038 group 1 (texts 6405,6407,6402,6403)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001365 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Kaya Flathoof 11856 group 1 (texts 8328)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001017 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Haggle 14041 group 0 (texts 9141)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001018 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Haggle 14041 group 1 (texts 9147)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001295 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Niby the Almighty 14469 group 9 (texts 9615,9616,9617)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001295 AND `source_type`=9 AND `id`=7 AND `action_type`=1 AND `target_type`=7; -- Niby the Almighty 14469 group 10 (texts 9618)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001295 AND `source_type`=9 AND `id`=11 AND `action_type`=1 AND `target_type`=7; -- Niby the Almighty 14469 group 11 (texts 9622)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000960 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Short John Mithril 14508 group 2 (texts 9731)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000825 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Smith Slagtree 14737 group 1 (texts 9959)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000980 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Gruk 14850 group 4 (texts 10066)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000980 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Gruk 14850 group 5 (texts 10267)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000981 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Gruk 14850 group 6 (texts 10184)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000981 AND `source_type`=9 AND `id`=2 AND `action_type`=1 AND `target_type`=7; -- Gruk 14850 group 7 (texts 10266)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000968 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Erk 14857 group 7 (texts 10198)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000968 AND `source_type`=9 AND `id`=7 AND `action_type`=1 AND `target_type`=7; -- Erk 14857 group 8 (texts 10206)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000969 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Erk 14857 group 9 (texts 10197)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000969 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Erk 14857 group 10 (texts 10205)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000970 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Erk 14857 group 11 (texts 10196)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000971 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Erk 14857 group 12 (texts 10250)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000971 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Erk 14857 group 13 (texts 10195)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000972 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Erk 14857 group 14 (texts 10249)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000973 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Mogg 14908 group 9 (texts 10301)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000974 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Mogg 14908 group 10 (texts 10299)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000975 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Mogg 14908 group 11 (texts 10298)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000976 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Mogg 14908 group 12 (texts 10297)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000977 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Mogg 14908 group 13 (texts 10296)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000978 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Mogg 14908 group 14 (texts 10295)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000979 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Mogg 14908 group 15 (texts 10293)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000979 AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7; -- Mogg 14908 group 16 (texts 10294)
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001071 AND `source_type`=9 AND `id`=0 AND `action_type`=1 AND `target_type`=7; -- Mogg 14908 group 17 (texts 10303)
