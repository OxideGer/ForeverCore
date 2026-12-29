-- WoW Forever: Forsaken Aid (Thunder Bluff): the Serpent Messenger flies its round and brings Apothecary Zamah the message.
-- Ours had eleven Serpent Messengers hanging still in the air along one flight line: the beta sniff (2026_10_03_00) caught the one
-- live messenger at eleven points of its round (each spawn lies within 1-11 yards of the VMaNGOS path). One messenger is kept and
-- flies the VMaNGOS path (creature_movement_template 4068, 36 points); at the last point, on Spirit Rise, it gives its message
-- and Zamah smiles (VMaNGOS creature_movement_scripts 406801, Blizzard broadcast texts 1412 and 1418).
-- Safe to run again.
DELETE FROM `creature` WHERE `guid` IN (21200511,21200512,21200514,21200515,21200516,21200517,21200518,21200519,21200520,21200521) AND `id`=4068;
UPDATE `creature` SET `position_x`=-1067.22, `position_y`=-213.737, `position_z`=160.473, `orientation`=5.25037, `MovementType`=2, `wander_distance`=0
  WHERE `guid`=21200513 AND `id`=4068;
DELETE FROM `creature_addon` WHERE `guid`=21200513;
INSERT INTO `creature_addon` (`guid`,`PathId`) VALUES (21200513,212005130);
DELETE FROM `waypoint_path` WHERE `PathId`=212005130;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (212005130,1,2,NULL,'Serpent Messenger 4068 - Thunder Bluff round to Spirit Rise (VMaNGOS)');
DELETE FROM `waypoint_path_node` WHERE `PathId`=212005130;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(212005130,1,-1067.22,-213.737,160.473,5.25037,5000),
(212005130,2,-1062.56,-221.981,160.294,5.24127,0),
(212005130,3,-1054.61,-221.248,161.894,6.14101,0),
(212005130,4,-1054.61,-221.248,161.894,1.03232,0),
(212005130,5,-1037.05,-191.12,158.949,1.35008,0),
(212005130,6,-1053.12,-173.969,163.214,1.49931,0),
(212005130,7,-1064.46,-140.953,161.368,1.91164,0),
(212005130,8,-1079.25,-97.1617,156.371,1.84488,0),
(212005130,9,-1085.39,-64.6974,164.416,1.55429,0),
(212005130,10,-1083.91,-26.7695,159.369,1.52287,0),
(212005130,11,-1084.44,-9.29896,158.034,2.38288,0),
(212005130,12,-1109.66,7.02863,154.732,2.15904,0),
(212005130,13,-1132.07,31.5715,158.157,1.24798,3000),
(212005130,14,-1129.02,47.1316,154.19,0.784595,0),
(212005130,15,-1095.17,63.5461,150.752,0.812084,0),
(212005130,16,-1086.83,113.827,144.557,2.47645,0),
(212005130,17,-1113.2,129.364,140.268,2.88486,0),
(212005130,18,-1146.35,119.028,141.776,3.5014,0),
(212005130,19,-1169.85,118.638,141.101,3.04979,0),
(212005130,20,-1206.75,117.618,139.861,2.53928,0),
(212005130,21,-1211.53,129.623,135.559,0.585213,0),
(212005130,22,-1192.52,144.921,136.995,0.699096,0),
(212005130,23,-1175.37,157.22,146.484,0.530235,0),
(212005130,24,-1155.67,169.875,146.074,0.553796,0),
(212005130,25,-1127.05,179.696,131.79,0.318177,0),
(212005130,26,-1096.04,189.663,118.055,0.312577,0),
(212005130,27,-1061.46,191.502,109.917,1.3493,0),
(212005130,28,-1056.64,215.227,113.473,1.03671,0),
(212005130,29,-1046.91,223.356,114.831,0.553694,0),
(212005130,30,-1035.35,218.46,112.371,5.64308,0),
(212005130,31,-1027.93,217.483,114.236,0.514424,0),
(212005130,32,-1023.41,229.152,108.92,1.07991,0),
(212005130,33,-1016.34,236.136,109.243,0.962101,0),
(212005130,34,-1013.08,246.142,108.77,1.33124,0),
(212005130,35,-1006.87,255.833,113.284,0.966027,0),
(212005130,36,-997.047,275.161,112.343,1.13882,20000);
-- It flies (never touches the ground on its round).
UPDATE `creature_template_difficulty` SET `StaticFlags1` = `StaticFlags1` | 0x20000000 WHERE `Entry`=4068;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4068 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=4068 AND `source_type`=0 AND `id` IN (40,41,42,43);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4068,0,40,0,40,0,100,0,36,212005130,0,0,0,67,40681,2000,2000,0,0,100,1,0,0,0,0,0,0,0,'Serpent Messenger - On point 36 (Spirit Rise) - Timed event 40681 in 2 s'),
(4068,0,41,0,59,0,100,0,40681,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Serpent Messenger - On timed event 40681 - Emote: gives message to Apothecary Zamah'),
(4068,0,42,0,40,0,100,0,36,212005130,0,0,0,67,40682,5000,5000,0,0,100,1,0,0,0,0,0,0,0,'Serpent Messenger - On point 36 (Spirit Rise) - Timed event 40682 in 5 s'),
(4068,0,43,0,59,0,100,0,40682,0,0,0,0,1,2,0,0,0,0,0,19,3419,15,0,0,0,0,0,'Serpent Messenger - On timed event 40682 - Apothecary Zamah smiles');
DELETE FROM `creature_text` WHERE (`CreatureID`=4068 AND `GroupID`=0) OR (`CreatureID`=3419 AND `GroupID`=2);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(4068,0,0,'%s gives message to Apothecary Zamah.',16,0,100,0,0,0,0,1412,0,'Serpent Messenger - Forsaken Aid'),
(3419,2,0,'%s smiles.',16,0,100,0,0,0,0,1418,0,'Apothecary Zamah - Serpent Messenger arrives');
