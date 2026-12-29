-- Classic 1.60: Blackhand Summoner 9818 (Upper Blackrock Spire) summons as on live. EG Link combat logs (the players' game
-- caches, CC BY 4.0), 115 kills: Summon Blackhand Veteran 15792 57 casts, Summon Blackhand Dreadweaver 15794 55 casts, never
-- the dummy 16134. Ours (VMaNGOS EventAI import) picked one of two action lists, but only 981800 was imported: half the time
-- nothing, else the dummy plus a Veteran, so the Dreadweaver never came. Now each list says its own summon text (group 0
-- Veteran, group 1 Dreadweaver) and casts its spell; cMaNGOS classic-db 3df0bc0 made the same change (facts only, credit
-- cMaNGOS).
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (981800,981801) AND `source_type` = 9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(981800,9,0,0,0,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Blackhand Summoner - Say Veteran summon text'),
(981800,9,1,0,0,0,100,0,0,0,0,0,0,11,15792,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Blackhand Summoner - Cast Summon Blackhand Veteran'),
(981801,9,0,0,0,0,100,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Blackhand Summoner - Say Dreadweaver summon text'),
(981801,9,1,0,0,0,100,0,0,0,0,0,0,11,15794,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Blackhand Summoner - Cast Summon Blackhand Dreadweaver');
