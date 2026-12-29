-- Town and open-world NPC lines checked against 35 live captures (3,036 monster lines) and VMaNGOS. Client text ids
-- throughout, so every client language gets its own line. Safe to run again.

-- Stormwind kids. Live has the vanilla roles: William (2533) runs off with Betsy and taunts ("Ha ha! I have Betsy!",
-- "I have your dolly! Nyah nyah!"), Donna (2532) chases him crying ("Gimme my dolly!!"). In the captures Donna says
-- "Gimme my dolly!!" 54 times out of 76, the rest of her part 1 lines 10 times and her part 2 lines 12 times; William
-- uses his eight lines. Ours had the later role swap (Donna holding a Grindgear Gorilla, William begging), which live
-- never shows, and Donna leading the walk. William now walks the loop (it is the cMaNGOS loop of entry 2533 and starts
-- and ends at his spawn), Donna follows 3.5 yd behind, William talks every 10-30 s and Donna answers 4 s later:
-- "Gimme my dolly!!" two times in three, otherwise a line of her part 1 or part 2 (VMaNGOS creature_movement_scripts 6
-- and 7972058).
DELETE FROM `creature_text` WHERE `CreatureID` IN (2532,2533);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(2533,0,0,'Ha ha! I have Betsy!',12,7,0,0,0,0,0,693,0,'William'),
(2533,0,1,'I wonder if your dolly can swim!',12,7,0,0,0,0,0,705,0,'William'),
(2533,0,2,'I have your dolly! Nyah nyah!',12,7,0,0,0,0,0,706,0,'William'),
(2533,0,3,'What happens when I do this?!',12,7,0,0,0,0,0,707,0,'William'),
(2533,0,4,'If you want her back you''re gonna have to beg!',12,7,0,0,0,0,0,708,0,'William'),
(2533,0,5,'Crybaby! Crybaby!',12,7,0,0,0,0,0,709,0,'William'),
(2533,0,6,'Baby wants her dolly!',12,7,0,0,0,0,0,710,0,'William'),
(2533,0,7,'Oops!',12,7,0,0,0,0,0,711,0,'William'),
(2532,0,0,'Gimme my dolly!!',12,7,0,0,0,0,0,694,0,'Donna'),
(2532,1,0,'Betsy! Give me Betsy back!',12,7,0,0,0,0,0,695,0,'Donna - part 1'),
(2532,1,1,'Don''t hurt Betsy, you meanie!',12,7,0,0,0,0,0,696,0,'Donna - part 1'),
(2532,1,2,'WAAAHHH!!!',12,7,0,0,0,0,0,697,0,'Donna - part 1'),
(2532,2,0,'I''m telling Mommy!',12,7,0,0,0,0,0,698,0,'Donna - part 2'),
(2532,2,1,'Stop pulling her hair out!',12,7,0,0,0,0,0,699,0,'Donna - part 2'),
(2532,2,2,'You''re hurting her!',12,7,0,0,0,0,0,700,0,'Donna - part 2'),
(2532,2,3,'Stop! You''ll pull her head off!',12,7,0,0,0,0,0,701,0,'Donna - part 2');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (2532,2533) AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (2532,2533) AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (253200,253201,253202,253203,253300) AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(2533,0,0,0,1,0,100,0,10000,10000,10000,30000,80,253300,2,0,0,0,0,1,0,0,0,'William - Out of Combat - Run Script (taunt Donna)'),
(253300,9,0,0,0,0,100,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,'William - Say Line 0'),
(253300,9,1,0,0,0,100,0,4000,4000,0,0,87,253201,253201,253201,253201,253202,253203,19,2532,20,0,'William - Donna answers (2 in 3 "Gimme my dolly!!")'),
(253201,9,0,0,0,0,100,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,'Donna - Say Line 0'),
(253202,9,0,0,0,0,100,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,'Donna - Say Line 1'),
(253203,9,0,0,0,0,100,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,'Donna - Say Line 2');
UPDATE `creature_addon` SET `PathId`=0 WHERE `guid`=20079721 AND `PathId`=800797210;
INSERT INTO `creature_addon` (`guid`,`PathId`) VALUES (20079720,800797210) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
UPDATE `waypoint_path` SET `Comment`='William - Stormwind kids chase loop' WHERE `PathId`=800797210;
UPDATE `creature` SET `MovementType`=2 WHERE `guid`=20079720 AND `id`=2533;
UPDATE `creature` SET `MovementType`=0 WHERE `guid`=20079721 AND `id`=2532;
-- Leader needs its own self-row; angle 0 = directly behind the leader (see 2026_12_03_57).
DELETE FROM `creature_formations` WHERE `memberGUID` IN (20079720,20079721);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(20079720,20079720,0,0,512,0,0),
(20079720,20079721,3.5,0,512,0,0);

