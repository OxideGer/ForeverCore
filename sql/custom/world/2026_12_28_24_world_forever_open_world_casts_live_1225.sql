-- Open world casts vs live (12-25 part 4). Source: spell casts of creatures in 35 live captures.
-- Syndicate Thief 2241: live casts Poison 744 in 10 of 17 fights (first 0.9-16 s, about once a fight); ours never.
DELETE FROM `smart_scripts` WHERE `entryorguid`=2241 AND `source_type`=0 AND `id`=4;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2241,0,4,0,'',0,0,100,0,1000,15000,18000,28000,0,'',11,744,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Syndicate Thief - In Combat - Cast Poison (live; repeat INFERRED from fight lengths)');
-- Blackrock Shadowcaster 436: live Shadow Bolt 9613 every 7.3 s (median of 35 gaps); ours chain-cast every 2 s.
UPDATE `smart_scripts` SET `event_param3`=6000,`event_param4`=8000,`comment`='Blackrock Shadowcaster - In Combat - Cast Shadow Bolt (live gap 7.3 s)' WHERE `entryorguid`=436 AND `source_type`=0 AND `id`=6 AND `action_param1`=9613;
