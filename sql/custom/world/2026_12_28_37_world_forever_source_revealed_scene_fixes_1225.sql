-- WoW Forever: The Source Revealed scene (2026_12_28_31 part 5), three corrections from VMaNGOS's newer script (quest_end_scripts 9028).
-- 1. There are two quests called The Source Revealed, both handed in to Apothecary Staffron Lerent: 8984 and 9028. VMaNGOS plays
--    the scene for both; ours only for 8984.
-- 2. Annalise Lerent appears beside Staffron (VMaNGOS 97.473 -1714.85 220.527, facing 4.817), not 15 yards off.
-- 3. Staffron's lines carry the gestures of their Blizzard broadcast texts (11836 6, 11839 1, 11840 25, 11844 1, 11845 20,
--    11846 1, 11847 1).
-- Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid`=16107 AND `source_type`=0 AND `id`=41;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16107,0,41,0,20,0,100,0,9028,0,0,0,0,80,1610700,2,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Staffron Lerent - On Quest 9028 Rewarded - Run Script');
UPDATE `smart_scripts` SET `target_x`=97.473, `target_y`=-1714.85, `target_z`=220.527, `target_o`=4.817
  WHERE `entryorguid`=1610700 AND `source_type`=9 AND `id`=1 AND `action_type`=12 AND `action_param1`=16110;
UPDATE `creature_text` SET `Emote`=6  WHERE `CreatureID`=16107 AND `BroadcastTextId`=11836;
UPDATE `creature_text` SET `Emote`=1  WHERE `CreatureID`=16107 AND `BroadcastTextId` IN (11839,11844,11846,11847);
UPDATE `creature_text` SET `Emote`=25 WHERE `CreatureID`=16107 AND `BroadcastTextId`=11840;
UPDATE `creature_text` SET `Emote`=20 WHERE `CreatureID`=16107 AND `BroadcastTextId`=11845;
