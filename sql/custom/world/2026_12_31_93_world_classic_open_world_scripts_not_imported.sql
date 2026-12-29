-- VMaNGOS open-world database scripts that never came over (or came over in part), ported to the smart script engine.
-- Safe to run again. Positions, texts and timings from VMaNGOS (GPL-2).

-- 1. Runed Pedestal (GO 2715, Arathi, event 413): VMaNGOS ends the script when a living Summoned Guardian (2794) is
--    within 100 yd, so a second use while the first wave lives summons nothing. Ours summoned all eleven every use.
--    The summons move into a list on the pedestal; the event row carries the "no living guardian" condition.
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=2715 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=413 AND `source_type`=3;
DELETE FROM `smart_scripts` WHERE `entryorguid`=950090185 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(413,3,0,0,87,0,100,0,0,0,0,0,0,80,950090185,2,0,0,0,0,20,2715,30,0,0,0,0,0,'VMaNGOS event 413 Runed Pedestal - summon guardians unless one lives'),
(950090185,9,0,0,0,0,100,0,1000,1000,0,0,0,12,2570,1,300000,0,0,0,8,0,0,0,-1777.91,-1501.28,65.0042,4.66003,'VMaNGOS event 413 Runed Pedestal - Boulderfist Shaman'),
(950090185,9,1,0,0,0,100,0,0,0,0,0,0,12,2569,1,300000,0,0,0,8,0,0,0,-1729.03,-1574.77,53.9953,3.59538,'VMaNGOS event 413 Runed Pedestal - Boulderfist Mauler'),
(950090185,9,2,0,0,0,100,0,0,0,0,0,0,12,2569,1,300000,0,0,0,8,0,0,0,-1742.55,-1594.43,52.7884,1.97222,'VMaNGOS event 413 Runed Pedestal - Boulderfist Mauler'),
(950090185,9,3,0,0,0,100,0,0,0,0,0,0,12,2569,1,300000,0,0,0,8,0,0,0,-1764.01,-1591,53.1026,1.309,'VMaNGOS event 413 Runed Pedestal - Boulderfist Mauler'),
(950090185,9,4,0,0,0,100,0,0,0,0,0,0,12,2794,1,300000,0,0,0,8,0,0,0,-1776.35,-1523.46,65.0042,1.5708,'VMaNGOS event 413 Runed Pedestal - Summoned Guardian'),
(950090185,9,5,0,0,0,100,0,0,0,0,0,0,12,2794,1,300000,0,0,0,8,0,0,0,-1782.63,-1508.94,99.3345,3.08923,'VMaNGOS event 413 Runed Pedestal - Summoned Guardian'),
(950090185,9,6,0,0,0,100,0,0,0,0,0,0,12,2794,1,300000,0,0,0,8,0,0,0,-1777.76,-1516.91,99.3345,4.29351,'VMaNGOS event 413 Runed Pedestal - Summoned Guardian'),
(950090185,9,7,0,0,0,100,0,0,0,0,0,0,12,2794,1,300000,0,0,0,8,0,0,0,-1770.32,-1510.47,90.5951,0.890118,'VMaNGOS event 413 Runed Pedestal - Summoned Guardian'),
(950090185,9,8,0,0,0,100,0,0,0,0,0,0,12,2794,1,300000,0,0,0,8,0,0,0,-1772.38,-1522.57,75.3211,2.1293,'VMaNGOS event 413 Runed Pedestal - Summoned Guardian'),
(950090185,9,9,0,0,0,100,0,0,0,0,0,0,12,2794,1,300000,0,0,0,8,0,0,0,-1758.89,-1555.83,58.6428,5.11381,'VMaNGOS event 413 Runed Pedestal - Summoned Guardian'),
(950090185,9,10,0,0,0,100,0,0,0,0,0,0,12,2794,1,300000,0,0,0,8,0,0,0,-1748.81,-1555.65,58.5205,4.38078,'VMaNGOS event 413 Runed Pedestal - Summoned Guardian');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=413 AND `SourceId`=3;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(22,1,413,3,0,29,1,2794,100,0,1,'Runed Pedestal: no living Summoned Guardian within 100 yd (VMaNGOS terminate step)');

