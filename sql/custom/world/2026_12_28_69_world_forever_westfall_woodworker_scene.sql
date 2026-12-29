-- Westfall Woodworker scene (Sentinel Hill lumber camp, guid 20045521), the woodworker's own steps, from VMaNGOS
-- creature_movement_scripts 4552101-4552106. The lumberjacks already send him to one of four woodpiles (lists 950000605/628/636/640).
-- Now he stops working when he leaves the bench, kneels at the pile and takes it, and back at the bench faces it, works again
-- and shows his text. Live captures: he walks to the same four piles and works (emote 69) at the bench, stops (0) at the pile.
-- A spawn's own rows replace the entry's rows, so the entry's aggro line is copied.
DELETE FROM `smart_scripts` WHERE `entryorguid`=-20045521 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid` BETWEEN 481980120 AND 481980123 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_o`,`comment`) VALUES
(-20045521,0,0,0,4,0,100,1,0,0,0,0,1,0,0,0,1,0,0,0,'Westfall Woodworker - on aggro - say line (as the entry\'s own row)'),
(-20045521,0,1,0,11,0,100,0,0,0,0,0,17,69,0,0,1,0,0,0,'Westfall Woodworker - on spawn - work'),
(-20045521,0,2,0,25,0,100,0,0,0,0,0,17,69,0,0,1,0,0,0,'Westfall Woodworker - on reset - work'),
(-20045521,0,3,0,40,0,100,0,1,0,0,0,17,0,0,0,1,0,0,0,'Westfall Woodworker - leaves the bench - stop working'),
(-20045521,0,4,5,40,0,100,0,3,0,0,0,66,0,0,0,8,0,0,0.925025,'Westfall Woodworker - back at the bench - face it'),
(-20045521,0,5,6,61,0,100,0,0,0,0,0,17,69,0,0,1,0,0,0,'Westfall Woodworker - back at the bench - work'),
(-20045521,0,6,0,61,0,100,0,0,0,0,0,1,1,0,0,1,0,0,0,'Westfall Woodworker - back at the bench - emote BT 2552'),
(-20045521,0,7,0,40,0,100,0,2,865521010,0,0,80,481980120,0,0,1,0,0,0,'Westfall Woodworker - at woodpile 1 - kneel and take it'),
(481980120,9,0,0,0,0,100,0,3000,3000,0,0,5,16,0,0,1,0,0,0,'Westfall Woodworker woodpile 1 - kneel'),
(481980120,9,1,0,0,0,100,0,2000,2000,0,0,41,0,0,0,14,30363463,105568,0,'Westfall Woodworker woodpile 1 - take the woodpile (it comes back on its respawn timer)'),
(-20045521,0,8,0,40,0,100,0,2,865521020,0,0,80,481980121,0,0,1,0,0,0,'Westfall Woodworker - at woodpile 2 - kneel and take it'),
(481980121,9,0,0,0,0,100,0,3000,3000,0,0,5,16,0,0,1,0,0,0,'Westfall Woodworker woodpile 2 - kneel'),
(481980121,9,1,0,0,0,100,0,2000,2000,0,0,41,0,0,0,14,30363457,105568,0,'Westfall Woodworker woodpile 2 - take the woodpile (it comes back on its respawn timer)'),
(-20045521,0,9,0,40,0,100,0,2,865521030,0,0,80,481980122,0,0,1,0,0,0,'Westfall Woodworker - at woodpile 3 - kneel and take it'),
(481980122,9,0,0,0,0,100,0,3000,3000,0,0,5,16,0,0,1,0,0,0,'Westfall Woodworker woodpile 3 - kneel'),
(481980122,9,1,0,0,0,100,0,2000,2000,0,0,41,0,0,0,14,30042789,105568,0,'Westfall Woodworker woodpile 3 - take the woodpile (it comes back on its respawn timer)'),
(-20045521,0,10,0,40,0,100,0,2,865521040,0,0,80,481980123,0,0,1,0,0,0,'Westfall Woodworker - at woodpile 4 - kneel and take it'),
(481980123,9,0,0,0,0,100,0,3000,3000,0,0,5,16,0,0,1,0,0,0,'Westfall Woodworker woodpile 4 - kneel'),
(481980123,9,1,0,0,0,100,0,2000,2000,0,0,41,0,0,0,14,30363458,105568,0,'Westfall Woodworker woodpile 4 - take the woodpile (it comes back on its respawn timer)');
DELETE FROM `creature_text` WHERE `CreatureID`=6670 AND `GroupID`=1;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(6670,1,0,'%s cuts and shapes the logs into smooth wooden planks.',16,0,100,0,0,0,0,2552,0,'Westfall Woodworker - back at the bench');
