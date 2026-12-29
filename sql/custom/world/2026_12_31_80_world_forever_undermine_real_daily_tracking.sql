-- WoW Forever: the Tarnished Undermine Real (currency 3469) drops once a day per boss again, as 2026_11_29_50 meant.
-- 2026_11_29_50 gave each of the 94 dungeon bosses a hidden daily tracking quest (ids 9346901-9346994) through a loot row of
-- ItemType 3, and the coin row a condition "only while that quest is not done today". The tracking rows were written with
-- MaxCount 1, but the loader takes a tracking quest row only with MinCount 1 and MaxCount 0, so all 94 were dropped at start
-- ("tracking quest has count other than 1 ... skipped" in DBErrors.log). With no tracking quest, the daily quest was never
-- done and every kill paid the coin. Only those rows change. Running it again changes nothing.
UPDATE `creature_loot_template` SET `MaxCount` = 0
WHERE `ItemType` = 3 AND `Item` BETWEEN 9346901 AND 9346994 AND `MinCount` = 1 AND `MaxCount` = 1;
