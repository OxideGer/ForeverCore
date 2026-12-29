-- WoW Forever hotfixes of 18 December 2026 (Mounts): "Added an option to various NPCs to allow paladins and warlocks who are missing their
-- apprentice riding skill" to learn it for free once they have finished their level 40 class quest: Danitha Morr (Forsaken paladins),
-- Lord Grayson Shadowbreaker (Alliance paladins), Zevrost (Horde warlocks) and Ursula Deline (Alliance warlocks). Same shape as their
-- Journeyman Riding options (2026_11_27_20): the option shows once the level 40 quest is rewarded and neither Apprentice Riding 33388
-- nor Journeyman Riding 33391 is known, and it casts that quest's reward spell on the player, which teaches the mount and Apprentice
-- Riding (13820 Tome of Nobility 1661, 1279400 A Paladin's Steed 94971, 5785 Summon Felsteed 4490; client SpellEffect). The option
-- text is not in any live data (INFERRED from the Journeyman one). Safe to run again.
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 4471 AND `OptionID` = 4;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (4471,98104471,4,0,'I have earned my mount. Please teach me Apprentice Riding.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 4471 AND `SourceEntry` = 4;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,4471,4,0,0,8,0,1661,0,0,0,0,0,'','Apprentice Riding option - quest 1661 rewarded'),
(15,4471,4,0,0,25,0,33388,0,0,1,0,0,'','Apprentice Riding option - Apprentice Riding 33388 not known'),
(15,4471,4,0,0,25,0,33391,0,0,1,0,0,'','Apprentice Riding option - Journeyman Riding 33391 not known');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 928 AND `source_type` = 0 AND `id` IN (92,93);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(928,0,92,93,62,0,100,0,4471,4,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'On gossip option 4471/4 (Apprentice Riding) - Close gossip'),
(928,0,93,0,61,0,100,0,0,0,0,0,0,134,13820,2,0,0,0,0,7,0,0,0,0,0,0,0,0,'Linked - Invoker casts 13820 (The Tome of Nobility 1661 reward spell, teaches Apprentice Riding 33388)');
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 39689 AND `OptionID` = 1;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (39689,98139689,1,0,'I have earned my mount. Please teach me Apprentice Riding.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 39689 AND `SourceEntry` = 1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,39689,1,0,0,8,0,94971,0,0,0,0,0,'','Apprentice Riding option - quest 94971 rewarded'),
(15,39689,1,0,0,25,0,33388,0,0,1,0,0,'','Apprentice Riding option - Apprentice Riding 33388 not known'),
(15,39689,1,0,0,25,0,33391,0,0,1,0,0,'','Apprentice Riding option - Journeyman Riding 33391 not known');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 246378 AND `source_type` = 0 AND `id` IN (92,93);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(246378,0,92,93,62,0,100,0,39689,1,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'On gossip option 39689/1 (Apprentice Riding) - Close gossip'),
(246378,0,93,0,61,0,100,0,0,0,0,0,0,134,1279400,2,0,0,0,0,7,0,0,0,0,0,0,0,0,'Linked - Invoker casts 1279400 (A Paladin''s Steed 94971 reward spell, teaches Apprentice Riding 33388)');
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 2384 AND `OptionID` = 4;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (2384,98102384,4,0,'I have earned my mount. Please teach me Apprentice Riding.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 2384 AND `SourceEntry` = 4;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,2384,4,0,0,8,0,4490,0,0,0,0,0,'','Apprentice Riding option - quest 4490 rewarded'),
(15,2384,4,0,0,25,0,33388,0,0,1,0,0,'','Apprentice Riding option - Apprentice Riding 33388 not known'),
(15,2384,4,0,0,25,0,33391,0,0,1,0,0,'','Apprentice Riding option - Journeyman Riding 33391 not known');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 3326 AND `source_type` = 0 AND `id` IN (92,93);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3326,0,92,93,62,0,100,0,2384,4,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'On gossip option 2384/4 (Apprentice Riding) - Close gossip'),
(3326,0,93,0,61,0,100,0,0,0,0,0,0,134,5785,2,0,0,0,0,7,0,0,0,0,0,0,0,0,'Linked - Invoker casts 5785 (Summon Felsteed 4490 reward spell, teaches Apprentice Riding 33388)');
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 4505 AND `OptionID` = 4;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (4505,98104505,4,0,'I have earned my mount. Please teach me Apprentice Riding.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 4505 AND `SourceEntry` = 4;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,4505,4,0,0,8,0,4490,0,0,0,0,0,'','Apprentice Riding option - quest 4490 rewarded'),
(15,4505,4,0,0,25,0,33388,0,0,1,0,0,'','Apprentice Riding option - Apprentice Riding 33388 not known'),
(15,4505,4,0,0,25,0,33391,0,0,1,0,0,'','Apprentice Riding option - Journeyman Riding 33391 not known');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 5495 AND `source_type` = 0 AND `id` IN (92,93);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5495,0,92,93,62,0,100,0,4505,4,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'On gossip option 4505/4 (Apprentice Riding) - Close gossip'),
(5495,0,93,0,61,0,100,0,0,0,0,0,0,134,5785,2,0,0,0,0,7,0,0,0,0,0,0,0,0,'Linked - Invoker casts 5785 (Summon Felsteed 4490 reward spell, teaches Apprentice Riding 33388)');
