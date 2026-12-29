-- Open-world chests as live fills them. Ours came from vanilla data where every small chest holds a green weapon or armour piece, a crafting
-- material, a grey piece and food, always one of each. In 128 Battered and Solid Chests opened on live:
--   green weapon or armour in 5 (4 %, ours 100 %), blue in 4 (ours 0.7 expected), recipe in 4 (ours 31 expected)
--   material in about 78 % (ours always), grey or white gear in about 45 % (ours always), potions about 85 % of what ours gave; food as ours
--   stacks: materials 2 on average, potions 2.1, food 1.5 (ours always 1)
--   untranslated mage scrolls in 4 of 44 level 1-15 chests and 6 of 23 of the next band (ours none)
-- Large chests are left alone: 16 of the 20 opened on live held a green, as ours do.
-- Loot tables 2277-2284, 5278, 9931-9933 (Battered, Solid, Iron Bound, Mithril Bound, Tattered, Alliance and Horde chests and strongboxes).
-- Dented Chests (Zephras) gave 9 items on ours, 3 on live: both tables now hold what 24 chests gave on live.
-- Horde Supply Crate 142191 gave food next to its quest item; 16 of 16 on live held only the quest item.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0. Safe to run again.
UPDATE `gameobject_loot_template` SET `Chance`=0.5714 WHERE `Entry`=2277 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=6.5 WHERE `Entry`=2277 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.5769 WHERE `Entry`=2277 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=2277 AND `GroupId`=0 AND `Item` IN (2598,3609);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=2277 AND `GroupId`=0 AND `Item` IN (118);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2277 AND `GroupId`=0 AND `Item` IN (118);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2277 AND `GroupId`=2 AND `Item` IN (765,783,785,2318,2447,2449,2589,2770,2835,2996);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=2277 AND `GroupId`=4 AND `Item` IN (117,159,2070,4536,4540,4604);
UPDATE `gameobject_loot_template` SET `Chance`=0.0179 WHERE `Entry`=2279 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=3.12 WHERE `Entry`=2279 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.1974 WHERE `Entry`=2279 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=2279 AND `GroupId`=0 AND `Item` IN (890,1121,2059,2194,2236,2256,2879,2911,3021,12979,12982,12983,12984,12985,12987,12988,12989,12990,12992,12994,12996,12997,12998,12999,13136);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=2279 AND `GroupId`=0 AND `Item` IN (2406,2407,2408,2409,2553,2555,2598,2601,2881,2882,2883,3393,3394,3609,3610,4292,4293,4294,4345,4346,4347,4348,4349,4408,4409,4410,5972,6271,6342,6344,6347,6348,6375,6390,6391,6716,7288,7360,10316,11038,11039,11081);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=2279 AND `GroupId`=0 AND `Item` IN (118,858,929,2455,3385);
UPDATE `gameobject_loot_template` SET `Chance`=29.75 WHERE `Entry`=2279 AND `GroupId`=0 AND `Item` IN (211786);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2279 AND `GroupId`=0 AND `Item` IN (118,858,929,2455,3385,211786);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2279 AND `GroupId`=2 AND `Item` IN (765,783,785,2318,2319,2447,2449,2450,2452,2453,2589,2592,2770,2771,2835,2836,2838,2996,2997,3355,3356,4232);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=2279 AND `GroupId`=4 AND `Item` IN (117,159,414,422,1179,1205,2070,2287,3770,4536,4537,4538,4540,4541,4542,4604,4605,4606);
UPDATE `gameobject_loot_template` SET `Chance`=0.012 WHERE `Entry`=2280 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=3 WHERE `Entry`=2280 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.225 WHERE `Entry`=2280 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=2280 AND `GroupId`=0 AND `Item` IN (720,890,1121,1717,2011,2059,2098,2194,2236,2256,2800,2878,2879,2911,3021,3203,12979,12982,12983,12984,12985,12987,12988,12989,12990,12992,12994,12996,12997,12998,12999,13005,13010,13011,13012,13016,13024,13031,13032,13041,13049,13057,13062,13079,13094,13097,13099,13114,13131,13136);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=2280 AND `GroupId`=0 AND `Item` IN (2406,2407,2408,2409,2553,2555,2598,2601,2881,2882,2883,3393,3394,3396,3608,3609,3610,3611,3612,4292,4293,4294,4296,4297,4345,4346,4347,4348,4349,4350,4408,4409,4410,4412,5543,5578,5972,6044,6211,6271,6342,6344,6347,6348,6375,6390,6391,6454,6716,7091,7092,7288,7360,7363,7364,10316,11038,11039,11081,11098);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=2280 AND `GroupId`=0 AND `Item` IN (858,929,2455,3385);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2280 AND `GroupId`=0 AND `Item` IN (858,929,2455,3385);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2280 AND `GroupId`=2 AND `Item` IN (783,785,2318,2319,2450,2452,2453,2592,2770,2771,2772,2836,2838,2996,2997,3355,3356,3357,4232,4234,4235,4306);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=2280 AND `GroupId`=4 AND `Item` IN (414,422,1179,1205,2287,3770,4537,4538,4541,4542,4605,4606);
UPDATE `gameobject_loot_template` SET `Chance`=0.012 WHERE `Entry`=2281 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=3 WHERE `Entry`=2281 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.225 WHERE `Entry`=2281 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=2281 AND `GroupId`=0 AND `Item` IN (720,890,1121,1717,2011,2059,2098,2194,2236,2256,2800,2878,2879,2911,3021,3203,12979,12982,12983,12984,12985,12987,12988,12989,12990,12992,12994,12996,12997,12998,12999,13005,13010,13011,13012,13016,13024,13031,13032,13041,13049,13057,13062,13079,13094,13097,13099,13114,13131,13136);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=2281 AND `GroupId`=0 AND `Item` IN (2406,2407,2408,2409,2553,2555,2598,2601,2881,2882,2883,3393,3394,3396,3608,3609,3610,3611,3612,4292,4293,4294,4296,4297,4345,4346,4347,4348,4349,4350,4408,4409,4410,4412,5543,5578,5972,6044,6211,6271,6342,6344,6347,6348,6375,6390,6391,6454,6716,7091,7092,7288,7360,7363,7364,10316,11038,11039,11081,11098);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=2281 AND `GroupId`=0 AND `Item` IN (858,929,2455,3385);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2281 AND `GroupId`=0 AND `Item` IN (858,929,2455,3385);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2281 AND `GroupId`=2 AND `Item` IN (783,785,2318,2319,2450,2452,2453,2592,2770,2771,2772,2836,2838,2996,2997,3355,3356,3357,4232,4234,4235,4306);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=2281 AND `GroupId`=4 AND `Item` IN (414,422,1179,1205,2287,3770,4537,4538,4541,4542,4605,4606);
UPDATE `gameobject_loot_template` SET `Chance`=0.0117 WHERE `Entry`=2282 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=4.1053 WHERE `Entry`=2282 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.4128 WHERE `Entry`=2282 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=2282 AND `GroupId`=0 AND `Item` IN (720,791,890,1121,1717,2011,2059,2098,2194,2236,2256,2277,2278,2299,2565,2721,2800,2877,2878,2879,2911,2912,3020,3021,3203,9395,9405,12974,12979,12982,12983,12984,12985,12987,12988,12989,12990,12992,12994,12996,12997,12998,12999,13005,13010,13011,13012,13016,13019,13024,13031,13032,13033,13037,13041,13045,13048,13049,13057,13062,13063,13079,13084,13087,13094,13097,13099,13106,13108,13114,13124,13127,13131,13136,13137);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=2282 AND `GroupId`=0 AND `Item` IN (2409,2601,2882,2883,3393,3394,3396,3608,3611,3612,3830,3866,3867,3870,3871,3872,4293,4294,4296,4297,4298,4299,4346,4347,4348,4349,4350,4351,4352,4409,4410,4412,4414,5543,5578,5774,5972,6044,6045,6211,6348,6375,6390,6391,6454,6716,7090,7091,7092,7360,7363,7364,7449,7450,10316,10424,10601,11038,11039,11081,11098,11164,11165);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=2282 AND `GroupId`=0 AND `Item` IN (929,1710,3385,3827);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2282 AND `GroupId`=0 AND `Item` IN (929,1710,3385,3827);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2282 AND `GroupId`=2 AND `Item` IN (2319,2453,2771,2772,2838,2997,3355,3356,3357,3818,3821,4232,4234,4235,4305,4306);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=2282 AND `GroupId`=4 AND `Item` IN (422,1205,1707,1708,3770,3771,4538,4539,4542,4544,4606,4607);
UPDATE `gameobject_loot_template` SET `Chance`=0.0063 WHERE `Entry`=2283 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=2.6 WHERE `Entry`=2283 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.3041 WHERE `Entry`=2283 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=2283 AND `GroupId`=0 AND `Item` IN (720,791,890,934,936,937,1121,1265,1713,1714,1715,1716,1717,1718,1722,1726,2011,2059,2098,2194,2236,2256,2276,2277,2278,2299,2565,2721,2800,2802,2815,2877,2878,2879,2911,2912,2951,3020,3021,3203,8006,9385,9395,9405,9434,9435,12974,12979,12982,12983,12984,12985,12987,12988,12989,12990,12992,12994,12996,12997,12998,12999,13005,13010,13011,13012,13016,13017,13019,13020,13024,13025,13026,13029,13031,13032,13033,13034,13037,13038,13041,13042,13045,13048,13049,13051,13054,13057,13058,13062,13063,13064,13068,13071,13079,13081,13084,13087,13088,13093,13094,13095,13097,13099,13100,13103,13105,13106,13108,13110,13114,13115,13117,13119,13121,13124,13127,13129,13131,13132,13136,13137,13138,13145,13199);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=2283 AND `GroupId`=0 AND `Item` IN (2409,2601,2882,2883,3393,3394,3396,3608,3611,3612,3830,3831,3832,3866,3867,3868,3869,3870,3871,3872,3873,3874,4293,4294,4296,4297,4298,4299,4300,4301,4346,4347,4348,4349,4350,4351,4352,4353,4409,4410,4412,4414,4415,4416,4417,5543,5578,5774,5972,5974,6044,6045,6211,6348,6375,6390,6391,6454,6716,7084,7085,7086,7090,7091,7092,7360,7363,7364,7449,7450,7452,7453,7975,7976,7992,8029,8385,8386,8387,9293,10300,10301,10302,10312,10316,10424,10601,10603,10604,10605,10606,11038,11039,11081,11098,11164,11165,11167,11168,11202,11204);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=2283 AND `GroupId`=0 AND `Item` IN (929,1710,3385,3827,3928,6149);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2283 AND `GroupId`=0 AND `Item` IN (929,1710,3385,3827);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2283 AND `GroupId`=2 AND `Item` IN (2319,2453,2771,2772,2838,2997,3355,3356,3357,3818,3821,4232,4234,4235,4304,4305,4306,4338,4339,4625,8146,8169,8831);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=2283 AND `GroupId`=4 AND `Item` IN (422,1205,1645,1707,1708,3770,3771,3927,4538,4539,4542,4544,4599,4601,4602,4606,4607,4608);
UPDATE `gameobject_loot_template` SET `Chance`=0.0091 WHERE `Entry`=2284 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=3.7142 WHERE `Entry`=2284 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.6923 WHERE `Entry`=2284 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=2284 AND `GroupId`=0 AND `Item` IN (791,934,936,937,1265,1713,1714,1715,1716,1717,1718,1722,1726,2276,2277,2278,2299,2565,2721,2802,2815,2877,2878,2912,2951,3020,8006,9385,9395,9405,9434,9435,12974,13017,13019,13020,13025,13026,13029,13033,13034,13037,13038,13042,13045,13048,13051,13054,13058,13063,13064,13068,13071,13079,13081,13084,13087,13088,13093,13094,13095,13100,13103,13105,13106,13108,13110,13114,13115,13117,13119,13121,13124,13127,13129,13132,13137,13138,13145,13199);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=2284 AND `GroupId`=0 AND `Item` IN (3612,3830,3831,3832,3866,3867,3868,3869,3870,3871,3872,3873,3874,4297,4298,4299,4300,4301,4351,4352,4353,4414,4415,4416,4417,5774,5974,6044,6045,6211,7084,7085,7086,7090,7091,7449,7450,7452,7453,7975,7976,7992,8029,8385,8386,8387,9293,10300,10301,10302,10312,10424,10601,10603,10604,10605,10606,11164,11165,11167,11168,11202,11204);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=2284 AND `GroupId`=0 AND `Item` IN (1710,3827,3928,6149);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2284 AND `GroupId`=0 AND `Item` IN (1710,3827);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=2284 AND `GroupId`=2 AND `Item` IN (2772,3357,3818,3821,4234,4235,4304,4305,4306,4338,4339,4625,8146,8169,8831);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=2284 AND `GroupId`=4 AND `Item` IN (1645,1707,1708,3771,3927,4539,4544,4599,4601,4602,4607,4608);
UPDATE `gameobject_loot_template` SET `Chance`=0.0068 WHERE `Entry`=5278 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=3.25 WHERE `Entry`=5278 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.5422 WHERE `Entry`=5278 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=5278 AND `GroupId`=0 AND `Item` IN (754,791,934,936,937,1265,1713,1714,1715,1716,1717,1718,1720,1722,1726,2276,2277,2278,2299,2564,2565,2721,2802,2815,2877,2878,2912,2951,3020,4090,4091,8006,9385,9395,9405,9433,9434,9435,12974,13017,13018,13019,13020,13021,13025,13026,13029,13033,13034,13035,13037,13038,13039,13042,13043,13045,13046,13048,13051,13054,13055,13058,13063,13064,13065,13068,13071,13074,13076,13079,13081,13082,13084,13087,13088,13089,13093,13094,13095,13100,13102,13103,13105,13106,13108,13109,13110,13112,13114,13115,13117,13119,13121,13124,13125,13127,13128,13129,13132,13134,13137,13138,13139,13145,13199);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=5278 AND `GroupId`=0 AND `Item` IN (3395,3612,3830,3831,3832,3866,3867,3868,3869,3870,3871,3872,3873,3874,4297,4298,4299,4300,4301,4351,4352,4353,4414,4415,4416,4417,5774,5974,6044,6045,6211,7084,7085,7086,7090,7091,7449,7450,7452,7453,7975,7976,7989,7990,7991,7992,7993,8028,8029,8385,8386,8387,8389,8390,9293,9295,9297,9298,10300,10301,10302,10312,10315,10320,10424,10601,10603,10604,10605,10606,10608,11164,11165,11167,11168,11202,11204,11208,11224,11225,11226,12682,12683);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=5278 AND `GroupId`=0 AND `Item` IN (1710,3827,3928,6149);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=5278 AND `GroupId`=0 AND `Item` IN (1710,3827);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=5278 AND `GroupId`=2 AND `Item` IN (2772,3357,3818,3821,4234,4235,4304,4305,4306,4338,4339,4625,8146,8169,8831,8838,8839);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=5278 AND `GroupId`=4 AND `Item` IN (1645,1707,1708,3771,3927,4539,4544,4599,4601,4602,4607,4608);
UPDATE `gameobject_loot_template` SET `Chance`=0.0084 WHERE `Entry`=9931 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=5.5714 WHERE `Entry`=9931 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.7031 WHERE `Entry`=9931 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=9931 AND `GroupId`=0 AND `Item` IN (754,1203,1607,1713,1714,1715,1716,1718,1720,1721,1722,2564,2802,2815,4090,4091,5266,6660,7734,8190,9433,9434,11302,13008,13009,13014,13017,13018,13021,13022,13026,13027,13029,13030,13034,13035,13038,13039,13042,13043,13046,13051,13052,13054,13055,13058,13059,13064,13065,13066,13067,13068,13071,13073,13074,13076,13082,13085,13088,13089,13095,13100,13102,13109,13111,13112,13115,13117,13120,13122,13125,13126,13128,13132,13134,13138,13139,13144,13145,13199);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=9931 AND `GroupId`=0 AND `Item` IN (3395,3868,3869,4301,4417,7452,7453,7975,7976,7989,7990,7991,7992,7993,8028,8029,8385,8386,8387,8389,8390,9293,9295,9297,9298,10300,10301,10302,10312,10315,10320,10603,10604,10605,10606,10608,11202,11204,11208,11224,11225,11226,12682,12683,12684,12685,12689,12691,12692,13486,13487,13488,13489,14466,14467,14470,14474,14478,14479,14484,15731,15737,16043,16215,16218,16220);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=9931 AND `GroupId`=0 AND `Item` IN (3928,6149);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=9931 AND `GroupId`=2 AND `Item` IN (4304,4338,4339,4625,8146,8169,8831,8838,8839,13463,13464);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=9931 AND `GroupId`=4 AND `Item` IN (1645,3927,4599,4601,4602,4608,8766,8932,8948,8950,8952,8953);
UPDATE `gameobject_loot_template` SET `Chance`=0.0087 WHERE `Entry`=9932 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=9.75 WHERE `Entry`=9932 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.6429 WHERE `Entry`=9932 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=9932 AND `GroupId`=0 AND `Item` IN (754,1203,1607,1713,1720,1721,1973,2564,2815,4090,4091,4696,5266,6660,7734,8190,9402,9433,11302,13002,13003,13004,13007,13008,13009,13013,13014,13018,13021,13022,13026,13027,13030,13035,13036,13039,13040,13043,13044,13046,13047,13052,13053,13055,13056,13059,13060,13065,13066,13067,13070,13071,13072,13073,13074,13076,13077,13082,13085,13089,13091,13096,13101,13102,13109,13111,13112,13115,13118,13120,13122,13125,13126,13128,13130,13134,13135,13139,13144,13146);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=9932 AND `GroupId`=0 AND `Item` IN (3395,7989,7990,7991,7993,8028,8029,8389,8390,9295,9297,9298,10312,10315,10320,10605,10606,10608,11208,11224,11225,11226,12682,12683,12684,12685,12689,12691,12692,12693,12694,12695,12697,12702,12703,12704,12711,13486,13487,13488,13489,13490,13492,13493,13518,14466,14467,14470,14474,14478,14479,14484,14489,14491,14492,14494,14496,14497,14498,14499,14501,15731,15737,15743,15745,15746,15755,15757,15765,16043,16051,16055,16215,16218,16220,16245,16251);
UPDATE `gameobject_loot_template` SET `Chance`=21.25 WHERE `Entry`=9932 AND `GroupId`=0 AND `Item` IN (3928);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=9932 AND `GroupId`=2 AND `Item` IN (4339,8146,8838,8839,13463,13464,13465);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=9932 AND `GroupId`=4 AND `Item` IN (1645,3927,4599,4601,4602,4608,8766,8932,8948,8950,8952,8953);
UPDATE `gameobject_loot_template` SET `Chance`=0.013 WHERE `Entry`=9933 AND `GroupId`=1;
UPDATE `gameobject_loot_template` SET `Chance`=19.5 WHERE `Entry`=9933 AND `GroupId`=2;
UPDATE `gameobject_loot_template` SET `Chance`=0.9375 WHERE `Entry`=9933 AND `GroupId`=3;
UPDATE `gameobject_loot_template` SET `Chance`=0.05 WHERE `Entry`=9933 AND `GroupId`=0 AND `Item` IN (1203,1607,1721,1973,2564,4696,5266,6660,7734,8190,9402,11302,13002,13003,13004,13007,13008,13009,13013,13014,13022,13027,13030,13036,13040,13044,13046,13047,13052,13053,13056,13059,13060,13065,13066,13067,13070,13072,13073,13077,13085,13091,13096,13101,13111,13118,13120,13122,13125,13126,13130,13135,13139,13144,13146);
UPDATE `gameobject_loot_template` SET `Chance`=0.07 WHERE `Entry`=9933 AND `GroupId`=0 AND `Item` IN (3395,11226,12682,12683,12684,12685,12689,12691,12692,12693,12694,12695,12697,12702,12703,12704,12711,12713,13486,13487,13488,13489,13490,13492,13493,13518,14466,14467,14470,14474,14478,14479,14484,14489,14491,14492,14494,14496,14497,14498,14499,14501,14504,14506,14507,14508,15731,15737,15743,15745,15746,15755,15757,15765,16043,16051,16055,16215,16218,16220,16245,16251);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=3 WHERE `Entry`=9933 AND `GroupId`=2 AND `Item` IN (13463,13464,13465);
UPDATE `gameobject_loot_template` SET `MinCount`=1,`MaxCount`=2 WHERE `Entry`=9933 AND `GroupId`=4 AND `Item` IN (8766,8932,8948,8950,8952,8953);
DELETE FROM `gameobject_loot_template` WHERE `Entry` IN (2277,2279,2280,2281) AND `ItemType`=1 AND `Item` IN (9302550,9302610);
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(2277,1,9302550,9,0,1,0,1,1,'Untranslated mage scroll (live 4 of 44 chests)'),
(2279,1,9302550,9,0,1,0,1,1,'Untranslated mage scroll (live 4 of 44 chests)'),
(2280,1,9302610,26,0,1,0,1,1,'Untranslated mage scroll (live 6 of 23 chests)'),
(2281,1,9302610,26,0,1,0,1,1,'Untranslated mage scroll (live 6 of 23 chests)');
DELETE FROM `gameobject_loot_template` WHERE `Entry`=6751 AND `ItemType`=0 AND `Item` IN (1645,3927,4599,4601,4602,4608);
DELETE FROM `gameobject_loot_template` WHERE `Entry` IN (139192,139194);
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(139192,0,118,33.3333,0,1,0,1,3,'Dented Chest: Minor Healing Potion (live 8 of 24 chests)'),
(139192,0,765,4.1667,0,1,0,1,3,'Dented Chest: Silverleaf (live 1 of 24 chests)'),
(139192,0,774,8.3333,0,1,0,1,1,'Dented Chest: Malachite (live 2 of 24 chests)'),
(139192,0,1369,4.1667,0,1,0,1,1,'Dented Chest: Ragged Leather Belt (live 1 of 24 chests)'),
(139192,0,1372,4.1667,0,1,0,1,1,'Dented Chest: Ragged Cloak (live 1 of 24 chests)'),
(139192,0,1376,4.1667,0,1,0,1,1,'Dented Chest: Frayed Cloak (live 1 of 24 chests)'),
(139192,0,1411,4.1667,0,1,0,1,1,'Dented Chest: Withered Staff (live 1 of 24 chests)'),
(139192,0,1413,4.1667,0,1,0,1,1,'Dented Chest: Feeble Sword (live 1 of 24 chests)'),
(139192,0,1415,8.3333,0,1,0,1,1,'Dented Chest: Carpenter''s Mallet (live 2 of 24 chests)'),
(139192,0,1417,4.1667,0,1,0,1,1,'Dented Chest: Beaten Battle Axe (live 1 of 24 chests)'),
(139192,0,1429,4.1667,0,1,0,1,1,'Dented Chest: Patchwork Cloak (live 1 of 24 chests)'),
(139192,0,2318,12.5,0,1,0,1,2,'Dented Chest: Light Leather (live 3 of 24 chests)'),
(139192,0,2447,8.3333,0,1,0,1,1,'Dented Chest: Peacebloom (live 2 of 24 chests)'),
(139192,0,2449,4.1667,0,1,0,1,1,'Dented Chest: Earthroot (live 1 of 24 chests)'),
(139192,0,2589,16.6667,0,1,0,1,3,'Dented Chest: Linen Cloth (live 4 of 24 chests)'),
(139192,0,2644,4.1667,0,1,0,1,1,'Dented Chest: Loose Chain Cloak (live 1 of 24 chests)'),
(139192,0,2770,8.3333,0,1,0,1,1,'Dented Chest: Copper Ore (live 2 of 24 chests)'),
(139192,0,2773,4.1667,0,1,0,1,1,'Dented Chest: Cracked Shortbow (live 1 of 24 chests)'),
(139192,0,9753,4.1667,0,1,0,1,1,'Dented Chest: Nomad Buckler (live 1 of 24 chests)'),
(139192,0,252022,12.5,0,1,0,1,2,'Dented Chest: Galestrider Jerky (live 3 of 24 chests)'),
(139192,0,252028,33.3333,0,1,0,1,3,'Dented Chest: Fresh Gustberry Bread (live 8 of 24 chests)'),
(139192,0,252030,37.5,0,1,0,1,2,'Dented Chest: Pungent Skycheddar (live 9 of 24 chests)'),
(139192,0,252031,33.3333,0,1,0,1,2,'Dented Chest: Crisp Spring Water (live 8 of 24 chests)'),
(139192,0,252032,25,0,1,0,1,2,'Dented Chest: Red Delicious Stormapple (live 6 of 24 chests)'),
(139192,0,267474,16.6667,0,1,0,1,2,'Dented Chest: Galeswept Forestshroom (live 4 of 24 chests)'),
(139192,1,9302550,8.3333,0,1,0,1,1,'Dented Chest: untranslated mage scroll (live 2 of 24 chests)'),
(139194,0,118,33.3333,0,1,0,1,3,'Dented Chest: Minor Healing Potion (live 8 of 24 chests)'),
(139194,0,765,4.1667,0,1,0,1,3,'Dented Chest: Silverleaf (live 1 of 24 chests)'),
(139194,0,774,8.3333,0,1,0,1,1,'Dented Chest: Malachite (live 2 of 24 chests)'),
(139194,0,1369,4.1667,0,1,0,1,1,'Dented Chest: Ragged Leather Belt (live 1 of 24 chests)'),
(139194,0,1372,4.1667,0,1,0,1,1,'Dented Chest: Ragged Cloak (live 1 of 24 chests)'),
(139194,0,1376,4.1667,0,1,0,1,1,'Dented Chest: Frayed Cloak (live 1 of 24 chests)'),
(139194,0,1411,4.1667,0,1,0,1,1,'Dented Chest: Withered Staff (live 1 of 24 chests)'),
(139194,0,1413,4.1667,0,1,0,1,1,'Dented Chest: Feeble Sword (live 1 of 24 chests)'),
(139194,0,1415,8.3333,0,1,0,1,1,'Dented Chest: Carpenter''s Mallet (live 2 of 24 chests)'),
(139194,0,1417,4.1667,0,1,0,1,1,'Dented Chest: Beaten Battle Axe (live 1 of 24 chests)'),
(139194,0,1429,4.1667,0,1,0,1,1,'Dented Chest: Patchwork Cloak (live 1 of 24 chests)'),
(139194,0,2318,12.5,0,1,0,1,2,'Dented Chest: Light Leather (live 3 of 24 chests)'),
(139194,0,2447,8.3333,0,1,0,1,1,'Dented Chest: Peacebloom (live 2 of 24 chests)'),
(139194,0,2449,4.1667,0,1,0,1,1,'Dented Chest: Earthroot (live 1 of 24 chests)'),
(139194,0,2589,16.6667,0,1,0,1,3,'Dented Chest: Linen Cloth (live 4 of 24 chests)'),
(139194,0,2644,4.1667,0,1,0,1,1,'Dented Chest: Loose Chain Cloak (live 1 of 24 chests)'),
(139194,0,2770,8.3333,0,1,0,1,1,'Dented Chest: Copper Ore (live 2 of 24 chests)'),
(139194,0,2773,4.1667,0,1,0,1,1,'Dented Chest: Cracked Shortbow (live 1 of 24 chests)'),
(139194,0,9753,4.1667,0,1,0,1,1,'Dented Chest: Nomad Buckler (live 1 of 24 chests)'),
(139194,0,252022,12.5,0,1,0,1,2,'Dented Chest: Galestrider Jerky (live 3 of 24 chests)'),
(139194,0,252028,33.3333,0,1,0,1,3,'Dented Chest: Fresh Gustberry Bread (live 8 of 24 chests)'),
(139194,0,252030,37.5,0,1,0,1,2,'Dented Chest: Pungent Skycheddar (live 9 of 24 chests)'),
(139194,0,252031,33.3333,0,1,0,1,2,'Dented Chest: Crisp Spring Water (live 8 of 24 chests)'),
(139194,0,252032,25,0,1,0,1,2,'Dented Chest: Red Delicious Stormapple (live 6 of 24 chests)'),
(139194,0,267474,16.6667,0,1,0,1,2,'Dented Chest: Galeswept Forestshroom (live 4 of 24 chests)'),
(139194,1,9302550,8.3333,0,1,0,1,1,'Dented Chest: untranslated mage scroll (live 2 of 24 chests)');
