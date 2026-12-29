-- Lunar Festival: Honored Heroes and Honored Ancestors (event 7) answer players' emotes again.
-- Call to Arms emissaries play their idle talk and laugh/cry emotes, and Greatfather Winter's Helper (gifts, event 21) calls out every 10 minutes.
-- Source: VMaNGOS creature_ai_events / creature_ai_scripts (GPL), ported to SmartAI. Defilers Emissary 14990 keeps its own SmartAI.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (15113,15115,14991,15102,15103,15745) AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (15113,15115,14991,15102,15103,15745);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`) VALUES
(15113,0,0,0,22,0,100,0,4,0,0,0,5,1,0,0,1,'Honored Hero - On Received Emote 4 - Play Emote 1'),
(15113,0,1,0,22,0,100,0,5,0,0,0,5,2,0,0,1,'Honored Hero - On Received Emote 5 - Play Emote 2'),
(15113,0,2,0,22,0,100,0,17,0,0,0,5,2,0,0,1,'Honored Hero - On Received Emote 17 - Play Emote 2'),
(15113,0,3,0,22,0,100,0,19,0,0,0,5,3,0,0,1,'Honored Hero - On Received Emote 19 - Play Emote 3'),
(15113,0,4,0,22,0,100,0,21,0,0,0,5,4,0,0,1,'Honored Hero - On Received Emote 21 - Play Emote 4'),
(15113,0,5,0,22,0,100,0,33,0,0,0,5,2,0,0,1,'Honored Hero - On Received Emote 33 - Play Emote 2'),
(15113,0,6,0,22,0,100,0,35,0,0,0,5,2,0,0,1,'Honored Hero - On Received Emote 35 - Play Emote 2'),
(15113,0,7,0,22,0,100,0,48,0,0,0,5,3,0,0,1,'Honored Hero - On Received Emote 48 - Play Emote 3'),
(15113,0,8,0,22,0,100,0,55,0,0,0,5,3,0,0,1,'Honored Hero - On Received Emote 55 - Play Emote 3'),
(15113,0,9,0,22,0,100,0,59,0,0,0,5,2,0,0,1,'Honored Hero - On Received Emote 59 - Play Emote 2'),
(15113,0,10,0,22,0,100,0,72,0,0,0,5,25,0,0,1,'Honored Hero - On Received Emote 72 - Play Emote 25'),
(15113,0,11,0,22,0,100,0,78,0,0,0,5,66,0,0,1,'Honored Hero - On Received Emote 78 - Play Emote 66'),
(15113,0,12,0,22,0,100,0,101,0,0,0,5,3,0,0,1,'Honored Hero - On Received Emote 101 - Play Emote 3'),
(15113,0,13,0,22,0,100,0,110,0,0,0,5,1,0,0,1,'Honored Hero - On Received Emote 110 - Play Emote 1'),
(15115,0,0,0,22,0,100,0,4,0,0,0,5,1,0,0,1,'Honored Ancestor - On Received Emote 4 - Play Emote 1'),
(15115,0,1,0,22,0,100,0,5,0,0,0,5,2,0,0,1,'Honored Ancestor - On Received Emote 5 - Play Emote 2'),
(15115,0,2,0,22,0,100,0,17,0,0,0,5,2,0,0,1,'Honored Ancestor - On Received Emote 17 - Play Emote 2'),
(15115,0,3,0,22,0,100,0,19,0,0,0,5,3,0,0,1,'Honored Ancestor - On Received Emote 19 - Play Emote 3'),
(15115,0,4,0,22,0,100,0,21,0,0,0,5,4,0,0,1,'Honored Ancestor - On Received Emote 21 - Play Emote 4'),
(15115,0,5,0,22,0,100,0,33,0,0,0,5,2,0,0,1,'Honored Ancestor - On Received Emote 33 - Play Emote 2'),
(15115,0,6,0,22,0,100,0,35,0,0,0,5,2,0,0,1,'Honored Ancestor - On Received Emote 35 - Play Emote 2'),
(15115,0,7,0,22,0,100,0,48,0,0,0,5,3,0,0,1,'Honored Ancestor - On Received Emote 48 - Play Emote 3'),
(15115,0,8,0,22,0,100,0,55,0,0,0,5,3,0,0,1,'Honored Ancestor - On Received Emote 55 - Play Emote 3'),
(15115,0,9,0,22,0,100,0,59,0,0,0,5,2,0,0,1,'Honored Ancestor - On Received Emote 59 - Play Emote 2'),
(15115,0,10,0,22,0,100,0,72,0,0,0,5,25,0,0,1,'Honored Ancestor - On Received Emote 72 - Play Emote 25'),
(15115,0,11,0,22,0,100,0,78,0,0,0,5,66,0,0,1,'Honored Ancestor - On Received Emote 78 - Play Emote 66'),
(15115,0,12,0,22,0,100,0,101,0,0,0,5,3,0,0,1,'Honored Ancestor - On Received Emote 101 - Play Emote 3'),
(15115,0,13,0,22,0,100,0,110,0,0,0,5,1,0,0,1,'Honored Ancestor - On Received Emote 110 - Play Emote 1'),
(14991,0,0,0,1,0,100,0,5000,25000,10000,30000,5,1,0,0,1,'League of Arathor Emissary - OOC - Play Emote Talk'),
(14991,0,1,0,1,0,100,0,10000,90000,20000,70000,10,11,18,0,1,'League of Arathor Emissary - OOC - Play Random Emote Laugh or Cry'),
(15102,0,0,0,1,0,100,0,5000,25000,10000,30000,5,1,0,0,1,'Silverwing Emissary - OOC - Play Emote Talk'),
(15102,0,1,0,1,0,100,0,10000,90000,20000,70000,10,11,18,0,1,'Silverwing Emissary - OOC - Play Random Emote Laugh or Cry'),
(15103,0,0,0,1,0,100,0,5000,25000,10000,30000,5,1,0,0,1,'Stormpike Emissary - OOC - Play Emote Talk'),
(15103,0,1,0,1,0,100,0,10000,90000,20000,70000,10,11,18,0,1,'Stormpike Emissary - OOC - Play Random Emote Laugh or Cry'),
(15745,0,0,0,1,0,100,0,0,0,600000,600000,1,0,0,0,1,'Greatfather Winter''s Helper - OOC - Yell Line 0');
DELETE FROM `creature_text` WHERE `CreatureID`=15745;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(15745,0,0,'Presents for everyone! Father Winter''s put gifts under the tree for all.',14,0,100,0,0,0,11430,0,'Greatfather Winter''s Helper - OOC yell');
