-- Open-world creature fights matched to live, levels 31-50 (mostly the new Forever zones).
-- Source: live data 1-16 Dec 2026 (casts per fight, first-cast time and gaps between casts, flee and enrage
-- emotes per creature). Timers are the live middle half (25th-75th percentile) of first casts and of gaps over 3 s;
-- chances come from casts per fight. Thresholds and flee/enrage health are INFERRED where noted.
-- Safe to run more than once.

-- 1) Melee-only on live: no cast in 37 / 50 / 38 / 14 live fights, where our timers fire in most fights.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND ((`entryorguid`=92 AND `id` IN (0,1)) OR (`entryorguid`=2559 AND `id` IN (0,1))
 OR (`entryorguid`=2829 AND `id`=0) OR (`entryorguid`=255851 AND `id`=0 AND `action_param1`=6268));
-- Rock Elemental (Ground Tremor, Trample), Highland Strider (Rend, Rushing Charge), Starving Buzzard (Infected Wound).
UPDATE `creature_template` SET `AIName`='' WHERE `entry` IN (92,2559,2829) AND `AIName`='SmartAI'
 AND `entry` NOT IN (SELECT `entryorguid` FROM (SELECT `entryorguid` FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (92,2559,2829)) AS `s`);

-- 2) Timers more than 3x off live (first cast or repeat).
-- Mudfin Oracle 258573: Lightning Bolt every 2 s; live about 1 per fight, first at 2-8 s, then every 18-22 s (37 casts, 47 fights).
UPDATE `smart_scripts` SET `event_param1`=2000,`event_param2`=8000,`event_param3`=18000,`event_param4`=22000,`action_param2`=0
 WHERE `entryorguid`=258573 AND `source_type`=0 AND `id`=0 AND `action_param1`=9532;
-- Ghostly Raider 11686: Net and Concussive Shot at once on pull; live first Net at 8-15 s (18), Concussive Shot at 13-23 s (13).
UPDATE `smart_scripts` SET `event_param1`=8000,`event_param2`=15000 WHERE `entryorguid`=11686 AND `source_type`=0 AND `id`=0 AND `action_param1`=6533;
UPDATE `smart_scripts` SET `event_param1`=13000,`event_param2`=23000 WHERE `entryorguid`=11686 AND `source_type`=0 AND `id`=1 AND `action_param1`=17174;
-- Thundering Exile 2762: first Shock at 1-15 s; live at 0-3 s (median 2.2 s, 12 fights with a first cast).
UPDATE `smart_scripts` SET `event_param1`=0,`event_param2`=3000 WHERE `entryorguid`=2762 AND `source_type`=0 AND `id`=0 AND `action_param1`=11824;
-- Twilight Champion 256799: first Piercing Howl at 9-15 s; live at 2.5-5.5 s (27).
UPDATE `smart_scripts` SET `event_param1`=2500,`event_param2`=5500 WHERE `entryorguid`=256799 AND `source_type`=0 AND `id`=1 AND `action_param1`=23600;

-- 3) Abilities live uses that ours never cast, flee for assist where live shows the flee emote (15 % INFERRED, as the
--    vanilla creatures of these zones), and the enrage emote where live shows it (BroadcastText 1191, as Ferocious Yeti).
--    Creatures with no fight script get SmartAI.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN
 (254560,255774,256798,256800,257017,257915,257916,259179,260968,262477,263307,270664,272228);
