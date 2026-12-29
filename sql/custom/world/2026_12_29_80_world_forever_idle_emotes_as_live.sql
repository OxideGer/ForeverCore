-- Idle one-shot emotes as live (12-25 live captures, SMSG_EMOTE without a chat line from the same creature within 1.5 s).
-- Only creatures that play the emote over and over in 5 or more sessions (Cady, Smuggler) or at the same spot every time
-- (Twilight Grunts at their camp's training spot), and where we have no emote source of our own. A spawn's own rows
-- replace the entry's rows, so the Grunts' combat rows are copied.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (260569,269695) AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (269695,-48165179,-48110044,-48110036);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES
(269695,0,0,0,1,0,100,0,3600,4900,3600,4900,5,1076,1,'Cady Lloydriel - out of combat - emote 1076 (live: every 3.6-4.9 s, 8 of 8, 6 sessions)'),
(-48165179,0,0,0,1,0,100,0,2400,3700,2400,4900,5,1,1,'Shady Smuggler at -8133 -5768 - out of combat - talk (live: every 2.4-4.9 s, 10 of 10, 5 sessions)'),
(-48110044,0,0,0,0,0,100,0,3000,5000,7000,10000,11,15572,2,'Twilight Grunt - Sunder Armor on victim (copy of the entry row)'),
(-48110044,0,1,0,0,0,100,0,8000,12000,18000,24000,11,1307067,1,'Twilight Grunt - Bladestorm (copy of the entry row)'),
(-48110044,0,2,0,1,0,100,0,1200,3600,1200,3600,5,36,1,'Twilight Grunt at the camp training spot - out of combat - weapon swing (live: every 1.2-3.6 s, 10 of 10, 3 sessions)'),
(-48110036,0,0,0,0,0,100,0,3000,5000,7000,10000,11,15572,2,'Twilight Grunt - Sunder Armor on victim (copy of the entry row)'),
(-48110036,0,1,0,0,0,100,0,8000,12000,18000,24000,11,1307067,1,'Twilight Grunt - Bladestorm (copy of the entry row)'),
(-48110036,0,2,0,1,0,100,0,1200,3600,1200,3600,5,36,1,'Twilight Grunt at the camp training spot - out of combat - weapon swing (live: every 1.2-3.6 s, 5 of 5, 3 sessions)');
