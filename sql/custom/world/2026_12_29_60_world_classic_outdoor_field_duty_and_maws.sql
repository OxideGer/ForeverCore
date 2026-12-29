-- Outdoor scripts at level 60 that VMaNGOS runs and our port had no script for (12-25). The C++ is in classic_silithus.cpp
-- and classic_azshara.cpp.
-- 1) Hive'Regal Hunter-Killer (15620), Field Duty (8731): Krug Skullsplit summons it, and it walks to the Orgrimmar Legion
--    camp and attacks Krug (VMaNGOS mob_HiveRegal_HunterKiller). It used to stand where it was summoned until it
--    despawned, so the event never finished and Krug never offered the quest turn-in.
-- 2) Creeping Doom (14761), Solenor the Slayer's swarm: whoever hits it goes on Solenor's threat list (VMaNGOS npc_creeping_doom).
-- 3) Maws (15571), The Wrath of Neptulon (8729): the Arcanite Buoy summons it. It swims its lap round the Bay of Storms,
--    turns hostile after the first lap, uses Rampage, Frenzy and, below 20%, Dark Water, and the world hears that
--    the beast has returned when it dies (VMaNGOS mob_maws, broadcast text 11160). It used to stand still with no spells.
--    The Bay of Storms Lightning Storm (180670) that VMaNGOS event 9542 puts up comes with it and flashes (go_bay_of_storms).

UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_mob_HiveRegal_HunterKiller' WHERE `entry`=15620;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_creeping_doom' WHERE `entry`=14761;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_mob_maws' WHERE `entry`=15571;
UPDATE `gameobject_template` SET `AIName`='', `ScriptName`='classic_go_bay_of_storms' WHERE `entry`=180670;

-- Type 16 = monster emote (VMaNGOS chat type 2), TextRange 4 = the whole world (VMaNGOS SendBroadcastTextToWorld).
DELETE FROM `creature_text` WHERE `CreatureID`=15571;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(15571,0,0,'The beast returns from whence it came. The wrath of Neptulon has subsided.',16,0,100,0,0,0,0,11160,4,'Maws - On Death');
