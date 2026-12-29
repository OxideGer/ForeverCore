-- Stranglethorn Vale, Gurubashi Arena Booty Run (game event 16, every 3 hours): nothing happened. The arena chest (Arena Treasure
-- Chest 179697, spawn 30012029) is a despawned spawn (spawntimesecs -10800) that nothing ever spawned, and Short John Mithril
-- (14508) never left his spot: the VMaNGOS port kept his waypoint scripts but not the start (VMaNGOS game_event_creature_data
-- spell 33013 -> event script 9530: zone yell, gossip and quest flags off, start the path) or the chest spawn at the arena floor
-- (creature_movement_scripts 1450816: spawn gameobject 12029 for 10800 s), and his "Let the Bloodletting Begin!" line had no
-- talker (target 7 = action invoker; a waypoint has none).
-- Here:
--  * The chest belongs to event 16, so the event spawns it on the arena floor whether or not anyone is near (a script on Short
--    John only runs while his grid is loaded). spawntimesecs 10800: once looted it stays gone for the rest of that run (the run
--    is 120 min); the event end clears the respawn time, so the next run brings a fresh chest.
--  * Short John, on event 16 start (when his grid is loaded): zone yell, gossip + quest giver flags off, walk his path (810145080,
--    the VMaNGOS 1.12 path already in the DB). At point 14 he yells "Let the Bloodletting Begin!" (now said by him); at point 31
--    (home) the flags come back (unchanged rows).
-- Safe to run again.
UPDATE `gameobject` SET `spawntimesecs`=10800 WHERE `guid`=30012029 AND `id`=179697;
DELETE FROM `game_event_gameobject` WHERE `guid`=30012029;
INSERT INTO `game_event_gameobject` (`eventEntry`,`guid`) VALUES (16,30012029);

UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950000960 AND `source_type`=9 AND `id`=1 AND `action_type`=1;

DELETE FROM `smart_scripts` WHERE `entryorguid`=14508 AND `source_type`=0 AND `id` IN (2,3,4);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(14508,0,2,3,'',68,0,100,0,16,0,0,0,0,'',1,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Short John Mithril - On game event 16 (Booty Run) start - Zone yell the chest'),
(14508,0,3,4,'',61,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Short John Mithril - Linked - Remove gossip and quest giver flags'),
(14508,0,4,0,'',61,0,100,0,0,0,0,0,0,'',53,0,810145080,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Short John Mithril - Linked - Walk to the arena floor and back');
