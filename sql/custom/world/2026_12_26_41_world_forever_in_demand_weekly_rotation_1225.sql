-- WoW Forever: Pix Xizzix's In Demand quests (96075 Blackrock Legal Records, 96076 Ancient Elven Curiosities, 96087 Plague Records,
-- 96088 Titan Relics) as on the live realm: one of them is offered at a time, it changes and can be done again each week, and it
-- leaves the quest log at the weekly reset.
-- Live: the quest log and Pix's quest list call them repeatable and "resets on a schedule" (frequency 3); Pix offered only one of
-- them in each live week seen (EG Link npcs.json offers: 96088 in 71139/71309/71427, 96075 in 71346, 96087 in 71542; Data from
-- Efficient Games, https://efficient.games, CC BY 4.0); flagsEx REMOVE_ON_WEEKLY_RESET (already ours); Blizzard's 13 Nov hotfix
-- notes: removed from the quest log on weekly reset.
-- With this commit's core change a quest with ResetByScheduler and REMOVE_ON_WEEKLY_RESET counts as weekly (Quest::IsWeekly), so
-- the weekly quest pool below rotates it. 96076 has no live scan of its own: same family, same flags. Safe to run again.
UPDATE `quest_template` SET `ResetByScheduler`=1 WHERE `ID` IN (96075,96076,96087,96088);
DELETE FROM `quest_pool_members` WHERE `questId` IN (96075,96076,96087,96088);
DELETE FROM `quest_pool_template` WHERE `poolId`=48199500;
INSERT INTO `quest_pool_template` (`poolId`,`numActive`,`description`) VALUES (48199500,1,'Pix Xizzix - In Demand (weekly)');
INSERT INTO `quest_pool_members` (`questId`,`poolId`,`poolIndex`,`description`) VALUES
(96075,48199500,0,'In Demand - Blackrock Legal Records'),
(96076,48199500,1,'In Demand - Ancient Elven Curiosities'),
(96087,48199500,2,'In Demand - Plague Records'),
(96088,48199500,3,'In Demand - Titan Relics');
