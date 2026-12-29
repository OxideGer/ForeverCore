-- WoW Forever: more quest scenes VMaNGOS has that ours lacked (second batch, from the creature spells thread's script inventory).
-- VMaNGOS world (2021 dump + all migrations) quest_start_scripts / quest_end_scripts; texts are Blizzard broadcast texts.
-- Safe to run again: each block deletes its own rows by key first; AIName is only set where it is still empty.

-- 1. In Search of Thaelrid (1198, Blackfathom Deeps): Argent Guard Thaelrid says "Help arrives at last..." at the hand-in.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4787 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=4787 AND `source_type`=0 AND `id` IN (40);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4787,0,40,0,20,0,100,0,1198,0,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Argent Guard Thaelrid - On Quest 1198 Rewarded - Say line 0');

-- 2. Catalogue of the Wayward (5164): Jeziba turns to the catalogue, says "Study it, $n", points, then turns back.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10976 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=10976 AND `source_type`=0 AND `id` IN (40,41,42,43,44,45,46,47);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10976,0,40,0,19,0,100,0,5164,0,0,0,0,67,51641,1000,1000,0,0,100,1,0,0,0,0,0,0,0,'Jeziba - On Quest 5164 Taken - Timed event 51641 in 1 s'),
(10976,0,41,0,59,0,100,0,51641,0,0,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.174533,'Jeziba - On timed event 51641 - Turn to the catalogue'),
(10976,0,42,0,59,0,100,0,51641,0,0,0,0,67,51642,1000,1000,0,0,100,1,0,0,0,0,0,0,0,'Jeziba - On timed event 51641 - Timed event 51642 in 1 s'),
(10976,0,43,0,59,0,100,0,51642,0,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jeziba - On timed event 51642 - Say line 0'),
(10976,0,44,0,59,0,100,0,51642,0,0,0,0,67,51643,1000,1000,0,0,100,1,0,0,0,0,0,0,0,'Jeziba - On timed event 51642 - Timed event 51643 in 1 s'),
(10976,0,45,0,59,0,100,0,51643,0,0,0,0,5,25,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jeziba - On timed event 51643 - Play emote Point'),
(10976,0,46,0,59,0,100,0,51643,0,0,0,0,67,51644,2000,2000,0,0,100,1,0,0,0,0,0,0,0,'Jeziba - On timed event 51643 - Timed event 51644 in 2 s'),
(10976,0,47,0,59,0,100,0,51644,0,0,0,0,66,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jeziba - On timed event 51644 - Face home');

-- 3. Nek'rosh's Gambit (465): the Dragonmaw catapult sets Dun Modr's camp ablaze: flame and black smoke at once, more flames after
--    4 seconds, white smoke after 34 seconds (VMaNGOS objects 34007-34022 = ours 30034007-30034022).
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=1609 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=1609 AND `source_type`=1 AND `id` IN (40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1609,1,40,0,20,0,100,0,465,0,0,0,0,70,40,0,0,0,0,0,14,30034011,1604,0,0,0,0,0,'Dragonmaw Catapult - On Quest 465 Rewarded - Respawn Black Smoke Emitter (40 s)'),
(1609,1,41,0,20,0,100,0,465,0,0,0,0,70,39,0,0,0,0,0,14,30034010,1607,0,0,0,0,0,'Dragonmaw Catapult - On Quest 465 Rewarded - Respawn Big Flame Emitter (39 s)'),
(1609,1,42,0,20,0,100,0,465,0,0,0,0,70,39,0,0,0,0,0,14,30034009,1607,0,0,0,0,0,'Dragonmaw Catapult - On Quest 465 Rewarded - Respawn Big Flame Emitter (39 s)'),
(1609,1,43,0,20,0,100,0,465,0,0,0,0,70,39,0,0,0,0,0,14,30034008,1607,0,0,0,0,0,'Dragonmaw Catapult - On Quest 465 Rewarded - Respawn Big Flame Emitter (39 s)'),
(1609,1,44,0,20,0,100,0,465,0,0,0,0,70,39,0,0,0,0,0,14,30034007,1607,0,0,0,0,0,'Dragonmaw Catapult - On Quest 465 Rewarded - Respawn Big Flame Emitter (39 s)'),
(1609,1,45,0,20,0,100,0,465,0,0,0,0,67,4651,4000,4000,0,0,100,1,0,0,0,0,0,0,0,'Dragonmaw Catapult - On Quest 465 Rewarded - Timed event 4651 in 4 s'),
(1609,1,46,0,59,0,100,0,4651,0,0,0,0,70,37,0,0,0,0,0,14,30034012,1607,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4651 - Respawn Big Flame Emitter (37 s)'),
(1609,1,47,0,59,0,100,0,4651,0,0,0,0,70,37,0,0,0,0,0,14,30034013,1607,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4651 - Respawn Big Flame Emitter (37 s)'),
(1609,1,48,0,59,0,100,0,4651,0,0,0,0,70,37,0,0,0,0,0,14,30034014,1607,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4651 - Respawn Big Flame Emitter (37 s)'),
(1609,1,49,0,59,0,100,0,4651,0,0,0,0,70,37,0,0,0,0,0,14,30034015,1607,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4651 - Respawn Big Flame Emitter (37 s)'),
(1609,1,50,0,59,0,100,0,4651,0,0,0,0,70,37,0,0,0,0,0,14,30034016,1604,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4651 - Respawn Black Smoke Emitter (37 s)'),
(1609,1,51,0,20,0,100,0,465,0,0,0,0,67,4652,34000,34000,0,0,100,1,0,0,0,0,0,0,0,'Dragonmaw Catapult - On Quest 465 Rewarded - Timed event 4652 in 34 s'),
(1609,1,52,0,59,0,100,0,4652,0,0,0,0,70,32,0,0,0,0,0,14,30034021,1605,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4652 - Respawn White Smoke Emitter (32 s)'),
(1609,1,53,0,59,0,100,0,4652,0,0,0,0,70,32,0,0,0,0,0,14,30034020,1605,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4652 - Respawn White Smoke Emitter (32 s)'),
(1609,1,54,0,59,0,100,0,4652,0,0,0,0,70,32,0,0,0,0,0,14,30034019,1605,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4652 - Respawn White Smoke Emitter (32 s)'),
(1609,1,55,0,59,0,100,0,4652,0,0,0,0,70,32,0,0,0,0,0,14,30034018,1605,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4652 - Respawn White Smoke Emitter (32 s)'),
(1609,1,56,0,59,0,100,0,4652,0,0,0,0,70,32,0,0,0,0,0,14,30034022,1605,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4652 - Respawn White Smoke Emitter (32 s)'),
(1609,1,57,0,59,0,100,0,4652,0,0,0,0,70,32,0,0,0,0,0,14,30034017,1605,0,0,0,0,0,'Dragonmaw Catapult - On timed event 4652 - Respawn White Smoke Emitter (32 s)');

-- 4. Stones of Binding (651): the Stone of Inner Binding lights up in a tall yellow column for 62 seconds.
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=2702 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=2702 AND `source_type`=1 AND `id` IN (40);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2702,1,40,0,20,0,100,0,651,0,0,0,0,70,62,0,0,0,0,0,14,30030239,2870,0,0,0,0,0,'Stone of Inner Binding - On Quest 651 Rewarded - Respawn Yellow aura column (62 s)');

-- 5. Raene's Cleansing (1028): wisps rise from the Hidden Shrine a second after the hand-in.
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=19024 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=19024 AND `source_type`=1 AND `id` IN (40,41,42,43,44,45,46);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19024,1,40,0,20,0,100,0,1028,0,0,0,0,67,10281,1000,1000,0,0,100,1,0,0,0,0,0,0,0,'Hidden Shrine - On Quest 1028 Rewarded - Timed event 10281 in 1 s'),
(19024,1,41,0,59,0,100,0,10281,0,0,0,0,70,13,0,0,0,0,0,14,30009751,19539,0,0,0,0,0,'Hidden Shrine - On timed event 10281 - Respawn Medium Wisp (13 s)'),
(19024,1,42,0,59,0,100,0,10281,0,0,0,0,70,13,0,0,0,0,0,14,30009752,19539,0,0,0,0,0,'Hidden Shrine - On timed event 10281 - Respawn Medium Wisp (13 s)'),
(19024,1,43,0,59,0,100,0,10281,0,0,0,0,70,10,0,0,0,0,0,14,30009753,19540,0,0,0,0,0,'Hidden Shrine - On timed event 10281 - Respawn Large Wisp (10 s)'),
(19024,1,44,0,59,0,100,0,10281,0,0,0,0,70,18,0,0,0,0,0,14,30009749,19538,0,0,0,0,0,'Hidden Shrine - On timed event 10281 - Respawn Small Wisp (18 s)'),
(19024,1,45,0,59,0,100,0,10281,0,0,0,0,70,19,0,0,0,0,0,14,30009750,19538,0,0,0,0,0,'Hidden Shrine - On timed event 10281 - Respawn Small Wisp (19 s)'),
(19024,1,46,0,59,0,100,0,10281,0,0,0,0,70,10,0,0,0,0,0,14,30009754,19540,0,0,0,0,0,'Hidden Shrine - On timed event 10281 - Respawn Large Wisp (10 s)');

-- 6. The Stave of Equinex (2879): the Equinex Monolith lights up for 22 seconds.
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=144063 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=144063 AND `source_type`=1 AND `id` IN (40,41);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(144063,1,40,0,20,0,100,0,2879,0,0,0,0,70,22,0,0,0,0,0,14,30050224,146083,0,0,0,0,0,'Equinex Monolith - On Quest 2879 Rewarded - Respawn Equinex Monolith Lights 2 (22 s)'),
(144063,1,41,0,20,0,100,0,2879,0,0,0,0,70,22,0,0,0,0,0,14,30050195,146082,0,0,0,0,0,'Equinex Monolith - On Quest 2879 Rewarded - Respawn Equinex Monolith Lights 1 (22 s)');

-- 7. A Grave Situation (3913): Linken's gravestone glows for 9 seconds.
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=148504 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=148504 AND `source_type`=1 AND `id` IN (40,41);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(148504,1,40,0,20,0,100,0,3913,0,0,0,0,70,9,0,0,0,0,0,14,30017352,164827,0,0,0,0,0,'A Conspicuous Gravestone - On Quest 3913 Rewarded - Respawn Aura 2 - Linken (9 s)'),
(148504,1,41,0,20,0,100,0,3913,0,0,0,0,70,9,0,0,0,0,0,14,30017269,164826,0,0,0,0,0,'A Conspicuous Gravestone - On Quest 3913 Rewarded - Respawn Aura 1 - Linken (9 s)');

-- Texts (Blizzard broadcast texts).
DELETE FROM `creature_text` WHERE (`CreatureID`=4787 AND `GroupID`=0) OR (`CreatureID`=10976 AND `GroupID`=0);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(4787,0,0,'Help arrives at last...',12,0,100,0,0,0,0,1677,0,'Argent Guard Thaelrid - In Search of Thaelrid'),
(10976,0,0,'Study it, $n: The Catalogue of the Wayward.',12,0,100,0,0,0,0,6332,0,'Jeziba - Catalogue of the Wayward');
