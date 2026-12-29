-- SmartAI rows that could never fire (their phase was never set) or that ran on the wrong creature, from the VMaNGOS conversion:
-- * Private Thorsen 738 (Stranglethorn): VMaNGOS map event 738 sets his phase once Kurzen's Agents die (generic_scripts 73801);
--   the agents' death already sends him data 1 1, nothing listened. Now that data sets the phase, so his OOC row (restore
--   faction, quest giver flag back) runs again after the ambush.
-- * Wolf Master Nandos 3927 (Shadowfang Keep): VMaNGOS raises his phase for each pack member that dies (event "group member
--   died"); the instance script now sends data 1 1 for each, and this row raises the phase. After all four he speaks and comes out.
-- * Baron Rivendare 10440 (Stratholme) with the Aurius event on: the converted list for Aurius (VMaNGOS generic_scripts 10917,
--   run on Aurius 53297) ran on the Baron himself, 10 s into the fight: faction 250, walk off. It now runs on Aurius, as in
--   VMaNGOS: teleport to the Baron's room, yell, walk in, fight beside the players.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 738 AND `source_type` = 0 AND `id` = 12;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 3927 AND `source_type` = 0 AND `id` = 12;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(738,0,12,0,'',38,0,100,0,1,1,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Private Thorsen - On Data Set 1 1 (Kurzen''s Agent died) - Set Phase 2 (VMaNGOS generic_scripts 73801)'),
(3927,0,12,0,'',38,0,100,0,1,1,0,0,0,'',23,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Wolf Master Nandos - On Data Set 1 1 (pack member died) - Increment Phase (VMaNGOS EventAI 392707)');

UPDATE `smart_scripts` SET `target_type` = 10, `target_param1` = 20053297, `target_param2` = 10917,
  `comment` = 'Baron Rivendare - On Aggro - Aurius runs his entry (VMaNGOS EventAI 1044001, generic_scripts 10917 on Aurius 53297)'
WHERE `entryorguid` = 10440 AND `source_type` = 0 AND `id` = 0 AND `action_type` = 80 AND `action_param1` = 950001266;

DELETE FROM `smart_scripts` WHERE `entryorguid` = 950001266 AND `source_type` = 9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950001266,9,0,0,'',0,0,100,0,10000,10000,0,0,0,'',2,250,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Aurius - Set Faction 250 (VMaNGOS generic_scripts 10917)'),
(950001266,9,1,0,'',0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Aurius - Remove Gossip and Quest Giver Flags (VMaNGOS generic_scripts 10917)'),
(950001266,9,2,0,'',0,0,100,0,0,0,0,0,0,'',90,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Aurius - Stand Up (VMaNGOS generic_scripts 10917)'),
(950001266,9,3,0,'',0,0,100,0,1000,1000,0,0,0,'',62,329,0,0,0,0,0,0,'',1,0,0,0,0,'',4032.73,-3366.51,115.063,5.42797,'Aurius - Teleport in front of Baron Rivendare''s room (VMaNGOS generic_scripts 10917)'),
(950001266,9,4,0,'',0,0,100,0,1000,1000,0,0,0,'',1,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Aurius - Yell (VMaNGOS generic_scripts 10917)'),
(950001266,9,5,0,'',0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,0,'',8,0,0,0,0,'',4031,-3346.89,115.107,0,'Aurius - Move into the room (VMaNGOS generic_scripts 10917)'),
(950001266,9,6,0,'',0,0,100,0,0,0,0,0,0,'',101,0,0,0,0,0,0,0,'',8,0,0,0,0,'',4033.1,-3349.29,115.107,6,'Aurius - Set Home Position (VMaNGOS generic_scripts 10917)'),
(950001266,9,7,0,'',0,0,100,0,3000,3000,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Aurius - Set Phase 2 (VMaNGOS phase 1) (VMaNGOS generic_scripts 10917)');

DELETE FROM `creature_text` WHERE `CreatureID` = 10917 AND `GroupID` = 2;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(10917,2,0,'Rivendare!  I come for you!',14,0,100,0,0,0,0,6236,0,'Aurius - yell on entering the Baron''s room (VMaNGOS broadcast_text 6236)');
