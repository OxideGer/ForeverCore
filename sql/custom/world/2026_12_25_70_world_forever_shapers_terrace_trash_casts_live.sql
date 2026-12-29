-- Shaper's Terrace (map 3001): trash casts as on live.
-- Source: EG Link live combat logs (CC BY 4.0, Efficient Games, https://efficient.games), build 1.60.1.71542 (the first build with
-- this dungeon in it): spells cast per creature. Changed: only the spell ids and how often they come are taken.
-- The old rows were VMaNGOS stand-ins from the creatures these were copied from; live never casts those spells here.
-- Kills are few (1-8 a creature) and the logs have no timestamps, so every timer below is INFERRED: the gap is read from casts per
-- landed melee hit on live (hits / 0.85 for misses, x 2 s swing), rounded, with the first cast early in a ~20 s trash fight.

-- Ravasaur Matriarch (4 kills, 44 hits): Rend 6, Piercing Howl 6, Tendon Rip 4; ours had 13445 (never on live)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=253215 AND `id` IN (0,200,201,202);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(253215,0,200,0,0,0,100,0,4000,6000,15000,20000,11,13443,0,2,'EG live: Ravasaur Matriarch - Rend (INFERRED timer)'),
(253215,0,201,0,0,0,100,0,7000,10000,15000,20000,11,23600,0,1,'EG live: Ravasaur Matriarch - Piercing Howl (INFERRED timer)'),
(253215,0,202,0,0,0,100,0,2000,4000,20000,26000,11,3604,0,2,'EG live: Ravasaur Matriarch - Tendon Rip (INFERRED timer)');

-- Devilsaur 261752 (1 kill, 10 hits): Terrifying Roar 2; ours had Mighty Blow, which is the other Devilsaur's (261749) spell on live
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=261752 AND `id` IN (0,200);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(261752,0,200,0,0,0,100,0,6000,9000,12000,16000,11,14100,0,1,'EG live: Devilsaur - Terrifying Roar (INFERRED timer)');

-- Diemetradon (2 kills, 18 hits): Pummel 1; ours had 13692 (never on live). Pummel interrupts, so it answers a cast.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=261771 AND `id` IN (0,200);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(261771,0,200,0,13,0,100,0,15000,20000,0,0,11,12555,0,2,'EG live: Diemetradon - Pummel when its victim casts (INFERRED timer)');

-- Tar Walker (4 kills, 22 hits): Renew 5, Entangling Roots 5; ours had Trample 5568 (never on live)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=261779 AND `id` IN (0,200,201);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(261779,0,200,0,0,0,100,0,3000,6000,10000,14000,11,12747,0,2,'EG live: Tar Walker - Entangling Roots (INFERRED timer)'),
(261779,0,201,0,2,0,100,0,0,75,10000,14000,11,11640,0,1,'EG live: Tar Walker - Renew on itself under 75% health (INFERRED health and timer)');

-- Plated Stegodon (1 kill, 5 hits): Head Smash 2; ours had 15652 (never on live). Same timer as before.
UPDATE `smart_scripts` SET `action_param1`=14102,`comment`='EG live: Plated Stegodon - Head Smash' WHERE `source_type`=0 AND `entryorguid`=261785 AND `id`=0 AND `action_param1`=15652;

-- Ravasaur Juveniles 261898 (5 kills: Tendon Rip 5, Rend 5) and 262696 (Tendon Rip 115, Rend 12): Rend kept, Tendon Rip added
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (261898,262696) AND `id`=200;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(261898,0,200,0,0,0,100,0,2000,5000,17000,22000,11,3604,0,2,'EG live: Ravasaur Juvenile - Tendon Rip (INFERRED timer)'),
(262696,0,200,0,0,0,100,0,2000,5000,17000,22000,11,3604,0,2,'EG live: Ravasaur Juvenile - Tendon Rip (INFERRED timer)');

-- Ravasaur Trapper (2 kills, 15 hits): Tendon Rip 2, Rend 2; ours had no AI
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=262685 AND `id` IN (200,201);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(262685,0,200,0,0,0,100,0,2000,5000,17000,22000,11,3604,0,2,'EG live: Ravasaur Trapper - Tendon Rip (INFERRED timer)'),
(262685,0,201,0,0,0,100,0,6000,9000,17000,22000,11,13443,0,2,'EG live: Ravasaur Trapper - Rend (INFERRED timer)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=262685 AND `AIName`='' AND `ScriptName`='';

-- Azurepetal Sporecaller (935 hits): Flaying Vine 112, Cone of Cold 47. Ours had only the Bloodpetal Thresher's poison proc aura
-- 14111, whose spell (14110) live never shows.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=261968 AND `id` IN (0,200,201);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(261968,0,200,0,0,0,100,0,4000,7000,16000,22000,11,14112,0,2,'EG live: Azurepetal Sporecaller - Flaying Vine (INFERRED timer)'),
(261968,0,201,0,0,0,100,0,9000,13000,40000,50000,11,20828,0,2,'EG live: Azurepetal Sporecaller - Cone of Cold (INFERRED timer)');

-- Scorching Elemental (3 kills, 16 hits): Scorch 18, six a kill; ours had no AI
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=272319 AND `id`=200;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(272319,0,200,0,0,0,100,0,0,2000,3000,5000,11,13878,0,2,'EG live: Scorching Elemental - Scorch (INFERRED timer)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=272319 AND `AIName`='' AND `ScriptName`='';
