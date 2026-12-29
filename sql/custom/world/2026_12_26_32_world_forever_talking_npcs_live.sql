-- WoW Forever: talking NPCs as live, first pass over the capitals and starting zones (guards, class trainers, a few quest
-- options and mute NPCs). Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf npcs.json (gossip option ids
-- and names, positions), texts.enUS (gossip broadcastTextIds), broadcast_text.enUS (builds 1.60.1.70205-71427). VMaNGOS world
-- database (github.com/brotalnia/database, 14 June 2021) for the vanilla options, conditions and gossip scripts. Changed:
-- converted to our tables. New texts come with hotfixes 2026_12_26_30. Safe to run again.
--
-- A) Brill guards. Deathguard Dillinger 1496 (menu 44990) and Deathguard Kristof 251001 (menu 44991) are live's menus, but all
--    six direction options had no submenu and no map mark, so they did nothing. Live sends their class list with the same option
--    ids as Deathguard Cyrus's (96355-96359, 143045), so they open the Brill guards' submenus (3334/3335/3336/4905/3354/3355).
--    Menu 3356 had the inn and stable master map marks swapped (2026_10_11_20 matched VMaNGOS by option number, and our options
--    are in another order): "The stable master" pointed at Gallows' End Tavern, "The inn" at Morganus.
UPDATE `gossip_menu_option` SET `ActionPoiID` = 851 WHERE `MenuID` = 3356 AND `OptionID` = 2;
UPDATE `gossip_menu_option` SET `ActionPoiID` = 615 WHERE `MenuID` = 3356 AND `OptionID` = 3;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3334, `ActionPoiID` = 0 WHERE `MenuID` = 44990 AND `OptionID` = 0;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3335, `ActionPoiID` = 0 WHERE `MenuID` = 44990 AND `OptionID` = 1;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3336, `ActionPoiID` = 615 WHERE `MenuID` = 44990 AND `OptionID` = 2;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 4905, `ActionPoiID` = 851 WHERE `MenuID` = 44990 AND `OptionID` = 3;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3354, `ActionPoiID` = 0 WHERE `MenuID` = 44990 AND `OptionID` = 4;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3355, `ActionPoiID` = 0 WHERE `MenuID` = 44990 AND `OptionID` = 5;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3334, `ActionPoiID` = 0 WHERE `MenuID` = 44991 AND `OptionID` = 0;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3335, `ActionPoiID` = 0 WHERE `MenuID` = 44991 AND `OptionID` = 1;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3336, `ActionPoiID` = 615 WHERE `MenuID` = 44991 AND `OptionID` = 2;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 4905, `ActionPoiID` = 851 WHERE `MenuID` = 44991 AND `OptionID` = 3;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3354, `ActionPoiID` = 0 WHERE `MenuID` = 44991 AND `OptionID` = 4;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 3355, `ActionPoiID` = 0 WHERE `MenuID` = 44991 AND `OptionID` = 5;
--
-- B) Guards' options live has and we lacked (option ids and words are live's). Class trainers of the new race/class pairs:
--    Brill and Undercity paladins, Thunder Bluff paladins, Ironforge and Kharanos shamans; the capitals' barbers, transmogrifiers
--    and Stormwind Harbor. Map marks sit on our spawn of the NPC the text names (the harbor mark is the middle of the docks,
--    INFERRED). Where live data gave live's answer it opens it (Brill paladin 327374, Undercity paladin 325513, Kharanos shaman
--    327809, Ironforge barber 328220, Darnassus barber 328240, Thunder Bluff barber 328288); the rest show the map mark only
--    (no source has their answers; Kharanos's option id is ours, the Mountaineers were never seen with it on live).
--    Not added: Orgrimmar's "The barbershop" (141990): no source places an Orgrimmar barber and we spawn none.
DELETE FROM `points_of_interest` WHERE `ID` BETWEEN 94126001 AND 94126013;
INSERT INTO `points_of_interest` (`ID`,`PositionX`,`PositionY`,`PositionZ`,`Icon`,`Flags`,`Importance`,`Name`,`WMOGroupID`,`VerifiedBuild`) VALUES
(94126001,2250.76,311.83,35.18,7,99,0,'Shari Stilwell',0,0),
(94126002,1781.93,416.53,-57.11,7,99,0,'Garen Largo',0,0),
(94126003,-950.18,253.7,97.42,7,99,0,'Alodan the Hopeful',0,0),
(94126004,-4642.36,-1086.46,500.64,7,99,0,'Eldrun Stormbreaker',0,0),
(94126005,-5582.87,-541.48,403.62,7,99,0,'Ingrid Dunwald',0,0),
(94126006,-8460.0,1200.0,5.5,7,99,0,'Stormwind Harbor',0,0),
(94126007,-8748.02,655.48,105.17,7,99,0,'Jelinek Sharpshear',0,0),
(94126008,-8975.73,889.55,106.0,7,99,0,'Fyrenz Vishonar',0,0),
(94126009,-4834.53,-924.72,502.3,7,99,0,'Donovan Steelbeard',0,0),
(94126010,9883.77,2315.45,1328.3,7,99,0,'Teuren Vineshade',0,0),
(94126011,-1226.71,146.05,133.5,7,99,0,'Edine Sharphorn',0,0),
(94126012,1575.16,201.43,-43.02,7,99,0,'Glix Xizzix',0,0),
(94126013,1769.02,-4327.73,-8.47,7,99,0,'Mon''ye',0,0);
DELETE FROM `npc_text` WHERE `ID` IN (94126001,94126002,94126005,94126009,94126010,94126011);
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (94126001,1,327374,71427),(94126002,1,325513,71427),(94126005,1,327809,71427),(94126009,1,328220,71427),(94126010,1,328240,71427),(94126011,1,328288,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (94126001,94126002,94126005,94126009,94126010,94126011);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (94126001,94126001,71427),(94126002,94126002,71427),(94126005,94126005,71427),(94126009,94126009,71427),(94126010,94126010,71427),(94126011,94126011,71427);
DELETE FROM `gossip_menu_option` WHERE ((`MenuID` = 3354 AND `OptionID` = 1) OR (`MenuID` = 2848 AND `OptionID` = 1) OR (`MenuID` = 740 AND `OptionID` = 6) OR (`MenuID` = 2144 AND `OptionID` = 7) OR (`MenuID` = 3545 AND `OptionID` = 7) OR (`MenuID` = 435 AND `OptionID` = 13) OR (`MenuID` = 435 AND `OptionID` = 14) OR (`MenuID` = 435 AND `OptionID` = 15) OR (`MenuID` = 2121 AND `OptionID` = 12) OR (`MenuID` = 2352 AND `OptionID` = 11) OR (`MenuID` = 721 AND `OptionID` = 11) OR (`MenuID` = 2849 AND `OptionID` = 12) OR (`MenuID` = 1951 AND `OptionID` = 13));
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(3354,143045,1,0,'Paladin',0,0,0,94126001,94126001,NULL,0,0,NULL,0,NULL,NULL,71427),
(2848,142378,1,0,'Paladin',0,0,0,94126002,94126002,NULL,0,0,NULL,0,NULL,NULL,71427),
(740,143074,6,0,'Paladin',0,0,0,0,94126003,NULL,0,0,NULL,0,NULL,NULL,71427),
(2144,139184,7,0,'Shaman',0,0,0,0,94126004,NULL,0,0,NULL,0,NULL,NULL,71427),
(3545,93113447,7,0,'Shaman',0,0,0,94126005,94126005,NULL,0,0,NULL,0,NULL,NULL,71427),
(435,140186,13,0,'Stormwind Harbor',0,0,0,0,94126006,NULL,0,0,NULL,0,NULL,NULL,71427),
(435,141988,14,0,'The barbershop',0,0,0,0,94126007,NULL,0,0,NULL,0,NULL,NULL,71427),
(435,141989,15,0,'Transmogrifier',0,0,0,0,94126008,NULL,0,0,NULL,0,NULL,NULL,71427),
(2121,143270,12,0,'The barbershop',0,0,0,94126009,94126009,NULL,0,0,NULL,0,NULL,NULL,71427),
(2352,143275,11,0,'The barbershop',0,0,0,94126010,94126010,NULL,0,0,NULL,0,NULL,NULL,71427),
(721,143292,11,0,'The barbershop',0,0,0,94126011,94126011,NULL,0,0,NULL,0,NULL,NULL,71427),
(2849,143249,12,0,'The barbershop',0,0,0,0,94126012,NULL,0,0,NULL,0,NULL,NULL,71427),
(1951,141421,13,0,'The transmogrifier',0,0,0,0,94126013,NULL,0,0,NULL,0,NULL,NULL,71427);
--
-- C) Class trainers. Twelve Forever class trainers came from live data with trainer_class 0, so the core's talent checks
--    (Creature::CanResetTalents: the trainer's class must be the player's) failed for everyone: "I wish to unlearn my class or
--    legacy talents." and the dual spec purchase never showed, even where the menu has them (Alodan the Hopeful, Ingrid Dunwald,
--    Quel'ana Quickgale, Naeluna Swiftmend). Class from the subname and the trainer list; npcflag gets Trainer + Class trainer.
UPDATE `creature_template` SET `trainer_class` = 2, `npcflag` = `npcflag` | 48 WHERE `entry` IN (246152,246344);
UPDATE `creature_template` SET `trainer_class` = 8, `npcflag` = `npcflag` | 48 WHERE `entry` IN (246797);
UPDATE `creature_template` SET `trainer_class` = 3, `npcflag` = `npcflag` | 48 WHERE `entry` IN (252389);
UPDATE `creature_template` SET `trainer_class` = 11, `npcflag` = `npcflag` | 48 WHERE `entry` IN (254081,262560,270459);
UPDATE `creature_template` SET `trainer_class` = 7, `npcflag` = `npcflag` | 48 WHERE `entry` IN (257446,258113,262558,270263);
UPDATE `creature_template` SET `trainer_class` = 5, `npcflag` = `npcflag` | 48 WHERE `entry` IN (258785);
--    Nine trainers' menus lacked the unlearn option and the 1.60 dual spec purchase that every other class trainer menu has (the
--    unlearn option is shown only to that class from level 10, so live data from anyone else never shows it; live shows it on Palah
--    Thunderhoof, 139278). Same rows as Eldrun Stormbreaker's menu 41915: live's words, confirm menu 4461, class + level 10
--    conditions; dual spec 50 gold (Player::IsClassicDualSpecGossipOption). Palah's menu had no options at all: it gets live's
--    training option too (139279).
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (39647,2998008,41830,2998022,42823,42824,2998035,2998036,12529) AND `OptionID` IN (30,31);
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 42823 AND `OptionID` = 0;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(42823,139279,0,3,'Teach me the ways of the spirits.',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(39647,939647010,30,0,'I wish to unlearn my class or legacy talents.',0,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(39647,95039647,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(2998008,299800801,30,0,'I wish to unlearn my class or legacy talents.',0,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(2998008,95998008,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(41830,941830010,30,0,'I wish to unlearn my class or legacy talents.',0,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(41830,95041830,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(2998022,299802201,30,0,'I wish to unlearn my class or legacy talents.',0,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(2998022,95998022,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(42823,139278,30,0,'I wish to unlearn my class or legacy talents.',0,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(42823,95042823,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(42824,942824010,30,0,'I wish to unlearn my class or legacy talents.',0,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(42824,95042824,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(2998035,299803501,30,0,'I wish to unlearn my class or legacy talents.',0,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(2998035,95998035,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(2998036,299803601,30,0,'I wish to unlearn my class or legacy talents.',0,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(2998036,95998036,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(12529,912529010,30,0,'I wish to unlearn my class or legacy talents.',0,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,71427),
(12529,95012529,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` IN (39647,2998008,41830,2998022,42823,42824,2998035,2998036,12529) AND `SourceEntry` = 30;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,39647,30,0,0,15,0,2,0,0,0,0,0,'','Paladin trainer menu 39647: unlearn talents only for paladins'),
(15,39647,30,0,0,27,0,10,3,0,0,0,0,'','Paladin trainer menu 39647: unlearn talents from level 10'),
(15,2998008,30,0,0,15,0,128,0,0,0,0,0,'','Mage trainer menu 2998008: unlearn talents only for mages'),
(15,2998008,30,0,0,27,0,10,3,0,0,0,0,'','Mage trainer menu 2998008: unlearn talents from level 10'),
(15,41830,30,0,0,15,0,64,0,0,0,0,0,'','Shaman trainer menu 41830: unlearn talents only for shamans'),
(15,41830,30,0,0,27,0,10,3,0,0,0,0,'','Shaman trainer menu 41830: unlearn talents from level 10'),
(15,2998022,30,0,0,15,0,16,0,0,0,0,0,'','Priest trainer menu 2998022: unlearn talents only for priests'),
(15,2998022,30,0,0,27,0,10,3,0,0,0,0,'','Priest trainer menu 2998022: unlearn talents from level 10'),
(15,42823,30,0,0,15,0,64,0,0,0,0,0,'','Shaman trainer menu 42823: unlearn talents only for shamans'),
(15,42823,30,0,0,27,0,10,3,0,0,0,0,'','Shaman trainer menu 42823: unlearn talents from level 10'),
(15,42824,30,0,0,15,0,1024,0,0,0,0,0,'','Druid trainer menu 42824: unlearn talents only for druids'),
(15,42824,30,0,0,27,0,10,3,0,0,0,0,'','Druid trainer menu 42824: unlearn talents from level 10'),
(15,2998035,30,0,0,15,0,64,0,0,0,0,0,'','Shaman trainer menu 2998035: unlearn talents only for shamans'),
(15,2998035,30,0,0,27,0,10,3,0,0,0,0,'','Shaman trainer menu 2998035: unlearn talents from level 10'),
(15,2998036,30,0,0,15,0,1024,0,0,0,0,0,'','Druid trainer menu 2998036: unlearn talents only for druids'),
(15,2998036,30,0,0,27,0,10,3,0,0,0,0,'','Druid trainer menu 2998036: unlearn talents from level 10'),
(15,12529,30,0,0,15,0,64,0,0,0,0,0,'','Shaman trainer menu 12529: unlearn talents only for shamans'),
(15,12529,30,0,0,27,0,10,3,0,0,0,0,'','Shaman trainer menu 12529: unlearn talents from level 10');
--
-- D) Innkeeper and repairs live has. Kurll 3621 (Splintertree's tent innkeeper on live: "Got room in the tent, bunkie?", 134625)
--    had no innkeeper flag or option. Chagrak Hammerstrike 265883 <Repairs> had npcflag 0, so nobody could talk to him or repair;
--    live: greeting 315614 and "I could use some repairs." (139991), a shop with a repair button (live sells nothing there).
UPDATE `creature_template` SET `npcflag` = `npcflag` | 65536 WHERE `entry` = 3621;
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 91003621 AND `OptionID` = 2;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (91003621,134625,2,5,'Got room in the tent, bunkie?',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71427);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 4225 WHERE `entry` = 265883;
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 91265883;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (91265883,139991,0,1,'I could use some repairs.',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71427);
--
-- E) NPCs that said nothing: live greets with one text, ours had no menu (and most no gossip flag, so a click did nothing).
--    Menus 91000000 + entry, only where the NPC has no menu yet. Chagrak's from D is here too.
-- Chagrak Hammerstrike 265883: greeting 315614
DELETE FROM `npc_text` WHERE `ID` = 91265883;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (91265883,1,315614,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` = 91265883;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91265883,91265883,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 265883 AND `MenuID` = 91265883;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) SELECT 265883,91265883,71427 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID` = 265883);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` = 265883;
-- Vrang Wildgore 261371: greeting 310734
DELETE FROM `npc_text` WHERE `ID` = 91261371;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (91261371,1,310734,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` = 91261371;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91261371,91261371,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 261371 AND `MenuID` = 91261371;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) SELECT 261371,91261371,71427 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID` = 261371);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` = 261371;
-- Clobrok 257055: greeting 305841
DELETE FROM `npc_text` WHERE `ID` = 91257055;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (91257055,1,305841,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` = 91257055;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91257055,91257055,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 257055 AND `MenuID` = 91257055;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) SELECT 257055,91257055,71427 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID` = 257055);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` = 257055;
-- Morqhan Arkanev 249518: greeting 296152
DELETE FROM `npc_text` WHERE `ID` = 91249518;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (91249518,1,296152,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` = 91249518;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91249518,91249518,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 249518 AND `MenuID` = 91249518;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) SELECT 249518,91249518,71427 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID` = 249518);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` = 249518;
-- Jazzle Cheapshot 260568: greeting 309779
DELETE FROM `npc_text` WHERE `ID` = 91260568;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (91260568,1,309779,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` = 91260568;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91260568,91260568,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 260568 AND `MenuID` = 91260568;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) SELECT 260568,91260568,71427 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID` = 260568);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` = 260568;
-- Mor''vek 11701: greeting 306499
DELETE FROM `npc_text` WHERE `ID` = 91011701;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (91011701,1,306499,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` = 91011701;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91011701,91011701,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 11701 AND `MenuID` = 91011701;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) SELECT 11701,91011701,71427 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID` = 11701);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` = 11701;
-- Ada Gelhardt 205153: greeting 241810
DELETE FROM `npc_text` WHERE `ID` = 91205153;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (91205153,1,241810,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` = 91205153;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91205153,91205153,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 205153 AND `MenuID` = 91205153;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) SELECT 205153,91205153,71427 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID` = 205153);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` = 205153;
-- Raul Sweete 276316: greeting 327141
DELETE FROM `npc_text` WHERE `ID` = 91276316;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (91276316,1,327141,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` = 91276316;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91276316,91276316,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 276316 AND `MenuID` = 91276316;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) SELECT 276316,91276316,71427 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID` = 276316);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` = 276316;
-- Swift Frostsaber 276732: greeting 327779
DELETE FROM `npc_text` WHERE `ID` = 91276732;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (91276732,1,327779,71427);
DELETE FROM `gossip_menu` WHERE `MenuID` = 91276732;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (91276732,91276732,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 276732 AND `MenuID` = 91276732;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) SELECT 276732,91276732,71427 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID` = 276732);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` = 276732;
--
-- F) Quest options that the VMaNGOS gossip import (2026_09_28_14) deleted, because their gossip scripts were not converted:
--    * Cairne Bloodhoof 3057, Children's Week "Cairne's Hoofprint" 925: with the quest and no hoofprint, "Chief Bloodhoof, this
--      may sound like an odd request..." (BroadcastText 9670) opens menu 5852; npc_cairne_bloodhoof casts 23123 (makes 18643) on
--      the select. Without it the quest could not be done.
--    * Tharnariun Treetender 3701, Plagued Lands 2118: with the quest and no trap, "Tharnariun, I have lost the trap. Could you
--      please give me another?" (9431) gives a new Tharnariun's Hope 7586 (VMaNGOS gossip script 50232).
--    * Eridan Bluewind 9116: with Ancient Spirit 4261 and no Flute of the Ancients 11445, "I lost the Flute of the Ancients and
--      require a replacement, Eridan." (VMaNGOS condition 148). VMaNGOS has no script on it; that it hands a new flute is read
--      from the words (INFERRED), as Tharnariun's does.
DELETE FROM `gossip_menu_option` WHERE ((`MenuID` = 5851 AND `OptionID` = 0) OR (`MenuID` = 269 AND `OptionID` = 0) OR (`MenuID` = 3142 AND `OptionID` = 0));
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(5851,93187232,0,0,'Chief Bloodhoof, this may sound like an odd request... but I have a young ward who is quite shy.  You are a hero to him, and he asked me to get your hoofprint.',9670,0,0,5852,0,NULL,0,0,NULL,0,NULL,NULL,0),
(269,93008608,0,0,'Tharnariun, I have lost the trap. Could you please give me another?',9431,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,0),
(3142,93100544,0,0,'I lost the Flute of the Ancients and require a replacement, Eridan.',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` IN (5851,269,3142) AND `SourceEntry` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,5851,0,0,0,9,0,925,0,0,0,0,0,'','Cairne Bloodhoof: hoofprint option only with Cairne''s Hoofprint 925'),
(15,5851,0,0,0,2,0,18643,1,1,1,0,0,'','Cairne Bloodhoof: hoofprint option only without Cairne''s Hoofprint 18643'),
(15,269,0,0,0,9,0,2118,0,0,0,0,0,'','Tharnariun Treetender: lost trap option only with Plagued Lands 2118'),
(15,269,0,0,0,2,0,7586,1,1,1,0,0,'','Tharnariun Treetender: lost trap option only without Tharnariun''s Hope 7586'),
(15,3142,0,0,0,9,0,4261,0,0,0,0,0,'','Eridan Bluewind: lost flute option only with Ancient Spirit 4261'),
(15,3142,0,0,0,2,0,11445,1,1,1,0,0,'','Eridan Bluewind: lost flute option only without Flute of the Ancients 11445');
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 3701 AND `id` IN (10,11)) OR (`entryorguid` = 9116 AND `id` IN (10,11)));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3701,0,10,11,62,0,100,0,269,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Tharnariun Treetender - On gossip 269/0 - Close gossip'),
(3701,0,11,0,61,0,100,0,0,0,0,0,0,56,7586,1,0,0,0,0,7,0,0,0,0,0,0,0,'Tharnariun Treetender - On gossip 269/0 - Give Tharnariun''s Hope 7586'),
(9116,0,10,11,62,0,100,0,3142,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Eridan Bluewind - On gossip 3142/0 - Close gossip'),
(9116,0,11,0,61,0,100,0,0,0,0,0,0,56,11445,1,0,0,0,0,7,0,0,0,0,0,0,0,'Eridan Bluewind - On gossip 3142/0 - Give Flute of the Ancients 11445');
--
-- G) Lunar Festival: Elder Runetotem 15572 and Elder Darkhorn 15579 ask "Where is Elder ...?" but five of the answers led
--    nowhere. VMaNGOS answers each with that elder's own text (npc_text 8150 / 8185-8187 / 8191, already ours); one menu each.
DELETE FROM `gossip_menu` WHERE `MenuID` BETWEEN 94126014 AND 94126018;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (94126014,8186,0),(94126015,8187,0),(94126016,8185,0),(94126017,8150,0),(94126018,8191,0);
UPDATE `gossip_menu_option` SET `ActionMenuID` = 94126014 WHERE `MenuID` = 6815 AND `OptionID` = 1;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 94126015 WHERE `MenuID` = 6815 AND `OptionID` = 2;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 94126016 WHERE `MenuID` = 6815 AND `OptionID` = 3;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 94126017 WHERE `MenuID` = 6899 AND `OptionID` = 0;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 94126018 WHERE `MenuID` = 6899 AND `OptionID` = 3;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 94126016 WHERE `MenuID` = 6899 AND `OptionID` = 4;
