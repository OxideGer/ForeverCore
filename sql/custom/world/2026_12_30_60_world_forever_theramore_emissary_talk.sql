-- Theramore Emissary 268047 (Stormwind): plays the talk emote (1) every 6 seconds, as on live. Live: emote 1 every 6 s in 98 of
-- 120 sightings over 8 live captures (25 Dec count). Ours had no script, so the emissaries stood still. Safe to run again.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=268047 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=268047;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`) VALUES
(268047,0,0,0,1,0,100,0,1000,6000,6000,6000,5,1,0,0,1,'Theramore Emissary - OOC - Play Emote Talk every 6 s (live)');
