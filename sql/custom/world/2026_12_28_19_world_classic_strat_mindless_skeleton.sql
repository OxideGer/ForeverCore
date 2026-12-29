-- Classic 1.60 (WoW Forever): Stratholme, Baron Rivendare's Mindless Skeletons (11197) answer his Death Pact again. Their
-- script name pointed at the stock npc_summoned_skeleton, which only loads under the stock Stratholme instance script (ours
-- is classic_instance_stratholme), so they ran the default AI: Death Pact (17473 -> 17471 on the skeletons, condition already
-- in place) hit them and nothing happened. As in VMaNGOS (EventAI 1119701/1119702): hit by Death Pact, the skeleton casts
-- 17472 on itself (the heal for the Baron), and a dead skeleton goes at once. Safe to run again.
UPDATE `creature_template` SET `ScriptName`='', `AIName`='SmartAI' WHERE `entry`=11197;
DELETE FROM `smart_scripts` WHERE `entryorguid`=11197 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11197,0,0,0,8,0,100,0,17471,0,0,0,0,11,17472,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mindless Skeleton - On Death Pact hit - Cast Death Pact on self (VMaNGOS)'),
(11197,0,1,0,6,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mindless Skeleton - On death - Despawn (VMaNGOS)');
