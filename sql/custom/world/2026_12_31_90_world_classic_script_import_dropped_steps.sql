-- VMaNGOS script import, part 2: steps the import dropped.
-- The import of VMaNGOS quest, gossip, waypoint and generic scripts into action lists left out every step of some
-- command types (object respawn, activate, summon and despawn, equipment, movement type, unit flags) and most steps
-- that another NPC performs (data flag 2: the buddy acts). Those steps are added back here, at their VMaNGOS time,
-- with the VMaNGOS performer:
-- - emote 1 -> 5/10, stand 28 -> 90, sound 16 -> 4, equipment 19 -> 71 (reset = equipment 1, or bare hands),
--   npc flags 147 -> 82/83, unit flags 256/512/0x2000000 -> 144/145/146, object respawn 9 -> 70 on the spawn,
--   activate 13 -> 9 (traps: the trap casts its spell on the user, 86), summon object 76 -> 50, despawn object 81 -> 41,
--   idle/random movement 20 -> 89, set home to current position 34 -> 101.
-- - moves (3) and phase changes (44) that another NPC performs start a one-step list on that NPC (lists 950090096+).
-- Each changed list is rebuilt from its current rows (later fixes kept) with the new steps merged in by time.
-- Lists whose timing was changed after the import, steps with no matching action and steps whose object is
-- scripted elsewhere are left as they are. Safe to run again.
-- Lists rebuilt by hand elsewhere are left to those files: 950000273 (Molthor, Heart of Hakkar) and 950000991/950000992
-- (Overlord Runthak, Onyxia's head) in 2026_12_27_84/85, 950001261 and 950001323 in 2026_12_28_10.

-- gameobject_scripts 44766
DELETE FROM `smart_scripts` WHERE `entryorguid`=940000010 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(940000010,9,0,0,'',0,0,100,0,6000,6000,0,0,0,'',50,105168,7,1,0,0,0,0,'',8,0,0,0,0,'',2375.96,360.053,38.2241,2.3911,'VMaNGOS gameobject_scripts 44766: Mausoleum Trigger - Ulag the Cleaver'),
(940000010,9,1,0,'',0,0,100,0,0,0,0,0,0,'',50,103813,7,1,0,0,0,0,'',8,0,0,0,0,'',2387.86,339.52,37.4054,2.2166,'VMaNGOS gameobject_scripts 44766: Mausoleum Trigger - Ulag the Cleaver'),
(940000010,9,2,0,'',0,0,100,0,11000,11000,0,0,0,'',118,0,0,0,0,0,0,0,'',14,30044816,176594,0,0,'',0,0,0,0,'VMaNGOS gameobject_scripts 44766: Mausoleum Trigger - Ulag the Cleaver'),
(940000010,9,3,0,'',0,0,100,0,0,0,0,0,0,'',12,6390,1,120000,0,0,0,0,'',8,0,0,0,0,'',2384.65,343.654,38.1009,2.226,'VMaNGOS gameobject_scripts 44766: Mausoleum Trigger - Ulag the Cleaver'),
(940000010,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090096,2,0,0,0,0,0,'',19,6390,50,0,0,'',0,0,0,0,'Ulag the Cleaver - Move (VMaNGOS step the import dropped)'),
(940000010,9,5,0,'',0,0,100,0,13000,13000,0,0,0,'',118,1,0,0,0,0,0,0,'',14,30044816,176594,0,0,'',0,0,0,0,'VMaNGOS gameobject_scripts 44766: Mausoleum Trigger - Ulag the Cleaver');

-- quest_end_scripts 112
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000001 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000001,9,0,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.5708,'VMaNGOS quest_end_scripts 112'),
(950000001,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 112'),
(950000001,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,133,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 112'),
(950000001,9,3,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 112'),
(950000001,9,4,0,'',0,0,100,0,0,0,0,0,0,'',71,0,3,3699,3697,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Collecting Kelp: William Pestle - Set Equipment (VMaNGOS step the import dropped)'),
(950000001,9,5,0,'',0,0,100,0,5000,5000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,2.98451,'VMaNGOS quest_end_scripts 112'),
(950000001,9,6,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Collecting Kelp: William Pestle - Set Emote State to ONESHOT (VMaNGOS step the import dropped)'),
(950000001,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 112'),
(950000001,9,8,0,'',0,0,100,0,0,0,0,0,0,'',71,0,3,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Collecting Kelp: William Pestle - Set Equipment (VMaNGOS step the import dropped)'),
(950000001,9,9,0,'',0,0,100,0,3000,3000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 112');

-- quest_end_scripts 114
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000003 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000003,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 114'),
(950000003,9,1,0,'',0,0,100,0,2000,2000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 114'),
(950000003,9,2,0,'',0,0,100,0,0,0,0,0,0,'',71,0,1,3699,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Escape: Maybell Maclure - Set Equipment (VMaNGOS step the import dropped)'),
(950000003,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',5,92,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 114'),
(950000003,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 114');

-- quest_end_scripts 336
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000011 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000011,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 336'),
(950000011,9,1,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-8560.68,362.366,108.386,0,'VMaNGOS quest_end_scripts 336'),
(950000011,9,2,0,'',0,0,100,0,0,0,0,0,0,'',71,0,1,2703,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'A Noble Brew: Lord Baurles K. Wishock - Set Equipment (VMaNGOS step the import dropped)'),
(950000011,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-8557.23,365.081,108.386,0,'VMaNGOS quest_end_scripts 336'),
(950000011,9,4,0,'',0,0,100,0,0,0,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 336'),
(950000011,9,5,0,'',0,0,100,0,5000,5000,0,0,0,'',11,2596,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 336'),
(950000011,9,6,0,'',0,0,100,0,0,0,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 336'),
(950000011,9,7,0,'',0,0,100,0,5000,5000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 336'),
(950000011,9,8,0,'',0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 336');

-- quest_end_scripts 429
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000017 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000017,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 429'),
(950000017,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 429'),
(950000017,9,2,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 429'),
(950000017,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 429'),
(950000017,9,4,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Apothecary Renferrel - Emote (VMaNGOS step the import dropped)');

-- quest_end_scripts 492
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000022 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000022,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 492'),
(950000022,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 492'),
(950000022,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,92,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 492'),
(950000022,9,3,0,'',0,0,100,0,0,0,0,0,0,'',71,0,1,2705,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'A New Plague: Captured Mountaineer - Set Equipment (VMaNGOS step the import dropped)'),
(950000022,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',11,3617,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 492'),
(950000022,9,5,0,'',0,0,100,0,7000,7000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 492');

-- quest_end_scripts 582
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000025 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000025,9,0,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.64577,'VMaNGOS quest_end_scripts 582'),
(950000025,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 582'),
(950000025,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 582'),
(950000025,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081012,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,4,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081011,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,5,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081010,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,6,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081013,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,7,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081014,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,8,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081015,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,9,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081016,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,10,0,'',0,0,100,0,6000,6000,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081017,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,11,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081018,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,12,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081019,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,13,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081020,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,14,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081021,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,15,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081022,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,16,0,'',0,0,100,0,1000,1000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 582'),
(950000025,9,17,0,'',0,0,100,0,4000,4000,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081023,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,18,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081024,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,19,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081025,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,20,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081026,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,21,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081027,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,22,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,31081028,2371,0,0,'',0,0,0,0,'Headhunting: Nimboya - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000025,9,23,0,'',0,0,100,0,7000,7000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 582'),
(950000025,9,24,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 582'),
(950000025,9,25,0,'',0,0,100,0,6000,6000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 582'),
(950000025,9,26,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.19395,'VMaNGOS quest_end_scripts 582');

-- quest_start_scripts 590
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000026 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000026,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 590'),
(950000026,9,1,0,'',0,0,100,0,0,0,0,0,0,'',2,168,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 590'),
(950000026,9,2,0,'',0,0,100,0,0,0,0,0,0,'',42,0,5,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 590'),
(950000026,9,3,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 590'),
(950000026,9,4,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'A Rogue''s Deal 2: Calvin Montague - Remove Quest Giver Flag (VMaNGOS step the import dropped)'),
(950000026,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',49,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 590'),
(950000026,9,6,0,'',0,0,100,0,0,0,0,0,0,'',144,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Calvin Montague - Set Immune To PC Off (VMaNGOS quest_start_scripts 590)'),
(950000026,9,7,0,'',0,0,100,0,0,0,0,0,0,'',64,1,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Calvin Montague - Store Quest Player');

-- quest_start_scripts 648
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000034 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000034,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 648'),
(950000034,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 648'),
(950000034,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 648'),
(950000034,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',2,113,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 648'),
(950000034,9,4,0,'',0,0,100,0,0,0,0,0,0,'',53,0,820077840,0,648,3000,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 648'),
(950000034,9,5,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 648'),
(950000034,9,6,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Rescue OOX-17/TN!: Homing Robot OOX-17/TN - Remove Immune to (VMaNGOS step the import dropped)');

-- quest_end_scripts 689
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000037 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000037,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,1,0,'',0,0,100,0,0,0,0,0,0,'',5,26,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,3,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5032.14,-1014.66,508.876,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5030.03,-1007.38,505.265,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5022.62,-1009.3,502.209,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5027.4,-1018.8,502.21,4.4,'VMaNGOS quest_end_scripts 689'),
(950000037,9,7,0,'',0,0,100,0,3000,3000,0,0,0,'',5,233,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,8,0,'',0,0,100,0,5000,5000,0,0,0,'',70,30,0,0,0,0,0,0,'',14,30000821,139852,0,0,'',0,0,0,0,'A King''s Tribute - Grand Mason Marblesten: Spawn Memorial to (VMaNGOS step the import dropped)'),
(950000037,9,9,0,'',0,0,100,0,5000,5000,0,0,0,'',5,26,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,10,0,'',0,0,100,0,1000,1000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,11,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,12,0,'',0,0,100,0,4000,4000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,13,0,'',0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5022.62,-1009.3,502.209,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,14,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5030.03,-1007.38,505.265,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,15,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5032.14,-1014.66,508.876,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,16,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5033.81,-1022.23,508.876,3.76,'VMaNGOS quest_end_scripts 689'),
(950000037,9,17,0,'',0,0,100,0,3000,3000,0,0,0,'',5,233,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689'),
(950000037,9,18,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 689');

-- quest_end_scripts 692
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000039 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000039,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 692'),
(950000039,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 692'),
(950000039,9,2,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.18879,'VMaNGOS quest_end_scripts 692'),
(950000039,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 692'),
(950000039,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 692'),
(950000039,9,5,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,6.16866,'VMaNGOS quest_end_scripts 692'),
(950000039,9,6,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,1911,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Lost Fragments : Theldurin - Set Equipment (VMaNGOS step the import dropped)'),
(950000039,9,7,0,'',0,0,100,0,3000,3000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 692'),
(950000039,9,8,0,'',0,0,100,0,0,0,0,0,0,'',5,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 692'),
(950000039,9,9,0,'',0,0,100,0,3000,3000,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Lost Fragments : Theldurin - Set Equipment (VMaNGOS step the import dropped)');

-- quest_start_scripts 836
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000061 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000061,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 836'),
(950000061,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 836'),
(950000061,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 836'),
(950000061,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',2,113,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 836'),
(950000061,9,4,0,'',0,0,100,0,0,0,0,0,0,'',53,0,820078060,0,836,3000,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 836'),
(950000061,9,5,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 836'),
(950000061,9,6,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Rescue OOX-09/HL!: Homing Robot OOX-09/HL - Remove Immune to (VMaNGOS step the import dropped)');

-- quest_end_scripts 857
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000064 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000064,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 857'),
(950000064,9,1,0,'',0,0,100,0,0,0,0,0,0,'',5,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 857'),
(950000064,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 857'),
(950000064,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 857'),
(950000064,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 857'),
(950000064,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',5,15,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 857'),
(950000064,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',11,5142,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 857'),
(950000064,9,7,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Tear of the Moons - Feegly the Exiled: Random movement (VMaNGOS step the import dropped)'),
(950000064,9,8,0,'',0,0,100,0,10000,10000,0,0,0,'',11,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 857');

-- quest_end_scripts 865
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000065 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000065,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,92,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 865'),
(950000065,9,1,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.45657,'VMaNGOS quest_end_scripts 865'),
(950000065,9,2,0,'',0,0,100,0,0,0,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 865'),
(950000065,9,3,0,'',0,0,100,0,0,0,0,0,0,'',71,0,1,2198,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Raptor Horns: Mebok Mizzyrix - Set Equipment (VMaNGOS step the import dropped)'),
(950000065,9,4,0,'',0,0,100,0,5000,5000,0,0,0,'',5,34,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 865'),
(950000065,9,5,0,'',0,0,100,0,0,0,0,0,0,'',1,4,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 865'),
(950000065,9,6,0,'',0,0,100,0,3000,3000,0,0,0,'',5,22,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 865'),
(950000065,9,7,0,'',0,0,100,0,4000,4000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.08923,'VMaNGOS quest_end_scripts 865'),
(950000065,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',71,0,1,2704,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Raptor Horns: Mebok Mizzyrix - Set Equipment (VMaNGOS step the import dropped)');

-- quest_end_scripts 902
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000069 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000069,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 902'),
(950000069,9,1,0,'',0,0,100,0,0,0,0,0,0,'',70,10,0,0,0,0,0,0,'',14,30006552,162024,0,0,'',0,0,0,0,'Samophlange - Respawn Samophlange (VMaNGOS step the import dropped)'),
(950000069,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',5,173,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 902'),
(950000069,9,3,0,'',0,0,100,0,6000,6000,0,0,0,'',11,13727,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 902'),
(950000069,9,4,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Samophlange - Stop emoting (VMaNGOS step the import dropped)'),
(950000069,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 902');

-- quest_end_scripts 931
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000073 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000073,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',9505.52,719.123,1256.32,0,'VMaNGOS quest_end_scripts 931'),
(950000073,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,6,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 931'),
(950000073,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 931'),
(950000073,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',5,16,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 931'),
(950000073,9,4,0,'',0,0,100,0,0,0,0,0,0,'',1,7,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 931'),
(950000073,9,5,0,'',0,0,100,0,6000,6000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',9506.92,713.766,1255.89,0,'VMaNGOS quest_end_scripts 931'),
(950000073,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.279253,'VMaNGOS quest_end_scripts 931'),
(950000073,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 931'),
(950000073,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',50,7510,180000,1,0,0,0,0,'',8,0,0,0,0,'',9502.4,718.055,1255.94,2.82743,'The Shimmering Frond: Summon GameObject Sprouted Frond (VMaNGOS step the import dropped)'),
(950000073,9,9,0,'',0,0,100,0,0,0,0,0,0,'',50,7510,180000,1,0,0,0,0,'',8,0,0,0,0,'',9503.33,719.628,1255.94,3.63029,'The Shimmering Frond: Summon GameObject Sprouted Frond (VMaNGOS step the import dropped)'),
(950000073,9,10,0,'',0,0,100,0,0,0,0,0,0,'',50,7510,180000,1,0,0,0,0,'',8,0,0,0,0,'',9504.61,721.714,1255.94,4.76475,'The Shimmering Frond: Summon GameObject Sprouted Frond (VMaNGOS step the import dropped)');

-- quest_start_scripts 938
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000074 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000074,9,0,0,'',0,0,100,0,0,0,0,0,0,'',2,10,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 938'),
(950000074,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 938'),
(950000074,9,2,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Mist - Set Immune To NPC Off (VMaNGOS quest_start_scripts 938)'),
(950000074,9,3,0,'',0,0,100,0,0,0,0,0,0,'',64,1,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Mist - Store Escort Player'),
(950000074,9,4,0,'',0,0,100,0,0,0,0,0,0,'',29,0,0,3519,938,1,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Mist - Follow Player to Sentinel Arynia Cloudsbreak (event credit 938)'),
(950000074,9,5,0,'',0,0,100,0,0,0,0,0,0,'',67,2,540000,540000,0,0,100,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Mist - Create Timed Event 2 (VMaNGOS 540 s escort limit)'),
(950000074,9,6,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mist: Mist - Remove Quest Giver Flag (VMaNGOS step the import dropped)');

-- quest_end_scripts 943
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000075 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000075,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',12,3582,1,21500,0,0,0,0,'',8,0,0,0,0,'',-3807.83,-838.532,16.94,3.069,'VMaNGOS quest_end_scripts 943'),
(950000075,9,4,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Absent Minded Prospector - Stop emoting (VMaNGOS step the import dropped)'),
(950000075,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',19,3582,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,7,0,'',0,0,100,0,0,0,0,0,0,'',5,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,0,'',19,3582,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,9,0,'',0,0,100,0,4000,4000,0,0,0,'',1,1,0,0,0,0,0,0,'',19,3582,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,10,0,'',0,0,100,0,4000,4000,0,0,0,'',1,2,0,0,0,0,0,0,'',19,3582,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,11,0,'',0,0,100,0,4000,4000,0,0,0,'',1,3,0,0,0,0,0,0,'',19,3582,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,12,0,'',0,0,100,0,4000,4000,0,0,0,'',1,4,0,0,0,0,0,0,'',19,3582,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,13,0,'',0,0,100,0,2000,2000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,14,0,'',0,0,100,0,0,0,0,0,0,'',1,4,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943'),
(950000075,9,15,0,'',0,0,100,0,4000,4000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.43117,'VMaNGOS quest_end_scripts 943'),
(950000075,9,16,0,'',0,0,100,0,0,0,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 943');

-- quest_end_scripts 970
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000080 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000080,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,1,0,'',0,0,100,0,0,0,0,0,0,'',70,5,0,0,0,0,0,0,'',14,30021191,19862,0,0,'',0,0,0,0,'The Tower of Althalaxx 4: Glowing Soulgem - Respawn (VMaNGOS step the import dropped)'),
(950000080,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,3,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,2.578,'VMaNGOS quest_end_scripts 970'),
(950000080,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',5,61,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Tower of Althalaxx 4: Delgren the Purifier - Stop Emotin (VMaNGOS step the import dropped)'),
(950000080,9,7,0,'',0,0,100,0,2000,2000,0,0,0,'',12,4509,1,31500,0,0,0,0,'',8,0,0,0,0,'',3184.06,190.81,4.613,5.554,'VMaNGOS quest_end_scripts 970'),
(950000080,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',1,6,0,0,0,0,0,0,'',19,4509,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,9,0,'',0,0,100,0,4000,4000,0,0,0,'',1,7,0,0,0,0,0,0,'',19,4509,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,10,0,'',0,0,100,0,4000,4000,0,0,0,'',1,8,0,0,0,0,0,0,'',19,4509,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,11,0,'',0,0,100,0,4000,4000,0,0,0,'',1,9,0,0,0,0,0,0,'',19,4509,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,12,0,'',0,0,100,0,4000,4000,0,0,0,'',1,10,0,0,0,0,0,0,'',19,4509,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,13,0,'',0,0,100,0,4000,4000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,14,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,15,0,'',0,0,100,0,4000,4000,0,0,0,'',1,11,0,0,0,0,0,0,'',19,4509,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,16,0,'',0,0,100,0,5000,5000,0,0,0,'',1,12,0,0,0,0,0,0,'',19,4509,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970'),
(950000080,9,17,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.471239,'VMaNGOS quest_end_scripts 970'),
(950000080,9,18,0,'',0,0,100,0,0,0,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 970');

-- quest_end_scripts 1007
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000083 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000083,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,2,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',3470.04,847.092,5.459,6.167,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,4,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',70,10,0,0,0,0,0,0,'',14,30399738,18603,0,0,'',0,0,0,0,'The Ancient Statuette - Talen: Spawn statuette object for 10 (VMaNGOS step the import dropped)'),
(950000083,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,8,0,'',0,0,100,0,4000,4000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,9,0,'',0,0,100,0,0,0,0,0,0,'',5,15,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,10,0,'',0,0,100,0,1000,1000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,11,0,'',0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',3470.04,847.092,5.459,1.222,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,12,0,'',0,0,100,0,2000,2000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,13,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,14,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007'),
(950000083,9,15,0,'',0,0,100,0,6000,6000,0,0,0,'',90,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1007');

-- quest_end_scripts 1052
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000091 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000091,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1052'),
(950000091,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1052'),
(950000091,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1052'),
(950000091,9,3,0,'',0,0,100,0,5000,5000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1052'),
(950000091,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Raleigh the Devout - Emote (VMaNGOS step the import dropped)'),
(950000091,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-848.237,-577.427,18.546,0,'VMaNGOS quest_end_scripts 1052'),
(950000091,9,6,0,'',0,0,100,0,6000,6000,0,0,0,'',5,61,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1052'),
(950000091,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1052'),
(950000091,9,8,0,'',0,0,100,0,3000,3000,0,0,0,'',70,18,0,0,0,0,0,0,'',14,30000133,19534,0,0,'',0,0,0,0,'Raleigh the Devout - Respawn Gobject (VMaNGOS step the import dropped)'),
(950000091,9,9,0,'',0,0,100,0,2000,2000,0,0,0,'',71,0,7,1906,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Raleigh the Devout - Set Equipment (VMaNGOS step the import dropped)'),
(950000091,9,10,0,'',0,0,100,0,3000,3000,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1052'),
(950000091,9,11,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-844.878,-580.284,18.546,2.391,'VMaNGOS quest_end_scripts 1052'),
(950000091,9,12,0,'',0,0,100,0,2000,2000,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Raleigh the Devout - Set Equipment (VMaNGOS step the import dropped)'),
(950000091,9,13,0,'',0,0,100,0,3000,3000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1052');

-- quest_end_scripts 1058
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000092 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000092,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,1,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-272.48,-394.084,17.205,4.008,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,3,0,'',0,0,100,0,0,0,0,0,0,'',5,15,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,4,0,'',0,0,100,0,0,0,0,0,0,'',70,15,0,0,0,0,0,0,'',14,30399737,19544,0,0,'',0,0,0,0,'in''Zil''s Forest Magic - Jin''Zil''s: Spawn smoke (VMaNGOS step the import dropped)'),
(950000092,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,6,0,'',0,0,100,0,0,0,0,0,0,'',5,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,7,0,'',0,0,100,0,0,0,0,0,0,'',86,6584,0,1,0,0,0,0,'',10,20032292,4072,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,8,0,'',0,0,100,0,0,0,0,0,0,'',86,6584,0,1,0,0,0,0,'',10,20032293,4072,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,9,0,'',0,0,100,0,0,0,0,0,0,'',86,6584,0,1,0,0,0,0,'',10,20032294,4072,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,10,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-268.12,-397.16,16.97,5.53,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,11,0,'',0,0,100,0,3000,3000,0,0,0,'',86,5,0,1,0,0,0,0,'',10,20032292,4072,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,12,0,'',0,0,100,0,0,0,0,0,0,'',86,5,0,1,0,0,0,0,'',10,20032293,4072,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,13,0,'',0,0,100,0,0,0,0,0,0,'',86,5,0,1,0,0,0,0,'',10,20032294,4072,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,14,0,'',0,0,100,0,1000,1000,0,0,0,'',12,7570,3,12000,0,0,0,0,'',8,0,0,0,0,'',-265.448,-399.296,17.228,0.5,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,15,0,'',0,0,100,0,0,0,0,0,0,'',12,7570,3,14000,0,0,0,0,'',8,0,0,0,0,'',-267.003,-403.446,17.595,0.5,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,16,0,'',0,0,100,0,0,0,0,0,0,'',12,7570,3,15000,0,0,0,0,'',8,0,0,0,0,'',-278.16,-401.357,18.956,0.5,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,17,0,'',0,0,100,0,2000,2000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,18,0,'',0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-272.48,-394.084,17.205,3.053,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,19,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-272.48,-394.084,17.205,6.196,'VMaNGOS quest_end_scripts 1058'),
(950000092,9,20,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1058');

-- quest_end_scripts 1112
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000102 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000102,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,8,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1112'),
(950000102,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1112'),
(950000102,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',70,10,0,0,0,0,0,0,'',14,30020837,19878,0,0,'',0,0,0,0,'Parts for Kravel: Parts Crate - Respawn GameObject (VMaNGOS step the import dropped)'),
(950000102,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.903906,'VMaNGOS quest_end_scripts 1112'),
(950000102,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',1,9,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1112'),
(950000102,9,5,0,'',0,0,100,0,0,0,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1112'),
(950000102,9,6,0,'',0,0,100,0,4000,4000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1112'),
(950000102,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',1,10,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1112'),
(950000102,9,8,0,'',0,0,100,0,5000,5000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1112');

-- quest_end_scripts 1117
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000104 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000104,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,94,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1117'),
(950000104,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,11,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1117'),
(950000104,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1117'),
(950000104,9,3,0,'',0,0,100,0,6000,6000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Rumors for Kravel: Kravel Koalbeard - Stop Emoting (VMaNGOS step the import dropped)'),
(950000104,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',1,12,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1117'),
(950000104,9,5,0,'',0,0,100,0,0,0,0,0,0,'',5,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1117'),
(950000104,9,6,0,'',0,0,100,0,3000,3000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1117');

-- quest_end_scripts 1119
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000106 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000106,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1119'),
(950000106,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',70,15,0,0,0,0,0,0,'',14,30000006,19897,0,0,'',0,0,0,0,'Kravel Koalbeard - Respawn Gobject (VMaNGOS step the import dropped)'),
(950000106,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.7017,'VMaNGOS quest_end_scripts 1119'),
(950000106,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',1,13,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1119'),
(950000106,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',1,14,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1119'),
(950000106,9,5,0,'',0,0,100,0,4000,4000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1119'),
(950000106,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',5,7,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1119'),
(950000106,9,7,0,'',0,0,100,0,3000,3000,0,0,0,'',1,15,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1119'),
(950000106,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1119'),
(950000106,9,9,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.904,'VMaNGOS quest_end_scripts 1119'),
(950000106,9,10,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1119');

-- quest_start_scripts 1173
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000113 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000113,9,0,0,'',0,0,100,0,2000,2000,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1173'),
(950000113,9,1,0,'',0,0,100,0,0,0,0,0,0,'',2,168,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1173'),
(950000113,9,2,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1173'),
(950000113,9,3,0,'',0,0,100,0,0,0,0,0,0,'',144,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Challenge Overlord Mok''Morokk: Overlord Mok''Morokk - Remove  (VMaNGOS step the import dropped)'),
(950000113,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1173'),
(950000113,9,5,0,'',0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1173');

-- quest_end_scripts 1220
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000117 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000117,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,1,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,2.1118,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,2,0,'',0,0,100,0,0,0,0,0,0,'',70,20,0,0,0,0,0,0,'',14,30000531,21128,0,0,'',0,0,0,0,'Captain Garran Vimes - Respawn Gobject (VMaNGOS step the import dropped)'),
(950000117,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',5,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,5,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,6,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,8,0,'',0,0,100,0,3000,3000,0,0,0,'',11,6245,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,9,0,'',0,0,100,0,3000,3000,0,0,0,'',5,66,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,10,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.1519,'VMaNGOS quest_end_scripts 1220'),
(950000117,9,11,0,'',0,0,100,0,2000,2000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1220');

-- quest_end_scripts 1240
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000119 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000119,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1240'),
(950000119,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1240'),
(950000119,9,2,0,'',0,0,100,0,0,0,0,0,0,'',41,0,30,0,0,0,0,0,'',14,30012170,2551,0,0,'',0,0,0,0,'Kin''weelay - Despawn Gobject (VMaNGOS step the import dropped)'),
(950000119,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,30,0,0,0,0,0,'',14,30012184,2551,0,0,'',0,0,0,0,'Kin''weelay - Despawn Gobject (VMaNGOS step the import dropped)'),
(950000119,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',70,15,0,0,0,0,0,0,'',14,30399736,2552,0,0,'',0,0,0,0,'Kin''weelay - Respawn Gobject (VMaNGOS step the import dropped)'),
(950000119,9,5,0,'',0,0,100,0,4000,4000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1240'),
(950000119,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',11,3644,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1240'),
(950000119,9,7,0,'',0,0,100,0,6000,6000,0,0,0,'',1,4,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1240'),
(950000119,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1240');

-- quest_end_scripts 1271
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000121 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000121,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.453786,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,1,0,'',0,0,100,0,0,0,0,0,0,'',5,22,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,3,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,4,0,'',0,0,100,0,0,0,0,0,0,'',50,21145,300,1,0,0,0,0,'',8,0,0,0,0,'',-9084.64,830.321,109.609,0.541051,'Feast at the Blue Recluse: Summon GameObject Feast Boar (VMaNGOS step the import dropped)'),
(950000121,9,5,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9069.08,829.032,109.426,2.68781,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,6,0,'',0,0,100,0,0,0,0,0,0,'',50,21146,300,1,0,0,0,0,'',8,0,0,0,0,'',-9074.48,836.473,109.429,5.63741,'Feast at the Blue Recluse: Summon GameObject Feast Fish (VMaNGOS step the import dropped)'),
(950000121,9,7,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9087.68,830.554,116.726,1.39626,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,8,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9075.43,838.106,109.469,2.74016,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,9,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9094.81,836.335,116.708,1.09956,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,10,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9093.54,836.906,116.729,2.02458,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,11,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9072.99,838.187,109.431,5.21854,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,12,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9085.21,815.248,116.722,4.90438,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,13,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9072.33,837.085,109.424,1.16937,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,14,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9087.12,831.972,116.775,4.5204,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,15,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9059.74,838.837,110.217,0.90757,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,16,0,'',0,0,100,0,0,0,0,0,0,'',50,21146,300,1,0,0,0,0,'',8,0,0,0,0,'',-9070.34,830.482,109.438,1.71042,'Feast at the Blue Recluse: Summon GameObject Feast Fish (VMaNGOS step the import dropped)'),
(950000121,9,17,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9057.81,838.719,110.234,2.54818,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,18,0,'',0,0,100,0,0,0,0,0,0,'',50,21147,300,1,0,0,0,0,'',8,0,0,0,0,'',-9071.5,829.084,109.455,3.61284,'Feast at the Blue Recluse: Summon GameObject Feast Fruit (VMaNGOS step the import dropped)'),
(950000121,9,19,0,'',0,0,100,0,0,0,0,0,0,'',50,21145,300,1,0,0,0,0,'',8,0,0,0,0,'',-9082.94,825.944,109.609,3.54302,'Feast at the Blue Recluse: Summon GameObject Feast Boar (VMaNGOS step the import dropped)'),
(950000121,9,20,0,'',0,0,100,0,0,0,0,0,0,'',50,21147,300,1,0,0,0,0,'',8,0,0,0,0,'',-9081.27,822.605,109.609,3.45576,'Feast at the Blue Recluse: Summon GameObject Feast Fruit (VMaNGOS step the import dropped)'),
(950000121,9,21,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9079.41,828.787,109.435,1.0821,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,22,0,'',0,0,100,0,0,0,0,0,0,'',50,21146,300,1,0,0,0,0,'',8,0,0,0,0,'',-9080.98,821.016,109.609,5.3058,'Feast at the Blue Recluse: Summon GameObject Feast Fish (VMaNGOS step the import dropped)'),
(950000121,9,23,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9081.09,828.564,109.432,1.64061,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,24,0,'',0,0,100,0,0,0,0,0,0,'',50,21146,300,1,0,0,0,0,'',8,0,0,0,0,'',-9080.44,819.65,109.609,5.51524,'Feast at the Blue Recluse: Summon GameObject Feast Fish (VMaNGOS step the import dropped)'),
(950000121,9,25,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9081.13,830.215,109.446,2.26892,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,26,0,'',0,0,100,0,0,0,0,0,0,'',50,21146,300,1,0,0,0,0,'',8,0,0,0,0,'',-9059.53,839.946,110.231,2.00713,'Feast at the Blue Recluse: Summon GameObject Feast Fish (VMaNGOS step the import dropped)'),
(950000121,9,27,0,'',0,0,100,0,0,0,0,0,0,'',50,21145,300,1,0,0,0,0,'',8,0,0,0,0,'',-9058.3,837.403,110.217,5.044,'Feast at the Blue Recluse: Summon GameObject Feast Boar (VMaNGOS step the import dropped)'),
(950000121,9,28,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9071.01,828.135,109.431,5.98648,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,29,0,'',0,0,100,0,0,0,0,0,0,'',50,21148,300,1,0,0,0,0,'',8,0,0,0,0,'',-9072.72,829.445,109.473,5.61996,'Feast at the Blue Recluse: Summon GameObject Feast Goblet (VMaNGOS step the import dropped)'),
(950000121,9,30,0,'',0,0,100,0,0,0,0,0,0,'',50,21146,300,1,0,0,0,0,'',8,0,0,0,0,'',-9079.9,818.185,109.609,5.11382,'Feast at the Blue Recluse: Summon GameObject Feast Fish (VMaNGOS step the import dropped)'),
(950000121,9,31,0,'',0,0,100,0,0,0,0,0,0,'',50,21147,300,1,0,0,0,0,'',8,0,0,0,0,'',-9083.82,828.115,109.609,2.44346,'Feast at the Blue Recluse: Summon GameObject Feast Fruit (VMaNGOS step the import dropped)'),
(950000121,9,32,0,'',0,0,100,0,4000,4000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.5708,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,33,0,'',0,0,100,0,0,0,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,34,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,35,0,'',0,0,100,0,5000,5000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.558505,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,36,0,'',0,0,100,0,0,0,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,37,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090000,2,0,0,0,0,0,'',19,3628,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,38,0,'',0,0,100,0,0,0,0,0,0,'',5,21,0,0,0,0,0,0,'',19,3628,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,39,0,'',0,0,100,0,0,0,0,0,0,'',5,4,0,0,0,0,0,0,'',19,1311,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,40,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,0,'',19,3628,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,41,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090001,2,0,0,0,0,0,'',19,3628,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,42,0,'',0,0,100,0,0,0,0,0,0,'',5,4,0,0,0,0,0,0,'',19,3628,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,43,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,0,'',19,1311,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,44,0,'',0,0,100,0,3000,3000,0,0,0,'',5,10,0,0,0,0,0,0,'',19,1311,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1271'),
(950000121,9,45,0,'',0,0,100,0,3000,3000,0,0,0,'',5,0,0,0,0,0,0,0,'',19,1311,30,0,0,'',0,0,0,0,'Feast at the Blue Recluse: Joachim Brenlow - Emote State (VMaNGOS step the import dropped)');

-- quest_end_scripts 1391
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000128 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000128,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,5,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,6,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,3,0,'',0,0,100,0,0,0,0,0,0,'',5,92,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,4,0,'',0,0,100,0,0,0,0,0,0,'',71,0,1,2703,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nothing But The Truth: Infiltrator Marksen - Set Equipment (VMaNGOS step the import dropped)'),
(950000128,9,5,0,'',0,0,100,0,6000,6000,0,0,0,'',1,7,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,6,0,'',0,0,100,0,0,0,0,0,0,'',5,93,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,7,0,'',0,0,100,0,6000,6000,0,0,0,'',1,8,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,8,0,'',0,0,100,0,0,0,0,0,0,'',11,7293,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,9,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-10421.6,-3237.93,20.303,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,10,0,'',0,0,100,0,0,0,0,0,0,'',1,9,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,11,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-10422.9,-3239.26,20.303,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,12,0,'',0,0,100,0,3000,3000,0,0,0,'',11,3617,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1391'),
(950000128,9,13,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nothing But The Truth: Infiltrator Marksen - Set Emote State (VMaNGOS step the import dropped)');

-- quest_end_scripts 1452
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000130 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000130,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,1,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Rhapsody Shindigger - Emote (VMaNGOS step the import dropped)'),
(950000130,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',1,7,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',219.011,-2614.06,160.532,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',5,133,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,5,0,'',0,0,100,0,6000,6000,0,0,0,'',1,8,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,6,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Rhapsody Shindigger - Emote (VMaNGOS step the import dropped)'),
(950000130,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',221.795,-2613.77,160.419,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',5,92,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,9,0,'',0,0,100,0,0,0,0,0,0,'',1,9,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,10,0,'',0,0,100,0,4000,4000,0,0,0,'',5,93,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,11,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',223.715,-2609.93,160.192,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,12,0,'',0,0,100,0,2000,2000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Rhapsody Shindigger - Emote (VMaNGOS step the import dropped)'),
(950000130,9,13,0,'',0,0,100,0,1000,1000,0,0,0,'',1,10,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,14,0,'',0,0,100,0,0,0,0,0,0,'',90,7,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,15,0,'',0,0,100,0,1000,1000,0,0,0,'',1,11,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,16,0,'',0,0,100,0,4000,4000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,17,0,'',0,0,100,0,0,0,0,0,0,'',5,93,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,18,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',219.598,-2612.21,160.449,1.152,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,19,0,'',0,0,100,0,5000,5000,0,0,0,'',5,92,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,20,0,'',0,0,100,0,1000,1000,0,0,0,'',1,12,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,21,0,'',0,0,100,0,3000,3000,0,0,0,'',1,13,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,22,0,'',0,0,100,0,1000,1000,0,0,0,'',5,92,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452'),
(950000130,9,23,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1452');

-- quest_end_scripts 1699
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000140 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000140,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,1,0,'',0,0,100,0,0,0,0,0,0,'',5,22,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,2,0,'',0,0,100,0,0,0,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,3,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',19,379,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,4,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',19,379,20,0,0,'',0,0,0,0,'The Rethban Gauntlet: Darcy - Stop Waypoint (VMaNGOS step the import dropped)'),
(950000140,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',5,4,0,0,0,0,0,0,'',19,5620,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',5,21,0,0,0,0,0,0,'',19,346,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,7,0,'',0,0,100,0,0,0,0,0,0,'',5,21,0,0,0,0,0,0,'',19,379,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',5,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,9,0,'',0,0,100,0,0,0,0,0,0,'',1,4,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,10,0,'',0,0,100,0,1000,1000,0,0,0,'',5,4,0,0,0,0,0,0,'',19,379,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,11,0,'',0,0,100,0,0,0,0,0,0,'',5,21,0,0,0,0,0,0,'',19,5620,20,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,12,0,'',0,0,100,0,3000,3000,0,0,0,'',5,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,13,0,'',0,0,100,0,0,0,0,0,0,'',1,5,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,14,0,'',0,0,100,0,4000,4000,0,0,0,'',5,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,15,0,'',0,0,100,0,0,0,0,0,0,'',1,6,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699'),
(950000140,9,16,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 1699');

-- quest_start_scripts 1738
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000147 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000147,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,5,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',11,7794,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',12,6245,3,30000,0,0,0,0,'',8,0,0,0,0,'',-2246.8,-2369.11,91.667,0.623,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,5,0,'',0,0,100,0,0,0,0,0,0,'',12,6246,3,30000,0,0,0,0,'',8,0,0,0,0,'',-2248.94,-2371.09,91.667,3.651,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',5,333,0,0,0,0,0,0,'',19,6245,20,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,7,0,'',0,0,100,0,0,0,0,0,0,'',5,333,0,0,0,0,0,0,'',19,6246,20,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',1,6,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,9,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,10,0,'',0,0,100,0,4000,4000,0,0,0,'',1,7,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,11,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,12,0,'',0,0,100,0,1000,1000,0,0,0,'',90,7,0,0,0,0,0,0,'',19,6245,20,0,0,'',0,0,0,0,'Heartswood - Anathera: State dead (VMaNGOS step the import dropped)'),
(950000147,9,13,0,'',0,0,100,0,1000,1000,0,0,0,'',5,26,0,0,0,0,0,0,'',19,6246,20,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,14,0,'',0,0,100,0,0,0,0,0,0,'',80,950090097,2,0,0,0,0,0,'',19,6246,20,0,0,'',0,0,0,0,'Heartswood - Latherion: Set orientation (VMaNGOS step the import dropped)'),
(950000147,9,15,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,0,0,0,0,0,'',19,6246,20,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,16,0,'',0,0,100,0,0,0,0,0,0,'',5,15,0,0,0,0,0,0,'',19,6246,20,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,17,0,'',0,0,100,0,2000,2000,0,0,0,'',90,8,0,0,0,0,0,0,'',19,6246,20,0,0,'',0,0,0,0,'Heartswood - Latherion: Emote kneel (VMaNGOS step the import dropped)'),
(950000147,9,18,0,'',0,0,100,0,3000,3000,0,0,0,'',1,8,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,19,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,20,0,'',0,0,100,0,2000,2000,0,0,0,'',90,7,0,0,0,0,0,0,'',19,6246,20,0,0,'',0,0,0,0,'Heartswood - Latherion: State dead (VMaNGOS step the import dropped)'),
(950000147,9,21,0,'',0,0,100,0,2000,2000,0,0,0,'',1,3,0,0,0,0,0,0,'',19,6246,20,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,22,0,'',0,0,100,0,2000,2000,0,0,0,'',1,1,0,0,0,0,0,0,'',19,6245,20,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,23,0,'',0,0,100,0,4000,4000,0,0,0,'',1,9,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,24,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738'),
(950000147,9,25,0,'',0,0,100,0,2000,2000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1738');

-- quest_start_scripts 1806
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000149 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000149,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5094.52,-785.855,495.21,2.791,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',11,8912,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',11,8912,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',11,8912,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',70,10,0,0,0,0,0,0,'',14,30022030,102413,0,0,'',0,0,0,0,'The Test of Righteousness: Jordan Stilwell - Respawn Gameobj (VMaNGOS step the import dropped)'),
(950000149,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',11,8912,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',11,8912,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,9,0,'',0,0,100,0,2000,2000,0,0,0,'',11,8912,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,10,0,'',0,0,100,0,1000,1000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,11,0,'',0,0,100,0,1000,1000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,12,0,'',0,0,100,0,2000,2000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,13,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-5089.28,-782.95,495.279,5.777,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,14,0,'',0,0,100,0,3000,3000,0,0,0,'',1,4,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806'),
(950000149,9,15,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 1806');

-- quest_end_scripts 2118
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000166 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000166,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',19,11836,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 2118'),
(950000166,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',5,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 2118'),
(950000166,9,2,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 2118'),
(950000166,9,3,0,'',0,0,100,0,0,0,0,0,0,'',5,33,0,0,0,0,0,0,'',19,11836,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 2118'),
(950000166,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',90,7,0,0,0,0,0,0,'',19,11836,30,0,0,'',0,0,0,0,'Plagued Lands: Captured Rabid Thistle Bear - Set Stand State (VMaNGOS step the import dropped)'),
(950000166,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,0,'',19,11836,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 2118');

-- quest_start_scripts 2480
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000175 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000175,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-7.518,-905.526,57.546,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.7822,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',5,133,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-4.752,-905.37,57.545,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,5,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hinott''s Assistance: Serge Hinott - Set Emote State to ONESH (VMaNGOS step the import dropped)'),
(950000175,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.7473,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,7,0,'',0,0,100,0,2000,2000,0,0,0,'',5,133,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,8,0,'',0,0,100,0,3000,3000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hinott''s Assistance: Serge Hinott - Set Emote State to ONESH (VMaNGOS step the import dropped)'),
(950000175,9,9,0,'',0,0,100,0,5000,5000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-4.519,-902.432,57.544,0.14,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,10,0,'',0,0,100,0,5000,5000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,11,0,'',0,0,100,0,3000,3000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hinott''s Assistance: Serge Hinott - Set Emote State to ONESH (VMaNGOS step the import dropped)'),
(950000175,9,12,0,'',0,0,100,0,5000,5000,0,0,0,'',5,173,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,13,0,'',0,0,100,0,1000,1000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hinott''s Assistance: Serge Hinott - Set Emote State to ONESH (VMaNGOS step the import dropped)'),
(950000175,9,14,0,'',0,0,100,0,1000,1000,0,0,0,'',50,130358,60,1,0,0,0,0,'',8,0,0,0,0,'',-5.87912,-902.557,58.5506,6.05629,'Hinott''s Assistance: Summon GameObject Chemical Bomb (VMaNGOS step the import dropped)'),
(950000175,9,15,0,'',0,0,100,0,0,0,0,0,0,'',50,130358,60,1,0,0,0,0,'',8,0,0,0,0,'',-33.3504,-925.008,62.2412,3.00195,'Hinott''s Assistance: Summon GameObject Chemical Bomb (VMaNGOS step the import dropped)'),
(950000175,9,16,0,'',0,0,100,0,3000,3000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,17,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,18,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-9.286,-905.473,57.702,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,19,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.37881,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,20,0,'',0,0,100,0,3000,3000,0,0,0,'',152,2480,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2480'),
(950000175,9,21,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2480');

-- quest_start_scripts 2755
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000183 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000183,9,0,0,'',0,0,100,0,5000,5000,0,0,0,'',5,10,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2755'),
(950000183,9,1,0,'',0,0,100,0,25000,25000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,' (VMaNGOS step the import dropped)'),
(950000183,9,2,0,'',0,0,100,0,5000,5000,0,0,0,'',152,2755,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2755');

-- quest_start_scripts 2765
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000184 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000184,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-12030.3,-999.409,49.779,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,3,0,'',0,0,100,0,7000,7000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-12036.6,-1002.73,49.663,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,6,0,'',0,0,100,0,3000,3000,0,0,0,'',5,133,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,7,0,'',0,0,100,0,4000,4000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Expert Blacksmith!: Galvan the Ancient - Emote (VMaNGOS step the import dropped)'),
(950000184,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-12039.4,-1006.11,49.633,2.786,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,9,0,'',0,0,100,0,1000,1000,0,0,0,'',5,133,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,10,0,'',0,0,100,0,4000,4000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Expert Blacksmith!: Galvan the Ancient - Emote (VMaNGOS step the import dropped)'),
(950000184,9,11,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-12039.9,-1009.15,49.505,3.56,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,12,0,'',0,0,100,0,2000,2000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,13,0,'',0,0,100,0,2000,2000,0,0,0,'',5,233,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,14,0,'',0,0,100,0,4000,4000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Expert Blacksmith!: Galvan the Ancient - Emote (VMaNGOS step the import dropped)'),
(950000184,9,15,0,'',0,0,100,0,2000,2000,0,0,0,'',82,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,16,0,'',0,0,100,0,0,0,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765'),
(950000184,9,17,0,'',0,0,100,0,0,0,0,0,0,'',152,2765,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2765');

-- quest_start_scripts 2767
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000185 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000185,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2767'),
(950000185,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2767'),
(950000185,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2767'),
(950000185,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',2,113,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2767'),
(950000185,9,4,0,'',0,0,100,0,0,0,0,0,0,'',53,0,820078070,0,2767,3000,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2767'),
(950000185,9,5,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2767'),
(950000185,9,6,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Rescue OOX-22/FE!: Homing Robot OOX-22/FE - Remove Immune to (VMaNGOS step the import dropped)');

-- quest_start_scripts 2992
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000190 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000190,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2992'),
(950000190,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2992'),
(950000190,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',11,5017,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2992'),
(950000190,9,3,0,'',0,0,100,0,6000,6000,0,0,0,'',1,4,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2992'),
(950000190,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2992'),
(950000190,9,5,0,'',0,0,100,0,0,0,0,0,0,'',70,120,0,0,0,0,0,0,'',14,30010080,144069,0,0,'',0,0,0,0,'The Divination: Grimshade''s Vision - Respawn GameObject (VMaNGOS step the import dropped)'),
(950000190,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',152,2992,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 2992');

-- quest_start_scripts 3321
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000195 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000195,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3321'),
(950000195,9,1,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Did You Lose This?: Trenton Lighthammer - Emote (VMaNGOS step the import dropped)'),
(950000195,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3321'),
(950000195,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3321'),
(950000195,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',5,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3321'),
(950000195,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.32645,'VMaNGOS quest_start_scripts 3321'),
(950000195,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',152,3321,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3321'),
(950000195,9,7,0,'',0,0,100,0,0,0,0,0,0,'',82,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3321');

-- quest_start_scripts 3367
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000197 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000197,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3367'),
(950000197,9,1,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3367'),
(950000197,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3367'),
(950000197,9,3,0,'',0,0,100,0,0,0,0,0,0,'',53,0,810082840,0,3367,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3367'),
(950000197,9,4,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Suntara Stones: Dorius Stonetender - Remove Unit Flags (VMaNGOS step the import dropped)');

-- quest_start_scripts 3625
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000207 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000207,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,173,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3625'),
(950000207,9,1,0,'',0,0,100,0,5000,5000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3625'),
(950000207,9,2,0,'',0,0,100,0,0,0,0,0,0,'',152,3625,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 3625'),
(950000207,9,3,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Enchanted Azsharite Fel Weaponry: Galvan the Ancient - Set E (VMaNGOS step the import dropped)');

-- quest_end_scripts 3922
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000212 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000212,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3922'),
(950000212,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3922'),
(950000212,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',70,7,0,0,0,0,0,0,'',14,30006579,162024,0,0,'',0,0,0,0,'Nugget Slugs - Respawn Samophlange (VMaNGOS step the import dropped)'),
(950000212,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.289,'VMaNGOS quest_end_scripts 3922'),
(950000212,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',5,173,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3922'),
(950000212,9,5,0,'',0,0,100,0,3000,3000,0,0,0,'',11,13727,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3922'),
(950000212,9,6,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nugget Slugs - Stop Emoting (VMaNGOS step the import dropped)'),
(950000212,9,7,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,2.72271,'VMaNGOS quest_end_scripts 3922'),
(950000212,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3922'),
(950000212,9,9,0,'',0,0,100,0,0,0,0,0,0,'',5,6,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3922');

-- quest_end_scripts 3941
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000213 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000213,9,0,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,5.84411,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,2,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6025.34,-1020.62,-216.039,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,3,0,'',0,0,100,0,6000,6000,0,0,0,'',1,10,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',1,11,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,5,0,'',0,0,100,0,0,0,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,6,0,'',0,0,100,0,0,0,0,0,0,'',70,10,0,0,0,0,0,0,'',14,30000169,164927,0,0,'',0,0,0,0,'A Gnome''s Assistance: Respawn GameObject JD Yellow Crystal 1 (VMaNGOS step the import dropped)'),
(950000213,9,7,0,'',0,0,100,0,6000,6000,0,0,0,'',1,12,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,8,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'A Gnome''s Assistance: J.D. Collie - Set Emote State to ONESH (VMaNGOS step the import dropped)'),
(950000213,9,9,0,'',0,0,100,0,4000,4000,0,0,0,'',11,14208,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,10,0,'',0,0,100,0,0,0,0,0,0,'',5,34,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,11,0,'',0,0,100,0,0,0,0,0,0,'',1,13,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,12,0,'',0,0,100,0,3000,3000,0,0,0,'',5,18,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,13,0,'',0,0,100,0,0,0,0,0,0,'',1,14,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,14,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6033.25,-1017.56,-217.052,0.873,'VMaNGOS quest_end_scripts 3941'),
(950000213,9,15,0,'',0,0,100,0,3000,3000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 3941');

-- quest_end_scripts 4144
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000218 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000218,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,2,0,'',0,0,100,0,0,0,0,0,0,'',70,11,0,0,0,0,0,0,'',14,30000109,165559,0,0,'',0,0,0,0,'Bloodpetal Sprouts: Respawn GameObject Muigin''s Sprout (VMaNGOS step the import dropped)'),
(950000218,9,3,0,'',0,0,100,0,0,0,0,0,0,'',70,11,0,0,0,0,0,0,'',14,30000580,165559,0,0,'',0,0,0,0,'Bloodpetal Sprouts: Respawn GameObject Muigin''s Sprout (VMaNGOS step the import dropped)'),
(950000218,9,4,0,'',0,0,100,0,0,0,0,0,0,'',70,11,0,0,0,0,0,0,'',14,30000734,165559,0,0,'',0,0,0,0,'Bloodpetal Sprouts: Respawn GameObject Muigin''s Sprout (VMaNGOS step the import dropped)'),
(950000218,9,5,0,'',0,0,100,0,0,0,0,0,0,'',144,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bloodpetal Sprouts: Muigin - Add Unit Flags (VMaNGOS step the import dropped)'),
(950000218,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6211.06,-1059.66,-197.859,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,7,0,'',0,0,100,0,3000,3000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',5,16,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,9,0,'',0,0,100,0,4000,4000,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6206.1,-1061.06,-198.007,3.351,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,10,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6211.07,-1051.85,-197.848,1.326,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,11,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6214.73,-1060.96,-197.824,5.934,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,12,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6210.42,-1059.87,-197.824,3.927,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,13,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6210.1,-1053.95,-197.824,4.66,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,14,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6213.5,-1053.16,-197.888,4.712,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,15,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6215.33,-1056.71,-197.832,3.002,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,16,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6218.25,-1061.03,-197.801,0.471,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,17,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6215.8,-1057.54,-197.824,3.944,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,18,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6209.61,-1059.41,-197.824,2.548,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,19,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6211.87,-1062.68,-197.897,4.119,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,20,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6205.67,-1054.51,-197.714,4.381,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,21,0,'',0,0,100,0,0,0,0,0,0,'',12,9157,3,300000,0,0,0,0,'',8,0,0,0,0,'',-6211.49,-1060.26,-197.824,0.977,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,22,0,'',0,0,100,0,4000,4000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,23,0,'',0,0,100,0,0,0,0,0,0,'',5,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,24,0,'',0,0,100,0,4000,4000,0,0,0,'',5,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,25,0,'',0,0,100,0,0,0,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,26,0,'',0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6204.39,-1055.46,-197.712,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,27,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.86947,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,28,0,'',0,0,100,0,2000,2000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4144'),
(950000218,9,29,0,'',0,0,100,0,0,0,0,0,0,'',144,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bloodpetal Sprouts: Muigin - Remove Unit Flags (VMaNGOS step the import dropped)');

-- quest_start_scripts 4321
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000219 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000219,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4321'),
(950000219,9,1,0,'',0,0,100,0,0,0,0,0,0,'',70,12,0,0,0,0,0,0,'',14,30063180,174683,0,0,'',0,0,0,0,'J.D. Collie - Spawn Gameobject J.D.''s Manual (VMaNGOS step the import dropped)'),
(950000219,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,2,'VMaNGOS quest_start_scripts 4321'),
(950000219,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',5,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4321'),
(950000219,9,4,0,'',0,0,100,0,0,0,0,0,0,'',1,15,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4321'),
(950000219,9,5,0,'',0,0,100,0,4000,4000,0,0,0,'',1,16,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4321'),
(950000219,9,6,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.872,'VMaNGOS quest_start_scripts 4321'),
(950000219,9,7,0,'',0,0,100,0,0,0,0,0,0,'',1,17,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4321'),
(950000219,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',82,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4321');

-- quest_end_scripts 4505
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000221 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000221,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,1,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',10,20039704,10658,0,0,'',0,0,0,0,'Well of Corruption: Winna''s Kitten - Move Idle (VMaNGOS step the import dropped)'),
(950000221,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',1,4,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,4,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20039704,10658,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,5,0,'',0,0,100,0,3000,3000,0,0,0,'',86,16510,0,10,20039704,10658,0,0,'',10,20039704,10658,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',41,30000,0,0,0,0,0,0,'',10,20039704,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,7,0,'',0,0,100,0,0,0,0,0,0,'',36,10657,0,0,0,0,0,0,'',10,20039704,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',1,5,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,9,0,'',0,0,100,0,0,0,0,0,0,'',5,34,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,10,0,'',0,0,100,0,0,0,0,0,0,'',5,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,11,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',10,20039704,10658,0,0,'',0,0,0,0,'Well of Corruption: Winna''s Kitten - Move Random (VMaNGOS step the import dropped)'),
(950000221,9,12,0,'',0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',5126.82,-325.127,358.926,4.992,'VMaNGOS quest_end_scripts 4505'),
(950000221,9,13,0,'',0,0,100,0,4000,4000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 4505');

-- quest_end_scripts 4821
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000226 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000226,9,0,0,'',0,0,100,0,0,0,0,0,0,'',70,9,0,0,0,0,0,0,'',14,30011427,175567,0,0,'',0,0,0,0,'Alien Egg - Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000226,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',12,10581,1,180000,0,0,0,0,'',8,0,0,0,0,'',-5443.85,-2399.18,89.333,5.585,'VMaNGOS quest_end_scripts 4821'),
(950000226,9,2,0,'',0,0,100,0,0,0,0,0,0,'',9,0,0,0,0,0,0,0,'',14,30011427,175567,0,0,'',0,0,0,0,'Alien Egg - Activate Gameobject (VMaNGOS step the import dropped)');

-- quest_start_scripts 4966
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000228 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000228,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',2,232,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4966'),
(950000228,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4966'),
(950000228,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4966'),
(950000228,9,3,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kanati Greycloud - Unit Flags (VMaNGOS step the import dropped)'),
(950000228,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4966'),
(950000228,9,5,0,'',0,0,100,0,0,0,0,0,0,'',12,10720,1,60000,0,0,0,0,'',8,0,0,0,0,'',-4882.46,-1373.15,-52.286,2.094,'VMaNGOS quest_start_scripts 4966'),
(950000228,9,6,0,'',0,0,100,0,0,0,0,0,0,'',12,10720,1,60000,0,0,0,0,'',8,0,0,0,0,'',-4879.15,-1362.8,-50.361,3.573,'VMaNGOS quest_start_scripts 4966'),
(950000228,9,7,0,'',0,0,100,0,0,0,0,0,0,'',12,10720,1,60000,0,0,0,0,'',8,0,0,0,0,'',-4886.72,-1382.44,-53.228,0.995,'VMaNGOS quest_start_scripts 4966'),
(950000228,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',5,15,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 4966');

-- quest_end_scripts 5149
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000235 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000235,9,0,0,'',0,0,100,0,0,0,0,0,0,'',70,20,0,0,0,0,0,0,'',14,30005348,176247,0,0,'',0,0,0,0,'Pamela''s Doll - Pamela Redpath: Respawn Gameobject (VMaNGOS step the import dropped)'),
(950000235,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,6,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5149'),
(950000235,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',1,7,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5149'),
(950000235,9,3,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5149');

-- quest_end_scripts 5247
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000239 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000239,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,1,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',3234.29,-4260.34,98.424,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',70,26,0,0,0,0,0,0,'',14,30000088,178229,0,0,'',0,0,0,0,'Fragments of the Past: Respawn GameObject Aurora''s Book (VMaNGOS step the import dropped)'),
(950000239,9,4,0,'',0,0,100,0,6000,6000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,5,0,'',0,0,100,0,6000,6000,0,0,0,'',70,13,0,0,0,0,0,0,'',14,30001944,178230,0,0,'',0,0,0,0,'Fragments of the Past: Respawn GameObject Aurora''s Aura (VMaNGOS step the import dropped)'),
(950000239,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',3234.29,-4260.34,98.424,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,7,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,5.33522,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,8,0,'',0,0,100,0,0,0,0,0,0,'',11,18953,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,9,0,'',0,0,100,0,3000,3000,0,0,0,'',28,18953,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,10,0,'',0,0,100,0,10000,10000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',3232.28,-4256.48,98.2,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,11,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.78736,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,12,0,'',0,0,100,0,2000,2000,0,0,0,'',5,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,13,0,'',0,0,100,0,0,0,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5247'),
(950000239,9,14,0,'',0,0,100,0,3000,3000,0,0,0,'',82,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 5247');

-- generic_scripts 5541
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000243 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000243,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',5,1,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,1,0,'',0,0,100,0,0,0,0,0,0,'',4,6598,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Play Sound B_MortarTeamYes4 (VMaNGOS step the import dropped)'),
(950000243,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090098,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,3,0,'',0,0,100,0,4000,4000,0,0,0,'',80,950090099,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090100,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step the import dropped)'),
(950000243,9,5,0,'',0,0,100,0,0,0,0,0,0,'',80,950090101,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090102,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,7,0,'',0,0,100,0,0,0,0,0,0,'',80,950090103,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,8,0,'',0,0,100,0,0,0,0,0,0,'',80,950090104,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step the import dropped)'),
(950000243,9,9,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090105,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,10,0,'',0,0,100,0,0,0,0,0,0,'',80,950090106,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,11,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090107,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,12,0,'',0,0,100,0,0,0,0,0,0,'',80,950090108,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,13,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090109,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,14,0,'',0,0,100,0,0,0,0,0,0,'',80,950090110,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,15,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090111,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,16,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090112,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,17,0,'',0,0,100,0,0,0,0,0,0,'',80,950090113,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step the import dropped)'),
(950000243,9,18,0,'',0,0,100,0,0,0,0,0,0,'',80,950090114,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,19,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090115,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,20,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090003,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,21,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090116,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,22,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090004,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,23,0,'',0,0,100,0,0,0,0,0,0,'',80,950090005,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,24,0,'',0,0,100,0,0,0,0,0,0,'',80,950090117,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,25,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090118,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,26,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090006,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,27,0,'',0,0,100,0,0,0,0,0,0,'',80,950090119,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,28,0,'',0,0,100,0,1000,1000,0,0,0,'',5,25,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,29,0,'',0,0,100,0,0,0,0,0,0,'',80,950090120,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,30,0,'',0,0,100,0,1000,1000,0,0,0,'',1,11,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,31,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090121,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,32,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090122,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,33,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090007,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,34,0,'',0,0,100,0,0,0,0,0,0,'',86,16768,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,35,0,'',0,0,100,0,0,0,0,0,0,'',80,950090008,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,36,0,'',0,0,100,0,0,0,0,0,0,'',1,12,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,37,0,'',0,0,100,0,3000,3000,0,0,0,'',5,6,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,38,0,'',0,0,100,0,4000,4000,0,0,0,'',1,13,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,39,0,'',0,0,100,0,1000,1000,0,0,0,'',4,6247,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Play Sound B_Rifl (VMaNGOS step the import dropped)'),
(950000243,9,40,0,'',0,0,100,0,3000,3000,0,0,0,'',86,16772,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,41,0,'',0,0,100,0,0,0,0,0,0,'',1,14,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,42,0,'',0,0,100,0,0,0,0,0,0,'',80,950090009,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,43,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090010,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,44,0,'',0,0,100,0,2000,2000,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,45,0,'',0,0,100,0,0,0,0,0,0,'',5,5,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,46,0,'',0,0,100,0,3000,3000,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,47,0,'',0,0,100,0,0,0,0,0,0,'',5,273,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,48,0,'',0,0,100,0,0,0,0,0,0,'',5,274,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,49,0,'',0,0,100,0,4000,4000,0,0,0,'',80,950090011,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,50,0,'',0,0,100,0,1000,1000,0,0,0,'',1,5,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,51,0,'',0,0,100,0,0,0,0,0,0,'',5,25,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,52,0,'',0,0,100,0,5000,5000,0,0,0,'',80,950090012,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,53,0,'',0,0,100,0,0,0,0,0,0,'',86,16767,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,54,0,'',0,0,100,0,0,0,0,0,0,'',1,6,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,55,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090013,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,56,0,'',0,0,100,0,2000,2000,0,0,0,'',5,21,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,57,0,'',0,0,100,0,0,0,0,0,0,'',5,25,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,58,0,'',0,0,100,0,0,0,0,0,0,'',4,6249,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Play Sound B_Riflema (VMaNGOS step the import dropped)'),
(950000243,9,59,0,'',0,0,100,0,1000,1000,0,0,0,'',5,21,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,60,0,'',0,0,100,0,0,0,0,0,0,'',5,21,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,61,0,'',0,0,100,0,2000,2000,0,0,0,'',5,23,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,62,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090014,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,63,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090015,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,64,0,'',0,0,100,0,0,0,0,0,0,'',1,15,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,65,0,'',0,0,100,0,4000,4000,0,0,0,'',80,950090016,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,66,0,'',0,0,100,0,0,0,0,0,0,'',86,16777,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,67,0,'',0,0,100,0,1000,1000,0,0,0,'',1,16,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,68,0,'',0,0,100,0,2000,2000,0,0,0,'',5,15,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,69,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090017,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,70,0,'',0,0,100,0,0,0,0,0,0,'',5,20,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,71,0,'',0,0,100,0,2000,2000,0,0,0,'',5,6,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,72,0,'',0,0,100,0,0,0,0,0,0,'',4,6248,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Play Sound B_Riflema (VMaNGOS step the import dropped)'),
(950000243,9,73,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090018,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,74,0,'',0,0,100,0,1000,1000,0,0,0,'',90,2,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Set Stand State to U (VMaNGOS step the import dropped)'),
(950000243,9,75,0,'',0,0,100,0,1000,1000,0,0,0,'',1,17,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,76,0,'',0,0,100,0,3000,3000,0,0,0,'',1,18,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,77,0,'',0,0,100,0,0,0,0,0,0,'',86,16780,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,78,0,'',0,0,100,0,0,0,0,0,0,'',80,950090019,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,79,0,'',0,0,100,0,3000,3000,0,0,0,'',5,18,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,80,0,'',0,0,100,0,6000,6000,0,0,0,'',86,16775,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,81,0,'',0,0,100,0,0,0,0,0,0,'',80,950090020,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,82,0,'',0,0,100,0,1000,1000,0,0,0,'',1,7,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,83,0,'',0,0,100,0,0,0,0,0,0,'',90,0,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Set Stand State to U (VMaNGOS step the import dropped)'),
(950000243,9,84,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090021,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,85,0,'',0,0,100,0,0,0,0,0,0,'',1,8,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,86,0,'',0,0,100,0,3000,3000,0,0,0,'',1,9,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,87,0,'',0,0,100,0,0,0,0,0,0,'',80,950090022,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,88,0,'',0,0,100,0,0,0,0,0,0,'',86,16778,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,89,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090023,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,90,0,'',0,0,100,0,1000,1000,0,0,0,'',5,5,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,91,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090024,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,92,0,'',0,0,100,0,2000,2000,0,0,0,'',5,25,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,93,0,'',0,0,100,0,1000,1000,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,94,0,'',0,0,100,0,5000,5000,0,0,0,'',80,950090025,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,95,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090026,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,96,0,'',0,0,100,0,0,0,0,0,0,'',86,16572,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,97,0,'',0,0,100,0,0,0,0,0,0,'',1,19,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,98,0,'',0,0,100,0,0,0,0,0,0,'',90,2,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Set Stand State t (VMaNGOS step the import dropped)'),
(950000243,9,99,0,'',0,0,100,0,0,0,0,0,0,'',90,0,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Set Stand State t (VMaNGOS step the import dropped)'),
(950000243,9,100,0,'',0,0,100,0,0,0,0,0,0,'',4,6250,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Play Sound B_Rifl (VMaNGOS step the import dropped)'),
(950000243,9,101,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090027,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,102,0,'',0,0,100,0,2000,2000,0,0,0,'',86,16776,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,103,0,'',0,0,100,0,0,0,0,0,0,'',1,20,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,104,0,'',0,0,100,0,0,0,0,0,0,'',80,950090028,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,105,0,'',0,0,100,0,0,0,0,0,0,'',80,950090029,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,106,0,'',0,0,100,0,0,0,0,0,0,'',4,6250,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Play Sound B_Rifl (VMaNGOS step the import dropped)'),
(950000243,9,107,0,'',0,0,100,0,3000,3000,0,0,0,'',1,21,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,108,0,'',0,0,100,0,0,0,0,0,0,'',86,16779,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,109,0,'',0,0,100,0,0,0,0,0,0,'',80,950090030,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,110,0,'',0,0,100,0,0,0,0,0,0,'',80,950090031,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,111,0,'',0,0,100,0,0,0,0,0,0,'',4,6250,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Play Sound B_Rifl (VMaNGOS step the import dropped)'),
(950000243,9,112,0,'',0,0,100,0,3000,3000,0,0,0,'',5,71,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,113,0,'',0,0,100,0,0,0,0,0,0,'',4,6246,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Play Sound B_Rifl (VMaNGOS step the import dropped)'),
(950000243,9,114,0,'',0,0,100,0,5000,5000,0,0,0,'',80,950090032,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,115,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090033,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,116,0,'',0,0,100,0,0,0,0,0,0,'',5,21,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,117,0,'',0,0,100,0,0,0,0,0,0,'',5,21,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,118,0,'',0,0,100,0,0,0,0,0,0,'',5,21,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,119,0,'',0,0,100,0,2000,2000,0,0,0,'',5,2,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,120,0,'',0,0,100,0,0,0,0,0,0,'',5,21,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,121,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090034,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,122,0,'',0,0,100,0,4000,4000,0,0,0,'',80,950090035,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,123,0,'',0,0,100,0,0,0,0,0,0,'',80,950090036,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,124,0,'',0,0,100,0,0,0,0,0,0,'',80,950090037,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,125,0,'',0,0,100,0,3000,3000,0,0,0,'',5,4,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,126,0,'',0,0,100,0,0,0,0,0,0,'',5,4,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,127,0,'',0,0,100,0,0,0,0,0,0,'',80,950090123,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,128,0,'',0,0,100,0,0,0,0,0,0,'',4,6256,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Play Sound B_MortarTeamReady1 (VMaNGOS step the import dropped)'),
(950000243,9,129,0,'',0,0,100,0,10000,10000,0,0,0,'',86,18634,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,130,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090124,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,131,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090038,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,132,0,'',0,0,100,0,2000,2000,0,0,0,'',5,3,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,133,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090039,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,134,0,'',0,0,100,0,0,0,0,0,0,'',80,950090040,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,135,0,'',0,0,100,0,0,0,0,0,0,'',80,950090125,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,136,0,'',0,0,100,0,3000,3000,0,0,0,'',5,69,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,137,0,'',0,0,100,0,0,0,0,0,0,'',5,16,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,138,0,'',0,0,100,0,5000,5000,0,0,0,'',5,0,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Set Emote State to ONESHOT_NON (VMaNGOS step the import dropped)'),
(950000243,9,139,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090126,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,140,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090041,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,141,0,'',0,0,100,0,2000,2000,0,0,0,'',86,18655,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,142,0,'',0,0,100,0,0,0,0,0,0,'',80,950090042,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,143,0,'',0,0,100,0,0,0,0,0,0,'',80,950090043,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,144,0,'',0,0,100,0,0,0,0,0,0,'',5,25,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,145,0,'',0,0,100,0,3000,3000,0,0,0,'',86,16786,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,146,0,'',0,0,100,0,0,0,0,0,0,'',80,950090044,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,147,0,'',0,0,100,0,3000,3000,0,0,0,'',5,17,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,148,0,'',0,0,100,0,3000,3000,0,0,0,'',5,1,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,149,0,'',0,0,100,0,0,0,0,0,0,'',80,950090045,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,150,0,'',0,0,100,0,0,0,0,0,0,'',4,6252,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Play Sound B_MortarTeamPissed2 (VMaNGOS step the import dropped)'),
(950000243,9,151,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090127,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,152,0,'',0,0,100,0,1000,1000,0,0,0,'',5,4,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,153,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090046,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,154,0,'',0,0,100,0,5000,5000,0,0,0,'',86,18907,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,155,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090128,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,156,0,'',0,0,100,0,4000,4000,0,0,0,'',5,66,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,157,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090129,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,158,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090047,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,159,0,'',0,0,100,0,0,0,0,0,0,'',80,950090048,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,160,0,'',0,0,100,0,0,0,0,0,0,'',80,950090130,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,161,0,'',0,0,100,0,3000,3000,0,0,0,'',90,8,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Set Stand State to UNIT_STAND_ (VMaNGOS step the import dropped)'),
(950000243,9,162,0,'',0,0,100,0,2000,2000,0,0,0,'',4,6254,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Play Sound B_MortarTeamPissed8 (VMaNGOS step the import dropped)'),
(950000243,9,163,0,'',0,0,100,0,3000,3000,0,0,0,'',5,69,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,164,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090131,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,165,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Set Emote State to ONESHOT_NON (VMaNGOS step the import dropped)'),
(950000243,9,166,0,'',0,0,100,0,0,0,0,0,0,'',90,0,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Set Stand State to UNIT_STAND_ (VMaNGOS step the import dropped)'),
(950000243,9,167,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090049,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,168,0,'',0,0,100,0,2000,2000,0,0,0,'',5,25,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,169,0,'',0,0,100,0,0,0,0,0,0,'',4,6255,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Play Sound B_MortarTeamPissed9 (VMaNGOS step the import dropped)'),
(950000243,9,170,0,'',0,0,100,0,2000,2000,0,0,0,'',86,18655,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,171,0,'',0,0,100,0,3000,3000,0,0,0,'',86,16786,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,172,0,'',0,0,100,0,0,0,0,0,0,'',80,950090050,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,173,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090051,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,174,0,'',0,0,100,0,0,0,0,0,0,'',80,950090052,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,175,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090053,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,176,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,177,0,'',0,0,100,0,0,0,0,0,0,'',5,25,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,178,0,'',0,0,100,0,0,0,0,0,0,'',4,6251,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Play Sound B_MortarTeamPissed1 (VMaNGOS step the import dropped)'),
(950000243,9,179,0,'',0,0,100,0,2000,2000,0,0,0,'',5,21,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,180,0,'',0,0,100,0,0,0,0,0,0,'',80,950090054,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,181,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090055,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,182,0,'',0,0,100,0,0,0,0,0,0,'',80,950090056,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,183,0,'',0,0,100,0,0,0,0,0,0,'',80,950090132,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,184,0,'',0,0,100,0,2000,2000,0,0,0,'',5,4,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,185,0,'',0,0,100,0,8000,8000,0,0,0,'',80,950090057,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,186,0,'',0,0,100,0,0,0,0,0,0,'',80,950090058,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,187,0,'',0,0,100,0,2000,2000,0,0,0,'',86,19723,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,188,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090133,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,189,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090059,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,190,0,'',0,0,100,0,2000,2000,0,0,0,'',5,25,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,191,0,'',0,0,100,0,1000,1000,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,192,0,'',0,0,100,0,0,0,0,0,0,'',80,950090060,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,193,0,'',0,0,100,0,0,0,0,0,0,'',80,950090061,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,194,0,'',0,0,100,0,2000,2000,0,0,0,'',5,15,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,195,0,'',0,0,100,0,0,0,0,0,0,'',5,5,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,196,0,'',0,0,100,0,0,0,0,0,0,'',4,6258,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Play Sound B_MortarTeamYesAtta (VMaNGOS step the import dropped)'),
(950000243,9,197,0,'',0,0,100,0,2000,2000,0,0,0,'',5,5,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,198,0,'',0,0,100,0,0,0,0,0,0,'',86,18655,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,199,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090062,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,200,0,'',0,0,100,0,0,0,0,0,0,'',86,16786,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,201,0,'',0,0,100,0,0,0,0,0,0,'',80,950090134,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,202,0,'',0,0,100,0,1000,1000,0,0,0,'',5,10,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,203,0,'',0,0,100,0,0,0,0,0,0,'',5,10,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,204,0,'',0,0,100,0,5000,5000,0,0,0,'',80,950090063,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,205,0,'',0,0,100,0,2000,2000,0,0,0,'',5,14,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,206,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090064,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,207,0,'',0,0,100,0,0,0,0,0,0,'',80,950090065,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,208,0,'',0,0,100,0,0,0,0,0,0,'',80,950090066,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,209,0,'',0,0,100,0,0,0,0,0,0,'',80,950090067,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,210,0,'',0,0,100,0,0,0,0,0,0,'',5,14,0,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,211,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Set Emote State to ONESHOT_NONE (VMaNGOS step the import dropped)'),
(950000243,9,212,0,'',0,0,100,0,2000,2000,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,213,0,'',0,0,100,0,0,0,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,214,0,'',0,0,100,0,1000,1000,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,215,0,'',0,0,100,0,0,0,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,216,0,'',0,0,100,0,2000,2000,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,217,0,'',0,0,100,0,0,0,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,218,0,'',0,0,100,0,2000,2000,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,219,0,'',0,0,100,0,0,0,0,0,0,'',5,11,0,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,220,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090135,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,221,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090136,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,222,0,'',0,0,100,0,0,0,0,0,0,'',80,950090137,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step the import dropped)'),
(950000243,9,223,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090138,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,224,0,'',0,0,100,0,0,0,0,0,0,'',80,950090139,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,225,0,'',0,0,100,0,0,0,0,0,0,'',80,950090140,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step the import dropped)'),
(950000243,9,226,0,'',0,0,100,0,0,0,0,0,0,'',80,950090141,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,227,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090142,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,228,0,'',0,0,100,0,0,0,0,0,0,'',80,950090143,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,229,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090144,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,230,0,'',0,0,100,0,0,0,0,0,0,'',80,950090145,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,231,0,'',0,0,100,0,0,0,0,0,0,'',80,950090146,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step the import dropped)'),
(950000243,9,232,0,'',0,0,100,0,0,0,0,0,0,'',80,950090147,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,233,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090148,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,234,0,'',0,0,100,0,0,0,0,0,0,'',80,950090149,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,235,0,'',0,0,100,0,0,0,0,0,0,'',80,950090150,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,236,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090151,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step the import dropped)'),
(950000243,9,237,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090152,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,238,0,'',0,0,100,0,0,0,0,0,0,'',80,950090153,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,239,0,'',0,0,100,0,0,0,0,0,0,'',80,950090154,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,240,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090155,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step the import dropped)'),
(950000243,9,241,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090068,2,0,0,0,0,0,'',19,10805,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,242,0,'',0,0,100,0,0,0,0,0,0,'',80,950090156,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step the import dropped)'),
(950000243,9,243,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090069,2,0,0,0,0,0,'',19,10804,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,244,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090157,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step the import dropped)'),
(950000243,9,245,0,'',0,0,100,0,0,0,0,0,0,'',80,950090158,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step the import dropped)'),
(950000243,9,246,0,'',0,0,100,0,0,0,0,0,0,'',80,950090159,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step the import dropped)'),
(950000243,9,247,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090070,2,0,0,0,0,0,'',19,10610,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,248,0,'',0,0,100,0,0,0,0,0,0,'',80,950090071,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,249,0,'',0,0,100,0,0,0,0,0,0,'',80,950090072,2,0,0,0,0,0,'',19,10803,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,250,0,'',0,0,100,0,4000,4000,0,0,0,'',80,950090073,2,0,0,0,0,0,'',19,10611,100,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 5541'),
(950000243,9,251,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.0349066,'VMaNGOS generic_scripts 5541');

-- quest_start_scripts 6523
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000258 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000258,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 6523'),
(950000258,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 6523'),
(950000258,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',2,105,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 6523'),
(950000258,9,3,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Protect Kaya: Kaya Flathoof - Remove Immune to NPC Flag (VMaNGOS step the import dropped)'),
(950000258,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',53,0,820118560,0,6523,3000,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_start_scripts 6523');

-- quest_end_scripts 7603
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000267 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000267,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,1,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Niby the Almighty - Move Idle (VMaNGOS step the import dropped)'),
(950000267,9,2,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'Impsy - Move Idle (VMaNGOS step the import dropped)'),
(950000267,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',5407.19,-753,350.82,0,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,4,0,'',0,0,100,0,6000,6000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.2,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,5,0,'',0,0,100,0,0,0,0,0,0,'',1,6,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,6,0,'',0,0,100,0,3000,3000,0,0,0,'',1,7,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,7,0,'',0,0,100,0,0,0,0,0,0,'',11,23056,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',1,4,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,9,0,'',0,0,100,0,2000,2000,0,0,0,'',1,5,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,10,0,'',0,0,100,0,3000,3000,0,0,0,'',1,8,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,11,0,'',0,0,100,0,23000,23000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS quest_end_scripts 7603'),
(950000267,9,12,0,'',0,0,100,0,0,0,0,0,0,'',89,10,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'Impsy - Move Random (VMaNGOS step the import dropped)'),
(950000267,9,13,0,'',0,0,100,0,0,0,0,0,0,'',89,10,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Niby the Almighty - Move Random (VMaNGOS step the import dropped)');

-- gossip_scripts 302
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000305 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000305,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 302'),
(950000305,9,1,0,'',0,0,100,0,0,0,0,0,0,'',53,0,820038490,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 302'),
(950000305,9,2,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 302'),
(950000305,9,3,0,'',0,0,100,0,0,0,0,0,0,'',145,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Deathstalker Adamant - Add Passive Flag (VMaNGOS step the import dropped)');

-- gossip_scripts 301
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000306 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000306,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 301'),
(950000306,9,1,0,'',0,0,100,0,0,0,0,0,0,'',53,0,820038500,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 301'),
(950000306,9,2,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 301'),
(950000306,9,3,0,'',0,0,100,0,0,0,0,0,0,'',145,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sorcerer Ashcrombe - Add Passive Flag (VMaNGOS step the import dropped)');

-- gossip_scripts 161
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000328 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000328,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 161'),
(950000328,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 161'),
(950000328,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',1381.95,124.56,-62.363,2.6,'VMaNGOS gossip_scripts 161'),
(950000328,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 161'),
(950000328,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Estelle Gendry - Stop Emoting (VMaNGOS step the import dropped)'),
(950000328,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 161'),
(950000328,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',1389.83,122.755,-62.37,6.248,'VMaNGOS gossip_scripts 161'),
(950000328,9,7,0,'',0,0,100,0,2000,2000,0,0,0,'',11,9949,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 161'),
(950000328,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',82,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 161');

-- gossip_scripts 2306
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000376 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000376,9,0,0,'',0,0,100,0,0,0,0,0,0,'',11,15539,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 2306'),
(950000376,9,1,0,'',0,0,100,0,0,0,0,0,0,'',2,250,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 2306'),
(950000376,9,2,0,'',0,0,100,0,0,0,0,0,0,'',83,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 2306'),
(950000376,9,3,0,'',0,0,100,0,0,0,0,0,0,'',1,4,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 2306'),
(950000376,9,4,0,'',0,0,100,0,0,0,0,0,0,'',83,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Shadoweaver: Raze - Remove Gossip Flag (VMaNGOS step the import dropped)');

-- gossip_scripts 604500
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000399 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000399,9,0,0,'',0,0,100,0,0,0,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 604500'),
(950000399,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 604500'),
(950000399,9,2,0,'',0,0,100,0,0,0,0,0,0,'',34,6045,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gossip_scripts 604500'),
(950000399,9,3,0,'',0,0,100,0,0,0,0,0,0,'',146,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Lord Victor Nefarius - Add Not Selectable Flag (VMaNGOS step the import dropped)');

-- creature_movement_scripts 4113
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000609 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000609,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,28,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 4113'),
(950000609,9,1,0,'',0,0,100,0,16000,16000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Gravelsnout Digger - Emote None (VMaNGOS step the import dropped)');

-- creature_movement_scripts 4552401
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000625 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000625,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'lumberjack 45524 - emote none (VMaNGOS step the import dropped)'),
(950000625,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',3,0,89,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 4552401');

-- creature_movement_scripts 8986101
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000626 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000626,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'lumberjack 89861 - emote none (VMaNGOS step the import dropped)'),
(950000626,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',3,0,89,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 8986101');

-- creature_movement_scripts 4429601
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000633 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000633,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'lumberjack 44296 - emote none (VMaNGOS step the import dropped)'),
(950000633,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',3,0,89,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 4429601');

-- creature_movement_scripts 4547701
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000638 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000638,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'lumberjack 45477 - emote none (VMaNGOS step the import dropped)'),
(950000638,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',3,0,89,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 4547701');

-- creature_movement_scripts 1067602
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000649 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000649,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090160,2,0,0,0,0,0,'',19,10682,5,0,0,'',0,0,0,0,'Raider Kerr - Move (VMaNGOS step the import dropped)'),
(950000649,9,1,0,'',0,0,100,0,16000,16000,0,0,0,'',1,0,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1067602'),
(950000649,9,2,0,'',0,0,100,0,40000,40000,0,0,0,'',5,15,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1067602'),
(950000649,9,3,0,'',0,0,100,0,0,0,0,0,0,'',4,6494,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1067602');

-- creature_movement_scripts 55
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000655 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000655,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 55'),
(950000655,9,1,0,'',0,0,100,0,31000,31000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Twilight Use Emote Cancel (VMaNGOS step the import dropped)');

-- creature_movement_scripts 8125201
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000806 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000806,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Eastvale Peasant 81252 - Emote None (VMaNGOS step the import dropped)'),
(950000806,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',3,0,89,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 8125201');

-- creature_movement_scripts 8134801
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000810 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000810,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Eastvale Peasant 81348 - Emote None (VMaNGOS step the import dropped)'),
(950000810,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',3,0,89,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 8134801');

-- creature_movement_scripts 8125001
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000814 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000814,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Eastvale Peasant 81250 - Emote None (VMaNGOS step the import dropped)'),
(950000814,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',3,0,89,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 8125001');

-- creature_movement_scripts 8124901
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000817 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000817,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Eastvale Peasant 81249 - Emote None (VMaNGOS step the import dropped)'),
(950000817,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',3,0,89,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 8124901');

-- creature_movement_scripts 1473901
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000827 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000827,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',5,133,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1473901'),
(950000827,9,1,0,'',0,0,100,0,6000,6000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mystic Yayo''jin - EMOTE_ONESHOT_NONE (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1473902
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000828 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000828,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',5,133,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1473902'),
(950000828,9,1,0,'',0,0,100,0,8000,8000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mystic Yayo''jin - EMOTE_ONESHOT_NONE (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1473903
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000829 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000829,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',5,133,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1473903'),
(950000829,9,1,0,'',0,0,100,0,7000,7000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mystic Yayo''jin - EMOTE_ONESHOT_NONE (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1471805
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000895 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000895,9,0,0,'',0,0,100,0,3000,3000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1471805'),
(950000895,9,1,0,'',0,0,100,0,13000,13000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Horde Laborer - Play Emote (VMaNGOS step the import dropped)'),
(950000895,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1471805');

-- creature_movement_scripts 8134901
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000907 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000907,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Eastvale Peasant 81349 - Emote None (VMaNGOS step the import dropped)'),
(950000907,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',3,0,89,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 8134901');

-- creature_movement_scripts 308
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000951 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000951,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,5,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 308'),
(950000951,9,1,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Legacki - Stop Waypoint Movement (VMaNGOS step the import dropped)'),
(950000951,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.436332,'VMaNGOS creature_movement_scripts 308'),
(950000951,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',1,6,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 308'),
(950000951,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',1,7,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 308');

-- creature_movement_scripts 307
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000953 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000953,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Quixxil - Stop Waypoint Movement (VMaNGOS step the import dropped)'),
(950000953,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.43314,'VMaNGOS creature_movement_scripts 307'),
(950000953,9,2,0,'',0,0,100,0,0,0,0,0,0,'',1,5,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 307');

-- creature_movement_scripts 304
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000957 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000957,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sprinkle - Stop Waypoint Movement (VMaNGOS step the import dropped)'),
(950000957,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,5,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 304'),
(950000957,9,2,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.9968,'VMaNGOS creature_movement_scripts 304');

-- creature_movement_scripts 1450816
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000960 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000960,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1450816'),
(950000960,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1450816'),
(950000960,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',70,10800,0,0,0,0,0,0,'',14,30012029,179697,0,0,'',0,0,0,0,'Short John Mithril - Spawn chest (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1450833
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000961 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000961,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1450833'),
(950000961,9,1,0,'',0,0,100,0,0,0,0,0,0,'',82,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1450833'),
(950000961,9,2,0,'',0,0,100,0,0,0,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1450833'),
(950000961,9,3,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Short John Mithril - Stop Waypoint Movement (VMaNGOS step the import dropped)');

-- creature_movement_scripts 404802
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000965 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000965,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Falfindel Waywarder - Stop Waypoint Movement (VMaNGOS step the import dropped)'),
(950000965,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 404802');

-- creature_movement_scripts 1485720
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000968 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000968,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,7,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485720'),
(950000968,9,1,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485720'),
(950000968,9,2,0,'',0,0,100,0,4000,4000,0,0,0,'',80,950090074,2,0,0,0,0,0,'',10,20013579,14893,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485720'),
(950000968,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',5,21,0,0,0,0,0,0,'',10,20013579,14893,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485720'),
(950000968,9,4,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,0,'',10,20013579,14893,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485720'),
(950000968,9,5,0,'',0,0,100,0,3000,3000,0,0,0,'',5,7,0,0,0,0,0,0,'',10,20013579,14893,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485720'),
(950000968,9,6,0,'',0,0,100,0,0,0,0,0,0,'',5,92,0,0,0,0,0,0,'',10,20019412,3501,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485720'),
(950000968,9,7,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,6256,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Erk - Set Equipment (VMaNGOS step the import dropped)'),
(950000968,9,8,0,'',0,0,100,0,7000,7000,0,0,0,'',1,8,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485720');

-- creature_movement_scripts 1485715
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000969 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000969,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,9,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485715'),
(950000969,9,1,0,'',0,0,100,0,21000,21000,0,0,0,'',1,10,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485715'),
(950000969,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',59,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485715'),
(950000969,9,3,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,6256,13917,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Erk - Set Equipment (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1485703
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000972 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000972,9,0,0,'',0,0,100,0,5000,5000,0,0,0,'',1,14,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485703'),
(950000972,9,1,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,6256,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Erk - Set Equipment (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1490806
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000973 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000973,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',10,20013980,14909,0,0,'',0,0,0,0,'Mogg - Stop Random Movement (Pooka) (VMaNGOS step the import dropped)'),
(950000973,9,1,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090161,2,0,0,0,0,0,'',10,20013980,14909,0,0,'',0,0,0,0,'Mogg - Move To Position (Pooka) (VMaNGOS step the import dropped)'),
(950000973,9,2,0,'',0,0,100,0,4000,4000,0,0,0,'',1,2,0,0,0,0,0,0,'',10,20013980,14909,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1490806'),
(950000973,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090162,2,0,0,0,0,0,'',10,20013980,14909,0,0,'',0,0,0,0,'Mogg - Move To Position (Pooka) (VMaNGOS step the import dropped)'),
(950000973,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',80,950090163,2,0,0,0,0,0,'',10,20013980,14909,0,0,'',0,0,0,0,'Mogg - Move To Position (Pooka) (VMaNGOS step the import dropped)'),
(950000973,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',1,9,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1490806'),
(950000973,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',89,5,0,0,0,0,0,0,'',10,20013980,14909,0,0,'',0,0,0,0,'Mogg - Set Random Movement 5 Yards (Pooka) (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1490801
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000979 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000979,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',71,0,7,3350,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mogg  - Set Equip (VMaNGOS step the import dropped)'),
(950000979,9,1,0,'',0,0,100,0,0,0,0,0,0,'',89,5,0,0,0,0,0,0,'',10,20013980,14909,0,0,'',0,0,0,0,'Mogg - Set Random Movement 5 Yards (Pooka) (VMaNGOS step the import dropped)'),
(950000979,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',1,15,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1490801'),
(950000979,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',1,16,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1490801');

-- creature_movement_scripts 1485002
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000981 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000981,9,0,0,'',0,0,100,0,3000,3000,0,0,0,'',1,6,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485002'),
(950000981,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',71,0,7,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Gruk - Set Equip (VMaNGOS step the import dropped)'),
(950000981,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',1,1,0,0,0,0,0,0,'',10,20013170,14859,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485002'),
(950000981,9,3,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,2197,0,0,0,0,'',10,20013170,14859,0,0,'',0,0,0,0,'Guard Taruc - Set Equip (VMaNGOS step the import dropped)'),
(950000981,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',71,0,7,12285,0,0,0,0,'',10,20013170,14859,0,0,'',0,0,0,0,'Guard Taruc - Set Equip (VMaNGOS step the import dropped)'),
(950000981,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',1,7,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1485002');

-- creature_movement_scripts 319102
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000982 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000982,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 319102'),
(950000982,9,1,0,'',0,0,100,0,18000,18000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Cook Torka - Emote (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1487405
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000984 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000984,9,0,0,'',0,0,100,0,3000,3000,0,0,0,'',59,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487405'),
(950000984,9,1,0,'',0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487405'),
(950000984,9,2,0,'',0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487405'),
(950000984,9,3,0,'',0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487405'),
(950000984,9,4,0,'',0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487405'),
(950000984,9,5,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487405'),
(950000984,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487405'),
(950000984,9,7,0,'',0,0,100,0,11000,11000,0,0,0,'',1,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487405'),
(950000984,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',71,0,7,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Karu - Set Equip (VMaNGOS step the import dropped)'),
(950000984,9,9,0,'',0,0,100,0,7000,7000,0,0,0,'',89,3,0,0,0,0,0,0,'',10,20020181,10685,0,0,'',0,0,0,0,'Karu - Swine - Set Movement (VMaNGOS step the import dropped)'),
(950000984,9,10,0,'',0,0,100,0,0,0,0,0,0,'',89,3,0,0,0,0,0,0,'',10,20020186,10685,0,0,'',0,0,0,0,'Karu - Swine - Set Movement (VMaNGOS step the import dropped)'),
(950000984,9,11,0,'',0,0,100,0,0,0,0,0,0,'',89,3,0,0,0,0,0,0,'',10,20000080,10685,0,0,'',0,0,0,0,'Karu - Swine - Set Movement (VMaNGOS step the import dropped)'),
(950000984,9,12,0,'',0,0,100,0,0,0,0,0,0,'',89,3,0,0,0,0,0,0,'',10,20000023,10685,0,0,'',0,0,0,0,'Karu - Swine - Set Movement (VMaNGOS step the import dropped)'),
(950000984,9,13,0,'',0,0,100,0,0,0,0,0,0,'',89,3,0,0,0,0,0,0,'',10,20000024,10685,0,0,'',0,0,0,0,'Karu - Swine - Set Movement (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1487402
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000986 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000986,9,0,0,'',0,0,100,0,3000,3000,0,0,0,'',1,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487402'),
(950000986,9,1,0,'',0,0,100,0,6000,6000,0,0,0,'',1,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487402'),
(950000986,9,2,0,'',0,0,100,0,6000,6000,0,0,0,'',71,0,7,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Karu - Set Equip (VMaNGOS step the import dropped)'),
(950000986,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',1,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487402');

-- creature_movement_scripts 1487401
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000987 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000987,9,0,0,'',0,0,100,0,10000,10000,0,0,0,'',71,0,7,2196,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Karu - Set Equip (VMaNGOS step the import dropped)'),
(950000987,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,6,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487401');

-- creature_movement_scripts 147803
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000993 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000993,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 147803'),
(950000993,9,1,0,'',0,0,100,0,0,0,0,0,0,'',71,1,0,0,0,0,0,0,'',10,20079753,1477,0,0,'',0,0,0,0,'Christoph Faral - Set Equipment (VMaNGOS step the import dropped)'),
(950000993,9,2,0,'',0,0,100,0,0,0,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Aedis Brom - Set Equipment (VMaNGOS step the import dropped)');

-- creature_movement_scripts 147895
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000994 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000994,9,0,0,'',0,0,100,0,0,0,0,0,0,'',80,950090164,2,0,0,0,0,0,'',10,20079753,1477,0,0,'',0,0,0,0,'Christoph Faral - Move Point (VMaNGOS step the import dropped)'),
(950000994,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,0,0,0,0,0,'',10,20079753,1477,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 147895');

-- creature_movement_scripts 1243003
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000999 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000999,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Grunt Kor''ja - Move Idle (VMaNGOS step the import dropped)'),
(950000999,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1243003'),
(950000999,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1243003');

-- creature_movement_scripts 1242903
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001000,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sentinel Shaya - Move Idle (VMaNGOS step the import dropped)'),
(950001000,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1242903'),
(950001000,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1242903');

-- creature_movement_scripts 1242303
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001001 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001001,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Guard Roberts - Move Idle (VMaNGOS step the import dropped)'),
(950001001,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1242303'),
(950001001,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1242303');

-- creature_movement_scripts 1242703
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001002 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001002,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mountaineer Dolf - Move Idle (VMaNGOS step the import dropped)'),
(950001002,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1242703'),
(950001002,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1242703');

-- creature_movement_scripts 1242803
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001003 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001003,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Deathguard Kel - Move Idle (VMaNGOS step the import dropped)'),
(950001003,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1242803'),
(950001003,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1242803');

-- creature_movement_scripts 135501
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001011 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001011,9,0,0,'',0,0,100,0,3000,3000,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 135501'),
(950001011,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Cook Ghilm - Set Equipment (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066602
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001042 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001042,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066602'),
(950001042,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066602'),
(950001042,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066602'),
(950001042,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025531,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066603
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001043 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001043,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066603'),
(950001043,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066603'),
(950001043,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066603'),
(950001043,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025549,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066604
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001044 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001044,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066604'),
(950001044,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066604'),
(950001044,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066604'),
(950001044,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025552,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066605
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001045 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001045,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066605'),
(950001045,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066605'),
(950001045,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066605'),
(950001045,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025518,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066606
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001046 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001046,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066606'),
(950001046,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066606'),
(950001046,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066606'),
(950001046,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025513,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066607
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001047 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001047,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066607'),
(950001047,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066607'),
(950001047,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066607'),
(950001047,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025550,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066608
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001048 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001048,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066608'),
(950001048,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,6,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066608'),
(950001048,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066608'),
(950001048,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025508,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066609
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001049 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001049,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066609'),
(950001049,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,7,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066609'),
(950001049,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066609'),
(950001049,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025569,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066610
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001050 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001050,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066610'),
(950001050,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066610'),
(950001050,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066610'),
(950001050,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025556,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066611
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001051 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001051,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066611'),
(950001051,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,9,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066611'),
(950001051,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066611'),
(950001051,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025558,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066612
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001052 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001052,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066612'),
(950001052,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,10,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066612'),
(950001052,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066612'),
(950001052,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025560,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066613
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001053 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001053,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066613'),
(950001053,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066613'),
(950001053,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066613'),
(950001053,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025565,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1066614
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001054 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001054,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066614'),
(950001054,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,12,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066614'),
(950001054,9,2,0,'',0,0,100,0,0,0,0,0,0,'',5,36,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1066614'),
(950001054,9,3,0,'',0,0,100,0,0,0,0,0,0,'',41,0,60,0,0,0,0,0,'',14,30025562,175566,0,0,'',0,0,0,0,'Gordo - Despawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1487301
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001069 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001069,9,0,0,'',0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487301'),
(950001069,9,1,0,'',0,0,100,0,5000,5000,0,0,0,'',89,0,0,0,0,0,0,0,'',10,20013174,5907,0,0,'',0,0,0,0,'Okla - Kranal Fiss -  Set Movement Type (VMaNGOS step the import dropped)'),
(950001069,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20013174,5907,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487301'),
(950001069,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',1,7,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487301'),
(950001069,9,4,0,'',0,0,100,0,6000,6000,0,0,0,'',1,2,0,0,0,0,0,0,'',10,20013174,5907,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487301'),
(950001069,9,5,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20013174,5907,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487301'),
(950001069,9,6,0,'',0,0,100,0,6000,6000,0,0,0,'',1,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1487301');

-- creature_movement_scripts 1143801
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001073 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001073,9,0,0,'',0,0,100,0,10000,10000,0,0,0,'',5,10,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1143801'),
(950001073,9,1,0,'',0,0,100,0,4000,4000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bibbly - Emote (VMaNGOS step the import dropped)');

-- creature_movement_scripts 470901
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001084 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001084,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',1,1,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 470901'),
(950001084,9,1,0,'',0,0,100,0,2000,2000,0,0,0,'',70,8,0,0,0,0,0,0,'',14,30000020,20737,0,0,'',0,0,0,0,'Zamek - Respawn Gobject (VMaNGOS step the import dropped)'),
(950001084,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',59,1,0,0,0,0,0,0,'',10,20021577,4720,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 470901'),
(950001084,9,3,0,'',0,0,100,0,7000,7000,0,0,0,'',1,3,0,0,0,0,0,0,'',10,20021577,4720,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 470901'),
(950001084,9,4,0,'',0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,0,'',10,20021577,4720,0,0,'',0,0,0,0,'Zamek - waypoint 4 - Rizzle Brassbolts starts his path');

-- creature_movement_scripts 11711
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001088 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001088,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sentinel Aynasha - Move Idle (VMaNGOS step the import dropped)'),
(950001088,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 11711');

-- creature_movement_scripts 9046
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001090 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001090,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 9046'),
(950001090,9,1,0,'',0,0,100,0,5000,5000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Scarshield Quartermaster - Emote None (VMaNGOS step the import dropped)');

-- creature_movement_scripts 141301
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001092 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001092,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090165,2,0,0,0,0,0,'',19,1415,10,0,0,'',0,0,0,0,'Suzanne - Move (VMaNGOS step the import dropped)'),
(950001092,9,1,0,'',0,0,100,0,0,0,0,0,0,'',80,950090166,2,0,0,0,0,0,'',19,1414,10,0,0,'',0,0,0,0,'Lisan Pierce - Move (VMaNGOS step the import dropped)'),
(950001092,9,2,0,'',0,0,100,0,4000,4000,0,0,0,'',90,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 141301');

-- creature_movement_scripts 828474
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001100,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,5,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 828474'),
(950001100,9,1,0,'',0,0,100,0,0,0,0,0,0,'',12,8338,1,9313,0,0,0,0,'',8,0,0,0,0,'',-6369.84,-1974.87,256.843,3.543,'VMaNGOS creature_movement_scripts 828474'),
(950001100,9,2,0,'',0,0,100,0,0,0,0,0,0,'',41,250000,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 828474'),
(950001100,9,3,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Suntara Stones: Dorius Stonetender - Move Idle (VMaNGOS step the import dropped)'),
(950001100,9,4,0,'',0,0,100,0,6000,6000,0,0,0,'',5,34,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 828474'),
(950001100,9,5,0,'',0,0,100,0,0,0,0,0,0,'',11,12218,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 828474'),
(950001100,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',1,6,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 828474'),
(950001100,9,7,0,'',0,0,100,0,0,0,0,0,0,'',145,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Suntara Stones: Dorius Stonetender - Add Unit Flags (VMaNGOS step the import dropped)'),
(950001100,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',1,7,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 828474'),
(950001100,9,9,0,'',0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,0,'',14,30010106,175704,0,0,'',0,0,0,0,'Suntara Stones: Singed Letter - Respawn GameObject (VMaNGOS step the import dropped)'),
(950001100,9,10,0,'',0,0,100,0,1000,1000,0,0,0,'',90,7,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 828474'),
(950001100,9,11,0,'',0,0,100,0,0,0,0,0,0,'',152,3367,0,0,0,0,0,0,NULL,18,100,0,0,0,NULL,0,0,0,0,'Dorius Stonetender - Complete Quest Suntara Stones'),
(950001100,9,12,0,'',0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,0,'',14,30010106,175704,0,0,'',0,0,0,0,'Dorius Stonetender - escort end - Singed Letter for 300 s');

-- creature_movement_scripts 46794
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001111 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001111,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Defias Traitor - Move Idle (VMaNGOS step the import dropped)'),
(950001111,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 46794');

-- creature_movement_scripts 34967
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001117 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001117,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Missing In Action: Corporal Keeshan - Move Idle (VMaNGOS step the import dropped)'),
(950001117,9,1,0,'',0,0,100,0,2000,2000,0,0,0,'',1,4,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 34967'),
(950001117,9,2,0,'',0,0,100,0,8000,8000,0,0,0,'',1,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 34967'),
(950001117,9,3,0,'',0,0,100,0,0,0,0,0,0,'',55,20000,219,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Corporal Keeshan - End Escort as a Success (quest 219), Despawn in 20 s (VMaNGOS creature_movement_scripts 34967)');

-- generic_scripts 306301
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001165 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001165,9,0,0,'',0,0,100,0,0,0,0,0,0,'',90,0,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'Thontek Rumblehoof - Set Stand State (VMaNGOS step the import dropped)'),
(950001165,9,1,0,'',0,0,100,0,0,0,0,0,0,'',90,0,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'Hulfnar Stonetotem - Set Stand State (VMaNGOS step the import dropped)'),
(950001165,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',1,0,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090167,2,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'Hulfnar Stonetotem - Move (VMaNGOS step the import dropped)'),
(950001165,9,4,0,'',0,0,100,0,0,0,0,0,0,'',80,950090168,2,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'Thontek Rumblehoof - Move (VMaNGOS step the import dropped)'),
(950001165,9,5,0,'',0,0,100,0,3000,3000,0,0,0,'',5,2,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,6,0,'',0,0,100,0,0,0,0,0,0,'',5,2,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,7,0,'',0,0,100,0,3000,3000,0,0,0,'',1,1,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,8,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090075,2,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,9,0,'',0,0,100,0,0,0,0,0,0,'',80,950090076,2,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,10,0,'',0,0,100,0,3000,3000,0,0,0,'',1,0,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,11,0,'',0,0,100,0,6000,6000,0,0,0,'',1,0,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,12,0,'',0,0,100,0,3000,3000,0,0,0,'',5,25,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,13,0,'',0,0,100,0,2000,2000,0,0,0,'',1,1,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,14,0,'',0,0,100,0,3000,3000,0,0,0,'',1,2,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,15,0,'',0,0,100,0,4000,4000,0,0,0,'',5,15,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,16,0,'',0,0,100,0,0,0,0,0,0,'',5,15,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,17,0,'',0,0,100,0,1000,1000,0,0,0,'',2,1607,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,18,0,'',0,0,100,0,0,0,0,0,0,'',2,1606,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,19,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'Hulfnar Stonetotem - Modify Flags (VMaNGOS step the import dropped)'),
(950001165,9,20,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'Thontek Rumblehoof - Modify Flags (VMaNGOS step the import dropped)'),
(950001165,9,21,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950001163,2,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,22,0,'',0,0,100,0,0,0,0,0,0,'',80,950001164,2,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,23,0,'',0,0,100,0,16000,16000,0,0,0,'',86,16740,0,10,20024781,10599,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,24,0,'',0,0,100,0,1000,1000,0,0,0,'',1,3,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,25,0,'',0,0,100,0,9000,9000,0,0,0,'',86,16740,0,10,20024784,10600,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,26,0,'',0,0,100,0,1000,1000,0,0,0,'',1,4,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,27,0,'',0,0,100,0,5000,5000,0,0,0,'',80,950090077,2,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,28,0,'',0,0,100,0,0,0,0,0,0,'',1,5,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,29,0,'',0,0,100,0,0,0,0,0,0,'',80,950090078,2,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,30,0,'',0,0,100,0,4000,4000,0,0,0,'',1,6,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,31,0,'',0,0,100,0,2000,2000,0,0,0,'',5,2,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,32,0,'',0,0,100,0,0,0,0,0,0,'',5,2,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,33,0,'',0,0,100,0,4000,4000,0,0,0,'',1,7,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,34,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,35,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,36,0,'',0,0,100,0,1000,1000,0,0,0,'',5,2,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,37,0,'',0,0,100,0,0,0,0,0,0,'',5,2,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,38,0,'',0,0,100,0,2000,2000,0,0,0,'',1,8,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 306301'),
(950001165,9,39,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090169,2,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'Hulfnar Stonetotem - Move (VMaNGOS step the import dropped)'),
(950001165,9,40,0,'',0,0,100,0,0,0,0,0,0,'',80,950090170,2,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'Thontek Rumblehoof - Move (VMaNGOS step the import dropped)'),
(950001165,9,41,0,'',0,0,100,0,7000,7000,0,0,0,'',90,1,0,0,0,0,0,0,'',10,20024781,10599,0,0,'',0,0,0,0,'Hulfnar Stonetotem - Set Stand State (VMaNGOS step the import dropped)'),
(950001165,9,42,0,'',0,0,100,0,0,0,0,0,0,'',90,1,0,0,0,0,0,0,'',10,20024784,10600,0,0,'',0,0,0,0,'Thontek Rumblehoof - Set Stand State (VMaNGOS step the import dropped)');

-- generic_scripts 3443
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001166 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001166,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 3443'),
(950001166,9,1,0,'',0,0,100,0,3000,3000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Duhng - Play Emote (VMaNGOS step the import dropped)'),
(950001166,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.58317,'VMaNGOS generic_scripts 3443'),
(950001166,9,3,0,'',0,0,100,0,3000,3000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 3443'),
(950001166,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,5.91667,'VMaNGOS generic_scripts 3443'),
(950001166,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',5,173,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 3443');

-- generic_scripts 9232
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001182 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001182,9,0,0,'',0,0,100,0,3000,3000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 9232'),
(950001182,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,5,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 9232'),
(950001182,9,2,0,'',0,0,100,0,0,0,0,0,0,'',11,9257,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 9232'),
(950001182,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',20,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 9232'),
(950001182,9,4,0,'',0,0,100,0,0,0,0,0,0,'',21,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 9232'),
(950001182,9,5,0,'',0,0,100,0,0,0,0,0,0,'',34,1,3,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 9232'),
(950001182,9,6,0,'',0,0,100,0,0,0,0,0,0,'',22,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 9232'),
(950001182,9,7,0,'',0,0,100,0,0,0,0,0,0,'',42,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 9232'),
(950001182,9,8,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Scarlet Commander Mograine - Remove Immune to NPC and Unsele (VMaNGOS step the import dropped)'),
(950001182,9,9,0,'',0,0,100,0,0,0,0,0,0,'',146,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Scarlet Commander Mograine - Remove Immune to NPC and Unsele (VMaNGOS step the import dropped)');

-- generic_scripts 492402
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001214 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001214,9,0,0,'',0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,0,'',19,5095,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,1,0,'',0,0,100,0,0,0,0,0,0,'',80,950090171,2,0,0,0,0,0,'',19,4923,30,0,0,'',0,0,0,0,'Guard Jarad - Move (VMaNGOS step the import dropped)'),
(950001214,9,2,0,'',0,0,100,0,0,0,0,0,0,'',80,950090172,2,0,0,0,0,0,'',19,4923,30,0,0,'',0,0,0,0,'Guard Jarad - Set Phase to 1 (VMaNGOS step the import dropped)'),
(950001214,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,0,0,0,0,0,'',19,5096,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,4,0,'',0,0,100,0,0,0,0,0,0,'',80,950090173,2,0,0,0,0,0,'',19,4922,30,0,0,'',0,0,0,0,'Guard Edward - Move (VMaNGOS step the import dropped)'),
(950001214,9,5,0,'',0,0,100,0,0,0,0,0,0,'',80,950090174,2,0,0,0,0,0,'',19,4922,30,0,0,'',0,0,0,0,'Guard Edward - Set Phase to 1 (VMaNGOS step the import dropped)'),
(950001214,9,6,0,'',0,0,100,0,3000,3000,0,0,0,'',80,950090079,2,0,0,0,0,0,'',19,4923,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090080,2,0,0,0,0,0,'',19,4922,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',1,0,0,0,0,0,0,0,'',19,4923,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,9,0,'',0,0,100,0,0,0,0,0,0,'',5,66,0,0,0,0,0,0,'',19,4923,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,10,0,'',0,0,100,0,1000,1000,0,0,0,'',5,66,0,0,0,0,0,0,'',19,4922,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,11,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,0,'',19,4922,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,12,0,'',0,0,100,0,7000,7000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,13,0,'',0,0,100,0,6000,6000,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,14,0,'',0,0,100,0,0,0,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,15,0,'',0,0,100,0,0,0,0,0,0,'',2,1622,0,0,0,0,0,0,'',19,4923,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402'),
(950001214,9,16,0,'',0,0,100,0,0,0,0,0,0,'',2,1621,0,0,0,0,0,0,'',19,4922,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 492402');

-- generic_scripts 566101
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001220 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001220,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,7,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,1,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',19,5653,30,0,0,'',0,0,0,0,'Tyler - Remove Immune to NPC Flag (VMaNGOS step the import dropped)'),
(950001220,9,2,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',19,5654,30,0,0,'',0,0,0,0,'Edward - Remove Immune to NPC Flag (VMaNGOS step the import dropped)'),
(950001220,9,3,0,'',0,0,100,0,6000,6000,0,0,0,'',1,8,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',12,5680,8,0,0,0,0,0,'',8,0,0,0,0,'',1734.36,379.952,-62.206,3.927,'VMaNGOS generic_scripts 566101'),
(950001220,9,5,0,'',0,0,100,0,0,0,0,0,0,'',12,5681,8,0,0,0,0,0,'',8,0,0,0,0,'',1736.19,379.807,-62.208,3.84,'VMaNGOS generic_scripts 566101'),
(950001220,9,6,0,'',0,0,100,0,0,0,0,0,0,'',12,5680,8,0,0,0,0,0,'',8,0,0,0,0,'',1735.93,378.124,-62.206,3.718,'VMaNGOS generic_scripts 566101'),
(950001220,9,7,0,'',0,0,100,0,16000,16000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.88974,'VMaNGOS generic_scripts 566101'),
(950001220,9,8,0,'',0,0,100,0,1000,1000,0,0,0,'',11,7162,0,0,0,0,0,0,'',10,20038130,5653,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,9,0,'',0,0,100,0,4000,4000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.26256,'VMaNGOS generic_scripts 566101'),
(950001220,9,10,0,'',0,0,100,0,1000,1000,0,0,0,'',11,7162,0,0,0,0,0,0,'',10,20031894,5654,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,11,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.9619,'VMaNGOS generic_scripts 566101'),
(950001220,9,12,0,'',0,0,100,0,1000,1000,0,0,0,'',1,9,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,13,0,'',0,0,100,0,3000,3000,0,0,0,'',1,10,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,14,0,'',0,0,100,0,2000,2000,0,0,0,'',12,5685,8,0,0,0,0,0,'',8,0,0,0,0,'',1735.24,380.689,-62.208,3.857,'VMaNGOS generic_scripts 566101'),
(950001220,9,15,0,'',0,0,100,0,0,0,0,0,0,'',12,5686,8,0,0,0,0,0,'',8,0,0,0,0,'',1734.68,378.533,-62.132,3.857,'VMaNGOS generic_scripts 566101'),
(950001220,9,16,0,'',0,0,100,0,17000,17000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.88974,'VMaNGOS generic_scripts 566101'),
(950001220,9,17,0,'',0,0,100,0,1000,1000,0,0,0,'',11,7162,0,0,0,0,0,0,'',10,20038130,5653,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,18,0,'',0,0,100,0,6000,6000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.26256,'VMaNGOS generic_scripts 566101'),
(950001220,9,19,0,'',0,0,100,0,1000,1000,0,0,0,'',11,7162,0,0,0,0,0,0,'',10,20031894,5654,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,20,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.9619,'VMaNGOS generic_scripts 566101'),
(950001220,9,21,0,'',0,0,100,0,1000,1000,0,0,0,'',1,11,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,22,0,'',0,0,100,0,3000,3000,0,0,0,'',1,12,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,23,0,'',0,0,100,0,3000,3000,0,0,0,'',12,5687,8,0,0,0,0,0,'',8,0,0,0,0,'',1735.33,379.152,-62.206,3.822,'VMaNGOS generic_scripts 566101'),
(950001220,9,24,0,'',0,0,100,0,55000,55000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.88974,'VMaNGOS generic_scripts 566101'),
(950001220,9,25,0,'',0,0,100,0,1000,1000,0,0,0,'',11,7162,0,0,0,0,0,0,'',10,20038130,5653,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,26,0,'',0,0,100,0,4000,4000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.26256,'VMaNGOS generic_scripts 566101'),
(950001220,9,27,0,'',0,0,100,0,1000,1000,0,0,0,'',11,7162,0,0,0,0,0,0,'',10,20031894,5654,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,28,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.9619,'VMaNGOS generic_scripts 566101'),
(950001220,9,29,0,'',0,0,100,0,1000,1000,0,0,0,'',1,13,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 566101'),
(950001220,9,30,0,'',0,0,100,0,1000,1000,0,0,0,'',145,1,0,0,0,0,0,0,'',19,5654,30,0,0,'',0,0,0,0,'Edward - Add Immune to NPC Flag (VMaNGOS step the import dropped)'),
(950001220,9,31,0,'',0,0,100,0,0,0,0,0,0,'',145,1,0,0,0,0,0,0,'',19,5653,30,0,0,'',0,0,0,0,'Tyler - Add Immune to NPC Flag (VMaNGOS step the import dropped)');

-- generic_scripts 569602
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001227 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001227,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20041840,5697,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 569602'),
(950001227,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,4,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 569602'),
(950001227,9,2,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,2716,0,0,0,0,'',10,20041840,5697,0,0,'',0,0,0,0,'Gerard Abernathy - Set Equipment (Theresa) (VMaNGOS step the import dropped)'),
(950001227,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',5,2,0,0,0,0,0,0,'',10,20041840,5697,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 569602'),
(950001227,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.93928,'VMaNGOS generic_scripts 569602'),
(950001227,9,5,0,'',0,0,100,0,19000,19000,0,0,0,'',1,5,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 569602'),
(950001227,9,6,0,'',0,0,100,0,9000,9000,0,0,0,'',87,950001221,950001222,0,0,0,0,0,'',10,20038111,5699,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 569602'),
(950001227,9,7,0,'',0,0,100,0,5000,5000,0,0,0,'',5,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 569602'),
(950001227,9,8,0,'',0,0,100,0,4000,4000,0,0,0,'',87,950001223,950001224,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 569602'),
(950001227,9,9,0,'',0,0,100,0,3000,3000,0,0,0,'',5,21,0,0,0,0,0,0,'',10,20038112,5698,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 569602'),
(950001227,9,10,0,'',0,0,100,0,4000,4000,0,0,0,'',87,950001225,950001226,0,0,0,0,0,'',10,20038112,5698,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 569602');

-- generic_scripts 57020
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001232 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001232,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,12,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,2,0,'',0,0,100,0,11000,11000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,3,0,'',0,0,100,0,0,0,0,0,0,'',1,13,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,4,0,'',0,0,100,0,6000,6000,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',12,5730,3,34101,0,0,0,0,'',8,0,0,0,0,'',1793.06,128.017,-63.76,0.576,'VMaNGOS generic_scripts 57020'),
(950001232,9,6,0,'',0,0,100,0,4000,4000,0,0,0,'',1,14,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,7,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,8,0,'',0,0,100,0,26000,26000,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,9,0,'',0,0,100,0,0,0,0,0,0,'',86,7791,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,10,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',19,5730,30,0,0,'',0,0,0,0,'Jezelle''s Imp - Move Idle (VMaNGOS step the import dropped)'),
(950001232,9,11,0,'',0,0,100,0,7000,7000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,12,0,'',0,0,100,0,0,0,0,0,0,'',1,15,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,13,0,'',0,0,100,0,6000,6000,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,14,0,'',0,0,100,0,1000,1000,0,0,0,'',12,5729,3,32027,0,0,0,0,'',8,0,0,0,0,'',1792.87,128.051,-63.76,5.079,'VMaNGOS generic_scripts 57020'),
(950001232,9,15,0,'',0,0,100,0,4000,4000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,16,0,'',0,0,100,0,0,0,0,0,0,'',1,16,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,17,0,'',0,0,100,0,26000,26000,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,18,0,'',0,0,100,0,0,0,0,0,0,'',86,7791,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,19,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',19,5729,30,0,0,'',0,0,0,0,'Jezelle''s Voidwalker - Move Idle (VMaNGOS step the import dropped)'),
(950001232,9,20,0,'',0,0,100,0,6000,6000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,21,0,'',0,0,100,0,0,0,0,0,0,'',1,17,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,22,0,'',0,0,100,0,7000,7000,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,23,0,'',0,0,100,0,1000,1000,0,0,0,'',12,5728,3,34008,0,0,0,0,'',8,0,0,0,0,'',1792.97,128.331,-63.76,0.035,'VMaNGOS generic_scripts 57020'),
(950001232,9,24,0,'',0,0,100,0,4000,4000,0,0,0,'',1,18,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,25,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,26,0,'',0,0,100,0,26000,26000,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,27,0,'',0,0,100,0,0,0,0,0,0,'',86,7791,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,28,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',19,5728,30,0,0,'',0,0,0,0,'Jezelle''s Succubus - Move Idle (VMaNGOS step the import dropped)'),
(950001232,9,29,0,'',0,0,100,0,6000,6000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,30,0,'',0,0,100,0,0,0,0,0,0,'',1,19,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,31,0,'',0,0,100,0,7000,7000,0,0,0,'',12,5726,3,34024,0,0,0,0,'',8,0,0,0,0,'',1792.86,128.017,-63.76,3.7,'VMaNGOS generic_scripts 57020'),
(950001232,9,32,0,'',0,0,100,0,0,0,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,33,0,'',0,0,100,0,4000,4000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,34,0,'',0,0,100,0,1000,1000,0,0,0,'',1,20,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,35,0,'',0,0,100,0,25000,25000,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,36,0,'',0,0,100,0,1000,1000,0,0,0,'',86,7791,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,37,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',19,5726,30,0,0,'',0,0,0,0,'Jezelle''s Felhunter - Move Idle (VMaNGOS step the import dropped)'),
(950001232,9,38,0,'',0,0,100,0,6000,6000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,39,0,'',0,0,100,0,0,0,0,0,0,'',1,21,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,40,0,'',0,0,100,0,6000,6000,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,41,0,'',0,0,100,0,1000,1000,0,0,0,'',12,5727,3,33182,0,0,0,0,'',8,0,0,0,0,'',1793,128.179,-63.76,3.299,'VMaNGOS generic_scripts 57020'),
(950001232,9,42,0,'',0,0,100,0,4000,4000,0,0,0,'',1,22,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,43,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,44,0,'',0,0,100,0,26000,26000,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,45,0,'',0,0,100,0,0,0,0,0,0,'',86,7791,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,46,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',19,5727,30,0,0,'',0,0,0,0,'Jezelle''s Felsteed - Move Idle (VMaNGOS step the import dropped)'),
(950001232,9,47,0,'',0,0,100,0,7000,7000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020'),
(950001232,9,48,0,'',0,0,100,0,0,0,0,0,0,'',1,23,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 57020');

-- generic_scripts 573402
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001233 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001233,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,15,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,1,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,2199,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Apothecary Keever - Equip (VMaNGOS step the import dropped)'),
(950001233,9,2,0,'',0,0,100,0,8000,8000,0,0,0,'',12,5736,5,0,0,0,0,0,'',8,0,0,0,0,'',1400.85,363.242,-84.868,1.117,'VMaNGOS generic_scripts 573402'),
(950001233,9,3,0,'',0,0,100,0,0,0,0,0,0,'',11,7794,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',1,16,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,5,0,'',0,0,100,0,7000,7000,0,0,0,'',1,17,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,6,0,'',0,0,100,0,0,0,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Apothecary Keever - Equip (VMaNGOS step the import dropped)'),
(950001233,9,7,0,'',0,0,100,0,4000,4000,0,0,0,'',36,5742,0,0,0,0,0,0,'',19,5736,2,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,8,0,'',0,0,100,0,6000,6000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,9,0,'',0,0,100,0,0,0,0,0,0,'',1,18,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,10,0,'',0,0,100,0,11000,11000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,11,0,'',0,0,100,0,4000,4000,0,0,0,'',1,19,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,12,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,3696,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Apothecary Keever - Equip (VMaNGOS step the import dropped)'),
(950001233,9,13,0,'',0,0,100,0,6000,6000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,14,0,'',0,0,100,0,4000,4000,0,0,0,'',1,20,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,15,0,'',0,0,100,0,0,0,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Apothecary Keever - Equip (VMaNGOS step the import dropped)'),
(950001233,9,16,0,'',0,0,100,0,8000,8000,0,0,0,'',36,5739,0,0,0,0,0,0,'',19,5742,2,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,17,0,'',0,0,100,0,2000,2000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,18,0,'',0,0,100,0,4000,4000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,19,0,'',0,0,100,0,1000,1000,0,0,0,'',1,21,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,20,0,'',0,0,100,0,9000,9000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,21,0,'',0,0,100,0,4000,4000,0,0,0,'',1,22,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,22,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,2201,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Apothecary Keever - Equip (VMaNGOS step the import dropped)'),
(950001233,9,23,0,'',0,0,100,0,6000,6000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,24,0,'',0,0,100,0,4000,4000,0,0,0,'',1,23,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,25,0,'',0,0,100,0,0,0,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Apothecary Keever - Equip (VMaNGOS step the import dropped)'),
(950001233,9,26,0,'',0,0,100,0,8000,8000,0,0,0,'',36,5741,0,0,0,0,0,0,'',19,5739,2,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,27,0,'',0,0,100,0,2000,2000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,28,0,'',0,0,100,0,4000,4000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,29,0,'',0,0,100,0,1000,1000,0,0,0,'',1,24,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,30,0,'',0,0,100,0,9000,9000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,31,0,'',0,0,100,0,4000,4000,0,0,0,'',1,25,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,32,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,2198,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Apothecary Keever - Equip (VMaNGOS step the import dropped)'),
(950001233,9,33,0,'',0,0,100,0,6000,6000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,34,0,'',0,0,100,0,4000,4000,0,0,0,'',1,26,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,35,0,'',0,0,100,0,0,0,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Apothecary Keever - Equip (VMaNGOS step the import dropped)'),
(950001233,9,36,0,'',0,0,100,0,8000,8000,0,0,0,'',36,5743,0,0,0,0,0,0,'',19,5741,2,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,37,0,'',0,0,100,0,2000,2000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,38,0,'',0,0,100,0,4000,4000,0,0,0,'',5,6,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,39,0,'',0,0,100,0,3000,3000,0,0,0,'',1,27,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,40,0,'',0,0,100,0,10000,10000,0,0,0,'',1,28,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,41,0,'',0,0,100,0,4000,4000,0,0,0,'',86,7670,2,19,5743,2,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,42,0,'',0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,0,'',19,5743,2,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,43,0,'',0,0,100,0,3000,3000,0,0,0,'',1,29,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402'),
(950001233,9,44,0,'',0,0,100,0,1000,1000,0,0,0,'',5,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 573402');

-- generic_scripts 619001
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001235 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001235,9,0,0,'',0,0,100,0,0,0,0,0,0,'',11,29124,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 619001'),
(950001235,9,1,0,'',0,0,100,0,5000,5000,0,0,0,'',11,28406,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 619001'),
(950001235,9,2,0,'',0,0,100,0,0,0,0,0,0,'',11,6924,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 619001'),
(950001235,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 619001'),
(950001235,9,4,0,'',0,0,100,0,0,0,0,0,0,'',41,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 619001'),
(950001235,9,5,0,'',0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Spitelash Warrior - Set Phase to 0 (VMaNGOS step the import dropped)');

-- generic_scripts 2608
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001242 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001242,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,2,0,'',0,0,100,0,0,0,0,0,0,'',1,7,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Doc Mixilpixil - Stop Emoting (VMaNGOS step the import dropped)'),
(950001242,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',5,353,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Doc Mixilpixil - Stop Emoting (VMaNGOS step the import dropped)'),
(950001242,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,7,0,'',0,0,100,0,0,0,0,0,0,'',1,8,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,8,0,'',0,0,100,0,2000,2000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Doc Mixilpixil - Stop Emoting (VMaNGOS step the import dropped)'),
(950001242,9,9,0,'',0,0,100,0,1000,1000,0,0,0,'',1,9,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,10,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-8805.29,338.5,95.09,1.7,'VMaNGOS generic_scripts 2608'),
(950001242,9,11,0,'',0,0,100,0,6000,6000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-8804.15,325.58,95.09,4.9,'VMaNGOS generic_scripts 2608'),
(950001242,9,12,0,'',0,0,100,0,6000,6000,0,0,0,'',1,10,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,13,0,'',0,0,100,0,4000,4000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-8805.56,331.96,95.09,3.15,'VMaNGOS generic_scripts 2608'),
(950001242,9,14,0,'',0,0,100,0,3000,3000,0,0,0,'',1,11,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,15,0,'',0,0,100,0,0,0,0,0,0,'',152,2608,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608'),
(950001242,9,16,0,'',0,0,100,0,1000,1000,0,0,0,'',82,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 2608');

-- generic_scripts 780401
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001252 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001252,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,233,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 780401'),
(950001252,9,1,0,'',0,0,100,0,50000,50000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Trenton Lighthammer - Emote (VMaNGOS step the import dropped)');

-- generic_scripts 10000
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001264 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001264,9,0,0,'',0,0,100,0,0,0,0,0,0,'',34,5,3,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,1,0,'',0,0,100,0,3000,3000,0,0,0,'',1,0,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',11,10418,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,3,0,'',0,0,100,0,4000,4000,0,0,0,'',1,1,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,4,0,'',0,0,100,0,0,0,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,5,0,'',0,0,100,0,5000,5000,0,0,0,'',1,2,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,6,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,7,0,'',0,0,100,0,4000,4000,0,0,0,'',5,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,8,0,'',0,0,100,0,3000,3000,0,0,0,'',1,3,0,1,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,9,0,'',0,0,100,0,0,0,0,0,0,'',90,7,0,0,0,0,0,0,NULL,19,4444,20,0,0,NULL,0,0,0,0,'SFK Intro - Deathstalker Vincent Set Stand State to Dead (VMaNGOS generic_scripts 10000)'),
(950001264,9,10,0,'',0,0,100,0,0,0,0,0,0,'',90,7,0,0,0,0,0,0,'',19,4444,20,0,0,'',0,0,0,0,'SFK Intro - Deathstalker Vincent Set Stand State to Dead (VMaNGOS step the import dropped)'),
(950001264,9,11,0,'',0,0,100,0,5000,5000,0,0,0,'',11,6700,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'VMaNGOS generic_scripts 10000'),
(950001264,9,12,0,'',0,0,100,0,3000,3000,0,0,0,'',47,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'SFK intro: Arugal is gone after his teleport (hidden as the instance does once the intro is DONE)');

-- generic_scripts 1057802
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001267 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001267,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bom''bay - Set Movement Type (VMaNGOS step the import dropped)'),
(950001267,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1057802'),
(950001267,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',5,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1057802'),
(950001267,9,3,0,'',0,0,100,0,8000,8000,0,0,0,'',5,15,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1057802'),
(950001267,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',89,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bom''bay - Set Movement Type (VMaNGOS step the import dropped)');

-- generic_scripts 14469
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001295 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001295,9,0,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Niby the Almighty - Move Idle (VMaNGOS step the import dropped)'),
(950001295,9,1,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'Impsy - Move Idle (VMaNGOS step the import dropped)'),
(950001295,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',5405.92,-747.87,348.283,100,'VMaNGOS generic_scripts 14469'),
(950001295,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090082,2,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',1,9,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,5,0,'',0,0,100,0,0,0,0,0,0,'',5,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,6,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.48353,'VMaNGOS generic_scripts 14469'),
(950001295,9,7,0,'',0,0,100,0,7000,7000,0,0,0,'',11,23053,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,8,0,'',0,0,100,0,0,0,0,0,0,'',5,50,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,9,0,'',0,0,100,0,3000,3000,0,0,0,'',1,10,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,10,0,'',0,0,100,0,0,0,0,0,0,'',1,6,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,11,0,'',0,0,100,0,5000,5000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,0.301193,'VMaNGOS generic_scripts 14469'),
(950001295,9,12,0,'',0,0,100,0,0,0,0,0,0,'',5,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,13,0,'',0,0,100,0,0,0,0,0,0,'',1,11,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,14,0,'',0,0,100,0,4000,4000,0,0,0,'',59,1,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,15,0,'',0,0,100,0,1000,1000,0,0,0,'',1,7,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,16,0,'',0,0,100,0,24000,24000,0,0,0,'',59,0,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 14469'),
(950001295,9,17,0,'',0,0,100,0,1000,1000,0,0,0,'',89,10,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Niby the Almighty - Move Random (VMaNGOS step the import dropped)'),
(950001295,9,18,0,'',0,0,100,0,0,0,0,0,0,'',89,10,0,0,0,0,0,0,'',19,14470,30,0,0,'',0,0,0,0,'Impsy - Move Random (VMaNGOS step the import dropped)');

-- generic_scripts 1471803
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001301 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001301,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,1,0,'',0,0,100,0,10000,10000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20014430,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,3,0,'',0,0,100,0,0,0,0,0,0,'',5,22,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20014429,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,5,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20014430,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,6,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20014431,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,7,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20014432,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,8,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',10,20014429,14718,0,0,'',0,0,0,0,'Horde Laborer - Emote (VMaNGOS step the import dropped)'),
(950001301,9,9,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',10,20014430,14718,0,0,'',0,0,0,0,'Horde Laborer - Emote (VMaNGOS step the import dropped)'),
(950001301,9,10,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',10,20014431,14718,0,0,'',0,0,0,0,'Horde Laborer - Emote (VMaNGOS step the import dropped)'),
(950001301,9,11,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',10,20014432,14718,0,0,'',0,0,0,0,'Horde Laborer - Emote (VMaNGOS step the import dropped)'),
(950001301,9,12,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20014429,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,13,0,'',0,0,100,0,1000,1000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,14,0,'',0,0,100,0,4000,4000,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,15,0,'',0,0,100,0,2000,2000,0,0,0,'',90,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,16,0,'',0,0,100,0,0,0,0,0,0,'',80,950090083,2,0,0,0,0,0,'',10,20014429,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,17,0,'',0,0,100,0,0,0,0,0,0,'',80,950090084,2,0,0,0,0,0,'',10,20014430,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,18,0,'',0,0,100,0,0,0,0,0,0,'',80,950090085,2,0,0,0,0,0,'',10,20014431,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,19,0,'',0,0,100,0,0,0,0,0,0,'',80,950090086,2,0,0,0,0,0,'',10,20014432,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,20,0,'',0,0,100,0,1000,1000,0,0,0,'',5,234,0,0,0,0,0,0,'',10,20014429,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,21,0,'',0,0,100,0,0,0,0,0,0,'',5,234,0,0,0,0,0,0,'',10,20014430,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,22,0,'',0,0,100,0,0,0,0,0,0,'',5,234,0,0,0,0,0,0,'',10,20014431,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803'),
(950001301,9,23,0,'',0,0,100,0,0,0,0,0,0,'',5,234,0,0,0,0,0,0,'',10,20014432,14718,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1471803');

-- generic_scripts 1491001
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001302 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001302,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,10,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,2,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,2.39631,'VMaNGOS generic_scripts 1491001'),
(950001302,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,4,0,'',0,0,100,0,4000,4000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,5.75959,'VMaNGOS generic_scripts 1491001'),
(950001302,9,5,0,'',0,0,100,0,0,0,0,0,0,'',11,23949,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,6,0,'',0,0,100,0,36000,36000,0,0,0,'',1,11,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,7,0,'',0,0,100,0,1000,1000,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,8,0,'',0,0,100,0,5000,5000,0,0,0,'',1,18,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,9,0,'',0,0,100,0,6000,6000,0,0,0,'',1,12,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,10,0,'',0,0,100,0,5000,5000,0,0,0,'',90,8,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'Exzhal - Kneel (Creature ID: 14912) (VMaNGOS step the import dropped)'),
(950001302,9,11,0,'',0,0,100,0,1000,1000,0,0,0,'',1,13,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,12,0,'',0,0,100,0,6000,6000,0,0,0,'',1,19,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,13,0,'',0,0,100,0,7000,7000,0,0,0,'',1,14,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,14,0,'',0,0,100,0,3000,3000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,15,0,'',0,0,100,0,4000,4000,0,0,0,'',1,20,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,16,0,'',0,0,100,0,4000,4000,0,0,0,'',1,21,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,17,0,'',0,0,100,0,3000,3000,0,0,0,'',5,1,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,18,0,'',0,0,100,0,8000,8000,0,0,0,'',1,15,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,19,0,'',0,0,100,0,4000,4000,0,0,0,'',1,22,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,20,0,'',0,0,100,0,2000,2000,0,0,0,'',1,23,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,21,0,'',0,0,100,0,3000,3000,0,0,0,'',5,1,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,22,0,'',0,0,100,0,6000,6000,0,0,0,'',1,24,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,23,0,'',0,0,100,0,9000,9000,0,0,0,'',5,25,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,24,0,'',0,0,100,0,1000,1000,0,0,0,'',1,16,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,25,0,'',0,0,100,0,3000,3000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,26,0,'',0,0,100,0,6000,6000,0,0,0,'',1,25,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,27,0,'',0,0,100,0,4000,4000,0,0,0,'',1,26,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,28,0,'',0,0,100,0,3000,3000,0,0,0,'',5,6,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,29,0,'',0,0,100,0,4000,4000,0,0,0,'',5,1,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,30,0,'',0,0,100,0,4000,4000,0,0,0,'',1,27,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,31,0,'',0,0,100,0,7000,7000,0,0,0,'',1,28,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,32,0,'',0,0,100,0,3000,3000,0,0,0,'',5,25,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,33,0,'',0,0,100,0,9000,9000,0,0,0,'',1,17,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,34,0,'',0,0,100,0,5000,5000,0,0,0,'',1,29,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,35,0,'',0,0,100,0,3000,3000,0,0,0,'',1,30,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,36,0,'',0,0,100,0,7000,7000,0,0,0,'',1,31,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,37,0,'',0,0,100,0,4000,4000,0,0,0,'',5,6,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,38,0,'',0,0,100,0,4000,4000,0,0,0,'',1,32,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,39,0,'',0,0,100,0,0,0,0,0,0,'',1,33,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,40,0,'',0,0,100,0,7000,7000,0,0,0,'',1,18,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,41,0,'',0,0,100,0,3000,3000,0,0,0,'',5,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,42,0,'',0,0,100,0,3000,3000,0,0,0,'',1,34,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,43,0,'',0,0,100,0,2000,2000,0,0,0,'',5,1,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,44,0,'',0,0,100,0,5000,5000,0,0,0,'',11,23950,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,45,0,'',0,0,100,0,2000,2000,0,0,0,'',11,23950,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,46,0,'',0,0,100,0,2000,2000,0,0,0,'',11,23950,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,47,0,'',0,0,100,0,3000,3000,0,0,0,'',1,19,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,48,0,'',0,0,100,0,4000,4000,0,0,0,'',1,35,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,49,0,'',0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,2.40855,'VMaNGOS generic_scripts 1491001'),
(950001302,9,50,0,'',0,0,100,0,7000,7000,0,0,0,'',1,36,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,51,0,'',0,0,100,0,5000,5000,0,0,0,'',1,37,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,52,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090087,2,0,0,0,0,0,'',10,20000314,14911,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,53,0,'',0,0,100,0,0,0,0,0,0,'',90,0,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'Exzhal - Set Stand State (Creature ID: 14912) (VMaNGOS step the import dropped)'),
(950001302,9,54,0,'',0,0,100,0,1000,1000,0,0,0,'',5,37,0,0,0,0,0,0,'',10,20000314,14911,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,55,0,'',0,0,100,0,0,0,0,0,0,'',86,3617,2,10,20002368,14912,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,56,0,'',0,0,100,0,3000,3000,0,0,0,'',1,3,0,0,0,0,0,0,'',10,20000314,14911,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,57,0,'',0,0,100,0,4000,4000,0,0,0,'',82,3,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001'),
(950001302,9,58,0,'',0,0,100,0,5000,5000,0,0,0,'',41,0,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1491001');

-- generic_scripts 1613401
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001304 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001304,9,0,0,'',0,0,100,0,2000,2000,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1613401'),
(950001304,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1613401'),
(950001304,9,2,0,'',0,0,100,0,3000,3000,0,0,0,'',5,16,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1613401'),
(950001304,9,3,0,'',0,0,100,0,0,0,0,0,0,'',50,181104,67,1,0,0,0,0,'',8,0,0,0,0,'',2276.9,-5326.88,88.6976,1.67552,'Rimblat Earthshatter - Summon Object Small Dirt Mound (VMaNGOS step the import dropped)'),
(950001304,9,4,0,'',0,0,100,0,3000,3000,0,0,0,'',5,26,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1613401'),
(950001304,9,5,0,'',0,0,100,0,4000,4000,0,0,0,'',11,27824,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1613401'),
(950001304,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',50,181103,58,1,0,0,0,0,'',8,0,0,0,0,'',2277,-5326.86,88.7085,-0.541052,'Rimblat Earthshatter - Summon Object Flower (VMaNGOS step the import dropped)'),
(950001304,9,7,0,'',0,0,100,0,7000,7000,0,0,0,'',5,21,0,0,0,0,0,0,'',19,16135,5,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1613401'),
(950001304,9,8,0,'',0,0,100,0,5000,5000,0,0,0,'',1,1,0,0,0,0,0,0,'',19,16135,5,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1613401'),
(950001304,9,9,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',19,16135,5,0,0,'',0,0,0,0,'VMaNGOS generic_scripts 1613401');

-- creature_movement_scripts 126901
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001305 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001305,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.31425,'VMaNGOS creature_movement_scripts 126901'),
(950001305,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 126901'),
(950001305,9,2,0,'',0,0,100,0,8000,8000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Razzle Sprysprocket - Play Emote (VMaNGOS step the import dropped)'),
(950001305,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',1,6,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 126901');

-- creature_movement_scripts 126902
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001306 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001306,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,1.27153,'VMaNGOS creature_movement_scripts 126902'),
(950001306,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',1,7,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 126902'),
(950001306,9,2,0,'',0,0,100,0,4000,4000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 126902'),
(950001306,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',86,7344,2,19,5568,25,0,0,'',7,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 126902'),
(950001306,9,4,0,'',0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Razzle Sprysprocket - Play Emote (VMaNGOS step the import dropped)'),
(950001306,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',1,1,0,0,0,0,0,0,'',10,20000186,5568,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 126902'),
(950001306,9,6,0,'',0,0,100,0,3000,3000,0,0,0,'',1,8,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 126902');

-- creature_movement_scripts 141603
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001312 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001312,9,0,0,'',0,0,100,0,0,0,0,0,0,'',82,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 141603'),
(950001312,9,1,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Grimand Elmore - Move Idle (VMaNGOS step the import dropped)');

-- creature_movement_scripts 142102
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001315 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001315,9,0,0,'',0,0,100,0,0,0,0,0,0,'',12,604,4,10000,0,0,0,0,'',8,0,0,0,0,'',-11291,-364.689,64.173,3.443,'VMaNGOS creature_movement_scripts 142102'),
(950001315,9,1,0,'',0,0,100,0,0,0,0,0,0,'',12,604,4,10000,0,0,0,0,'',8,0,0,0,0,'',-11295.3,-359.83,63.561,4.181,'VMaNGOS creature_movement_scripts 142102'),
(950001315,9,2,0,'',0,0,100,0,0,0,0,0,0,'',12,604,4,10000,0,0,0,0,'',8,0,0,0,0,'',-11293,-370.476,64.497,3.086,'VMaNGOS creature_movement_scripts 142102'),
(950001315,9,3,0,'',0,0,100,0,0,0,0,0,0,'',145,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Private Merle - Remove Immune to NPC Flag (VMaNGOS step the import dropped)');

-- creature_movement_scripts 184232
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001319 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001319,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',22,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,1,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'In Dreams: Highlord Taelan Fordring - Start Idle Movement (VMaNGOS step the import dropped)'),
(950001319,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,3,0,'',0,0,100,0,0,0,0,0,0,'',1,13,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,4,0,'',0,0,100,0,0,0,0,0,0,'',12,12128,1,300000,0,0,0,0,'',8,0,0,0,0,'',2687.63,-1945.13,72.15,2.076,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,5,0,'',0,0,100,0,0,0,0,0,0,'',12,12128,1,300000,0,0,0,0,'',8,0,0,0,0,'',2698.09,-1939.69,72.148,2.076,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,6,0,'',0,0,100,0,0,0,0,0,0,'',12,1840,1,300000,0,0,0,0,'',8,0,0,0,0,'',2693.84,-1944.05,72.147,2.13,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,7,0,'',0,0,100,0,4000,4000,0,0,0,'',1,14,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,8,0,'',0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,5.2,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,9,0,'',0,0,100,0,4000,4000,0,0,0,'',43,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,10,0,'',0,0,100,0,0,0,0,0,0,'',1,15,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,11,0,'',0,0,100,0,10000,10000,0,0,0,'',1,16,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,12,0,'',0,0,100,0,6000,6000,0,0,0,'',1,17,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,13,0,'',0,0,100,0,6000,6000,0,0,0,'',1,18,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,14,0,'',0,0,100,0,6000,6000,0,0,0,'',1,19,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,15,0,'',0,0,100,0,0,0,0,0,0,'',5,22,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,16,0,'',0,0,100,0,4000,4000,0,0,0,'',1,20,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,17,0,'',0,0,100,0,6000,6000,0,0,0,'',12,12128,1,300000,0,0,0,0,'',8,0,0,0,0,'',2702.98,-1867.08,67.713,4.235,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,18,0,'',0,0,100,0,0,0,0,0,0,'',12,12128,1,300000,0,0,0,0,'',8,0,0,0,0,'',2699.18,-1867.46,67.24,4.268,'VMaNGOS creature_movement_scripts 184232'),
(950001319,9,19,0,'',0,0,100,0,0,0,0,0,0,'',12,12128,1,300000,0,0,0,0,'',8,0,0,0,0,'',2698.27,-1863.68,67.196,4.115,'VMaNGOS creature_movement_scripts 184232');

-- creature_movement_scripts 195702
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001321 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001321,9,0,0,'',0,0,100,0,0,0,0,0,0,'',82,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 195702'),
(950001321,9,1,0,'',0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mana Surges: Tabetha - Move Idle (VMaNGOS step the import dropped)');

-- creature_movement_scripts 318203
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001322 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001322,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 318203'),
(950001322,9,1,0,'',0,0,100,0,2000,2000,0,0,0,'',5,173,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 318203'),
(950001322,9,2,0,'',0,0,100,0,10000,10000,0,0,0,'',5,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Proof of Deed: Curator Thorius - Stop Emoting (VMaNGOS step the import dropped)'),
(950001322,9,3,0,'',0,0,100,0,2000,2000,0,0,0,'',1,1,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 318203'),
(950001322,9,4,0,'',0,0,100,0,0,0,0,0,0,'',5,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 318203'),
(950001322,9,5,0,'',0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,0,'',14,30011468,147136,0,0,'',0,0,0,0,'Proof of Deed: Curator Thorius - Respawn GameObject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 569701
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001342 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001342,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569701'),
(950001342,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,3,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569701'),
(950001342,9,2,0,'',0,0,100,0,0,0,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Theresa - Set Equipment (VMaNGOS step the import dropped)'),
(950001342,9,3,0,'',0,0,100,0,10000,10000,0,0,0,'',1,1,0,0,0,0,0,0,'',10,20041835,4607,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569701'),
(950001342,9,4,0,'',0,0,100,0,0,0,0,0,0,'',71,0,7,2716,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Theresa - Set Equipment (VMaNGOS step the import dropped)'),
(950001342,9,5,0,'',0,0,100,0,3000,3000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569701'),
(950001342,9,6,0,'',0,0,100,0,0,0,0,0,0,'',1,4,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569701');

-- creature_movement_scripts 569702
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001343 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001343,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,4.27606,'VMaNGOS creature_movement_scripts 569702'),
(950001343,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',90,8,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569702'),
(950001343,9,2,0,'',0,0,100,0,0,0,0,0,0,'',71,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Theresa - Set Equipment (VMaNGOS step the import dropped)'),
(950001343,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',1,5,0,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569702'),
(950001343,9,4,0,'',0,0,100,0,2000,2000,0,0,0,'',80,950090088,2,0,0,0,0,0,'',10,20038425,5696,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569702'),
(950001343,9,5,0,'',0,0,100,0,2000,2000,0,0,0,'',1,12,0,0,0,0,0,0,'',10,20038425,5696,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569702'),
(950001343,9,6,0,'',0,0,100,0,2000,2000,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569702'),
(950001343,9,7,0,'',0,0,100,0,0,0,0,0,0,'',80,950090089,2,0,0,0,0,0,'',10,20038425,5696,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 569702');

-- creature_movement_scripts 1491102
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001368 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001368,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,0,'',10,20002368,14912,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1491102'),
(950001368,9,1,0,'',0,0,100,0,1000,1000,0,0,0,'',5,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1491102'),
(950001368,9,2,0,'',0,0,100,0,4000,4000,0,0,0,'',5,30,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1491102'),
(950001368,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',9,0,0,0,0,0,0,0,'',20,180104,20,0,0,'',0,0,0,0,'Zandalar Enforcer - Activate Gameobject (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1625601
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001373 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001373,9,0,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.21271,'VMaNGOS creature_movement_scripts 1625601'),
(950001373,9,1,0,'',0,0,100,0,2000,2000,0,0,0,'',1,4,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625601'),
(950001373,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',50,181143,64,1,0,0,0,0,'',8,0,0,0,0,'',2298.4,-5341.18,91.8703,5.28751,'Jessica Chambers - Summon GOB (Fish of the day) (VMaNGOS step the import dropped)'),
(950001373,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090175,2,0,0,0,0,0,'',10,20054766,16115,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 1 (Creature 16115) (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1625602
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001374 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001374,9,0,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,3.8803,'VMaNGOS creature_movement_scripts 1625602'),
(950001374,9,1,0,'',0,0,100,0,2000,2000,0,0,0,'',1,5,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625602'),
(950001374,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',50,181144,64,1,0,0,0,0,'',8,0,0,0,0,'',2298.24,-5339.52,91.8803,0.683735,'Jessica Chambers - Summon GOB (Bowl of Fruit) (VMaNGOS step the import dropped)'),
(950001374,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090176,2,0,0,0,0,0,'',10,20054807,16113,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 1 (Creature 16113) (VMaNGOS step the import dropped)');

-- creature_movement_scripts 1625603
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001375 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001375,9,0,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,5.36095,'VMaNGOS creature_movement_scripts 1625603'),
(950001375,9,1,0,'',0,0,100,0,2000,2000,0,0,0,'',1,6,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625603'),
(950001375,9,2,0,'',0,0,100,0,1000,1000,0,0,0,'',50,181145,64,1,0,0,0,0,'',8,0,0,0,0,'',2296.58,-5338.5,91.8859,2.16942,'Jessica Chambers - Summon GOB (Roast Boar Platter) (VMaNGOS step the import dropped)'),
(950001375,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',50,181145,64,1,0,0,0,0,'',8,0,0,0,0,'',2296.69,-5340.52,91.8701,3.80698,'Jessica Chambers - Summon GOB (Roast Boar Platter) (VMaNGOS step the import dropped)'),
(950001375,9,4,0,'',0,0,100,0,0,0,0,0,0,'',80,950090177,2,0,0,0,0,0,'',10,20054193,16114,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 1 (Creature 16114) (VMaNGOS step the import dropped)'),
(950001375,9,5,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090178,2,0,0,0,0,0,'',10,20054192,16116,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 1 (Creature 16116) (VMaNGOS step the import dropped)'),
(950001375,9,6,0,'',0,0,100,0,1000,1000,0,0,0,'',1,12,0,0,0,0,0,0,'',10,20054766,16115,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625603'),
(950001375,9,7,0,'',0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,0,'',10,20054807,16113,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625603'),
(950001375,9,8,0,'',0,0,100,0,3000,3000,0,0,0,'',1,7,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625603'),
(950001375,9,9,0,'',0,0,100,0,3000,3000,0,0,0,'',1,5,0,0,0,0,0,0,'',10,20054193,16114,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625603'),
(950001375,9,10,0,'',0,0,100,0,3000,3000,0,0,0,'',1,6,0,0,0,0,0,0,'',10,20054193,16114,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625603'),
(950001375,9,11,0,'',0,0,100,0,3000,3000,0,0,0,'',1,0,0,0,0,0,0,0,'',10,20054192,16116,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625603'),
(950001375,9,12,0,'',0,0,100,0,3000,3000,0,0,0,'',1,1,0,0,0,0,0,0,'',10,20054192,16116,0,0,'',0,0,0,0,'VMaNGOS creature_movement_scripts 1625603');

-- creature_movement_scripts 1625604
DELETE FROM `smart_scripts` WHERE `entryorguid`=950001376 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001376,9,0,0,'',0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,0,'',8,0,0,0,0,'',0,0,0,2.16421,'VMaNGOS creature_movement_scripts 1625604'),
(950001376,9,1,0,'',0,0,100,0,12000,12000,0,0,0,'',80,950090179,2,0,0,0,0,0,'',10,20054766,16115,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 0 (Creature 16115) (VMaNGOS step the import dropped)'),
(950001376,9,2,0,'',0,0,100,0,10000,10000,0,0,0,'',80,950090180,2,0,0,0,0,0,'',10,20054807,16113,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 0 (Creature 16113) (VMaNGOS step the import dropped)'),
(950001376,9,3,0,'',0,0,100,0,10000,10000,0,0,0,'',80,950090181,2,0,0,0,0,0,'',10,20054193,16114,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 0 (Creature 16114) (VMaNGOS step the import dropped)'),
(950001376,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',80,950090182,2,0,0,0,0,0,'',10,20054192,16116,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 0 (Creature 16116) (VMaNGOS step the import dropped)');

-- one-step lists run by the NPC that performs the step
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` BETWEEN 950090096 AND 950090182;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950090096,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',2384.65,343.654,38.1009,2.226,'Ulag the Cleaver - Move (VMaNGOS step, run by this NPC)'),
(950090097,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-2248.94,-2371.09,91.6667,0.623109,'Heartswood - Latherion: Set orientation (VMaNGOS step, run by this NPC)'),
(950090098,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6022.7,-179.703,411.123,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090099,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6014.13,-206.867,408.041,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090100,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6016.43,-209.397,408.8,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step, run by this NPC)'),
(950090101,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6021.67,-218.564,411.337,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090102,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6009.37,-204.8,407.425,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090103,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6012.57,-199.28,407.022,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090104,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6029.31,-224.705,412.964,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step, run by this NPC)'),
(950090105,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6013.85,-207.432,408.143,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090106,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6020.35,-212.33,410.228,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090107,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6037.08,-192.324,418.966,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090108,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6017.99,-216.217,410.498,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090109,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6027.43,-230.878,413.652,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090110,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6052.63,-198.484,421.83,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090111,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6065.43,-202.013,424.483,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090112,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6025.08,-229.169,413.447,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090113,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6034.12,-223.338,413.481,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step, run by this NPC)'),
(950090114,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6027.47,-221.388,412.622,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090115,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6031.16,-230.264,414.361,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090116,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6031.93,-221.088,413.153,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090117,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6029.46,-234.346,414.297,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090118,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6032.97,-235.862,415.046,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090119,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6035.97,-234.216,415.038,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090120,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6033.03,-229.694,414.447,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090121,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6031.59,-228.182,414.403,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090122,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6031.9,-227.887,414.42,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090123,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6077.43,-213.256,424.05,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090124,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6065.9,-202.298,424.369,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090125,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6031.35,-228.597,414.389,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090126,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6031.53,-227.909,414.404,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090127,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6075.23,-213.59,423.508,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090128,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6071.88,-212.831,422.929,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090129,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6067.04,-205.921,423.301,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090130,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6031.62,-228.859,414.397,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090131,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6031.5,-228.082,414.401,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090132,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6077.06,-212.226,423.851,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090133,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6071.55,-212.96,422.894,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090134,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6040.96,-221.929,414.921,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090135,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6004.26,-199.009,406.63,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090136,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6025.35,-225.434,412.854,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090137,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6025.15,-221.917,412.408,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step, run by this NPC)'),
(950090138,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6025.58,-219.791,412.21,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090139,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6023.85,-227.594,413.132,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090140,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6020.98,-216.882,411.052,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step, run by this NPC)'),
(950090141,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6022.63,-221.544,411.964,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090142,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6022.66,-215.729,411.134,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090143,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6022.45,-223.844,412.259,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090144,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6019.88,-219.816,411.273,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090145,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6019.62,-210.561,409.634,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090146,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6016.72,-208.953,408.759,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step, run by this NPC)'),
(950090147,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6018.57,-215.868,410.484,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090148,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6014.18,-209.504,408.665,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090149,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6016.22,-204.702,407.772,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090150,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6016.5,-213.851,409.876,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090151,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6014.79,-202.942,407.427,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step, run by this NPC)'),
(950090152,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6011.84,-206.613,407.865,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090153,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6007.59,-203.733,407.27,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090154,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6011.58,-197.707,406.85,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090155,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6007.3,-200.348,406.864,0,'Ammo for Rumbleshot: Spotter Klemmy - Move (VMaNGOS step, run by this NPC)'),
(950090156,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6010.67,-199.434,406.865,0,'Ammo for Rumbleshot: Rifleman Middlecamp - Move (VMaNGOS step, run by this NPC)'),
(950090157,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6009.25,-202.65,407.015,0,'Ammo for Rumbleshot: Angus - Move (VMaNGOS step, run by this NPC)'),
(950090158,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6008.53,-199.145,406.857,0,'Ammo for Rumbleshot: Rifleman Wheeler - Move (VMaNGOS step, run by this NPC)'),
(950090159,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-6007.46,-202.158,407.081,0,'Ammo for Rumbleshot: Shorty - Move (VMaNGOS step, run by this NPC)'),
(950090160,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',330.882,-4713.37,14.0583,5.51524,'Raider Kerr - Move (VMaNGOS step, run by this NPC)'),
(950090161,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',1021.28,-2233.42,93.33,5.05,'Mogg - Move To Position (Pooka) (VMaNGOS step, run by this NPC)'),
(950090162,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',1013.24,-2221.47,92.9837,2.5,'Mogg - Move To Position (Pooka) (VMaNGOS step, run by this NPC)'),
(950090163,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',1017.95,-2224.33,93.08,4.7,'Mogg - Move To Position (Pooka) (VMaNGOS step, run by this NPC)'),
(950090164,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-8607.49,387.326,102.926,5.39307,'Christoph Faral - Move Point (VMaNGOS step, run by this NPC)'),
(950090165,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-8991.8,856.143,105.753,1.23918,'Suzanne - Move (VMaNGOS step, run by this NPC)'),
(950090166,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-8989.6,857.96,105.623,3.56047,'Lisan Pierce - Move (VMaNGOS step, run by this NPC)'),
(950090167,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-2356.47,-518.23,-9.42476,1.21545,'Hulfnar Stonetotem - Move (VMaNGOS step, run by this NPC)'),
(950090168,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-2338.61,-513.379,-9.42474,2.06132,'Thontek Rumblehoof - Move (VMaNGOS step, run by this NPC)'),
(950090169,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-2360.29,-519.246,-9.29993,0.261799,'Hulfnar Stonetotem - Move (VMaNGOS step, run by this NPC)'),
(950090170,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-2333.96,-512.051,-9.29993,3.40339,'Thontek Rumblehoof - Move (VMaNGOS step, run by this NPC)'),
(950090171,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-3652.81,-4515.01,9.49876,1.53,'Guard Jarad - Move (VMaNGOS step, run by this NPC)'),
(950090172,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Guard Jarad - Set Phase to 1 (VMaNGOS step, run by this NPC)'),
(950090173,9,0,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',-3644.49,-4506.66,9.49876,4.50295,'Guard Edward - Move (VMaNGOS step, run by this NPC)'),
(950090174,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Guard Edward - Set Phase to 1 (VMaNGOS step, run by this NPC)'),
(950090175,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 1 (Creature 16115) (VMaNGOS step, run by this NPC)'),
(950090176,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 1 (Creature 16113) (VMaNGOS step, run by this NPC)'),
(950090177,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 1 (Creature 16114) (VMaNGOS step, run by this NPC)'),
(950090178,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 1 (Creature 16116) (VMaNGOS step, run by this NPC)'),
(950090179,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 0 (Creature 16115) (VMaNGOS step, run by this NPC)'),
(950090180,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 0 (Creature 16113) (VMaNGOS step, run by this NPC)'),
(950090181,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 0 (Creature 16114) (VMaNGOS step, run by this NPC)'),
(950090182,9,0,0,'',0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Jessica Chambers - Set Phase 0 (Creature 16116) (VMaNGOS step, run by this NPC)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (1414,1415,6390) AND `AIName`='' AND `ScriptName`=''; -- NPCs that run those lists
