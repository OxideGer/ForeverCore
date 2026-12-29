-- VMaNGOS script import, part 4: step conditions, random script chances and two dropped reactions.
-- Safe to run again. Runs after 2026_12_31_90/_91 (none of the lists here are rebuilt there).

-- 1. Step conditions. VMaNGOS checks a step's condition_id against the step's final source and target; the import
--    dropped every one. Of the 36 conditioned steps in imported lists, these three map onto the invoker or the owner
--    (timed action list rows skip, like VMaNGOS, when the condition fails). The others check another NPC or a scripted
--    map event and stay listed in the import audit.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceId`=9 AND `SourceEntry` IN (950000009,950000199);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(22,1,950000009,9,0,29,0,1421,80,0,0,'Patrol Schedules: Corporal Sethman removes his quest mark only with Private Merle near the player (VMaNGOS condition)'),
(22,2,950000009,9,0,29,1,1421,80,0,0,'Patrol Schedules: Private Merle turns escortee only when near (VMaNGOS condition)'),
(22,2,950000199,9,0,36,0,0,0,0,0,'A Crew Under Fire: Vanessa Beltis turns escortee only while the quest taker lives (VMaNGOS condition)');

-- 2. Random START_SCRIPT chances below 100 %. VMaNGOS rolls 1-100 over the listed chances, and a roll past their sum
--    starts nothing; SAI 87 always starts one list. The row chance gives the same odds.
--    Clara Charles waypoint ambush (591701/591702 at 35/35): no ambush 30 % of the time.
UPDATE `smart_scripts` SET `event_chance`=70 WHERE `entryorguid`=950000710 AND `source_type`=9 AND `id`=0 AND `action_type`=87 AND `action_param1`=950000708;
--    Kneeling NPC random talk (429401/429402 at 30/30): silent 40 % of the time.
UPDATE `smart_scripts` SET `event_chance`=60 WHERE `entryorguid` IN (950001187,950001190,950001193,950001196,950001199,950001202,950001205,950001208,950001212)
  AND `source_type`=9 AND `id`=3 AND `action_type`=87;

-- 3. Nathanos Blightcaller: VMaNGOS creature_spells_scripts 19096 yells BT 7462 on half of his 19096 casts; never imported.
DELETE FROM `creature_text` WHERE `CreatureID`=11878 AND `GroupID`=7;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(11878,7,0,'You merely prolong the inevitable. Succumb. She will free your misguided soul.',14,0,100,0,0,0,0,7462,0,'Nathanos Blightcaller - on spell 19096 (VMaNGOS)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11878 AND `source_type`=0 AND `id`=17;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11878,0,17,0,83,0,50,0,19096,0,0,0,0,1,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS creature_spells_scripts 19096 - Nathanos yell on cast (50 %)');

-- 4. Remote Detonate (events 691 red / 692 blue): VMaNGOS starts script 20899 on every Venture Co. Operator, Logger and
--    Deforester within 50 yd: they run to 10 yd from the exploded wagon, 20 % say a line, and go home 25 s later
--    (only out of combat). The import kept the explosion only. Search centre here is the event object (the explosives
--    beside the wagon), not the wagon itself.
DELETE FROM `creature_text` WHERE `CreatureID` IN (3988,3989,3991) AND `GroupID`=0;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(3988,0,0,'What was that? Did you leave that flare lit?!',12,0,100,0,0,0,0,1568,0,'Venture Co. Operator - Remote Detonate (VMaNGOS 20900)'),
(3989,0,0,'It wasn''t me! I swear!',12,0,100,0,0,0,0,1570,0,'Venture Co. Logger - Remote Detonate (VMaNGOS 20900)'),
(3991,0,0,'That explosion was great! Did you see how big it was?',12,0,100,0,0,0,0,1569,0,'Venture Co. Deforester - Remote Detonate (VMaNGOS 20900)');
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` IN (950090183,950090184);
DELETE FROM `smart_scripts` WHERE `source_type`=3 AND `entryorguid` IN (691,692) AND `id` IN (2,3,4);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(691,3,2,0,87,0,100,0,0,0,0,0,0,80,950090183,2,0,0,0,0,11,3988,0,50,0,0,0,0,'Remote Detonate Red - Start Script on All Venture Co. Operators (VMaNGOS 20899)'),
(691,3,3,0,87,0,100,0,0,0,0,0,0,80,950090183,2,0,0,0,0,11,3991,0,50,0,0,0,0,'Remote Detonate Red - Start Script on All Venture Co. Deforesters (VMaNGOS 20899)'),
(691,3,4,0,87,0,100,0,0,0,0,0,0,80,950090183,2,0,0,0,0,11,3989,0,50,0,0,0,0,'Remote Detonate Red - Start Script on All Venture Co. Loggers (VMaNGOS 20899)'),
(692,3,2,0,87,0,100,0,0,0,0,0,0,80,950090184,2,0,0,0,0,11,3988,0,50,0,0,0,0,'Remote Detonate Blue - Start Script on All Venture Co. Operators (VMaNGOS 20899)'),
(692,3,3,0,87,0,100,0,0,0,0,0,0,80,950090184,2,0,0,0,0,11,3991,0,50,0,0,0,0,'Remote Detonate Blue - Start Script on All Venture Co. Deforesters (VMaNGOS 20899)'),
(692,3,4,0,87,0,100,0,0,0,0,0,0,80,950090184,2,0,0,0,0,11,3989,0,50,0,0,0,0,'Remote Detonate Blue - Start Script on All Venture Co. Loggers (VMaNGOS 20899)'),
(950090183,9,0,0,0,0,100,0,3000,3000,0,0,0,59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS generic_scripts 20899 - Venture Co. run (red wagon)'),
(950090183,9,1,0,0,0,100,0,1000,1000,0,0,0,69,0,0,0,10,0,0,20,20899,60,0,0,0,0,0,'VMaNGOS generic_scripts 20899 - move to 10 yd from the exploded wagon'),
(950090183,9,2,0,0,0,20,0,4000,4000,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS generic_scripts 20899 - 20 % say (20900)'),
(950090183,9,3,0,1,0,100,0,20000,20000,0,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS generic_scripts 20899 - go home out of combat'),
(950090184,9,0,0,0,0,100,0,3000,3000,0,0,0,59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS generic_scripts 20899 - Venture Co. run (blue wagon)'),
(950090184,9,1,0,0,0,100,0,1000,1000,0,0,0,69,0,0,0,10,0,0,20,19547,60,0,0,0,0,0,'VMaNGOS generic_scripts 20899 - move to 10 yd from the exploded wagon'),
(950090184,9,2,0,0,0,20,0,4000,4000,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS generic_scripts 20899 - 20 % say (20900)'),
(950090184,9,3,0,1,0,100,0,20000,20000,0,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'VMaNGOS generic_scripts 20899 - go home out of combat');