-- 2. The Blackwood Corrupted (event 3938, Felwood bonfire 176705): VMaNGOS also lures every Blackwood Warrior and
--    Totemic within 40 yd to the purified food (script 3940: immune to players, friendly after 10 s, home at 12 s,
--    back to normal at 100 s), has the first warrior emote twice, brings Xabraxxis only at 18 s and walks him into
--    the camp (script 3939). Ours summoned the warriors and Xabraxxis at once and nothing else happened.
--    The summons move into a list on the bonfire (2026_11_03_10 rows replaced here).
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=176705 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `creature_text` WHERE `CreatureID`=2168 AND `GroupID` IN (0,1);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(2168,0,0,'%s is lured out by the sweet scent of the purified food.',16,0,100,0,0,0,0,5617,0,'Blackwood Warrior - The Blackwood Corrupted (VMaNGOS 3938)'),
(2168,1,0,'%s begins to greedily devour the food.',16,0,100,0,0,0,0,5618,0,'Blackwood Warrior - The Blackwood Corrupted (VMaNGOS 3938)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3938 AND `source_type`=3;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (950090186,950090187,950090188) AND `source_type`=9;
DELETE FROM `smart_scripts` WHERE `entryorguid`=10373 AND `source_type`=0 AND `id`=6;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3938,3,0,0,87,0,100,0,0,0,0,0,0,80,950090186,2,0,0,0,0,20,176705,30,0,0,0,0,0,'The Blackwood Corrupted: event 3938 - run the bonfire scene (VMaNGOS)'),
(950090186,9,0,0,0,0,100,0,1000,1000,0,0,0,12,2168,4,90000,0,0,0,8,0,0,0,6887.17,-482.53,40.2585,3.45575,'The Blackwood Corrupted: Summon Blackwood Warrior'),
(950090186,9,1,0,0,0,100,0,0,0,0,0,0,12,2168,4,90000,0,0,0,8,0,0,0,6868.93,-525.996,40.2464,1.48353,'The Blackwood Corrupted: Summon Blackwood Warrior'),
(950090186,9,2,0,0,0,100,0,0,0,0,0,0,12,2168,4,90000,0,0,0,8,0,0,0,6850.23,-476.544,40.3891,0.418879,'The Blackwood Corrupted: Summon Blackwood Warrior'),
(950090186,9,3,0,0,0,100,0,1000,1000,0,0,0,80,950090187,2,0,0,0,0,11,2168,0,40,0,0,0,0,'The Blackwood Corrupted: Start Script on All Blackwood Warriors'),
(950090186,9,4,0,0,0,100,0,0,0,0,0,0,80,950090187,2,0,0,0,0,11,2169,0,40,0,0,0,0,'The Blackwood Corrupted: Start Script on All Blackwood Totemics'),
(950090186,9,5,0,0,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,19,2168,40,0,0,0,0,0,'The Blackwood Corrupted: Blackwood Warrior - emote 5617'),
(950090186,9,6,0,0,0,100,0,3000,3000,0,0,0,1,1,0,0,0,0,0,19,2168,40,0,0,0,0,0,'The Blackwood Corrupted: Blackwood Warrior - emote 5618'),
(950090186,9,7,0,0,0,100,0,13000,13000,0,0,0,12,10373,4,90000,0,0,0,8,0,0,0,6891.92,-477.762,44.3988,3.80459,'The Blackwood Corrupted: Summon Creature Xabraxxis'),
(950090187,9,0,0,0,0,100,0,0,0,0,0,0,144,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Blackwood Corrupted: Add Immune To Player Flag'),
(950090187,9,1,0,0,0,100,0,0,0,0,0,0,69,0,0,0,1,0,0,20,175336,40,0,0,0,0,0,'The Blackwood Corrupted: Move to Purified Food'),
(950090187,9,2,0,0,0,100,0,10000,10000,0,0,0,2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Blackwood Corrupted: Set Faction to Friendly'),
(950090187,9,3,0,0,0,100,0,2000,2000,0,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Blackwood Corrupted: Move Home'),
(950090187,9,4,0,0,0,100,0,88000,88000,0,0,0,2,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Blackwood Corrupted: Reset Faction'),
(950090187,9,5,0,0,0,100,0,0,0,0,0,0,144,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Blackwood Corrupted: Remove Immune to Player Flag'),
(10373,0,6,0,54,0,100,0,0,0,0,0,0,80,950090188,2,0,0,0,0,1,0,0,0,0,0,0,0,'Xabraxxis - Just Summoned - walk into the camp (VMaNGOS 3939)'),
(950090188,9,0,0,0,0,100,0,0,0,0,0,0,69,0,0,0,0,0,0,8,0,0,0,6868.14,-487.966,40.2686,0,'The Blackwood Corrupted: Xabraxxis - Move'),
(950090188,9,1,0,0,0,100,0,3000,3000,0,0,0,69,0,0,0,0,0,0,8,0,0,0,6878.38,-495.459,40.2686,0,'The Blackwood Corrupted: Xabraxxis - Move'),
(950090188,9,2,0,0,0,100,0,2000,2000,0,0,0,69,0,0,0,0,0,0,8,0,0,0,6883.31,-491.187,40.2686,0,'The Blackwood Corrupted: Xabraxxis - Move'),
(950090188,9,3,0,0,0,100,0,1000,1000,0,0,0,69,0,0,0,0,0,0,8,0,0,0,6872.77,-483.193,40.2686,0,'The Blackwood Corrupted: Xabraxxis - Move'),
(950090188,9,4,0,0,0,100,0,4000,4000,0,0,0,101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Blackwood Corrupted: Set Home Position');

-- 3. Creature script events that the import never brought over (VMaNGOS creature_ai_events), for creatures players meet
--    on live (Efficient Games sightings). Same conversion rules the import used; VMaNGOS 'target at 20 % health'
--    (Execute) becomes a melee-range event with a victim health condition. Events the old import replaced with
--    another design (Helcular's Remains, Farmer Dalson, Xabraxxis) are left as they are.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (11920,12320,14372) AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `comment` LIKE 'VMaNGOS EventAI % (not imported before)';
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceId`=0 AND `Comment` LIKE 'VMaNGOS EventAI %: victim at or below % health';
DELETE FROM `creature_text` WHERE (`CreatureID`,`GroupID`) IN ((698,0),(4263,0),(9457,0),(10996,0),(12922,0),(12922,1));
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(4263,0,0,'%s hatches!',16,0,100,0,0,0,0,1413,0,'Deepmoss Hatchling - Emote on spawn (VMaNGOS)'),
(698,0,0,'%s becomes enraged!',16,0,100,0,0,0,0,7798,0,'Bloodscalp Tiger - Cast Enrage at 30% HP (VMaNGOS)'),
(9457,0,0,'For the Horde!',12,0,100,0,0,0,0,4921,0,'Horde Defender - Say Text on Aggro (VMaNGOS)'),
(9457,0,1,'Defend the bunkers!',12,0,100,0,0,0,0,4922,0,'Horde Defender - Say Text on Aggro (VMaNGOS)'),
(9457,0,2,'The invaders are here!',12,0,100,0,0,0,0,4923,0,'Horde Defender - Say Text on Aggro (VMaNGOS)'),
(9457,0,3,'Beware!  The Kolkar attack!',12,0,100,0,0,0,0,4924,0,'Horde Defender - Say Text on Aggro (VMaNGOS)'),
(12922,0,0,'Alright I''m going! Stop yelling!',12,0,100,0,0,0,0,746,0,'Imp Minion - Say Text on Aggro (VMaNGOS)'),
(12922,0,1,'This better be the last one!',12,0,100,0,0,0,0,747,0,'Imp Minion - Say Text on Aggro (VMaNGOS)'),
(12922,0,2,'You better back me up on this one!',12,0,100,0,0,0,0,749,0,'Imp Minion - Say Text on Aggro (VMaNGOS)'),
(12922,0,3,'Why did I have to get stuck with this repulsive, feeble excuse for a warlock?',12,0,100,0,0,0,0,750,0,'Imp Minion - Say Text on Aggro (VMaNGOS)'),
(12922,1,0,'Make yourself useful and help me out here!',12,0,100,0,0,0,0,751,0,'Imp Minion - Say Text on Aggro (VMaNGOS)'),
(12922,1,1,'Just release me already! I''ve had enough!',12,0,100,0,0,0,0,752,0,'Imp Minion - Say Text on Aggro (VMaNGOS)'),
(12922,1,2,'What? You mean you can''t kill this one by yourself?',12,0,100,0,0,0,0,753,0,'Imp Minion - Say Text on Aggro (VMaNGOS)'),
(12922,1,3,'If you touch me again it''ll be the last thing you touch!',12,0,100,0,0,0,0,754,0,'Imp Minion - Say Text on Aggro (VMaNGOS)'),
(10996,0,0,'Be cleansed by blade, filth!',12,0,100,0,0,0,0,6375,0,'Fallen Hero - Talk on Aggro (VMaNGOS)'),
(10996,0,1,'You dare defile this holy ground?',12,0,100,0,0,0,0,6374,0,'Fallen Hero - Talk on Aggro (VMaNGOS)');
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(431,0,90,0,9,0,100,1,0,5,0,0,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 43101 (not imported before)'),
(1787,0,90,0,9,0,100,0,0,5,30000,35000,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 178703 (not imported before)'),
(2556,0,90,0,9,0,100,1,0,5,0,0,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 255603 (not imported before)'),
(3278,0,90,0,9,0,100,0,0,5,5000,10000,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 327802 (not imported before)'),
(4024,0,90,0,9,0,100,0,0,5,30000,35000,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 402402 (not imported before)'),
(4466,0,90,0,9,0,100,0,0,5,18000,26000,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 446601 (not imported before)'),
(4637,0,90,0,9,0,100,0,0,5,30000,35000,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 463702 (not imported before)'),
(5364,0,90,0,9,0,100,1,0,5,0,0,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 536401 (not imported before)'),
(5623,0,90,0,9,0,100,0,0,5,32000,36100,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 562301 (not imported before)'),
(7027,0,90,0,9,0,100,0,0,5,35000,43400,0,11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 702702 (not imported before)'),
(2667,0,90,91,63,0,100,0,0,0,0,0,0,11,24883,2,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 266701 (not imported before)'),
(2667,0,91,0,61,0,100,0,0,0,0,0,0,20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 266701 (not imported before)'),
(2667,0,92,93,4,0,100,1,0,0,0,0,0,11,24883,2,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 266702 (not imported before)'),
(2667,0,93,0,61,0,100,0,0,0,0,0,0,20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 266702 (not imported before)'),
(2667,0,94,95,7,0,100,1,0,0,0,0,0,11,24883,2,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 266703 (not imported before)'),
(2667,0,95,0,61,0,100,0,0,0,0,0,0,20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 266703 (not imported before)'),
(3680,0,90,0,63,0,100,1,0,0,0,0,0,11,6243,2,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 368001 (not imported before)'),
(3844,0,90,0,63,0,100,1,0,0,0,0,0,11,6276,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 384401 (not imported before)'),
(4263,0,90,0,63,0,100,1,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 426302 (not imported before)'),
(4723,0,90,0,2,0,100,0,0,50,10100,19800,0,11,4979,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 472302 (not imported before)'),
(6066,0,90,91,4,0,100,1,0,0,0,0,0,20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 606601 (not imported before)'),
(6066,0,91,92,61,0,100,0,0,0,0,0,0,11,23973,2,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 606601 (not imported before)'),
(6066,0,92,0,61,0,100,0,0,0,0,0,0,11,8378,2,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 606601 (not imported before)'),
(6066,0,93,0,23,0,100,0,17507,0,100,100,0,11,17507,2,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 606602 (not imported before)'),
(1174,0,90,0,0,0,100,1,500,1500,8800,8800,0,11,4979,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 117402 (not imported before)'),
(1516,0,90,0,2,0,100,1,0,20,0,0,0,11,8599,2,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 151601 (not imported before)'),
(698,0,90,0,2,0,100,1,0,30,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 69801 (not imported before)'),
(9523,0,90,0,1,0,100,0,0,40000,40000,50000,0,11,14292,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 952302 (not imported before)'),
(9524,0,90,0,1,0,100,0,0,40000,40000,50000,0,11,14292,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 952403 (not imported before)'),
(9457,0,90,0,4,0,10,1,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 945703 (not imported before)'),
(12922,0,90,91,4,0,10,1,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 1292201 (not imported before)'),
(12922,0,91,0,61,0,100,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 1292201 (not imported before)'),
(11920,0,90,0,9,0,100,0,0,5,9000,13000,0,11,8646,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 1192001 (not imported before)'),
(12320,0,90,0,4,0,100,1,0,0,0,0,0,11,4133,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 1232001 (not imported before)'),
(14372,0,90,0,63,0,100,1,0,0,0,0,0,11,17205,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 1437201 (not imported before)'),
(12261,0,90,0,9,0,100,0,0,5,6000,9000,0,11,11428,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 1226102 (not imported before)'),
(12319,0,90,0,4,0,100,1,0,0,0,0,0,11,696,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 1231901 (not imported before)'),
(12319,0,91,0,2,0,100,0,0,50,13000,18000,0,11,689,0,0,0,0,0,2,0,0,0,0,0,0,0,'VMaNGOS EventAI 1231904 (not imported before)'),
(11876,0,90,0,63,0,100,1,0,0,0,0,0,11,7741,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 1187601 (not imported before)'),
(9297,0,90,0,63,0,100,1,0,0,0,0,0,11,7276,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 929701 (not imported before)'),
(10996,0,90,0,4,0,100,1,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS EventAI 1099605 (not imported before)');
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(22,91,431,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 43101: victim at or below 20 % health'),
(22,91,1787,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 178703: victim at or below 20 % health'),
(22,91,2556,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 255603: victim at or below 20 % health'),
(22,91,3278,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 327802: victim at or below 20 % health'),
(22,91,4024,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 402402: victim at or below 20 % health'),
(22,91,4466,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 446601: victim at or below 20 % health'),
(22,91,4637,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 463702: victim at or below 20 % health'),
(22,91,5364,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 536401: victim at or below 20 % health'),
(22,91,5623,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 562301: victim at or below 20 % health'),
(22,91,7027,0,0,38,0,20,4,0,0,'VMaNGOS EventAI 702702: victim at or below 20 % health');

-- 4. Tinkee Steamboil (10267, Burning Steppes): the VMaNGOS gossip option that gives a new Eggscilliscope (spell 16029)
--    to players who finished 4734 and have none was never in our menu 2602. Option id from the claimed block
--    1310000000 + menu (VMaNGOS gossip options ported by the script import audit).
DELETE FROM `gossip_menu_option` WHERE `MenuID`=2602 AND `GossipOptionID`=1310002602;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(2602,1310002602,0,0,'I''m going back to the Rookery, Tinkee.  I need an Eggscilliscope!',5553,0,0,0,0,NULL,0,0,'',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=2602 AND `SourceEntry`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(15,2602,0,0,0,8,0,4734,0,0,0,'Tinkee Steamboil: Eggscilliscope option after Egg Freezing (4734) is rewarded (VMaNGOS condition 273)'),
(15,2602,0,0,0,2,0,12144,1,0,1,'Tinkee Steamboil: Eggscilliscope option only without one (VMaNGOS condition 274)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10267 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=10267 AND `source_type`=0 AND `id` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10267,0,0,1,62,0,100,0,2602,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'VMaNGOS gossip_scripts 2602 - Tinkee Steamboil - close gossip'),
(10267,0,1,0,61,0,100,0,0,0,0,0,0,11,16029,0,0,0,0,0,7,0,0,0,0,0,0,0,'VMaNGOS gossip_scripts 2602 - Tinkee Steamboil - Cast Create Eggscilliscope');

-- 5. Blackrock Scout, Hunter and Summoner (4064, 4462, 4463): VMaNGOS creature_spells_scripts 3019 emotes
--    "%s becomes enraged!" (BT 7798) when they cast Frenzy 3019 from their spell list; never imported.
DELETE FROM `creature_text` WHERE `CreatureID` IN (4064,4462,4463) AND `GroupID`=1;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(4064,1,0,'%s becomes enraged!',16,0,100,0,0,0,0,7798,0,'Blackrock Scout - on Frenzy 3019 (VMaNGOS creature_spells_scripts)'),
(4462,1,0,'%s becomes enraged!',16,0,100,0,0,0,0,7798,0,'Blackrock Hunter - on Frenzy 3019 (VMaNGOS creature_spells_scripts)'),
(4463,1,0,'%s becomes enraged!',16,0,100,0,0,0,0,7798,0,'Blackrock Summoner - on Frenzy 3019 (VMaNGOS creature_spells_scripts)');
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (4064,4462,4463) AND `source_type`=0 AND `id`=89;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4064,0,89,0,83,0,100,0,3019,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS creature_spells_scripts 3019 - emote on Frenzy'),
(4462,0,89,0,83,0,100,0,3019,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS creature_spells_scripts 3019 - emote on Frenzy'),
(4463,0,89,0,83,0,100,0,3019,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS creature_spells_scripts 3019 - emote on Frenzy');

-- 6. Replacement items handed out by gossip (VMaNGOS gossip_scripts 50409, 50410): Betina's options 1/2 and their
--    conditions exist but did nothing when picked. (Tharnariun's lost-trap option 50232 is in 2026_12_26_32.)
--    Betina Bigglezink 11035 (Light's Hope): replacement Seal of the Dawn 13209 and Rune of the Dawn 19812.
DELETE FROM `smart_scripts` WHERE `entryorguid`=11035 AND `source_type`=0 AND `id` IN (2,3,4,5);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11035,0,2,3,62,0,100,0,3651,1,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'VMaNGOS gossip_scripts 50409 - Betina Bigglezink - close gossip'),
(11035,0,3,0,61,0,100,0,0,0,0,0,0,56,13209,1,0,0,0,0,7,0,0,0,0,0,0,0,'VMaNGOS gossip_scripts 50409 - Betina Bigglezink - give Seal of the Dawn'),
(11035,0,4,5,62,0,100,0,3651,2,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'VMaNGOS gossip_scripts 50410 - Betina Bigglezink - close gossip'),
(11035,0,5,0,61,0,100,0,0,0,0,0,0,56,19812,1,0,0,0,0,7,0,0,0,0,0,0,0,'VMaNGOS gossip_scripts 50410 - Betina Bigglezink - give Rune of the Dawn');

-- 7. Puppet of Helcular 2946 (Hillsbrad, summoned at Helcular's grave): 10% "Die in the name of the Dark Lady, $n." on
--    spawn (VMaNGOS creature_ai_events 294601, BT 600); it had no script at all.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2946 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `creature_text` WHERE `CreatureID`=2946 AND `GroupID`=0;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(2946,0,0,'Die in the name of the Dark Lady, $n.',12,0,100,0,0,0,0,600,0,'Puppet of Helcular - on spawn (VMaNGOS EventAI 294601)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2946 AND `source_type`=0 AND `id`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2946,0,0,0,54,0,10,0,0,0,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'VMaNGOS EventAI 294601 - Puppet of Helcular - say on spawn');

-- 8. Test of Endurance (Thousand Needles, quest 1150): Harpy Foodstuffs 20447 sends event 747, which nothing handled, so
--    Grenka Bloodscreech (4490, holder of Grenka's Claw 5843) never came and the quest could not be done. Port of the
--    VMaNGOS C++ event_test_of_endurance / npc_grenka_bloodscreech: three harpy waves 5 s, 20 s and 35 s after use, Grenka
--    with the last one, all attacking the player, gone after a minute; Grenka flees at 15%. Not again while she is near.
DELETE FROM `event_script_names` WHERE `Id`=747;
INSERT INTO `event_script_names` (`Id`,`ScriptName`) VALUES (747,'SmartEventTrigger');
DELETE FROM `smart_scripts` WHERE `entryorguid`=747 AND `source_type`=3;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(747,3,0,0,87,0,100,0,0,0,0,0,0,80,950090189,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS event_test_of_endurance - Harpy Foodstuffs - start the harpy waves');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry`=747 AND `SourceId`=3;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(22,1,747,3,0,29,1,4490,100,0,1,'Test of Endurance: no Grenka Bloodscreech within 100 yd (VMaNGOS FindNearestCreature)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=950090189 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950090189,9,0,0,0,0,100,0,5000,5000,0,0,0,12,4100,1,60000,0,4,0,8,0,0,0,-5587.69,-1571.45,11.21,6.14,'VMaNGOS event_test_of_endurance - wave 1 Screeching Harpy'),
(950090189,9,1,0,0,0,100,0,15000,15000,0,0,0,12,4100,1,60000,0,4,0,8,0,0,0,-5587.69,-1571.45,11.21,6.14,'VMaNGOS event_test_of_endurance - wave 2 Screeching Harpy'),
(950090189,9,2,0,0,0,100,0,0,0,0,0,0,12,4100,1,60000,0,4,0,8,0,0,0,-5589.63,-1575.89,11.75,6.02,'VMaNGOS event_test_of_endurance - wave 2 Screeching Harpy'),
(950090189,9,3,0,0,0,100,0,15000,15000,0,0,0,12,4100,1,60000,0,4,0,8,0,0,0,-5587.69,-1571.45,11.21,6.14,'VMaNGOS event_test_of_endurance - wave 3 Screeching Harpy'),
(950090189,9,4,0,0,0,100,0,0,0,0,0,0,12,4490,1,60000,0,4,0,8,0,0,0,-5589.63,-1575.89,11.75,6.02,'VMaNGOS event_test_of_endurance - wave 3 Grenka Bloodscreech');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4490 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=4490 AND `source_type`=0 AND `id`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4490,0,0,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS npc_grenka_bloodscreech - flee at 15%');

-- 9. The Principle Source (The Barrens): Draw Water Sample 19565 sends event 5246, which nothing handled; VMaNGOS C++
--    event_the_principle_source sends three Burning Blade Toxicologists 12319 at the player (two minutes, or until dead).
DELETE FROM `event_script_names` WHERE `Id`=5246;
INSERT INTO `event_script_names` (`Id`,`ScriptName`) VALUES (5246,'SmartEventTrigger');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5246 AND `source_type`=3;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5246,3,0,0,87,0,100,0,0,0,0,0,0,12,12319,1,120000,0,4,0,8,0,0,0,331.52,-2270.94,242.21,5.15,'VMaNGOS event_the_principle_source - Burning Blade Toxicologist'),
(5246,3,1,0,87,0,100,0,0,0,0,0,0,12,12319,1,120000,0,4,0,8,0,0,0,332.09,-2291.26,241.86,1.05,'VMaNGOS event_the_principle_source - Burning Blade Toxicologist'),
(5246,3,2,0,87,0,100,0,0,0,0,0,0,12,12319,1,120000,0,4,0,8,0,0,0,345.97,-2282.66,241.77,3.16,'VMaNGOS event_the_principle_source - Burning Blade Toxicologist');
