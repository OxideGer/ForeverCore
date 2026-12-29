-- Open-world rares and named elites: abilities the live realm shows them using that ours never cast.
-- Source: SMSG_SPELL_START / SPELL_GO of the 35 live captures in the library (1 to 16 December 2026, builds 71139-71427), caster
-- entry from the caster guid. EG Link's combat logs (25 builds) hold casts for only 36 of the 1,007 rares and named elites we
-- spawn outside instances, and all of those matched. Timers follow the capture gaps where there are two or more casts; with a
-- single cast the repeat is set like the creature's other spells. Twilight Enforcer 256800 is already done in 2026_12_25_25.
-- Scalding Drake: Fire Shield 11968 lands every 3 s around it in 6 sessions = the periodic aura 11966 that the other fire
-- creatures carry (Living Blaze 6521, Blazing Elemental 5850). Safe to run again.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (255669,256881,256891,263141,268423,271742) AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND (`entryorguid`,`id`) IN ((334,10),(2932,10),(14393,10),(14393,11),(255669,0),(255669,1),(256881,0),(256881,1),(256891,0),(256891,1),(263141,0),(268423,0),(268423,1),(270094,10),(271742,0));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(334,0,10,0,0,0,100,0,3000,15000,9000,14000,0,11,11972,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gath''Ilzogg - In Combat - Cast Shield Bash (live)'),
(2932,0,10,0,0,0,100,0,1000,3000,9000,14000,0,11,8820,0,0,0,0,0,2,0,0,0,0,0,0,0,'Magregan Deepshadow - In Combat - Cast Slam (live)'),
(14393,0,10,0,0,0,100,0,0,2000,3500,5000,0,11,9734,64,0,0,0,0,2,0,0,0,0,0,0,0,'Expeditionary Priest - In Combat - Cast Holy Smite (live)'),
(14393,0,11,0,74,0,100,0,0,40,12000,16000,40,11,8362,0,0,0,0,0,7,0,0,0,0,0,0,0,'Expeditionary Priest - Friendly below 40% health - Cast Renew (live)'),
(255669,0,0,0,11,0,100,0,0,0,0,0,0,11,1309588,0,0,0,0,0,1,0,0,0,0,0,0,0,'Virulent Blood of Agamaggan - On Spawn - Cast spawn sound (live)'),
(255669,0,1,0,0,0,100,0,4000,8000,20000,25000,0,11,8282,0,0,0,0,0,2,0,0,0,0,0,0,0,'Virulent Blood of Agamaggan - In Combat - Cast Curse of Blood (live)'),
(256881,0,0,0,0,0,100,0,0,5000,7000,8000,0,11,14099,0,0,0,0,0,2,0,0,0,0,0,0,0,'Overlord Kilgar - In Combat - Cast Mighty Blow (live)'),
(256881,0,1,0,0,0,100,0,0,7000,9000,10000,0,11,23600,0,0,0,0,0,1,0,0,0,0,0,0,0,'Overlord Kilgar - In Combat - Cast Piercing Howl (live)'),
(256891,0,0,0,4,0,100,0,0,0,0,0,0,11,3631,0,0,0,0,0,1,0,0,0,0,0,0,0,'Executioner Morg - On Aggro - Cast Battle Fury (live)'),
(256891,0,1,0,0,0,100,0,5000,7000,30000,35000,0,11,13459,0,0,0,0,0,1,0,0,0,0,0,0,0,'Executioner Morg - In Combat - Cast Decimate (live)'),
(263141,0,0,0,0,0,100,0,3000,8000,10000,15000,0,11,8873,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scaldaron - In Combat - Cast Flame Breath (live)'),
(268423,0,0,0,0,0,100,0,0,0,2400,5000,0,11,20787,64,0,0,0,0,2,0,0,0,0,0,0,0,'Zalfan Moonshadow - In Combat - Cast Immolate (live)'),
(268423,0,1,0,0,0,100,0,12000,16000,20000,25000,0,11,20754,0,0,0,0,0,5,0,0,0,0,0,0,0,'Zalfan Moonshadow - In Combat - Cast Rain of Fire (live)'),
(270094,0,10,0,0,0,100,0,8000,11000,15000,20000,0,11,6730,0,0,0,0,0,2,0,0,0,0,0,0,0,'Stormheart - In Combat - Cast Head Butt (live)'),
(271742,0,0,0,1,0,100,0,1000,1000,600000,600000,0,11,10951,32,0,0,0,0,1,0,0,0,0,0,0,0,'Abbot Schuncke - Out of Combat - Cast Inner Fire (live)');
INSERT IGNORE INTO `creature_template_addon` (`entry`) VALUES (7045);
UPDATE `creature_template_addon` SET `auras`=TRIM(CONCAT(IFNULL(`auras`,''),' 11966')) WHERE `entry`=7045 AND CONCAT(' ',IFNULL(`auras`,''),' ') NOT LIKE '% 11966 %';
