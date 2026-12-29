-- What happens when a quest is taken or handed in: scenes VMaNGOS has (quest_start_scripts / quest_end_scripts) that ours lacked or
-- played at the wrong moment. VMaNGOS world (2026 migrations) texts are Blizzard's own (client broadcast texts). Lists that the
-- creature spells thread rebuilds (owtalk1225-LISTIDS.txt) are not touched: everything here is new rows or new lists.
-- Safe to run again: each block deletes its own rows by key first; npcflag and AIName changes only touch rows that still hold the old value.

-- 1. Making Sense of It (4321): J.D. Collie's "I have finally figured it out!" scene ran when the quest was taken. It belongs to the
--    hand-in (VMaNGOS quest_end_scripts 4321), and J.D.'s Manual (30063180) appears for 12 seconds then, as in VMaNGOS.
UPDATE `smart_scripts` SET `event_type`=20, `comment`='J.D. Collie - On Quest 4321 Rewarded - Run Script (VMaNGOS quest_end_scripts 4321)' WHERE `entryorguid`=9117 AND `source_type`=0 AND `id`=1 AND `event_type`=19 AND `event_param1`=4321;
DELETE FROM `smart_scripts` WHERE `entryorguid`=9117 AND `source_type`=0 AND `id`=40;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9117,0,40,0,20,0,100,0,4321,0,0,0,0,70,12,0,0,0,0,0,14,30063180,174683,0,0,0,0,0,'J.D. Collie - On Quest 4321 Rewarded - Respawn J.D.\'s Manual (12 s)');

-- 2. The Platinum Discs (2278): the Lore Keeper of Norgannon yells "Your discs are now ready!" when the discs take the quest back.
DELETE FROM `smart_scripts` WHERE `entryorguid`=131474 AND `source_type`=1 AND `id`=40;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(131474,1,40,0,20,0,100,0,2278,0,0,0,0,1,0,0,0,0,0,0,19,7172,60,0,0,0,0,0,'The Discs of Norgannon - On Quest 2278 Rewarded - Lore Keeper of Norgannon yells');

-- 3. A Taste of Flame (4023, Horde): Cyrus Therepentous calls a Frenzied Black Drake for a minute when the quest is taken.
DELETE FROM `smart_scripts` WHERE `entryorguid`=9459 AND `source_type`=0 AND `id` IN (40,41);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9459,0,40,0,19,0,100,0,4023,0,0,0,0,67,40231,5000,5000,0,0,100,1,0,0,0,0,0,0,0,'Cyrus Therepentous - On Quest 4023 Taken - Timed event 40231 in 5 s'),
(9459,0,41,0,59,0,100,0,40231,0,0,0,0,12,9461,1,60000,0,0,0,8,0,0,0,-7672.74,-2973.34,132.52,1.86749,'Cyrus Therepentous - On timed event 40231 - Summon Frenzied Black Drake (1 min)');

