-- Winter Veil: A Gently Shaken Gift as on live. Ours had the old pair of quests: 8767 (gift 21270, roast) for warriors and rogues and
-- 8788 (gift 21271, eggnog) for everyone else. Item 21271 is named "DEPRECATED ITEM" in the game client, which is what players saw.
-- On live quest 8788 is closed: the server gives no data for it in any build from 70790 to 71619, while 8767 is open. The gift 21270
-- holds the roast and the eggnog (public Forever data of 25 December 2026). Safe to run again.
UPDATE `quest_template_addon` SET `AllowableClasses`=0 WHERE `ID`=8767 AND `AllowableClasses`=9;
-- 8788 is not offered any more. The present still takes it back from a player who has it in the quest log.
DELETE FROM `gameobject_queststarter` WHERE `id`=180746 AND `quest`=8788;
-- Gifts 21271 that players already have keep their eggnog.
DELETE FROM `item_loot_template` WHERE `Entry`=21270 AND `Item` IN (21235,21241);
INSERT INTO `item_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(21270,0,21235,100,0,1,0,5,5,'Gently Shaken Gift: Winter Veil Roast'),
(21270,0,21241,100,0,1,0,5,5,'Gently Shaken Gift: Winter Veil Eggnog');
