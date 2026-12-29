-- Deliana (Ironforge throne room): one Deliana as live, entry 230319, with everything both of our entries had.
-- Live (EG Link, Efficient Games, CC BY 4.0, builds 71309-71619) has only entry 230319 there. She gives and takes the classic
-- dungeon set quests (A Supernatural Device 8922, In Search of Anthion 8929, Return to Deliana 8977 seen in 71427/71542) and the
-- Forever Tier 0.5 chain (84147, 84163 ...), and is a merchant: "I have regrets about the items you gave me. Maybe I could buy
-- replacements?" (option 123616) opens the Tier 0.5 list (Feralheart pieces etc., same items as Mokvar).
-- Ours (2026_12_14_47, row 826) kept only the vanilla 16013: it has the classic quests but not the Forever chain (84147-84154,
-- 84163-84170, 84179-84186, 84197-84202, 97447-97450 are on 230319), and no merchant, so Alliance players could neither start the
-- Forever chain from her nor buy replacements. This does for her what 2026_12_06_30 did for Mokvar 230317 in Orgrimmar: the spawn
-- becomes 230319 and takes over 16013's quests, quest-end scripts, greeting and locales; the merchant list and its per-quest
-- unlocks are Mokvar's (2026_12_13_44, same items on live). Safe to run again.

-- the one spawn (guid 20302422, live spot from 2026_12_14_47)
UPDATE `creature` SET `id` = 230319 WHERE `guid` = 20302422 AND `id` IN (16013, 230319);

-- quests: 16013's classic ones join the Forever ones
INSERT IGNORE INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) SELECT 230319, `quest`, 0 FROM `creature_queststarter` WHERE `id` = 16013;
INSERT IGNORE INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) SELECT 230319, `quest`, 0 FROM `creature_questender` WHERE `id` = 16013;

-- quest-end scripts of 16013 (VMaNGOS quest_end_scripts), ids moved up by 100 next to 230319's own row
DELETE FROM `smart_scripts` WHERE `entryorguid` = 230319 AND `source_type` = 0 AND `id` >= 100;
DROP TEMPORARY TABLE IF EXISTS `tmp_deliana_sai`;
CREATE TEMPORARY TABLE `tmp_deliana_sai` AS SELECT * FROM `smart_scripts` WHERE `entryorguid` = 16013 AND `source_type` = 0;
UPDATE `tmp_deliana_sai` SET `entryorguid` = 230319, `id` = `id` + 100, `link` = IF(`link` = 0, 0, `link` + 100);
INSERT INTO `smart_scripts` SELECT * FROM `tmp_deliana_sai`;
DROP TEMPORARY TABLE `tmp_deliana_sai`;
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 230319;

-- greeting: 16013's menu 7071 (text 8333) with live's merchant option; the placeholder "browse your goods" menu 2998006 goes
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 7071 AND `OptionID` = 0;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(7071,123616,0,1,'I have regrets about the items you gave me. Maybe I could buy replacements?',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71542);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 230319;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (230319,7071,71542);
INSERT IGNORE INTO `quest_greeting` SELECT 230319, `Type`, `GreetEmoteType`, `GreetEmoteDelay`, `Greeting`, `VerifiedBuild` FROM `quest_greeting` WHERE `ID` = 16013 AND `Type` = 0;

-- locales she lacked (230319 had only ruRU)
INSERT IGNORE INTO `creature_template_locale` SELECT 230319, `locale`, `Name`, `NameAlt`, `Title`, `TitleAlt`, `VerifiedBuild` FROM `creature_template_locale` WHERE `entry` = 16013;

-- merchant: Mokvar's Tier 0.5 list and its unlock conditions
UPDATE `creature_template` SET `npcflag` = `npcflag` | 128 WHERE `entry` = 230319;
DELETE FROM `npc_vendor` WHERE `entry` = 230319;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`)
SELECT 230319,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,71542 FROM `npc_vendor` WHERE `entry` = 230317;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 23 AND `SourceGroup` = 230319;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT 23,230319,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,REPLACE(`Comment`,'Mokvar','Deliana')
FROM `conditions` WHERE `SourceTypeOrReferenceId` = 23 AND `SourceGroup` = 230317;
