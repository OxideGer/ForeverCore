-- Three dungeon loot differences from live (data: Efficient Games live loot windows, CC BY 4.0). VMaNGOS has ours in all three,
-- so these are Forever changes.
--   Shallow Grave 128308 / 128403 (Zul'Farrak): ours gives 18-129 / 20-131 copper. Live opened them 30 times (build 71091) and no
--   window held coins, while the same build records coins for the other chests that give them. Items are unchanged.
--   Supply Crate 176224 (Stratholme, loot 13646): ours drops one of each; live drops stacks. Average per drop on live (28 crates,
--   71139-71619): Morning Glory Dew 8766 11.2, Alterac Swiss 8932 8.5, Greater Mana Potion 6149 3.1, Superior Healing Potion 3928
--   2.7. Live shows totals per build, not each stack, so the ranges are inferred: their middle matches the live average, and the
--   one crate seen alone (3 Dew, 3 Swiss, 3 mana, 2 healing) sets the low end of Dew and Swiss. Drop chances stay (live 26-28 of
--   28, ours 84-93 %). Runecloth 13180 (ours 1-2, live 1.5 a drop) already matches.
--   Gahz'rilla 7273 (Zul'Farrak): skinnable on live (Rugged Leather 8170 x2). Ours had no skinning loot. He takes the skinning
--   table of the Strashaz Hydra 4374 (level 47 hydra, Rugged Leather 81 %), inferred from one live skinning.
-- Each change is guarded on the old value, so running it again changes nothing.
UPDATE `gameobject_template_addon` SET `mingold` = 0, `maxgold` = 0 WHERE `entry` = 128308 AND `mingold` = 18 AND `maxgold` = 129;
UPDATE `gameobject_template_addon` SET `mingold` = 0, `maxgold` = 0 WHERE `entry` = 128403 AND `mingold` = 20 AND `maxgold` = 131;

UPDATE `gameobject_loot_template` SET `MinCount` = 3, `MaxCount` = 19 WHERE `Entry` = 13646 AND `Item` = 8766 AND `MinCount` = 1 AND `MaxCount` = 1;
UPDATE `gameobject_loot_template` SET `MinCount` = 3, `MaxCount` = 14 WHERE `Entry` = 13646 AND `Item` = 8932 AND `MinCount` = 1 AND `MaxCount` = 1;
UPDATE `gameobject_loot_template` SET `MinCount` = 1, `MaxCount` = 5 WHERE `Entry` = 13646 AND `Item` = 6149 AND `MinCount` = 1 AND `MaxCount` = 1;
UPDATE `gameobject_loot_template` SET `MinCount` = 1, `MaxCount` = 4 WHERE `Entry` = 13646 AND `Item` = 3928 AND `MinCount` = 1 AND `MaxCount` = 1;

UPDATE `creature_template_difficulty` SET `SkinLootID` = 4374 WHERE `Entry` = 7273 AND `DifficultyID` = 0 AND `SkinLootID` = 0;
