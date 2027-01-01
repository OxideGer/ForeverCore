-- Hyjal Summit (raid 2981): Jereman 278025 <Wild God> stands at the foot of the stairs in The Rootspire. Creature and quests are in
-- 2026_12_26_17, which has the spot beside Nythus as INFERRED. Spot: Wowhead map 37.7 44.2, floor at the foot of the stairs (client map
-- data). INFERRED: the facing. Safe to run again.
DELETE FROM `creature` WHERE `guid` = 48182702;
UPDATE `creature` SET `position_x` = -5056.6, `position_y` = 4885.0, `position_z` = 1086.45, `orientation` = 4.71239 WHERE `guid` = 48199502 AND `id` = 278025;
