-- Hyjal Summit (raid 2981): the Summit Hippogryphs can be talked to, and the one in The Undergrove comes once Kathris is dead.
-- 1. The three had the gossip flag but no gossip menu. Player::CanSeeGossipOn then takes the flag off for the client, so a click did
--    nothing (reported in game 31 Dec 2026, beside 260728). Each gets a window with one line, and choosing it moves the player.
-- 2. 260728 stood in The Undergrove from the start. It now comes with the boss state of Kathris (9), as 260727 comes after
--    Sylvestris (3) and 260729 after Tracker Stillwind (6). It also stands there when a saved raid is entered again.
-- INFERRED: that live has a window with one line, and its wording. All six Summit Hippogryph ids carry the type flag 0x8000000
-- (a single gossip line is shown) in the live data, which fits but is no proof. Safe to run again.
DELETE FROM `gossip_menu` WHERE `MenuID` BETWEEN 920047011 AND 920047013;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(920047011,68,0),
(920047012,68,0),
(920047013,68,0);
DELETE FROM `gossip_menu_option` WHERE `MenuID` BETWEEN 920047011 AND 920047013;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(920047011,920047011,0,0,'<Climb on and fly back to the forest.>',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,0),
(920047012,920047012,0,0,'<Climb on and fly back to the forest.>',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,0),
(920047013,920047013,0,0,'<Climb on and fly back to the forest.>',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,0);
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` BETWEEN 920047011 AND 920047013;
INSERT INTO `gossip_menu_option_locale` (`MenuID`,`OptionID`,`Locale`,`OptionText`,`BoxText`) VALUES
(920047011,0,'deDE','<Aufsteigen und zurück in den Wald fliegen.>',NULL),
(920047012,0,'deDE','<Aufsteigen und zurück in den Wald fliegen.>',NULL),
(920047013,0,'deDE','<Aufsteigen und zurück in den Wald fliegen.>',NULL);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (260727,260728,260729);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(260727,920047011,0),
(260728,920047012,0),
(260729,920047013,0);

-- the talk (event 64) became the choice of the line (event 62: menu, line)
UPDATE `smart_scripts` SET `event_type` = 62, `event_param1` = 920047011, `event_param2` = 0, `comment` = 'Summit Hippogryph - line chosen: close the window' WHERE `source_type` = 0 AND `entryorguid` = 260727 AND `id` = 0;
UPDATE `smart_scripts` SET `event_type` = 62, `event_param1` = 920047012, `event_param2` = 0, `comment` = 'Summit Hippogryph - line chosen: close the window' WHERE `source_type` = 0 AND `entryorguid` = 260728 AND `id` = 0;
UPDATE `smart_scripts` SET `event_type` = 62, `event_param1` = 920047013, `event_param2` = 0, `comment` = 'Summit Hippogryph - line chosen: close the window' WHERE `source_type` = 0 AND `entryorguid` = 260729 AND `id` = 0;

DELETE FROM `spawn_group_template` WHERE `groupId` = 298103;
INSERT INTO `spawn_group_template` (`groupId`,`groupName`,`groupFlags`) VALUES
(298103,'Hyjal Summit - Summit Hippogryph (Kathris dead)',4);
DELETE FROM `spawn_group` WHERE `groupId` = 298103;
INSERT INTO `spawn_group` (`groupId`,`spawnType`,`spawnId`) VALUES
(298103,0,48182700);
DELETE FROM `instance_spawn_groups` WHERE `spawnGroupId` = 298103;
INSERT INTO `instance_spawn_groups` (`instanceMapId`,`bossStateId`,`bossStates`,`spawnGroupId`,`flags`) VALUES
(2981,9,8,298103,1);
