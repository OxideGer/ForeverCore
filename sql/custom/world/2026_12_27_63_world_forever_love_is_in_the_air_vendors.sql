-- Love is in the Air: Love Token 21815, Perfume Bottle 21829 and Cologne Bottle 21833 are sold by innkeepers only while the
-- event (game_event 8) runs. On live they were never on sale outside the event (449 visits to 35 of these innkeepers).
-- Moves the 44 innkeepers' all-year npc_vendor rows to game_event_npc_vendor (keyed by spawn guid; each has one spawn).
INSERT IGNORE INTO `game_event_npc_vendor` (`eventEntry`,`guid`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`)
SELECT 8, c.`guid`, v.`slot`, v.`item`, v.`maxcount`, v.`incrtime`, v.`ExtendedCost`, v.`type`, v.`BonusListIDs`, v.`PlayerConditionID`, v.`IgnoreFiltering`
FROM `npc_vendor` v JOIN `creature` c ON c.`id` = v.`entry`
WHERE v.`item` IN (21815,21829,21833);
DELETE FROM `npc_vendor` WHERE `item` IN (21815,21829,21833);
