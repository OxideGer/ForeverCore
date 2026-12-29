-- Open-world event and town scripts the VMaNGOS import never brought over (part 2 of the not-imported audit, 12-25).
-- Source: VMaNGOS world database (creature_movement, creature_ai_events, generic_scripts; GPL), ported to SmartAI.
-- Holidays stay with the holiday kits; Scourge and Elemental Invasions are not run on live Forever (no sighting).
-- 1. Darkmoon Faire, Spawn of Jubjub (7946): Morja is only a quest giver for two minutes after Jubjub has drunk a Dark Iron
--    Ale thrown near her (item 11325, object 165578), so the quest could never be handed in (Morja has gossip only).
--    VMaNGOS: Morja hit by the mug -> Attract Jubjub; Jubjub walks to the mug, guzzles it; Morja greets him and takes the quest.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=14867 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=165578 AND `source_type`=1 AND `id`=3;
DELETE FROM `smart_scripts` WHERE `entryorguid`=14871 AND `source_type`=0 AND `id`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=14867 AND `source_type`=0 AND `id` IN (0,1,2,3,4,5);
DELETE FROM `smart_scripts` WHERE `entryorguid`=950090190 AND `source_type`=9;
DELETE FROM `smart_scripts` WHERE `entryorguid`=950090191 AND `source_type`=9;
DELETE FROM `smart_scripts` WHERE `entryorguid`=14871 AND `source_type`=0 AND `id`=2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(165578,1,3,0,63,0,100,0,0,0,0,0,0,45,7,7,0,0,0,0,19,14871,10,0,0,0,0,0,'Dark Iron Ale Mug - thrown near Morja - tell her (VMaNGOS spell 14813 on Morja)'),
(14871,0,1,0,38,0,100,0,7,7,0,0,0,80,950090190,2,0,0,0,0,1,0,0,0,0,0,0,0,'Morja - mug thrown near - Jubjub quest window (VMaNGOS EventAI 1487101)'),
(14867,0,0,0,38,0,100,0,7,7,0,0,0,69,1,0,0,1,0,0,20,165578,40,0,0,0,0,0,'Jubjub - walk to the Dark Iron Ale (VMaNGOS spell 23845 Attract Jubjub)'),
(14867,0,1,2,34,0,100,0,8,1,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jubjub - at the ale - guzzle emote (VMaNGOS EventAI 1486701)'),
(14867,0,2,3,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,20,165578,5,0,0,0,0,0,'Jubjub - at the ale - mug gone'),
(14867,0,3,4,61,0,100,0,0,0,0,0,0,45,8,8,0,0,0,0,19,14871,40,0,0,0,0,0,'Jubjub - at the ale - Morja greets him'),
(14867,0,4,0,61,0,100,0,0,0,0,0,0,41,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jubjub - despawn after 10 s (VMaNGOS EventAI 1486701)'),
(14871,0,2,0,38,0,100,0,8,8,0,0,0,80,950090191,2,0,0,0,0,1,0,0,0,0,0,0,0,'Morja - Jubjub drank - quest giver for two minutes'),
(950090190,9,0,0,0,0,100,0,0,0,0,0,0,11,23845,2,0,0,0,0,19,14867,40,0,0,0,0,0,'Spawn of Jubjub: Morja - cast Attract Jubjub'),
(950090190,9,1,0,0,0,100,0,0,0,0,0,0,45,7,7,0,0,0,0,19,14867,40,0,0,0,0,0,'Spawn of Jubjub: Morja - Jubjub comes to the ale'),
(950090191,9,0,0,0,0,100,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spawn of Jubjub: Morja - Hi Jubjub'),
(950090191,9,1,0,0,0,100,0,0,0,0,0,0,82,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spawn of Jubjub: Morja - add quest giver flag'),
(950090191,9,2,0,0,0,100,0,120000,120000,0,0,0,83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spawn of Jubjub: Morja - remove quest giver flag after 120 s (VMaNGOS generic_scripts 10002)');

-- 2. Silas Darkmoon calls the faire's welcome at one point of his walk (both faire spawns).
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-20054340,-20056600) AND `source_type`=0 AND `id`=90;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-20054340,0,90,0,40,0,100,0,17,800543400,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Silas Darkmoon - waypoint 17 - welcome (VMaNGOS creature_movement 1482303)'),
(-20056600,0,90,0,40,0,100,0,32,800566000,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Silas Darkmoon - waypoint 32 - welcome (VMaNGOS creature_movement 1482303)');

-- 3. Darkmoon Faire Carnies building the faire: work and kneel at the stops of their paths (VMaNGOS 1484901-1484904).
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-20000566,-20000724,-20000725,-20012604,-20042598,-20046801) AND `source_type`=0 AND `id` BETWEEN 90 AND 99;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-20000566,0,90,0,40,0,100,0,2,800005660,0,0,0,17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 2 - work emote (VMaNGOS creature_movement 1484901)'),
(-20000566,0,91,0,40,0,100,0,3,800005660,0,0,0,17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 3 - stop working (VMaNGOS creature_movement 1484902)'),
(-20000566,0,92,0,40,0,100,0,6,800005660,0,0,0,90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 6 - kneel (VMaNGOS creature_movement 1484903)'),
(-20000566,0,93,0,40,0,100,0,7,800005660,0,0,0,91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 7 - stand up (VMaNGOS creature_movement 1484904)'),
(-20000724,0,90,0,40,0,100,0,1,800007240,0,0,0,90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 1 - kneel (VMaNGOS creature_movement 1484903)'),
(-20000724,0,91,0,40,0,100,0,2,800007240,0,0,0,91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 2 - stand up (VMaNGOS creature_movement 1484904)'),
(-20000724,0,92,0,40,0,100,0,5,800007240,0,0,0,17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 5 - work emote (VMaNGOS creature_movement 1484901)'),
(-20000724,0,93,0,40,0,100,0,6,800007240,0,0,0,17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 6 - stop working (VMaNGOS creature_movement 1484902)'),
(-20000725,0,90,0,40,0,100,0,1,800007250,0,0,0,90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 1 - kneel (VMaNGOS creature_movement 1484903)'),
(-20000725,0,91,0,40,0,100,0,2,800007250,0,0,0,91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 2 - stand up (VMaNGOS creature_movement 1484904)'),
(-20000725,0,92,0,40,0,100,0,4,800007250,0,0,0,17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 4 - work emote (VMaNGOS creature_movement 1484901)'),
(-20000725,0,93,0,40,0,100,0,5,800007250,0,0,0,17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 5 - stop working (VMaNGOS creature_movement 1484902)'),
(-20012604,0,90,0,40,0,100,0,1,800126040,0,0,0,17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 1 - work emote (VMaNGOS creature_movement 1484901)'),
(-20012604,0,91,0,40,0,100,0,2,800126040,0,0,0,17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 2 - stop working (VMaNGOS creature_movement 1484902)'),
(-20012604,0,92,0,40,0,100,0,7,800126040,0,0,0,90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 7 - kneel (VMaNGOS creature_movement 1484903)'),
(-20012604,0,93,0,40,0,100,0,8,800126040,0,0,0,91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 8 - stand up (VMaNGOS creature_movement 1484904)'),
(-20042598,0,90,0,40,0,100,0,1,800425980,0,0,0,17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 1 - work emote (VMaNGOS creature_movement 1484901)'),
(-20042598,0,91,0,40,0,100,0,2,800425980,0,0,0,17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 2 - stop working (VMaNGOS creature_movement 1484902)'),
(-20042598,0,92,0,40,0,100,0,7,800425980,0,0,0,90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 7 - kneel (VMaNGOS creature_movement 1484903)'),
(-20042598,0,93,0,40,0,100,0,8,800425980,0,0,0,91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 8 - stand up (VMaNGOS creature_movement 1484904)'),
(-20046801,0,90,0,40,0,100,0,1,800468010,0,0,0,17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 1 - work emote (VMaNGOS creature_movement 1484901)'),
(-20046801,0,91,0,40,0,100,0,2,800468010,0,0,0,17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 2 - stop working (VMaNGOS creature_movement 1484902)'),
(-20046801,0,92,0,40,0,100,0,8,800468010,0,0,0,90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 8 - kneel (VMaNGOS creature_movement 1484903)'),
(-20046801,0,93,0,40,0,100,0,9,800468010,0,0,0,91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkmoon Faire Carnie - waypoint 9 - stand up (VMaNGOS creature_movement 1484904)');

-- 4. Stormwind: Karlee Chaddis's shopping stop and Miss Danna's school tour are in 2026_12_27_81 (city walkers, on the paths
--    they walk). Only Miss Danna's VMaNGOS EventAI 351302 is added here: she cannot be killed, she stays at 1%.
DELETE FROM `smart_scripts` WHERE `entryorguid`=3513 AND `source_type`=0 AND `id` BETWEEN 90 AND 93;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (950090192,950090193,950090194,950090195) AND `source_type`=9;
DELETE FROM `smart_scripts` WHERE `entryorguid`=-20090439 AND `source_type`=0 AND `id`=90;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3513,0,93,0,4,0,100,0,0,0,0,0,0,42,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Miss Danna - cannot be killed, stays at 1% (VMaNGOS EventAI 351302)');

-- Texts for all of the above.
DELETE FROM `creature_text` WHERE (`CreatureID`,`GroupID`) IN ((14867,0),(14871,1),(14823,1));
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(14867,0,0,'%s guzzles down the ale!',16,0,100,0,0,0,0,10167,0,'Jubjub - guzzles the ale (VMaNGOS EventAI 1486701)'),
(14871,1,0,'Hi Jubjub.  I missed you!',12,0,100,0,0,0,0,10170,0,'Morja - greets Jubjub (VMaNGOS EventAI 1486701)'),
(14823,1,0,'Come one, come all!  Welcome to the Darkmoon Faire!  Do you crave adventure?  Do you seek exotic and mysterious treasures?  Then look no further!  You, my friend, have come to the right place!  Dive right in and take part in all that the Faire has to offer!  We''ll be at this location all week, so be sure to tell your friends and loved ones!',12,0,100,0,0,0,0,10158,0,'Silas Darkmoon - welcome on his walk (VMaNGOS creature_movement 1482303)');
