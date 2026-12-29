-- Wickerman Festival (Hallow's End): Darkcaller Yanka calls the burning at 19:30/19:45/19:55 server time and starts it at 20:00 with
-- the Banshee Queen's speech, the Wickerman and six embers burning for 10 hours. Ported from VMaNGOS (GPL-2.0-or-later) world
-- migration 20201024171604; the C++ is classic_npc_darkcaller_yanka in classic_npcs_special.cpp.
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_darkcaller_yanka' WHERE `entry`=15197;
DELETE FROM `creature_text` WHERE `CreatureID` IN (15193,15197) AND `comment` LIKE '%Wickerman Festival%';
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(15197,0,0,'The burning of the Wickerman will begin in thirty minutes!  Come to the festival - located just west of the Undercity - and celebrate Hallow''s End and our liberation from the Scourge!',14,0,100,0,0,0,0,10856,0,'Darkcaller Yanka - Wickerman Festival'),
(15197,1,0,'The burning of the Wickerman will begin in fifteen minutes!  Come to the festival - located just west of the Undercity - and celebrate Hallow''s End and our liberation from the Scourge!',14,0,100,0,0,0,0,10859,0,'Darkcaller Yanka - Wickerman Festival'),
(15197,2,0,'The burning of the Wickerman will begin in five minutes!  Come to the festival - located just west of the Undercity - and celebrate Hallow''s End and our liberation from the Scourge!',14,0,100,0,0,0,0,10860,0,'Darkcaller Yanka - Wickerman Festival'),
(15197,3,0,'The Wickerman Festival now begins!  Power to the Forsaken!',14,0,100,0,0,0,0,10861,0,'Darkcaller Yanka - Wickerman Festival'),
(15193,0,0,'Children of the Night, heed your Queen''s call!',14,0,100,0,0,0,0,10662,0,'The Banshee Queen - Wickerman Festival speech'),
(15193,1,0,'I join you in celebration of this most revered of nights - the night we Forsaken broke the Scourge''s yoke of oppression!',14,0,100,0,0,0,0,10663,0,'The Banshee Queen - Wickerman Festival speech'),
(15193,2,0,'It is this night that our enemies fear us the most.  It is THIS night that we show our enemies what it means to stand against the Forsaken!',14,0,100,0,0,0,0,10664,0,'The Banshee Queen - Wickerman Festival speech'),
(15193,3,0,'We burn the effigy of the Wickerman as a symbol of our struggle against those who would oppose us.  We wear the ashes of the burnt Wickerman as a symbol of our neverending fight against those who would enslave us.',14,0,100,0,0,0,0,10666,0,'The Banshee Queen - Wickerman Festival speech'),
(15193,4,0,'Now is the time to shake the world to its foundations!  NOW is the time to remind those who would enslave us that we shall never yield!',14,0,100,0,0,0,0,10665,0,'The Banshee Queen - Wickerman Festival speech'),
(15193,5,0,'NOW is the time of the Forsaken!  Power to the Forsaken - NOW AND FOREVER!!!',14,0,100,0,0,0,0,10667,0,'The Banshee Queen - Wickerman Festival speech');
