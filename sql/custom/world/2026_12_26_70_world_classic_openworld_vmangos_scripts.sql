-- Open-world scripts vs VMaNGOS (12-25), all SQL.
-- 1) The Manor, Ravenholdt (6681): four rogue trainers had no <Take the letter> option. Every other rogue trainer has it
--    (menus 411/521/4502/...; kit manor-letter-1206). Same conditions and the same action list 950000290 (the player casts
--    Conjure Elegant Letter 21100 on itself). VMaNGOS gossip_menu_option 85/4, 4658/4, 5061/2 (script 16, condition 198).
-- 2) Lisan Pierce (1414) and Suzanne (1415), Stormwind Mage Quarter: they stood still and never spoke. VMaNGOS walks them
--    (creature_movement 86597 / 89294) and they talk at set points (creature_movement_scripts, broadcast texts 201-222).
-- 3) Timber Wolf (69, Elwynn): howls now and then out of combat (VMaNGOS creature_ai_events: 10% every 1-10 min, emote 15 + sound 1018).
-- 4) Giant Ashenvale Bear (3811): Growl of Fortitude 4148 once at 10% health (VMaNGOS creature_ai_events).

-- 1) rogue letter
DELETE FROM `gossip_menu_option` WHERE `MenuID`=85 AND `OptionID`=4;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(85,98000085,4,0,'<Take the letter>',8548,0,0,0,0,NULL,0,0,'',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=85 AND `SourceEntry`=4;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,85,4,0,0,2,0,17126,1,0,1,0,0,'','VMaNGOS gossip option 85/4 condition 198'),
(15,85,4,0,0,14,0,6681,0,0,0,0,0,'','VMaNGOS gossip option 85/4 condition 198'),
(15,85,4,0,0,15,0,8,0,0,0,0,0,'','VMaNGOS gossip option 85/4 condition 198'),
(15,85,4,0,0,27,0,24,3,0,0,0,0,'','VMaNGOS gossip option 85/4 condition 198');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2122 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=2122 AND `source_type`=0 AND `id` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2122,0,0,1,62,0,100,0,85,4,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'VMaNGOS gossip 85/4 close'),
(2122,0,1,0,61,0,100,0,0,0,0,0,0,80,950000290,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'VMaNGOS gossip 85/4 script 16 (player casts Conjure Elegant Letter)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2130 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=2130 AND `source_type`=0 AND `id` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2130,0,0,1,62,0,100,0,85,4,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'VMaNGOS gossip 85/4 close'),
(2130,0,1,0,61,0,100,0,0,0,0,0,0,80,950000290,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'VMaNGOS gossip 85/4 script 16 (player casts Conjure Elegant Letter)');
DELETE FROM `gossip_menu_option` WHERE `MenuID`=4658 AND `OptionID`=4;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(4658,98004658,4,0,'<Take the letter>',8548,0,0,0,0,NULL,0,0,'',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=4658 AND `SourceEntry`=4;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,4658,4,0,0,2,0,17126,1,0,1,0,0,'','VMaNGOS gossip option 4658/4 condition 198'),
(15,4658,4,0,0,14,0,6681,0,0,0,0,0,'','VMaNGOS gossip option 4658/4 condition 198'),
(15,4658,4,0,0,15,0,8,0,0,0,0,0,'','VMaNGOS gossip option 4658/4 condition 198'),
(15,4658,4,0,0,27,0,24,3,0,0,0,0,'','VMaNGOS gossip option 4658/4 condition 198');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1411 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=1411 AND `source_type`=0 AND `id` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1411,0,0,1,62,0,100,0,4658,4,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'VMaNGOS gossip 4658/4 close'),
(1411,0,1,0,61,0,100,0,0,0,0,0,0,80,950000290,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'VMaNGOS gossip 4658/4 script 16 (player casts Conjure Elegant Letter)');
DELETE FROM `gossip_menu_option` WHERE `MenuID`=5061 AND `OptionID`=3;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(5061,98005061,3,0,'<Take the letter>',8548,0,0,0,0,NULL,0,0,'',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=5061 AND `SourceEntry`=3;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,5061,3,0,0,2,0,17126,1,0,1,0,0,'','VMaNGOS gossip option 5061/3 condition 198'),
(15,5061,3,0,0,14,0,6681,0,0,0,0,0,'','VMaNGOS gossip option 5061/3 condition 198'),
(15,5061,3,0,0,15,0,8,0,0,0,0,0,'','VMaNGOS gossip option 5061/3 condition 198'),
(15,5061,3,0,0,27,0,24,3,0,0,0,0,'','VMaNGOS gossip option 5061/3 condition 198');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13283 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=13283 AND `source_type`=0 AND `id` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13283,0,0,1,62,0,100,0,5061,3,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'VMaNGOS gossip 5061/3 close'),
(13283,0,1,0,61,0,100,0,0,0,0,0,0,80,950000290,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'VMaNGOS gossip 5061/3 script 16 (player casts Conjure Elegant Letter)');

