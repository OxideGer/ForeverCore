-- WoW Forever: mounts and toys that live has and this server lacked or refused.
-- Safe to run again.

-- 1. Harb Clawhoof (Mulgore) sold the Green Kodo and the Teal Kodo. Both left the vendors in patch 1.4 and are on no live vendor list
--    (Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0). No other riding vendor here sells his old epics.
DELETE FROM `npc_vendor` WHERE `entry`=3685 AND `item` IN (15292,15293) AND `type`=1;

-- 2. Tylana Clawhoof (Stonetalon Mountains) is the only seller of the Lavender Kodo on live (guides). She had stock but no vendor flag.
--    The menu is Harb Clawhoof's, the other seller of the same mounts (INFERRED, her own live menu was not seen).
DELETE FROM `npc_vendor` WHERE `entry`=269152 AND `item`=277960 AND `type`=1;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`VerifiedBuild`) VALUES
(269152,4,277960,0,0,0,1,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1|128 WHERE `entry`=269152;
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=269152;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (269152,4006,0);

-- 3. A rider of any race of the side who is Exalted with a city buys that city's mounts (guides, and the client's race masks on the mounts
--    that are sold). The vanilla rules turned Tauren away from horses and raptors for good and let only dwarves buy mechanostriders.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=14 AND `SourceGroup` IN (3162,4005,4015,4022) AND `SourceEntry` IN (3896,4869,4873,4875)
  AND `ConditionTypeOrReference`=16 AND `ConditionValue1`=32 AND `NegativeCondition`=1;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` IN (3162,4005,4015,4022) AND `SourceEntry`=0
  AND `ConditionTypeOrReference`=16 AND `ConditionValue1`=32 AND `NegativeCondition`=1;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=14 AND `SourceGroup` IN (3186,4016) AND `SourceEntry` IN (3945,4878)
  AND `ElseGroup`=1 AND `ConditionTypeOrReference`=16 AND `ConditionValue1`=4;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` IN (3186,4016) AND `SourceEntry`=0
  AND `ElseGroup`=1 AND `ConditionTypeOrReference`=16 AND `ConditionValue1`=4;
-- the "I cannot teach a Tauren" texts go
DELETE FROM `gossip_menu` WHERE (`MenuID`,`TextID`) IN ((4015,8370),(4022,8407));
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=14 AND ((`SourceGroup`=4015 AND `SourceEntry`=8370) OR (`SourceGroup`=4022 AND `SourceEntry`=8407));
-- the "earn our trust first" texts are for riders of another race who are not Exalted
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=14 AND (`SourceGroup`,`SourceEntry`) IN ((3186,5857),(4016,5860),(4015,5859),(4022,5865));
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(14,3186,5857,0,0,5,0,54,128,0,1,'Milli Featherwhistle: not Exalted with Gnomeregan'),
(14,3186,5857,0,0,16,0,64,0,0,1,'Milli Featherwhistle: not a gnome'),
(14,4016,5860,0,0,5,0,54,128,0,1,'Binjy Featherwhistle: not Exalted with Gnomeregan'),
(14,4016,5860,0,0,16,0,64,0,0,1,'Binjy Featherwhistle: not a gnome'),
(14,4015,5859,0,0,5,0,68,128,0,1,'Velma Warnam: not Exalted with Undercity'),
(14,4015,5859,0,0,16,0,16,0,0,1,'Velma Warnam: not undead'),
(14,4022,5865,0,0,5,0,530,128,0,1,'Xar''Ti: not Exalted with the Darkspear Trolls'),
(14,4022,5865,0,0,16,0,128,0,0,1,'Xar''Ti: not a troll');

-- 4. Scarlet Hearthstone (toy): dropped by High General Abbendis, Tyr's Hand (public Forever data; players on the US forums, guides).
--    No source knows the chance, only that it is not every kill. 20 is INFERRED from the other rare elite with a toy (Lapress, about 1 in 5).
DELETE FROM `creature_loot_template` WHERE `Entry`=10828 AND `ItemType`=0 AND `Item`=284164;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(10828,0,284164,20,0,1,0,1,1,'High General Abbendis: Scarlet Hearthstone (live source, chance inferred)');

-- 5. A Winter Veil Gift: the present of 2026, quest 99145 (reward item 286210, live quest data, builds 71542 and 71619).
--    Live made the toy inside, Festive Mystery Gift 286203, public on 25 December. That the present holds the toy is INFERRED from that date.
--    The present is object 187236, which has carried this quest title every year (Classic data); its two places are INFERRED,
--    between the presents already under the trees of Ironforge and Orgrimmar.
DROP TEMPORARY TABLE IF EXISTS `tmp_wv_gift`;
CREATE TEMPORARY TABLE `tmp_wv_gift` SELECT * FROM `quest_template` WHERE `ID`=8803;
UPDATE `tmp_wv_gift` SET `ID`=99145,`RewardItem1`=286210,`RewardAmount1`=1,`LogTitle`='A Winter Veil Gift',`Flags`=0,`VerifiedBuild`=71619;
DELETE FROM `quest_template` WHERE `ID`=99145;
INSERT INTO `quest_template` SELECT * FROM `tmp_wv_gift`;
DROP TEMPORARY TABLE `tmp_wv_gift`;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99145;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (187236,99145,0);
DELETE FROM `gameobject_questender` WHERE `quest`=99145;
INSERT INTO `gameobject_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (187236,99145,0);
UPDATE `gameobject_template_addon` SET `flags`=4 WHERE `entry`=187236;
DELETE FROM `item_loot_template` WHERE `Entry`=286210;
INSERT INTO `item_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(286210,0,286203,100,0,1,0,1,1,'A Winter Veil Gift: Festive Mystery Gift (inferred)');
DELETE FROM `game_event_gameobject` WHERE `guid` IN (48202821,48202822);
DELETE FROM `gameobject` WHERE `guid` IN (48202821,48202822);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`VerifiedBuild`) VALUES
(48202821,187236,0,'0',-4920.05,-980.95,501.46,0,0,0,0,1,300,0,1,0),
(48202822,187236,1,'0',1623.8,-4410.65,14.73,0,0,0,0,1,300,0,1,0);
INSERT INTO `game_event_gameobject` (`eventEntry`,`guid`) VALUES (21,48202821),(21,48202822);

-- 6. Festive Mystery Gift: "Place a festive present for someone to unwrap." Spell 1319453 puts down object 694667, which had no template, so
--    nothing appeared. The client's spell 1319456 of the same name is the unwrapping: it removes the object and starts an effect.
--    Name, looks and the link to that spell are INFERRED; the object itself was not seen.
DELETE FROM `gameobject_template` WHERE `entry`=694667;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data10`,`VerifiedBuild`) VALUES
(694667,10,5254,'Festive Mystery Gift','','Opening','',1,43,1319456,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=1319456;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(13,3,1319456,0,0,51,0,8,694667,0,0,'Festive Mystery Gift: the present itself');
