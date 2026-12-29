-- Hyjal Summit, Tracker Stillwind (250074): Multi-Shot 1288961 timers from DBM-Vanilla 4e8e90068 (facts only). The first comes
-- 7.2-11.0 s after the pull, the second 20.6-20.7 s after that, then the next pair 70.8-71.6 s later: a 92.3 s cycle of two.
-- Two rows (21 and 23), each repeating every 92.3 s; row 23 starts 20.65 s after row 21's window (27.85-31.65 s). Replaces the
-- INFERRED 15-20 s / 30-35 s row 21 (2026_12_13_81). Pierce Armor (20) and Serrated Barb (22) keep their timers: DBM gives none.
-- Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250074 AND `id` IN (21,23);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(250074,0,21,0,'',0,0,100,0,7200,11000,92300,92300,0,'',11,1288961,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Multi-Shot, first of the pair (DBM 7.2-11.0 s, 92.3 s cycle)'),
(250074,0,23,0,'',0,0,100,0,27850,31650,92300,92300,0,'',11,1288961,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Multi-Shot, second of the pair (DBM +20.65 s, 92.3 s cycle)');
