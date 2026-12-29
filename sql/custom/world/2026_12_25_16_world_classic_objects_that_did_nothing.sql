-- Objects and quest-item spells that did nothing, from the VMaNGOS conversion (checked against VMaNGOS world + scripts):
-- * Stratholme Supply Crate 176304 (80 spawns): VMaNGOS go_supply_crate (1-4 Plagued Rats, Insects or Maggots jump out). Our
--   script classic_go_supply_crate sat on the unspawned copies 176307-176309 only; the spawned crate had none.
-- * Stratholme Blacksmithing Plans 176325 / 176327: VMaNGOS gameobject_scripts 42888 / 42959 bring out the Crimson
--   Hammersmith / Black Guard Swordsmith when the plans are opened. Those two scripts were never converted.
-- * The Altar of Fire 3525 (Stonetalon, The Demon Seed): VMaNGOS event 510 sets off the Demon Seed 3524 when the altar is used.
-- * Spells that pick a nearby object or creature by entry had no target list here (VMaNGOS spell_script_target), so they took
--   the nearest object of any kind: Collectronic Module on the Rookery Eggs (Egg Collection), Scroll of Celebras on the book,
--   Zum'rah raising the Zul'Farrak graves, Break Samophlange, Nathanos's Blighthound Call and Summon Conquered Soul.
UPDATE `gameobject_template` SET `ScriptName` = 'classic_go_supply_crate', `AIName` = '' WHERE `entry` = 176304;

UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI' WHERE `entry` IN (176325, 176327, 3525) AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `source_type` = 1 AND `entryorguid` IN (-30042888, -30042959, 3525);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-30042888,1,0,0,'',70,0,100,0,2,0,0,0,0,'',67,1,2000,2000,0,0,100,0,'',1,0,0,0,0,'',0,0,0,0,'VMaNGOS gameobject_scripts 42888: Blacksmithing Plans (Stratholme) opened - 2 s'),
(-30042888,1,1,0,'',59,0,100,0,1,0,0,0,0,'',12,11120,1,300000,0,0,0,0,'',8,0,0,0,0,'',3586.99,-2994.21,125.072,0.87,'VMaNGOS gameobject_scripts 42888: Blacksmithing Plans (Stratholme) - Crimson Hammersmith'),
(-30042959,1,0,0,'',70,0,100,0,2,0,0,0,0,'',12,11121,1,300000,0,0,0,0,'',8,0,0,0,0,'',3816.41,-3691.12,114.387,0.87,'VMaNGOS gameobject_scripts 42959: Blacksmithing Plans (Stratholme) opened - Black Guard Swordsmith'),
(3525,1,0,0,'',71,0,100,0,510,0,0,0,0,'',9,0,0,0,0,0,0,0,'',15,3524,30,0,0,'',0,0,0,0,'The Altar of Fire - On Event 510 - Activate The Demon Seed (VMaNGOS event_scripts 510)');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (15958, 21950, 10731, 13727, 19033, 19096);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,15958,0,0,31,0,5,175124,0,'',0,0,0,'','Collect Rookery Egg targets Rookery Egg (VMaNGOS spell_script_target)'),
(13,1,21950,0,0,31,0,5,178965,0,'',0,0,0,'','Recite Words of Celebras targets Incantation of Celebras (VMaNGOS spell_script_target)'),
(13,3,10731,0,0,31,0,5,128403,0,'',0,0,0,'','Awaken Zul''Farrak Zombie targets Shallow Grave (VMaNGOS spell_script_target)'),
(13,1,13727,0,0,31,0,5,162024,0,'',0,0,0,'','Break Samophlange targets Samophlange (VMaNGOS spell_script_target)'),
(13,1,19033,0,0,31,0,3,11885,0,'',0,0,0,'','Blighthound Call targets Blighthound (VMaNGOS spell_script_target)'),
(13,1,19096,0,0,31,0,5,177604,0,'',0,0,0,'','Summon Conquered Soul targets Pile of Bones (VMaNGOS spell_script_target)');