-- Topper McNabb (1402), the Stormwind beggar. Live says "Alms for the poor?" (BT 181) 58 times in 20 captures and the
-- "stupid orcs" farm line (BT 187) 16 times in 9, beside his six lines we have. Both come into his three random sets.
DELETE FROM `creature_text` WHERE `CreatureID`=1402 AND `ID`=3 AND `GroupID` IN (0,1,2);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(1402,0,3,'Alms for the poor?',12,7,0,0,0,0,0,181,0,'Topper McNabb (live)'),
(1402,1,3,'It''s all their fault, stupid orcs. Had to burn my farm to the ground.',12,7,0,0,0,0,0,187,0,'Topper McNabb (live)'),
(1402,2,3,'Alms for the poor?',12,7,0,0,0,0,0,181,0,'Topper McNabb (live)');

-- Frostmane Troll Whelp (706), aggro lines. Live: "Your end draws closer!" (BT 22699) 3 times, "My weapon be thirsty!"
-- (BT 1908) 3 times, plus two of ours. The thirsty line had no client text id (English to every client).
UPDATE `creature_text` SET `BroadcastTextId`=1908 WHERE `CreatureID`=706 AND `GroupID`=0 AND `ID`=3 AND `BroadcastTextId`=0;
DELETE FROM `creature_text` WHERE `CreatureID`=706 AND `GroupID`=0 AND `ID`=4;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(706,0,4,'Your end draws closer!',12,0,0,0,0,0,0,22699,0,'Frostmane Troll Whelp (live)');

-- Kobold Tunneler (475), aggro line. Live: "You no take candle!" 15 times in 3 captures and never "Yiieeeee! Me run!",
-- the only line ours gave it (VMaNGOS 47501). Kobold Miners and Laborers already say the candle line (BT 1868).
UPDATE `creature_text` SET `Text`='You no take candle!',`BroadcastTextId`=1868,`Language`=0,`comment`='Kobold Tunneler (live)'
 WHERE `CreatureID`=475 AND `GroupID`=0 AND `ID`=0 AND `BroadcastTextId`=1864;

-- Lines with no client text id whose English is exactly one client line: point them at it so other clients get their
-- own language.
UPDATE `creature_text` SET `BroadcastTextId`=47653 WHERE `CreatureID`=14627 AND `GroupID`=0 AND `ID`=0 AND `BroadcastTextId`=0; -- Hansel Heavyhands
UPDATE `creature_text` SET `BroadcastTextId`=10608 WHERE `CreatureID`=15077 AND `GroupID`=0 AND `ID`=0 AND `BroadcastTextId`=0; -- Riggle Bassbait, tournament start
UPDATE `creature_text` SET `BroadcastTextId`=292198 WHERE `CreatureID`=246143 AND `GroupID`=0 AND `ID`=0 AND `BroadcastTextId`=0; -- Frightened Paladin
UPDATE `creature_text` SET `BroadcastTextId`=1150 WHERE `CreatureID` IN (250282,250283) AND `GroupID`=0 AND `ID`=0 AND `BroadcastTextId`=0; -- Vile Fin flee emote
