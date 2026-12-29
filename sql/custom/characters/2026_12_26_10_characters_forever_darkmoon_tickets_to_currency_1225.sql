-- Darkmoon Prize Tickets became a currency (515) with world 2026_12_26_10, as on live. This turns the old ticket items (19182)
-- that characters still hold into that currency, one ticket item for one ticket, so nobody loses tickets. It covers tickets in
-- bags and the bank (character_inventory) and in the mailbox (mail_items, credited to the receiver).
-- Tickets in a guild bank or up for auction are left as items: they have no single owner to credit.
-- Runs while the server is down (database updates run before the world loads). Safe to run again: the second run finds no
-- ticket items left and adds nothing.

DROP TEMPORARY TABLE IF EXISTS `tmp_dmf_ticket_items`;
CREATE TEMPORARY TABLE `tmp_dmf_ticket_items` (`item` bigint unsigned NOT NULL PRIMARY KEY, `owner` bigint unsigned NOT NULL, `count` int unsigned NOT NULL, `mail` bigint unsigned NOT NULL DEFAULT 0);

INSERT IGNORE INTO `tmp_dmf_ticket_items` (`item`,`owner`,`count`)
SELECT ii.`guid`, ci.`guid`, ii.`count` FROM `item_instance` ii JOIN `character_inventory` ci ON ci.`item`=ii.`guid`
 WHERE ii.`itemEntry`=19182;
INSERT IGNORE INTO `tmp_dmf_ticket_items` (`item`,`owner`,`count`,`mail`)
SELECT ii.`guid`, mi.`receiver`, ii.`count`, mi.`mail_id` FROM `item_instance` ii JOIN `mail_items` mi ON mi.`item_guid`=ii.`guid`
 WHERE ii.`itemEntry`=19182;

INSERT INTO `character_currency` (`CharacterGuid`,`Currency`,`Quantity`,`WeeklyQuantity`,`TrackedQuantity`,`IncreasedCapQuantity`,`EarnedQuantity`,`Flags`)
SELECT t.`owner`, 515, SUM(t.`count`), 0, 0, 0, SUM(t.`count`), 0 FROM `tmp_dmf_ticket_items` t
 JOIN `characters` c ON c.`guid`=t.`owner` GROUP BY t.`owner`
ON DUPLICATE KEY UPDATE `Quantity`=`Quantity`+VALUES(`Quantity`), `EarnedQuantity`=`EarnedQuantity`+VALUES(`EarnedQuantity`);

DELETE ci FROM `character_inventory` ci JOIN `tmp_dmf_ticket_items` t ON t.`item`=ci.`item` JOIN `characters` c ON c.`guid`=t.`owner`;
DELETE mi FROM `mail_items` mi JOIN `tmp_dmf_ticket_items` t ON t.`item`=mi.`item_guid` JOIN `characters` c ON c.`guid`=t.`owner`;
DELETE ii FROM `item_instance` ii JOIN `tmp_dmf_ticket_items` t ON t.`item`=ii.`guid` JOIN `characters` c ON c.`guid`=t.`owner`;
-- a mail that held only tickets is marked as having no items
UPDATE `mail` m JOIN (SELECT DISTINCT `mail` FROM `tmp_dmf_ticket_items` WHERE `mail`<>0) t ON t.`mail`=m.`id`
 LEFT JOIN `mail_items` mi ON mi.`mail_id`=m.`id` SET m.`has_items`=0 WHERE mi.`mail_id` IS NULL;

DROP TEMPORARY TABLE IF EXISTS `tmp_dmf_ticket_items`;
