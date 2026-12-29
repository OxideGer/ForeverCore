-- Valanaar talking NPCs as live (EG Link npcs, builds 71037-71427).
--
-- Peacekeeper 253474 (also 252477, 263930; menu 40936): live has "The High Order transport to Dalaran" (option 139959) beside
-- "The Windshapers' transport to Mulgore" (139958). Each faction sees only its own: build 71037 saw the Windshapers line alone,
-- 71139 the High Order line alone, 71346 both (several characters). The live data that made 40936 saw the Windshapers line only.
-- The answer menu 43330 ("The High Order's transport to Azeroth can be found at the furthest dock...") was already loaded but
-- nothing pointed at it. The map mark sits on the High Order Dockmaster 275269. Team per transport: Windshapers -> Mulgore = Horde,
-- High Order -> Dalaran = Alliance (Skyborne race 95 High Order is Alliance, 96 Windshaper is Horde).
DELETE FROM `points_of_interest` WHERE `ID`=8799;
INSERT INTO `points_of_interest` (`ID`,`PositionX`,`PositionY`,`PositionZ`,`Icon`,`Flags`,`Importance`,`Name`,`WMOGroupID`,`VerifiedBuild`) VALUES
(8799,1867.44,578.302,644.179,7,99,0,'Valanaar High Order Dock',0,0);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=40936 AND `OptionID`=7;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(40936,139959,7,0,'The High Order transport to Dalaran',0,0,0,43330,8799,NULL,0,0,NULL,0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=40936 AND `SourceEntry` IN (4,7);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,40936,4,0,0,6,0,67,0,0,0,0,0,'','Peacekeeper - Windshapers transport option only for Horde'),
(15,40936,7,0,0,6,0,469,0,0,0,0,0,'','Peacekeeper - High Order transport option only for Alliance');

-- Quel'dora Quickgale 254411 (Valanaar hunter trainer): live she is also a stable master ("I wish to stable my pet.", option
-- 143802). Ours had no stable flag and the shared hunter trainer menu 4783 (27 trainers). The core does not add a stable option
-- by itself, so she gets her own menu: the two 4783 options, then the stable option, with the same greeting 20004783.
UPDATE `creature_template` SET `npcflag`=`npcflag`|0x400000 WHERE `entry`=254411;
DELETE FROM `gossip_menu` WHERE `MenuID`=91254411;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91254411,20004783,0);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=91254411;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 91254411,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,0
FROM `gossip_menu_option` WHERE `MenuID`=4783 AND `OptionID` IN (0,1);
UPDATE `gossip_menu_option` SET `GossipOptionID`=97875 WHERE `MenuID`=91254411 AND `OptionID`=0 AND `GossipOptionID`=96004783;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(91254411,143802,2,12,'I wish to stable my pet.',8912,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,0);
UPDATE `creature_template_gossip` SET `MenuID`=91254411 WHERE `CreatureID`=254411 AND `MenuID`=4783;
UPDATE `creature_trainer` SET `MenuID`=91254411 WHERE `CreatureID`=254411 AND `MenuID`=4783;
