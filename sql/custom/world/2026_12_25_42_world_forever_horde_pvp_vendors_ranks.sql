-- The Horde's PvP vendors in the Hall of Legends ask for the same ranks as the Alliance's in the Champions' Hall, and both weapon
-- vendors sell only what they sell on live.
-- 1. Sergeant Thunderhorn (14581): the 22 Premier High Warlord's weapons, shields and tomes need Rank 14, like Captain O'Neal's
--    (12782). The items carry no rank of their own, so any level 60 could buy them with honor and marks alone.
-- 2. Brave Stonehide (12793): Scout's Tabard Rank 1, insignia Rank 2, the two cloaks Rank 3, necklace Rank 4, the elite tabard
--    Rank 6, like Master Sergeant Biggins (12781).
-- 3. The 26 older Grand Marshal's / High Warlord's weapons per side (item level 80, sold for gold) are not sold on live: Nixi
--    Fireclaw's live list has only the 22 Premier ones, which are item level 68.
-- Conditions: the client's PlayerCondition 156238 (Rank 1), 156239 (2), 156240 (3), 156241 (4), 156243 (6), 156252 (14).
-- Source: PlayerCondition.db2, ItemExtendedCost.db2, Wowhead Forever (Scout's Tabard "Requires Private / Scout (Rank 1)") and the
--    rank tables of the live PvP guides. Safe to run twice.
UPDATE `npc_vendor` SET `PlayerConditionID`=156252 WHERE `entry`=14581 AND `ExtendedCost` IN (11593,11594,11706);
UPDATE `npc_vendor` SET `PlayerConditionID`=156238 WHERE `entry`=12793 AND `item`=272449; -- Scout's Tabard
UPDATE `npc_vendor` SET `PlayerConditionID`=156239 WHERE `entry`=12793 AND `item`=274444; -- insignia
UPDATE `npc_vendor` SET `PlayerConditionID`=156240 WHERE `entry`=12793 AND `item` IN (272578,272589); -- cloaks
UPDATE `npc_vendor` SET `PlayerConditionID`=156241 WHERE `entry`=12793 AND `item`=274968; -- necklace
UPDATE `npc_vendor` SET `PlayerConditionID`=156243 WHERE `entry`=12793 AND `item`=272450; -- elite tabard
DELETE FROM `npc_vendor` WHERE `entry` IN (12782,14581) AND `ExtendedCost`=0 AND (`item` BETWEEN 234542 AND 234590 OR `item` BETWEEN 235473 AND 235481);
