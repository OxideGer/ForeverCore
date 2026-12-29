-- Vanilla classic_spell_value rows that hide live push 115255 (Forever live hotfixes of 21-23 Dec 2026, imported by hotfixes
-- 2026_12_23_60): the vanilla rows win over the client and hotfix amounts below spell id 1000000, so these drinks and Brain Food
-- kept their old mana per tick (Alterac Spring Water / Blessed Sunfruit Juice / Drink 734, live 919; Brain Food 74/134/209/299,
-- live 94/169/263/375; Drink 26473 366, live 459; Drink 26475 550, live 689). Same rule as 2026_12_20_60: live wins.
-- Safe to run again.
DELETE FROM `classic_spell_value` WHERE (`spell_id`,`effect_index`) IN (
(18140,0),(23698,0),(25696,1),(25701,0),(25703,0),(25887,0),(25889,0),(26261,1),(26402,1),(26473,1),(26475,1));
