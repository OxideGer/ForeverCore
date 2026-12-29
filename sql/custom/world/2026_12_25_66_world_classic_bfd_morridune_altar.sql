-- Blackfathom Deeps: Morridune comes out at the Altar of the Deeps once Aku'mai is dead (VMaNGOS world migration
-- 20261129141345, area trigger 762). The first Alliance player at the altar brings him out once per instance; he
-- calls out, walks to the altar and offers his tale (his gossip sends the player to Darnassus). Nothing spawned
-- him before. Needs the build with classic_at_blackfathom_altar.
DELETE FROM `areatrigger_scripts` WHERE `entry`=762;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES (762,'classic_at_blackfathom_altar');
DELETE FROM `creature_text` WHERE `CreatureID`=6729 AND `GroupID`=1;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`)
VALUES (6729,1,0,'Speak with me to hear my tale.',12,0,100,0,0,0,0,2849,0,'VMaNGOS');
