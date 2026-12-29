-- Open-world creature fights matched to live, levels 51-60.
-- Source: live data 1-16 Dec 2026 (casts per fight, first-cast time, gaps between casts). Timers are the live
-- middle half of first casts; repeats from the few live gaps over 3 s (rough, INFERRED where noted). Safe to run more than once.

-- Legashi Satyr 6200: live casts Strike 13584 (20 casts in 24 fights, first at 10-12 s); ours never did. Repeat INFERRED.
-- Rock Stalker 11739: live casts Poison 744 (17 casts in 22 fights, first at 6-12 s, gaps 6.5-10 s); ours never did.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND ((`entryorguid`=6200 AND `id`=1) OR (`entryorguid`=11739 AND `id`=1));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,
`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,
`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(6200,0,1,0,0,0,100,0,10000,12500,8000,12000,0,11,13584,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Legashi Satyr - In Combat - Cast ''Strike'' (live)'),
(11739,0,1,0,0,0,100,0,6000,12000,6500,10000,0,11,744,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Rock Stalker - In Combat - Cast ''Poison'' (live)');

-- Stonelash Pincer 11736: Tendon Rip on the pull; live first at 8-13 s (9 fights with a cast).
UPDATE `smart_scripts` SET `event_param1`=8000,`event_param2`=13000 WHERE `entryorguid`=11736 AND `source_type`=0 AND `id`=1 AND `action_param1`=3604;
