-- WoW Forever: potions and food from ordinary kills as live, after Blizzard's change of 17 December 2026 (mana potions twice as often, food a bit less).
-- The doubling itself is in 2026_12_25_51. Counted on live over 13,800 looted creatures (Efficient Games, https://efficient.games, licensed under
-- CC BY 4.0, builds 71309-71619): potions of level 1-49 match ours; from level 50 on Major Mana Potion drops half as often as ours (28 where ours expects
-- 63) and Major Healing Potion two thirds (56 where ours expects 79); food and drinks three quarters (162 for 222) and below level 50 335 for 389.
-- Quartermaster Zigris: neither potion in 13 kills, ours gave both every time. Safe to run again: only rows with the old comment change.
UPDATE `creature_loot_template` SET `Chance`=ROUND(`Chance`*0.5,4), `Comment`='VMaNGOS 1.12 [x0.5 live 1225] [x2 1217]'
WHERE `ItemType`=0 AND `Item`=13444 AND `Chance`<10 AND `Comment`='VMaNGOS 1.12 [x2 1217]';
UPDATE `creature_loot_template` SET `Chance`=ROUND(`Chance`*0.68,4), `Comment`='VMaNGOS 1.12 [x0.68 live 1225]'
WHERE `ItemType`=0 AND `Item`=13446 AND `Chance`<10 AND `Comment`='VMaNGOS 1.12';
UPDATE `creature_loot_template` SET `Chance`=IF(`Item`=13444,1.5,1.7), `Comment`='like the other elites of Blackrock Spire (live: 0 of 13 kills)'
WHERE `Entry`=9736 AND `ItemType`=0 AND `Item` IN (13444,13446);
UPDATE `creature_loot_template` l JOIN `creature_classic_level` c ON c.`entry`=l.`Entry`
SET l.`Chance`=ROUND(l.`Chance`*IF(c.`level_max`>=50,0.75,0.87),4), l.`Comment`='VMaNGOS 1.12 [food as live 1225]'
WHERE l.`ItemType`=0 AND l.`Chance`<15 AND l.`Comment`='VMaNGOS 1.12' AND l.`Item` IN (117,159,414,422,787,1179,1205,1645,1707,1708,2070,2287,3770,3771,3927,
  4536,4537,4538,4539,4540,4541,4542,4544,4599,4601,4602,8766,8932,8950,8952,8953);