DELETE FROM `creature_text` WHERE `CreatureID` IN (256749,263071) AND `GroupID`=0 AND `BroadcastTextId`=1191;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(256749,0,0,'%s goes into a frenzy!',16,0,100,0,0,0,1191,0,'Rog''mar Trainee - enrage emote (live)'),
(263071,0,0,'%s goes into a frenzy!',16,0,100,0,0,0,1191,0,'Blademaster Kaijo - enrage emote (live)');
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND (`entryorguid`,`id`) IN ((254560,0),(254560,1),(256798,0),(256800,0),(256800,1),(257017,0),(257916,0),(260968,0),(262477,0),(263307,0),(270664,0),(272228,0),(258573,1),(11561,1),(7874,3),(253272,1),(253272,2),(261711,91),(261497,1),(4846,7),(258331,2),(256749,3),(256749,4),(263071,2),(254560,2),(255769,1),(255770,1),(255772,2),(255774,0),(255851,1),(256749,5),(256797,1),(256798,1),(256952,2),(257901,1),(257915,0),(257916,1),(258573,2),(258574,1),(259052,2),(259179,0),(260996,2),(263071,3));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(254560,0,0,0,0,0,100,0,0,2000,3600,5200,0,11,9613,64,0,0,0,0,2,0,0,0,0,0,0,0,0,'Twilight Shadowmancer - In Combat - Cast ''Shadow Bolt'' (live)'),
(254560,0,1,0,0,0,25,0,5000,9000,0,0,0,11,14868,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Twilight Shadowmancer - In Combat - Cast ''Curse of Agony'' (live)'),
(256798,0,0,0,0,0,100,0,2000,6000,23000,26000,0,11,15039,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Twilight Neophyte - In Combat - Cast ''spell 15039'' (live)'),
(256800,0,0,0,0,0,100,0,1000,3000,11000,13500,0,11,1331318,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Twilight Enforcer - In Combat - Cast ''spell 1331318'' (live)'),
(256800,0,1,0,0,0,100,0,12000,15000,55000,60000,0,11,21055,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Twilight Enforcer - In Combat - Cast ''Crush Armor'' (live)'),
(257017,0,0,0,0,0,100,0,10000,20000,20000,25000,0,11,3604,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Twilight Worg - In Combat - Cast ''Tendon Rip'' (live)'),
(257916,0,0,0,0,0,100,0,1000,3000,16000,20000,0,11,7978,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Eastsea Bombardier - In Combat - Cast ''Throw Dynamite'' (live)'),
(260968,0,0,0,0,0,100,0,9000,15000,0,0,0,11,11430,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Twilight Mauler - In Combat - Cast ''spell 11430'' (live)'),
(262477,0,0,0,0,0,100,0,5000,9000,0,0,0,11,2602,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Cinderscale Warrior - In Combat - Cast ''Fire Shield IV'' (live)'),
(263307,0,0,0,0,0,100,0,0,4000,3600,5700,0,11,6917,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Glade Viper - In Combat - Cast ''Venom Spit'' (live)'),
(270664,0,0,0,0,0,100,0,4000,6000,6800,9000,0,11,6917,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Venomweb Spitter - In Combat - Cast ''Venom Spit'' (live)'),
(272228,0,0,0,0,0,100,0,0,2500,7000,10000,0,11,7342,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Harvest Sentry - In Combat - Cast ''Wide Slash'' (live)'),
(258573,0,1,0,0,0,100,0,6000,11000,17000,20000,0,11,5567,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Mudfin Oracle - In Combat - Cast ''Miring Mud'' (live)'),
(11561,0,1,0,0,0,100,0,0,2500,6200,9300,0,11,1258367,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Undead Ravager - In Combat - Cast ''Throw Bone'' (live)'),
(7874,0,3,0,0,0,100,0,3000,10000,8400,12100,0,11,11922,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Razorfen Thornweaver - In Combat - Cast ''Entangling Roots'' (live)'),
(253272,0,1,0,4,0,100,1,0,0,0,0,0,11,18166,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Magram Necromancer - On Aggro - Cast ''Summon Undead Ravager'' (live)'),
(253272,0,2,0,2,0,100,0,0,60,15000,20000,0,11,1263350,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Magram Necromancer - Between 0-60% Health - Cast ''Shadow Mend'' (live)'),
(261711,0,91,0,0,0,100,0,4000,10000,7000,14500,0,11,8374,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Empowered Brute - In Combat - Cast ''Arcing Smash'' (live)'),
(261497,0,1,0,0,0,100,0,2000,12000,18000,19000,0,11,20296,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Twilight Firecaller - In Combat - Cast ''spell 20296'' (live)'),
(4846,0,7,0,4,0,100,1,0,0,0,0,0,11,7164,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Shadowforge Digger - On Aggro - Cast ''Defensive Stance'' (live)'),
(258331,0,2,0,4,0,70,1,0,0,0,0,0,11,3019,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Young Paletusk - On Aggro - Cast ''Enrage'' (live)'),
(256749,0,3,0,2,0,100,1,0,30,0,0,0,11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Rog''mar Trainee - Between 0-30% Health - Cast ''Enrage'' (live)'),
(256749,0,4,0,2,0,100,1,0,30,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Rog''mar Trainee - Between 0-30% Health - Say Line 0 (enrage emote) (live)'),
(263071,0,2,0,2,0,100,1,0,30,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Blademaster Kaijo - Between 0-30% Health - Say Line 0 (enrage emote) (live)'),
(254560,0,2,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Twilight Shadowmancer - Between 0-15% Health - Flee For Assist (live)'),
(255769,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Redridge Brute - Between 0-15% Health - Flee For Assist (live)'),
(255770,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Redridge Mystic - Between 0-15% Health - Flee For Assist (live)'),
(255772,0,2,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Redridge Trapper - Between 0-15% Health - Flee For Assist (live)'),
(255774,0,0,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Redridge Scout - Between 0-15% Health - Flee For Assist (live)'),
(255851,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Mature Paletusk - Between 0-15% Health - Flee For Assist (live)'),
(256749,0,5,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Rog''mar Trainee - Between 0-15% Health - Flee For Assist (live)'),
(256797,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Twilight Corrupter - Between 0-15% Health - Flee For Assist (live)'),
(256798,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Twilight Neophyte - Between 0-15% Health - Flee For Assist (live)'),
(256952,0,2,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Twilight Raider - Between 0-15% Health - Flee For Assist (live)'),
(257901,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Eastsea Buccaneer - Between 0-15% Health - Flee For Assist (live)'),
(257915,0,0,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Eastsea Raider - Between 0-15% Health - Flee For Assist (live)'),
(257916,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Eastsea Bombardier - Between 0-15% Health - Flee For Assist (live)'),
(258573,0,2,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Mudfin Oracle - Between 0-15% Health - Flee For Assist (live)'),
(258574,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Mudfin Warrior - Between 0-15% Health - Flee For Assist (live)'),
(259052,0,2,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Rog''mar Poacher - Between 0-15% Health - Flee For Assist (live)'),
(259179,0,0,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Redridge Thug - Between 0-15% Health - Flee For Assist (live)'),
(260996,0,2,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Twilight Subjugator - Between 0-15% Health - Flee For Assist (live)'),
(263071,0,3,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Blademaster Kaijo - Between 0-15% Health - Flee For Assist (live)');
