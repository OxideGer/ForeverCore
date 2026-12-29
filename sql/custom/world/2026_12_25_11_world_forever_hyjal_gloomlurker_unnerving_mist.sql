-- Hyjal Summit, Old Gloomlurker 250070: Unnerving Mist 1271816 (players see nothing more than 23 yd away until he dies; method.gg
-- Forever guide, facts only). Client spell: endless aura (mod visibility range 23), range anywhere, dropped on leaving the map.
-- Put on every player within 200 yd at the pull, taken off at his death and on a reset (INFERRED: pull timing and radius).
-- Guesses in RAID-GUESSES-1216.md ("12-25 Hyjal r77"). Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250070 AND `id` IN (32,33,34);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(250070,0,32,0,'',4,0,100,0,0,0,0,0,0,'',11,1271816,2,0,0,0,0,0,'',17,0,200,0,0,'',0,0,0,0,'Old Gloomlurker - Unnerving Mist on the raid at the pull (method.gg)'),
(250070,0,33,0,'',6,0,100,0,0,0,0,0,0,'',28,1271816,0,0,0,0,0,0,'',17,0,200,0,0,'',0,0,0,0,'Old Gloomlurker - Unnerving Mist gone when he dies'),
(250070,0,34,0,'',7,0,100,0,0,0,0,0,0,'',28,1271816,0,0,0,0,0,0,'',17,0,200,0,0,'',0,0,0,0,'Old Gloomlurker - Unnerving Mist gone on a reset');
