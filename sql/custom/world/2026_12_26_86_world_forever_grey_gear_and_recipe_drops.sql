-- Grey gear and world-drop recipes of ordinary open-world creatures as live. Counted on live per looted creature (cloth, green gear and most
-- white gear of the same corpses match ours, so the count is sound):
--   grey weapons and armour: level 1-5 about 30 % (ours 2.5 %), level 6 20 %, 7-9 16 %, 10 14 %, 11-15 11 %, 16-19 8 %, 20-30 5.7 %, above that 4 %
--   (ours 2.5 % for every level). The same creatures drop them as on ours, but beasts of level 6-30 never do (0 of 992 at level 6-23).
--   recipes, patterns and plans any creature can drop (below 0.05 % each): 24 on live where ours expects 105, so a quarter of the chance.
-- Elites, dungeon creatures and Forever's own zones are not touched. Grey gear sits in the reference tables 30017, 30018, 30037, 30008, 30040.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0. Safe to run again.
DELETE l FROM `creature_loot_template` l
JOIN `creature_template` t ON t.`entry`=l.`Entry` AND t.`Classification`=0 AND t.`type`=1 AND t.`entry`<200000
JOIN `creature_classic_level` c ON c.`entry`=l.`Entry` AND c.`level_max` BETWEEN 6 AND 30
WHERE l.`ItemType`=1 AND l.`Item` IN (30017,30018,30037,30008,30040);
UPDATE `creature_loot_template` l
JOIN `creature_template` t ON t.`entry`=l.`Entry` AND t.`Classification`=0 AND t.`entry`<200000
JOIN `creature_classic_level` c ON c.`entry`=l.`Entry`
JOIN (SELECT `Entry`,COUNT(*) AS `n` FROM `creature_loot_template` WHERE `ItemType`=1 AND `Item` IN (30017,30018,30037,30008,30040) GROUP BY `Entry`) g ON g.`Entry`=l.`Entry`
SET l.`Chance`=ROUND(CASE WHEN c.`level_max`<=5 THEN 30 WHEN c.`level_max`=6 THEN 20 WHEN c.`level_max`<=9 THEN 16 WHEN c.`level_max`=10 THEN 14
    WHEN c.`level_max`<=15 THEN 11 WHEN c.`level_max`<=19 THEN 8 WHEN c.`level_max`<=30 THEN 5.7 ELSE 4 END/g.`n`,3),
    l.`Comment`='Grey gear by level (live)'
WHERE l.`ItemType`=1 AND l.`Item` IN (30017,30018,30037,30008,30040);
UPDATE `creature_loot_template` l
JOIN `creature_template` t ON t.`entry`=l.`Entry` AND t.`Classification`=0
SET l.`Chance`=l.`Chance`*0.25, l.`Comment`='VMaNGOS 1.12 [world recipe x0.25 1225]'
WHERE l.`ItemType`=0 AND l.`Chance`<0.05 AND l.`Comment`='VMaNGOS 1.12' AND l.`Item` IN (2406,2407,2408,2409,2553,2555,2598,2601,2698,2700,2881,2882,2883,3393,3394,3395,3396,3608,3609,3610,3611,3612,3830,3831,3832,3866,3867,3868,3869,3870,3871,3872,3873,3874,3875,4292,4293,4294,4296,4297,4298,4299,4300,4301,4345,4346,4347,4348,4349,4350,4351,4352,4353,4354,4356,4408,4409,4410,4412,4414,4415,4416,4417,5543,5578,5774,5972,5974,6044,6045,6046,6211,6271,6342,6344,6347,6348,6375,6390,6391,6454,6661,6663,6716,7084,7085,7086,7090,7091,7092,7288,7360,7363,7364,7449,7450,7452,7453,7975,7976,7989,7990,7991,7992,7993,8028,8029,8384,8385,8386,8387,8389,8390,9293,9295,9297,9298,10300,10301,10302,10312,10315,10316,10320,10424,10601,10603,10604,10605,10606,10608,11038,11039,11081,11098,11164,11165,11167,11168,11202,11204,11208,11224,11225,11226,11614,11615,11732,11733,11734,11736,11737,12261,12682,12683,12684,12685,12689,12691,12692,12693,12694,12695,12697,12702,12703,12704,12711,12713,12827,13486,13487,13488,13489,13490,13492,13493,13518,14466,14467,14470,14474,14478,14479,14484,14489,14491,14492,14494,14496,14497,14498,14499,14501,14504,14506,14507,14508,15731,15737,15743,15745,15746,15755,15757,15765,16043,16044,16051,16055,16215,16218,16220,16245,16251,17706,17722,20546,22890,22891);
