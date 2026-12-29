-- Live has no Darkmoon ticket hand-in quests at Gelvas Grimegate (14828): EG Link saw his shop but no quest offered or taken.
-- The prizes are bought with the ticket currency instead (see 2026_12_26_10). This takes the old ticket-item
-- hand-ins (5 Tickets ... 1200 Tickets) off him. Kept as its own file: a player still holding old ticket items 19182
-- can no longer spend them once this runs.
DELETE FROM `creature_queststarter` WHERE `id`=14828 AND `quest` IN (7930,7931,7932,7933,7934,7935,7936,7940,7981,9249);
DELETE FROM `creature_questender` WHERE `id`=14828 AND `quest` IN (7930,7931,7932,7933,7934,7935,7936,7940,7981,9249);
