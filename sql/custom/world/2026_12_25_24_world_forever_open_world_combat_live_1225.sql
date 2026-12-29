-- Open-world creature fights matched to live (levels 1-30 first, plus a classic-wide flee emote fix).
-- Source: live data 1-16 Dec 2026 (casts per fight, cast gaps, monster emotes per creature),
-- cross-checked with EG Link combat logs (Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0)
-- and the vanilla creature scripts in VMaNGOS (GPL-2) and cMaNGOS classic-db (GPL-3, facts only).
-- Safe to run more than once.

-- 1) Flee emote. Every live flee shows "%s attempts to run away in fear!" (BroadcastText 1150), and the VMaNGOS core
--    sends that emote from both DoFlee and DoFleeToGetAssistance. Our VMaNGOS EventAI import turned those flees into
--    SMART_ACTION_FLEE_FOR_ASSIST with withEmote 0, so all 1,538 of them ran away silently. Dar'Khan's Lieutenant
--    8898 already says the line through creature_text group 0 on the same event and is left alone.
UPDATE `smart_scripts` SET `action_param1`=1
WHERE `action_type`=25 AND `action_param1`=0 AND `source_type`=0 AND `comment` LIKE 'VMaNGOS EventAI%' AND `entryorguid`<>8898;

-- 2) Kobold Vermin 6: live flees (4 flee emotes, 60 fights seen); ours never fled. 15 % as the other vanilla kobolds (INFERRED).
DELETE FROM `smart_scripts` WHERE `entryorguid`=6 AND `source_type`=0 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,
`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,
`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(6,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Kobold Vermin - Between 0-15% Health - Flee For Assist (live)');

-- 3) Defias Smuggler 95: live uses Backstab 53 (the only Backstab id seen in 23 fights); our 7159 was never cast.
UPDATE `smart_scripts` SET `action_param1`=53 WHERE `entryorguid`=95 AND `source_type`=0 AND `id`=2 AND `action_param1`=7159;

-- 4) Blackrock Shadowcaster 436: live casts Shadow Word: Pain 970 (27 casts in 15 fights); our stand-in 11639 never shows.
UPDATE `smart_scripts` SET `action_param1`=970 WHERE `entryorguid`=436 AND `source_type`=0 AND `id`=3 AND `action_param1`=11639;

-- 5) Harvest Watcher 114: no Wide Slash 7342 in 39 live fights (its first cast would land in most of them); vanilla scripts have
--    no ability for it either. Melee only, as live.
DELETE FROM `smart_scripts` WHERE `entryorguid`=114 AND `source_type`=0 AND `id`=0 AND `action_param1`=7342;
UPDATE `creature_template` SET `AIName`='' WHERE `entry`=114 AND `AIName`='SmartAI'
AND NOT EXISTS (SELECT 1 FROM (SELECT `entryorguid` FROM `smart_scripts` WHERE `entryorguid`=114 AND `source_type`=0) AS `s`);