-- 4. The Key to Freedom (4451): Locheed comes out of the Wooden Outhouse, thanks you, cheers and runs off (14 seconds).
DELETE FROM `smart_scripts` WHERE `entryorguid`=173265 AND `source_type`=1 AND `id`=40;
DELETE FROM `smart_scripts` WHERE `entryorguid`=9876 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=987600 AND `source_type`=9;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9876 AND `AIName`='' AND `ScriptName`='';
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(173265,1,40,0,20,0,100,0,4451,0,0,0,0,12,9876,3,14000,0,0,0,8,0,0,0,-7025,-1784,265.76,2.7,'Wooden Outhouse - On Quest 4451 Rewarded - Summon Locheed (14 s)'),
(9876,0,0,0,54,0,100,0,0,0,0,0,0,80,987600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Locheed - On Just Summoned - Run Script'),
(987600,9,0,0,0,0,100,0,2000,2000,0,0,0,1,0,0,0,0,0,0,21,30,0,0,0,0,0,0,'Locheed - Say 5407 to the nearest player'),
(987600,9,1,0,0,0,100,0,0,0,0,0,0,5,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Locheed - Emote cheer'),
(987600,9,2,0,0,0,100,0,3000,3000,0,0,0,1,1,0,0,0,0,0,21,30,0,0,0,0,0,0,'Locheed - Say 5408'),
(987600,9,3,0,0,0,100,0,0,0,0,0,0,5,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Locheed - Emote exclamation'),
(987600,9,4,0,0,0,100,0,2000,2000,0,0,0,59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Locheed - Set run'),
(987600,9,5,0,0,0,100,0,0,0,0,0,0,69,1,0,0,0,0,0,8,0,0,0,-7079.7,-1793.7,267.7,3.42,'Locheed - Run off');

-- 5. The Source Revealed (8984): Annalise Lerent's ghost appears and she and Apothecary Staffron Lerent talk (VMaNGOS
--    quest_end_scripts 9028); he stops offering quests during the talk.
DELETE FROM `smart_scripts` WHERE `entryorguid`=16107 AND `source_type`=0 AND `id`=40;
DELETE FROM `smart_scripts` WHERE `entryorguid`=1610700 AND `source_type`=9;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16107 AND `AIName`='' AND `ScriptName`='';
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16107,0,40,0,20,0,100,0,8984,0,0,0,0,80,1610700,2,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Staffron Lerent - On Quest 8984 Rewarded - Run Script'),
(1610700,9,0,0,0,0,100,0,0,0,0,0,0,83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Staffron - Remove quest giver flag'),
(1610700,9,1,0,0,0,100,0,1000,1000,0,0,0,12,16110,3,53000,0,0,0,8,0,0,0,86.0608,-1717.41,221.571,5.314,'Staffron - Summon Annalise Lerent (53 s)'),
(1610700,9,2,0,0,0,100,0,1000,1000,0,0,0,1,0,0,0,0,0,0,19,16110,40,0,0,0,0,0,'Annalise - Say 11838'),
(1610700,9,3,0,0,0,100,0,2000,2000,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Staffron - Say 11836'),
(1610700,9,4,0,0,0,100,0,0,0,0,0,0,66,0,0,0,0,0,0,19,16110,40,0,0,0,0,0,'Staffron - Face Annalise'),
(1610700,9,5,0,0,0,100,0,4000,4000,0,0,0,1,1,0,0,0,0,0,19,16110,40,0,0,0,0,0,'Annalise - Say 11837'),
(1610700,9,6,0,0,0,100,0,6000,6000,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Staffron - Say 11839'),
(1610700,9,7,0,0,0,100,0,7000,7000,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Staffron - Say 11840'),
(1610700,9,8,0,0,0,100,0,8000,8000,0,0,0,1,2,0,0,0,0,0,19,16110,40,0,0,0,0,0,'Annalise - Say 11841'),
(1610700,9,9,0,0,0,100,0,7000,7000,0,0,0,1,3,0,0,0,0,0,19,16110,40,0,0,0,0,0,'Annalise - Say 11842'),
(1610700,9,10,0,0,0,100,0,7000,7000,0,0,0,1,4,0,0,0,0,0,19,16110,40,0,0,0,0,0,'Annalise - Say 11843'),
(1610700,9,11,0,0,0,100,0,5000,5000,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Staffron - Say 11844'),
(1610700,9,12,0,0,0,100,0,8000,8000,0,0,0,1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Staffron - Say 11845'),
(1610700,9,13,0,0,0,100,0,6000,6000,0,0,0,1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Staffron - Say 11846'),
(1610700,9,14,0,0,0,100,0,5000,5000,0,0,0,66,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Staffron - Face home'),
(1610700,9,15,0,0,0,100,0,1000,1000,0,0,0,82,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Staffron - Add quest giver flag'),
(1610700,9,16,0,0,0,100,0,0,0,0,0,0,1,6,0,0,0,0,0,7,0,0,0,0,0,0,0,'Staffron - Say 11847 to the player');

-- 6. Call of Water (1103, end): the water manifestation shows and a Minor Manifestation of Water rises at the well for 3 minutes
--    (VMaNGOS: effect object 30015175 at once, the manifestation and its aura object 30015176 after 15 seconds).
DELETE FROM `smart_scripts` WHERE `entryorguid`=7007 AND `source_type`=0 AND `id` IN (40,41,42,43);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7007,0,40,0,20,0,100,0,1103,0,0,0,0,70,30,0,0,0,0,0,14,30015175,106528,0,0,0,0,0,'Tiev Mordune - On Quest 1103 Rewarded - Respawn Water Manifestation Effect (30 s)'),
(7007,0,41,0,20,0,100,0,1103,0,0,0,0,67,11031,15000,15000,0,0,100,1,0,0,0,0,0,0,0,'On Quest 1103 Rewarded - Timed event 11031 in 15 s'),
(7007,0,42,0,59,0,100,0,11031,0,0,0,0,12,5895,3,180000,0,0,0,8,0,0,0,417.05,1822.39,13.007,0.035,'On timed event 11031 - Summon Minor Manifestation of Water (3 min)'),
(7007,0,43,0,59,0,100,0,11031,0,0,0,0,70,180,0,0,0,0,0,14,30015176,106529,0,0,0,0,0,'On timed event 11031 - Respawn Water Manifestation Aura (3 min)');

-- 7. Indurium (1108): white smoke rises from Martek's forge while he tests the indurium (VMaNGOS: object 30000079, 4 s in, 15 s).
DELETE FROM `smart_scripts` WHERE `entryorguid`=4618 AND `source_type`=0 AND `id` IN (40,41);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4618,0,40,0,20,0,100,0,1108,0,0,0,0,67,11081,4000,4000,0,0,100,1,0,0,0,0,0,0,0,'Martek the Exiled - On Quest 1108 Rewarded - Timed event 11081 in 4 s'),
(4618,0,41,0,59,0,100,0,11081,0,0,0,0,70,15,0,0,0,0,0,14,30000079,20358,0,0,0,0,0,'Martek the Exiled - On timed event 11081 - Respawn White Smoke Emitter (15 s)');

-- Texts (Blizzard broadcast texts).
DELETE FROM `creature_text` WHERE (`CreatureID`=7172 AND `GroupID`=0) OR `CreatureID` IN (9876,16110) OR (`CreatureID`=16107 AND `GroupID` BETWEEN 0 AND 6);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(7172,0,0,'Your discs are now ready!  Engage the Discs of Norgannon once again to retrieve them!',14,0,100,0,0,0,0,3743,0,'Lore Keeper of Norgannon - The Platinum Discs rewarded'),
(9876,0,0,'Ach! Thank you so much, $n! I\'m free! Finally!',12,0,100,0,0,0,0,5407,0,'Locheed - The Key to Freedom'),
(9876,1,0,'You take care of yourself! I\'m gettin\' out o\' here.',12,0,100,0,0,0,0,5408,0,'Locheed - The Key to Freedom'),
(16107,0,0,'Annalise? Is that you?',12,0,100,0,0,0,0,11836,0,'Apothecary Staffron Lerent - The Source Revealed'),
(16107,1,0,'Have I forgotten? Of course I have... I have forgotten about love, happiness... of life itself.',12,0,100,0,0,0,0,11839,0,'Apothecary Staffron Lerent - The Source Revealed'),
(16107,2,0,'But I do know this - love makes the heart and body weak. It can be exploited. Without your love, I have only my work, Annalise.',12,0,100,0,0,0,0,11840,0,'Apothecary Staffron Lerent - The Source Revealed'),
(16107,3,0,'How could you love me, Annalise? Look at me. I am not the man you once knew.',12,0,100,0,0,0,0,11844,0,'Apothecary Staffron Lerent - The Source Revealed'),
(16107,4,0,'Annalise? Annalise! No, don\'t leave me!',12,0,100,0,0,0,0,11845,0,'Apothecary Staffron Lerent - The Source Revealed'),
(16107,5,0,'Annalise... You\'re right. I-I can\'t do this. I must find another way.',12,0,100,0,0,0,0,11846,0,'Apothecary Staffron Lerent - The Source Revealed'),
(16107,6,0,'You there. You\'re welcome to take the contents of my cauldron. It was to be the second stage of my plan - amorous clothing.',12,0,100,0,0,0,0,11847,0,'Apothecary Staffron Lerent - The Source Revealed'),
(16110,0,0,'Staffron...',12,0,100,0,0,0,0,11838,0,'Annalise Lerent - The Source Revealed'),
(16110,1,0,'My dear Staffron, have you forgotten what it is to love? The love that we once shared?',12,0,100,0,0,0,0,11837,0,'Annalise Lerent - The Source Revealed'),
(16110,2,0,'But of course I love you, Staffron. And it pains me to see you suffer so.',12,0,100,0,0,0,0,11841,0,'Annalise Lerent - The Source Revealed'),
(16110,3,0,'I pledge my love to you forever. Death cannot erase that, even as I am sure that you still remember your love for me.',12,0,100,0,0,0,0,11842,0,'Annalise Lerent - The Source Revealed'),
(16110,4,0,'And if you do not, then I am truly lost.',12,0,100,0,0,0,0,11843,0,'Annalise Lerent - The Source Revealed');