-- 2) Lisan Pierce + Suzanne
DELETE FROM `creature_text` WHERE `CreatureID`=1414;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(1414,0,0,'But isn''t that what caused the initial problems with Adept Syleria''s magical formulae?',12,7,100,1,0,0,0,214,0,'Lisan Pierce - VMaNGOS waypoint text'),
(1414,1,0,'I suppose that could work, if we had twenty people to cast it with.',12,7,100,1,0,0,0,217,0,'Lisan Pierce - VMaNGOS waypoint text'),
(1414,2,0,'But what if the resulting frequency shift were to send magical feedback up the flows?',12,7,100,1,0,0,0,210,0,'Lisan Pierce - VMaNGOS waypoint text'),
(1414,3,0,'When the positively aligned energies collide with the negatively charged energies, they don''t negate one another.',12,7,100,1,0,0,0,205,0,'Lisan Pierce - VMaNGOS waypoint text'),
(1414,4,0,'That will unbalance the magical focus, though, and cause a reverse vibration in the ether.',12,7,100,1,0,0,0,216,0,'Lisan Pierce - VMaNGOS waypoint text'),
(1414,5,0,'But wouldn''t that mean crossing the streams? Isn''t that really bad?',12,7,100,1,0,0,0,212,0,'Lisan Pierce - VMaNGOS waypoint text'),
(1414,6,0,'Why can''t we just shift the array to compensate for the variance in the flux?',12,7,100,1,0,0,0,208,0,'Lisan Pierce - VMaNGOS waypoint text'),
(1414,7,0,'I think not, I don''t need to be blown up again.',12,7,100,1,0,0,0,215,0,'Lisan Pierce - VMaNGOS waypoint text'),
(1414,8,0,'Maginor says that twisting alternating flows of positive energy actually creates a much more stable flow.',12,7,100,1,0,0,0,206,0,'Lisan Pierce - VMaNGOS waypoint text');
DELETE FROM `waypoint_path` WHERE `PathId`=800865970;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800865970,0,0,NULL,'Lisan Pierce - Stormwind Mage Quarter walk (VMaNGOS creature_movement 86597)');
DELETE FROM `waypoint_path_node` WHERE `PathId`=800865970;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800865970,1,-8975.26,860.002,106.358,6.15672,0),
(800865970,2,-8950.29,862.042,104.576,6.14643,0),
(800865970,3,-8929.01,858.659,100.036,6.06318,0),
(800865970,4,-8909.89,848.916,96.2762,5.79927,0),
(800865970,5,-8896.82,860.433,96.1521,0.722459,0),
(800865970,6,-8887.36,891.921,103.869,1.29816,0),
(800865970,7,-8894.03,910.64,110.661,2.04507,0),
(800865970,8,-8857.25,931.576,101.944,0.431076,0),
(800865970,9,-8836.72,936.324,105.443,0.841054,0),
(800865970,10,-8815.36,955.115,100.693,5.31074,0),
(800865970,11,-8783.91,916.226,100.077,5.47881,0),
(800865970,12,-8764.72,892.242,101.494,2.21025,0),
(800865970,13,-8751.26,890.919,101.865,6.27902,0),
(800865970,14,-8738.58,891.663,101.325,0.379897,0),
(800865970,15,-8726.12,879.505,102.654,5.51012,0),
(800865970,16,-8709.26,859.211,97.0057,5.43001,0),
(800865970,17,-8721.19,843.386,96.1527,4.06656,0),
(800865970,18,-8726.33,827.728,96.5466,4.49774,0),
(800865970,19,-8727.12,814.451,96.9661,4.82525,0),
(800865970,20,-8717.33,798.075,97.1475,5.16611,0),
(800865970,21,-8719.76,784.786,97.7426,4.53151,0),
(800865970,22,-8731.53,767.788,98.1284,4.09876,0),
(800865970,23,-8729.47,758.94,98.2792,4.9407,0),
(800865970,24,-8714.15,738.443,97.8075,5.36953,0),
(800865970,25,-8729.47,723.547,101.508,3.84586,0),
(800865970,26,-8744.08,711.138,98.1875,3.84586,0),
(800865970,27,-8738.08,699.93,98.7262,5.06794,0),
(800865970,28,-8753.48,687.732,100.555,3.79795,0),
(800865970,29,-8776.84,669.661,103.093,3.95817,0),
(800865970,30,-8763.81,652.955,103.615,5.37503,0),
(800865970,31,-8759.46,635.317,102.889,4.95405,0),
(800865970,32,-8760.36,622.86,100.564,4.63989,0),
(800865970,33,-8766.36,613.714,97.7477,4.07441,0),
(800865970,34,-8795.21,588.388,97.4252,3.81208,0),
(800865970,35,-8827.78,626.605,93.9602,2.27663,0),
(800865970,36,-8851.91,660.436,97.0639,2.07871,0),
(800865970,37,-8825.17,677.133,97.6734,0.558179,0),
(800865970,38,-8834.78,699.305,97.5989,2.03944,0),
(800865970,39,-8856.22,741.643,100.664,2.03944,0),
(800865970,40,-8871.07,761.216,96.7029,2.22322,0),
(800865970,41,-8879.21,754.841,96.2744,3.80345,0),
(800865970,42,-8895.35,774.144,90.8705,2.20123,0),
(800865970,43,-8909.05,790.751,87.4828,2.3214,0),
(800865970,44,-8927.56,775.959,87.4549,3.68407,0),
(800865970,45,-8944.56,771.765,90.3968,3.3165,0),
(800865970,46,-8967.04,772.565,95.0881,3.10601,0),
(800865970,47,-8982.78,787.624,98.941,2.3968,0),
(800865970,48,-8989.34,799.274,101.956,2.05829,0),
(800865970,49,-8994.48,828.092,105.173,1.74727,0),
(800865970,50,-8990.53,848.525,105.775,1.37971,0),
(800865970,51,-8989.59,858.133,105.775,3.46022,12001),
(800865970,52,-8989.59,858.133,105.775,3.46022,12000),
(800865970,53,-8989.59,858.133,105.775,3.46022,12000),
(800865970,54,-8989.59,858.133,105.775,3.46022,12000),
(800865970,55,-8989.59,858.133,105.775,3.46022,12000),
(800865970,56,-8989.59,858.133,105.775,3.46022,12000),
(800865970,57,-8989.59,858.133,105.775,3.46022,12000),
(800865970,58,-8989.59,858.133,105.775,3.46022,12000),
(800865970,59,-8989.59,858.133,105.775,3.46022,12000),
(800865970,60,-8989.59,858.133,105.775,3.46022,12000),
(800865970,61,-8989.59,858.133,105.775,3.46022,12000);
UPDATE `creature` SET `MovementType`=2, `wander_distance`=0 WHERE `guid`=20086597 AND `id`=1414;
DELETE FROM `creature_addon` WHERE `guid`=20086597;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20086597,800865970,0,0,0,0,1,0,0,0,0,0,0,'');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1414 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=1414 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1414,0,0,0,40,0,100,0,3,800865970,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 3 - say'),
(1414,0,1,0,40,0,100,0,8,800865970,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 8 - say'),
(1414,0,2,0,40,0,100,0,9,800865970,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 9 - say'),
(1414,0,3,0,40,0,100,0,17,800865970,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 17 - say'),
(1414,0,4,0,40,0,100,0,27,800865970,0,0,0,1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 27 - say'),
(1414,0,5,0,40,0,100,0,30,800865970,0,0,0,1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 30 - say'),
(1414,0,6,0,40,0,100,0,33,800865970,0,0,0,1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 33 - say'),
(1414,0,7,0,40,0,100,0,38,800865970,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 38 - say'),
(1414,0,8,0,40,0,100,0,44,800865970,0,0,0,1,7,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 44 - say'),
(1414,0,9,0,40,0,100,0,49,800865970,0,0,0,1,8,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 49 - say'),
(1414,0,10,0,40,0,100,0,51,800865970,0,0,0,1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 51 - say'),
(1414,0,11,0,40,0,100,0,54,800865970,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Lisan Pierce - waypoint 54 - say');
DELETE FROM `creature_text` WHERE `CreatureID`=1415;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(1415,0,0,'If we reverse the Essence flows perhaps we can alter the polarity.',12,7,100,1,0,0,0,201,0,'Suzanne - VMaNGOS waypoint text'),
(1415,1,0,'What if we used three focuses in Tyrean pattern? That should solve it.',12,7,100,1,0,0,0,218,0,'Suzanne - VMaNGOS waypoint text'),
(1415,2,0,'Wow, all of this for a love potion. Hope he''s worth it.',12,7,100,1,0,0,0,222,0,'Suzanne - VMaNGOS waypoint text'),
(1415,3,0,'If we use the appropriate sequence we should be ok. Will just take some serious studying before we start.',12,7,100,1,0,0,0,221,0,'Suzanne - VMaNGOS waypoint text'),
(1415,4,0,'The portal will shift slightly, at this point if you cast a binding cantrip you will solidify it in place.',12,7,100,1,0,0,0,204,0,'Suzanne - VMaNGOS waypoint text'),
(1415,5,0,'But if we stabilize it with an anchor thread at the appropriate energy crux then it should work.',12,7,100,1,0,0,0,219,0,'Suzanne - VMaNGOS waypoint text');
DELETE FROM `waypoint_path` WHERE `PathId`=800892940;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (800892940,0,0,NULL,'Suzanne - Stormwind Mage Quarter walk (VMaNGOS creature_movement 89294)');
DELETE FROM `waypoint_path_node` WHERE `PathId`=800892940;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800892940,1,-8956.38,861.962,105.201,0.110455,500),
(800892940,2,-8945.17,862.019,104.05,6.02607,0),
(800892940,3,-8925.79,858.199,99.2198,6.06613,500),
(800892940,4,-8912.87,848.903,96.4137,5.47629,0),
(800892940,5,-8904.6,856.226,96.3149,0.789039,0),
(800892940,6,-8893.63,881.175,100.8,1.15661,0),
(800892940,7,-8889.35,894.514,105.074,1.26028,0),
(800892940,8,-8895.76,909.735,110.41,1.7433,0),
(800892940,9,-8881.16,917.464,108.569,0.48666,0),
(800892940,10,-8855.62,929.2,102.057,0.408906,750),
(800892940,11,-8838.79,937.589,105.393,0.462313,0),
(800892940,12,-8818.39,950.638,100.944,0.569127,0),
(800892940,13,-8813.44,948.407,101.241,5.85957,0),
(800892940,14,-8790.02,918.575,100.13,5.36477,500),
(800892940,15,-8780.95,911.527,100.098,5.62238,0),
(800892940,16,-8776.72,908.304,100.306,5.45985,0),
(800892940,17,-8768.57,899.51,101.003,5.45985,0),
(800892940,18,-8754.96,892.891,101.829,5.83056,0),
(800892940,19,-8739.95,892.369,101.381,6.24839,1000),
(800892940,20,-8727.09,878.714,102.682,5.34832,0),
(800892940,21,-8712.33,858.722,96.9426,5.34832,2500),
(800892940,22,-8715.64,849.853,96.6736,4.35558,0),
(800892940,23,-8726.43,830.74,96.293,4.1985,0),
(800892940,24,-8727.04,817.252,97.0184,4.6666,0),
(800892940,25,-8717.11,800.258,97.3272,5.24151,0),
(800892940,26,-8721.28,784.526,97.6994,4.45297,1000),
(800892940,27,-8730.32,768.756,98.1806,4.19221,0),
(800892940,28,-8729.4,760.346,98.2891,4.82053,0),
(800892940,29,-8717.1,741.411,97.7749,5.28863,2000),
(800892940,30,-8721.98,730.467,99.2931,4.29275,0),
(800892940,31,-8742.67,713.736,98.364,3.82151,0),
(800892940,32,-8737.66,700.654,98.7073,5.07815,1000),
(800892940,33,-8774.45,671.1,103.093,3.81837,1000),
(800892940,34,-8761.09,647.92,103.892,5.23522,500),
(800892940,35,-8758.25,631.654,102.552,4.84095,0),
(800892940,36,-8761.26,619.277,99.6415,4.47339,0),
(800892940,37,-8791.15,591.401,97.5752,3.89219,1000),
(800892940,38,-8798.49,594.099,97.4966,2.78949,0),
(800892940,39,-8819.84,619.974,94.4624,2.25464,0),
(800892940,40,-8851.16,658.41,96.9406,2.25464,0),
(800892940,41,-8841.52,668.036,97.9048,0.78437,0),
(800892940,42,-8826.92,678.619,97.4451,0.627291,0),
(800892940,43,-8838.66,703.165,97.6031,2.0198,0),
(800892940,44,-8851.21,729.209,98.7546,2.0198,0),
(800892940,45,-8869.29,757.77,97.0481,2.13761,0),
(800892940,46,-8880.36,754.271,96.2332,3.44766,0),
(800892940,47,-8909.85,788.326,87.5621,2.33239,0),
(800892940,48,-8929.72,772.969,87.8993,3.79952,0),
(800892940,49,-8956.86,769.331,92.9493,3.27487,0),
(800892940,50,-8981.88,786.395,98.5941,2.54288,1000),
(800892940,51,-8991.52,802.091,102.745,2.1219,0),
(800892940,52,-8994.75,826.745,105.092,1.70093,0),
(800892940,53,-8988.38,848.016,105.797,1.27996,0),
(800892940,54,-8992.66,856.234,105.775,0.595873,12000),
(800892940,55,-8992.66,856.234,105.775,0.595873,12000),
(800892940,56,-8992.66,856.234,105.775,0.595873,12000),
(800892940,57,-8992.66,856.234,105.775,0.595873,12000),
(800892940,58,-8992.66,856.234,105.775,0.595873,12000),
(800892940,59,-8992.66,856.234,105.775,0.595873,12000),
(800892940,60,-8992.66,856.234,105.775,0.595873,12000),
(800892940,61,-8992.66,856.234,105.775,0.595873,12000),
(800892940,62,-8992.66,856.234,105.775,0.595873,12000),
(800892940,63,-8992.66,856.234,105.775,0.595873,12000),
(800892940,64,-8992.66,856.234,105.775,0.595873,12000);
UPDATE `creature` SET `MovementType`=2, `wander_distance`=0 WHERE `guid`=20089294 AND `id`=1415;
DELETE FROM `creature_addon` WHERE `guid`=20089294;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (20089294,800892940,0,0,0,0,1,0,0,0,0,0,0,'');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1415 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=1415 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1415,0,0,0,40,0,100,0,1,800892940,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 1 - say'),
(1415,0,1,0,40,0,100,0,14,800892940,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 14 - say'),
(1415,0,2,0,40,0,100,0,16,800892940,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 16 - say'),
(1415,0,3,0,40,0,100,0,21,800892940,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 21 - say'),
(1415,0,4,0,40,0,100,0,27,800892940,0,0,0,1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 27 - say'),
(1415,0,5,0,40,0,100,0,37,800892940,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 37 - say'),
(1415,0,6,0,40,0,100,0,43,800892940,0,0,0,1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 43 - say'),
(1415,0,7,0,40,0,100,0,51,800892940,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 51 - say'),
(1415,0,8,0,40,0,100,0,57,800892940,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 57 - say'),
(1415,0,9,0,40,0,100,0,59,800892940,0,0,0,1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 59 - say'),
(1415,0,10,0,40,0,100,0,62,800892940,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Suzanne - waypoint 62 - say');

-- 3) Timber Wolf howl, 4) Giant Ashenvale Bear growl
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=69 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=69 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(69,0,0,1,1,0,10,0,60000,600000,60000,600000,0,5,15,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Timber Wolf - OOC - roar (VMaNGOS 10%, 1-10 min)'),
(69,0,1,0,61,0,100,0,0,0,0,0,0,4,1018,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Timber Wolf - OOC - howl sound');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3811 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=3811 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3811,0,0,0,2,0,100,1,0,10,0,0,0,11,4148,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Giant Ashenvale Bear - 0-10% health - cast Growl of Fortitude (VMaNGOS)');
