-- Rows of the original game that the Forever client and the live realm no longer follow.
--
-- Firestone (Major, Greater, ...): putting one on a weapon is a 3 sec cast (11 of 11 on live, 2.5 to 2.9 sec with haste), not instant.
DELETE FROM `classic_spell_info` WHERE `spell_id` IN (758,17945,17947,17949) AND `cast_ms` = 0;

-- Food and drink: 1 sec shared cooldown in the client data, not 60 (on live the same food was eaten again within 5 to 55 sec 190 times).
DELETE FROM `classic_spell_info` WHERE `category_recovery_ms` = 60000 AND `spell_id` IN
(430,431,432,433,434,435,1127,1129,1131,1133,1135,1137,2639,5004,5005,5006,5007,6410,7737,9177,10250,10256,10257,18124,18140,18229,18230,18231,
18232,18233,18234,21149,22731,22734,23698,24355,24800,25660,25696,25697,26030,26261,26402,26473,26475,28616,29007,29008,29073,29220);

-- Barkskin costs no mana in the client data; ours charged 15% of base mana while the tooltip showed no cost.
DELETE FROM `classic_spell_cost` WHERE `spell_id` = 22812;
