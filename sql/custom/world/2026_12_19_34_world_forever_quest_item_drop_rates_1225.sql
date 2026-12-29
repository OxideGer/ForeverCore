-- Quest item drop rates to WoW Forever live (rates only apply while a quest needs the item).
-- Based on EG Link loot data (CC BY 4.0), kills by players who had the quest in their log, all builds 70532-71542:
--   Uncracked Chillwind Horn 12444 (4809 Chillwind Horns, 92859): 21 drops in 50 quest kills of 7448/7449 = 42 %. We had 20 %.
--   Silithus Venom Sample 22381 (8913-8920, 84155-84162, 10493, 97411): 30 drops in 100 quest kills of 11735-11739 = 30 %. We had 80 %.
-- Wowhead WoW Forever "Dropped by" counts (read 2026-12-25) are lower, 31.4 % (12444 from 7448) and 12.5 % (22381 from 11735), as
-- they appear to count kills by players without the quest too, so the quest-only EG rates are used. 7447 has no live data and
-- takes its two siblings' rate.
UPDATE `creature_loot_template` SET `Chance`=42, `Comment`='WoW Forever live, quest kills 21/50' WHERE `Entry` IN (7447,7448,7449) AND `Item`=12444 AND `ItemType`=0;
UPDATE `creature_loot_template` SET `Chance`=30, `Comment`='WoW Forever live, quest kills 30/100' WHERE `Entry` IN (11735,11736,11737,11738,11739) AND `Item`=22381 AND `ItemType`=0;
