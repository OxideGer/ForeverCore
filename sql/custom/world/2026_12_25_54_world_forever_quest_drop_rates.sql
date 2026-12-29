-- WoW Forever: quest items of open-world creatures drop as often as on live. Most of these rows held the flat 80 that the 1.12 import uses
-- where it had no data; live is mostly 20 to 50. Live rates: Efficient Games loot windows of players on the quest (Data from Efficient Games
-- (https://efficient.games), licensed under CC BY 4.0, builds 70790 to 71309). The method gives 58% where Wowhead Classic has 57.5% over the
-- same 50 creature and item pairs. A creature with 10 or more windows gets its own rate, drawn towards the item's rate over all its creatures;
-- a creature without any gets the item's rate, and only where the row was that 80. Group windows count as 0.84 (group members take turns).
-- Each UPDATE names the old chance, so a later correction is kept. Safe to run again.
-- Gnoll Paw (725): live 48% of 33
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=725 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (500);
UPDATE `creature_loot_template` SET `Chance`=54 WHERE `ItemType`=0 AND `Item`=725 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (117);
-- Large Candle (772): live 45% of 90
UPDATE `creature_loot_template` SET `Chance`=45 WHERE `ItemType`=0 AND `Item`=772 AND ABS(`Chance`-66)<0.01 AND `Entry` IN (475);
-- Red Leather Bandana (829): live 45% of 91
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=829 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (95);
UPDATE `creature_loot_template` SET `Chance`=45 WHERE `ItemType`=0 AND `Item`=829 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (121,122,449,450,481,589,6180);
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=829 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (504);
-- Ghoul Rib (884): live 45% of 31
UPDATE `creature_loot_template` SET `Chance`=41 WHERE `ItemType`=0 AND `Item`=884 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (604);
UPDATE `creature_loot_template` SET `Chance`=44 WHERE `ItemType`=0 AND `Item`=884 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (948);
UPDATE `creature_loot_template` SET `Chance`=45 WHERE `ItemType`=0 AND `Item`=884 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3,570);
-- Red Linen Bandana (1019): live 45% of 47
UPDATE `creature_loot_template` SET `Chance`=47 WHERE `ItemType`=0 AND `Item`=1019 AND ABS(`Chance`-66)<0.01 AND `Entry` IN (474);
-- Shadowhide Pendant (1075): live 37% of 67
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=1075 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (432);
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=1075 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (434);
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=1075 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (429,431,433,579,703);
UPDATE `creature_loot_template` SET `Chance`=44 WHERE `ItemType`=0 AND `Item`=1075 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (568);
-- Ghoul Fang (1129): live 32% of 94
UPDATE `creature_loot_template` SET `Chance`=21 WHERE `ItemType`=0 AND `Item`=1129 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3);
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=1129 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1270);
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=1129 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (604,948);
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=1129 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (210);
UPDATE `creature_loot_template` SET `Chance`=39 WHERE `ItemType`=0 AND `Item`=1129 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (570);
-- Bloodscalp Ear (1519): live 27% of 278
UPDATE `creature_loot_template` SET `Chance`=21 WHERE `ItemType`=0 AND `Item`=1519 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (702);
UPDATE `creature_loot_template` SET `Chance`=26 WHERE `ItemType`=0 AND `Item`=1519 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (587,595,660,697);
UPDATE `creature_loot_template` SET `Chance`=27 WHERE `ItemType`=0 AND `Item`=1519 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (671);
UPDATE `creature_loot_template` SET `Chance`=28 WHERE `ItemType`=0 AND `Item`=1519 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (699);
UPDATE `creature_loot_template` SET `Chance`=29 WHERE `ItemType`=0 AND `Item`=1519 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (597);
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=1519 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (588,701);
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=1519 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (694);
-- Skullsplitter Tusk (1524): live 30% of 178
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `ItemType`=0 AND `Item`=1524 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (667);
UPDATE `creature_loot_template` SET `Chance`=26 WHERE `ItemType`=0 AND `Item`=1524 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (672,780,781);
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=1524 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1059,1061,1062);
UPDATE `creature_loot_template` SET `Chance`=32 WHERE `ItemType`=0 AND `Item`=1524 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (669,670,696,784);
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=1524 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (783);
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=1524 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (782);
-- Rot Blossom (1598): live 47% of 34
UPDATE `creature_loot_template` SET `Chance`=47 WHERE `ItemType`=0 AND `Item`=1598 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (202,531,2454);
-- Skeleton Finger (2378): live 30% of 100
UPDATE `creature_loot_template` SET `Chance`=19 WHERE `ItemType`=0 AND `Item`=2378 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (202);
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=2378 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (200,201,531,725,785,787,1110,2454);
UPDATE `creature_loot_template` SET `Chance`=31 WHERE `ItemType`=0 AND `Item`=2378 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (48);
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=2378 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (203);
-- Crude Flint (2611): live 57% of 32
UPDATE `creature_loot_template` SET `Chance`=52 WHERE `ItemType`=0 AND `Item`=2611 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1012);
-- Lightforge Ingot (2702): live 26% of 31
UPDATE `creature_loot_template` SET `Chance`=26 WHERE `ItemType`=0 AND `Item`=2702 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1418);
-- Darkhound Blood (2858): live 65% of 31
UPDATE `creature_loot_template` SET `Chance`=69 WHERE `ItemType`=0 AND `Item`=2858 AND ABS(`Chance`-35)<0.01 AND `Entry` IN (1547);
-- Scarlet Insignia Ring (2875): live 38% of 108
UPDATE `creature_loot_template` SET `Chance`=32 WHERE `ItemType`=0 AND `Item`=2875 AND ABS(`Chance`-51)<0.01 AND `Entry` IN (1536);
-- Glutton Shackle (3156): live 30% of 76
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=3156 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1779);
-- Darksoul Shackle (3157): live 37% of 32
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=3157 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1782);
-- Pyrewood Shackle (3218): live 40% of 30
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=3218 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1891);
-- Grizzled Bear Heart (3253): live 39% of 92
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=3253 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1797);
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=3253 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1778);
-- Skittering Blood (3254): live 26% of 144
UPDATE `creature_loot_template` SET `Chance`=24 WHERE `ItemType`=0 AND `Item`=3254 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1780);
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=3254 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1781);
-- Lake Creeper Moss (3257): live 27% of 119
UPDATE `creature_loot_template` SET `Chance`=23 WHERE `ItemType`=0 AND `Item`=3257 AND ABS(`Chance`-50)<0.01 AND `Entry` IN (1955);
-- Scavenger Paw (3265): live 54% of 66
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `ItemType`=0 AND `Item`=3265 AND ABS(`Chance`-75)<0.01 AND `Entry` IN (1508);
-- Scarlet Armband (3266): live 49% of 126
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=3266 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1506);
-- Dragonmaw War Banner (3337): live 36% of 44
UPDATE `creature_loot_template` SET `Chance`=34 WHERE `ItemType`=0 AND `Item`=3337 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1057);
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=3337 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1035);
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=3337 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1036,1038);
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=3337 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1034);
-- Dalaran Pendant (3354): live 35% of 46
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=3354 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1912);
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=3354 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1914);
UPDATE `creature_loot_template` SET `Chance`=39 WHERE `ItemType`=0 AND `Item`=3354 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1915);
-- Gray Bear Tongue (3476): live 45% of 53
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=3476 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2351);
-- Mountain Lion Blood (3496): live 42% of 63
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=3496 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2384);
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=3496 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2385,2407);
-- Hillsbrad Human Skull (3692): live 40% of 179
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2503);
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2360);
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2269);
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2268);
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2451);
UPDATE `creature_loot_template` SET `Chance`=39 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2448);
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (232,2260,2261,2264,2265,2305,2333,2335,2403,2427,2428,2436,7073);
UPDATE `creature_loot_template` SET `Chance`=41 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2267,2449,2450);
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2244,2270);
UPDATE `creature_loot_template` SET `Chance`=43 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2266);
UPDATE `creature_loot_template` SET `Chance`=44 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2404);
UPDATE `creature_loot_template` SET `Chance`=47 WHERE `ItemType`=0 AND `Item`=3692 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2387);
-- Helcular's Rod (3708): live 1% of 299
UPDATE `creature_loot_template` SET `Chance`=0.7 WHERE `ItemType`=0 AND `Item`=3708 AND ABS(`Chance`-4)<0.01 AND `Entry` IN (2248);
-- Worn Stone Token (3714): live 41% of 116
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=3714 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2271);
UPDATE `creature_loot_template` SET `Chance`=41 WHERE `ItemType`=0 AND `Item`=3714 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2272,2358,2628);
-- Murloc Head (3716): live 35% of 57
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=3716 AND ABS(`Chance`-20)<0.01 AND `Entry` IN (2377);
-- Yeti Fur (3720): live 32% of 63
UPDATE `creature_loot_template` SET `Chance`=27 WHERE `ItemType`=0 AND `Item`=3720 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2251);
UPDATE `creature_loot_template` SET `Chance`=29 WHERE `ItemType`=0 AND `Item`=3720 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2248);
UPDATE `creature_loot_template` SET `Chance`=31 WHERE `ItemType`=0 AND `Item`=3720 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2249);
UPDATE `creature_loot_template` SET `Chance`=32 WHERE `ItemType`=0 AND `Item`=3720 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4504);
UPDATE `creature_loot_template` SET `Chance`=41 WHERE `ItemType`=0 AND `Item`=3720 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2250);
-- Jungle Stalker Feather (3863): live 35% of 111
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=3863 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (687);
-- Bloodscalp Tusk (3901): live 44% of 149
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=3901 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (701);
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=3901 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (588);
UPDATE `creature_loot_template` SET `Chance`=39 WHERE `ItemType`=0 AND `Item`=3901 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (595,702);
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=3901 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (597);
UPDATE `creature_loot_template` SET `Chance`=45 WHERE `ItemType`=0 AND `Item`=3901 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (587);
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=3901 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (660,699);
UPDATE `creature_loot_template` SET `Chance`=53 WHERE `ItemType`=0 AND `Item`=3901 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (694);
-- Snuff (3910): live 40% of 131
UPDATE `creature_loot_template` SET `Chance`=32 WHERE `ItemType`=0 AND `Item`=3910 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1563);
UPDATE `creature_loot_template` SET `Chance`=34 WHERE `ItemType`=0 AND `Item`=3910 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1561,1565);
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=3910 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4505);
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=3910 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2545,2547,2549);
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=3910 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1564,2548);
UPDATE `creature_loot_template` SET `Chance`=44 WHERE `ItemType`=0 AND `Item`=3910 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1562);
UPDATE `creature_loot_template` SET `Chance`=45 WHERE `ItemType`=0 AND `Item`=3910 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2546,2550,2551,4506);
-- Bloody Bone Necklace (3915): live 25% of 404
UPDATE `creature_loot_template` SET `Chance`=31 WHERE `ItemType`=0 AND `Item`=3915 AND ABS(`Chance`-17)<0.01 AND `Entry` IN (595);
-- Split Bone Necklace (3916): live 40% of 126
UPDATE `creature_loot_template` SET `Chance`=48 WHERE `ItemType`=0 AND `Item`=3916 AND ABS(`Chance`-18)<0.01 AND `Entry` IN (669);
-- Singing Blue Crystal (3917): live 42% of 48
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=3917 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4723);
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=3917 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (676);
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=3917 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (677);
UPDATE `creature_loot_template` SET `Chance`=43 WHERE `ItemType`=0 AND `Item`=3917 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (675);
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=3917 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (674);
-- Singing Crystal Shard (3918): live 35% of 143
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `ItemType`=0 AND `Item`=3918 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (690);
UPDATE `creature_loot_template` SET `Chance`=31 WHERE `ItemType`=0 AND `Item`=3918 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (688);
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=3918 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1551);
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=3918 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1550);
UPDATE `creature_loot_template` SET `Chance`=41 WHERE `ItemType`=0 AND `Item`=3918 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (689);
-- Tumbled Crystal (4106): live 45% of 106
UPDATE `creature_loot_template` SET `Chance`=45 WHERE `ItemType`=0 AND `Item`=4106 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1096);
-- Mote of Myzrael (4435): live 33% of 147
UPDATE `creature_loot_template` SET `Chance`=27 WHERE `ItemType`=0 AND `Item`=4435 AND ABS(`Chance`-50)<0.01 AND `Entry` IN (2574);
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=4435 AND ABS(`Chance`-50)<0.01 AND `Entry` IN (2572);
-- Witherbark Tusk (4503): live 25% of 81
UPDATE `creature_loot_template` SET `Chance`=20 WHERE `ItemType`=0 AND `Item`=4503 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2555);
UPDATE `creature_loot_template` SET `Chance`=22 WHERE `ItemType`=0 AND `Item`=4503 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2556);
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `ItemType`=0 AND `Item`=4503 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2552,2553,2557);
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=4503 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2554);
-- Highland Raptor Eye (4512): live 36% of 139
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=4512 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2560);
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=4512 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2559);
-- Raptor Heart (4513): live 37% of 66
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=4513 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2561);
-- Torn Scroll Fragment (4518): live 1% of 75
UPDATE `creature_loot_template` SET `Chance`=1.3 WHERE `ItemType`=0 AND `Item`=4518 AND ABS(`Chance`-33)<0.01 AND `Entry` IN (2791);
-- Crumpled Scroll Fragment (4519): live 1% of 75
UPDATE `creature_loot_template` SET `Chance`=1.3 WHERE `ItemType`=0 AND `Item`=4519 AND ABS(`Chance`-33)<0.01 AND `Entry` IN (2791);
-- Singed Scroll Fragment (4520): live 1% of 75
UPDATE `creature_loot_template` SET `Chance`=1.3 WHERE `ItemType`=0 AND `Item`=4520 AND ABS(`Chance`-33)<0.01 AND `Entry` IN (2791);
-- Small Stone Shard (4626): live 28% of 81
UPDATE `creature_loot_template` SET `Chance`=28 WHERE `ItemType`=0 AND `Item`=4626 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2735);
-- Bracers of Rock Binding (4628): live 25% of 40
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `ItemType`=0 AND `Item`=4628 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2736);
-- Canvas Scraps (4870): live 46% of 122
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=4870 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3128);
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=4870 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3129);
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=4870 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3192);
UPDATE `creature_loot_template` SET `Chance`=51 WHERE `ItemType`=0 AND `Item`=4870 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3120);
UPDATE `creature_loot_template` SET `Chance`=56 WHERE `ItemType`=0 AND `Item`=4870 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3119);
-- Intact Makrura Eye (4887): live 42% of 76
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=4887 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3104);
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=4887 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3105,3141);
UPDATE `creature_loot_template` SET `Chance`=45 WHERE `ItemType`=0 AND `Item`=4887 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3103);
-- Durotar Tiger Fur (4892): live 43% of 74
UPDATE `creature_loot_template` SET `Chance`=43 WHERE `ItemType`=0 AND `Item`=4892 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3121);
-- Plainstrider Kidney (4894): live 42% of 48
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=4894 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3244);
UPDATE `creature_loot_template` SET `Chance`=41 WHERE `ItemType`=0 AND `Item`=4894 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3245);
UPDATE `creature_loot_template` SET `Chance`=44 WHERE `ItemType`=0 AND `Item`=4894 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3246);
-- Nitroglycerin (5017): live 24% of 75
UPDATE `creature_loot_template` SET `Chance`=20 WHERE `ItemType`=0 AND `Item`=5017 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3378);
UPDATE `creature_loot_template` SET `Chance`=24 WHERE `ItemType`=0 AND `Item`=5017 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (6668);
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `ItemType`=0 AND `Item`=5017 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3377);
UPDATE `creature_loot_template` SET `Chance`=26 WHERE `ItemType`=0 AND `Item`=5017 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3376);
-- Wood Pulp (5018): live 25% of 75
UPDATE `creature_loot_template` SET `Chance`=21 WHERE `ItemType`=0 AND `Item`=5018 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3378);
UPDATE `creature_loot_template` SET `Chance`=25 WHERE `ItemType`=0 AND `Item`=5018 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (6668);
UPDATE `creature_loot_template` SET `Chance`=26 WHERE `ItemType`=0 AND `Item`=5018 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3376);
UPDATE `creature_loot_template` SET `Chance`=27 WHERE `ItemType`=0 AND `Item`=5018 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3377);
-- Sodium Nitrate (5019): live 24% of 75
UPDATE `creature_loot_template` SET `Chance`=23 WHERE `ItemType`=0 AND `Item`=5019 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3377);
UPDATE `creature_loot_template` SET `Chance`=24 WHERE `ItemType`=0 AND `Item`=5019 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3378,6668);
UPDATE `creature_loot_template` SET `Chance`=26 WHERE `ItemType`=0 AND `Item`=5019 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3376);
-- Centaur Bracers (5030): live 38% of 191
UPDATE `creature_loot_template` SET `Chance`=32 WHERE `ItemType`=0 AND `Item`=5030 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3275,3394);
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=5030 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3273,3396);
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=5030 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3272);
UPDATE `creature_loot_template` SET `Chance`=39 WHERE `ItemType`=0 AND `Item`=5030 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (9523,9524);
UPDATE `creature_loot_template` SET `Chance`=41 WHERE `ItemType`=0 AND `Item`=5030 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3397);
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=5030 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3274);
-- Intact Raptor Horn (5055): live 42% of 48
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=5055 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3256,3257);
-- Witchwing Talon (5064): live 32% of 100
UPDATE `creature_loot_template` SET `Chance`=26 WHERE `ItemType`=0 AND `Item`=5064 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3276);
UPDATE `creature_loot_template` SET `Chance`=29 WHERE `ItemType`=0 AND `Item`=5064 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3280);
UPDATE `creature_loot_template` SET `Chance`=32 WHERE `ItemType`=0 AND `Item`=5064 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3277,3279,3452);
UPDATE `creature_loot_template` SET `Chance`=41 WHERE `ItemType`=0 AND `Item`=5064 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3278);
-- Plainstrider Beak (5087): live 46% of 98
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=5087 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3246);
UPDATE `creature_loot_template` SET `Chance`=47 WHERE `ItemType`=0 AND `Item`=5087 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3244);
-- Salty Scorpid Venom (5794): live 54% of 33
UPDATE `creature_loot_template` SET `Chance`=53 WHERE `ItemType`=0 AND `Item`=5794 AND ABS(`Chance`-25)<0.01 AND `Entry` IN (4140);
-- Indurium Flake (5797): live 24% of 123
UPDATE `creature_loot_template` SET `Chance`=20 WHERE `ItemType`=0 AND `Item`=5797 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2893);
UPDATE `creature_loot_template` SET `Chance`=24 WHERE `ItemType`=0 AND `Item`=5797 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2891,5868);
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=5797 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2894);
-- Intact Silithid Carapace (5853): live 24% of 38
UPDATE `creature_loot_template` SET `Chance`=21 WHERE `ItemType`=0 AND `Item`=5853 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4133);
UPDATE `creature_loot_template` SET `Chance`=22 WHERE `ItemType`=0 AND `Item`=5853 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4130);
UPDATE `creature_loot_template` SET `Chance`=31 WHERE `ItemType`=0 AND `Item`=5853 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4131);
-- Silithid Talon (5854): live 39% of 38
UPDATE `creature_loot_template` SET `Chance`=34 WHERE `ItemType`=0 AND `Item`=5854 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4133);
UPDATE `creature_loot_template` SET `Chance`=44 WHERE `ItemType`=0 AND `Item`=5854 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4130,4131);
-- Silithid Heart (5855): live 9% of 35
UPDATE `creature_loot_template` SET `Chance`=5.6 WHERE `ItemType`=0 AND `Item`=5855 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4133);
UPDATE `creature_loot_template` SET `Chance`=8.5 WHERE `ItemType`=0 AND `Item`=5855 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4131);
UPDATE `creature_loot_template` SET `Chance`=13 WHERE `ItemType`=0 AND `Item`=5855 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4130);
-- Centaur Ear (6067): live 18% of 103
UPDATE `creature_loot_template` SET `Chance`=13 WHERE `ItemType`=0 AND `Item`=6067 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4642);
UPDATE `creature_loot_template` SET `Chance`=15 WHERE `ItemType`=0 AND `Item`=6067 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4641);
UPDATE `creature_loot_template` SET `Chance`=18 WHERE `ItemType`=0 AND `Item`=6067 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4632,4633,4634,4635,4636,4637,4639,4643,4645,4646,4647,4648,4649,4651,4652,4653,4654,4655,4656,4657,4658,4659,4704,5059,5600,5601,5602,6068,6069,11559,12976,12977);
UPDATE `creature_loot_template` SET `Chance`=20 WHERE `ItemType`=0 AND `Item`=6067 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4640);
UPDATE `creature_loot_template` SET `Chance`=24 WHERE `ItemType`=0 AND `Item`=6067 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4644);
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=6067 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4638);
-- Coyote Jawbone (6166): live 51% of 175
UPDATE `creature_loot_template` SET `Chance`=47 WHERE `ItemType`=0 AND `Item`=6166 AND ABS(`Chance`-100)<0.01 AND `Entry` IN (2729);
UPDATE `creature_loot_template` SET `Chance`=59 WHERE `ItemType`=0 AND `Item`=6166 AND ABS(`Chance`-100)<0.01 AND `Entry` IN (2727);
-- Hatefury Claw (6246): live 30% of 33
UPDATE `creature_loot_template` SET `Chance`=28 WHERE `ItemType`=0 AND `Item`=6246 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4674);
UPDATE `creature_loot_template` SET `Chance`=29 WHERE `ItemType`=0 AND `Item`=6246 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4673);
UPDATE `creature_loot_template` SET `Chance`=30 WHERE `ItemType`=0 AND `Item`=6246 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4670,4671,4672);
UPDATE `creature_loot_template` SET `Chance`=34 WHERE `ItemType`=0 AND `Item`=6246 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4675);
-- Hatefury Horn (6247): live 29% of 35
UPDATE `creature_loot_template` SET `Chance`=24 WHERE `ItemType`=0 AND `Item`=6247 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4673);
UPDATE `creature_loot_template` SET `Chance`=26 WHERE `ItemType`=0 AND `Item`=6247 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4674);
UPDATE `creature_loot_template` SET `Chance`=29 WHERE `ItemType`=0 AND `Item`=6247 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4671,4675);
UPDATE `creature_loot_template` SET `Chance`=31 WHERE `ItemType`=0 AND `Item`=6247 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4672);
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=6247 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4670);
-- Deviate Hide (6443): live 35% of 62
UPDATE `creature_loot_template` SET `Chance`=29 WHERE `ItemType`=0 AND `Item`=6443 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3631);
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=6443 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3633);
UPDATE `creature_loot_template` SET `Chance`=41 WHERE `ItemType`=0 AND `Item`=6443 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (3632);
-- Crag Coyote Fang (7846): live 23% of 171
UPDATE `creature_loot_template` SET `Chance`=20 WHERE `ItemType`=0 AND `Item`=7846 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2729);
UPDATE `creature_loot_template` SET `Chance`=23 WHERE `ItemType`=0 AND `Item`=7846 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2730);
UPDATE `creature_loot_template` SET `Chance`=32 WHERE `ItemType`=0 AND `Item`=7846 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2728);
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=7846 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2727);
-- Buzzard Gizzard (7847): live 39% of 75
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=7847 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2829);
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=7847 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2831);
UPDATE `creature_loot_template` SET `Chance`=39 WHERE `ItemType`=0 AND `Item`=7847 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (6013);
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=7847 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2830);
-- Rock Elemental Shard (7848): live 26% of 110
UPDATE `creature_loot_template` SET `Chance`=24 WHERE `ItemType`=0 AND `Item`=7848 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2735);
UPDATE `creature_loot_template` SET `Chance`=26 WHERE `ItemType`=0 AND `Item`=7848 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2736,2791,2919);
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=7848 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (92);
-- Dentrium Power Stone (8009): live 15% of 110
UPDATE `creature_loot_template` SET `Chance`=12 WHERE `ItemType`=0 AND `Item`=8009 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4844);
UPDATE `creature_loot_template` SET `Chance`=15 WHERE `ItemType`=0 AND `Item`=8009 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (7091);
UPDATE `creature_loot_template` SET `Chance`=17 WHERE `ItemType`=0 AND `Item`=8009 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4845);
UPDATE `creature_loot_template` SET `Chance`=18 WHERE `ItemType`=0 AND `Item`=8009 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (4846);
-- An'Alleum Power Stone (8052): live 15% of 110
UPDATE `creature_loot_template` SET `Chance`=13 WHERE `ItemType`=0 AND `Item`=8052 AND ABS(`Chance`-55)<0.01 AND `Entry` IN (4844);
UPDATE `creature_loot_template` SET `Chance`=15 WHERE `ItemType`=0 AND `Item`=8052 AND ABS(`Chance`-55)<0.01 AND `Entry` IN (4846);
UPDATE `creature_loot_template` SET `Chance`=17 WHERE `ItemType`=0 AND `Item`=8052 AND ABS(`Chance`-55)<0.01 AND `Entry` IN (4845);
-- Thick Yeti Hide (8973): live 40% of 61
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=8973 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (5293);
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=8973 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (5292);
UPDATE `creature_loot_template` SET `Chance`=40 WHERE `ItemType`=0 AND `Item`=8973 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (7848);
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=8973 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (5295);
-- Woodpaw Gnoll Mane (9237): live 39% of 77
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=9237 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (5253);
UPDATE `creature_loot_template` SET `Chance`=39 WHERE `ItemType`=0 AND `Item`=9237 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (5254,5255,5258);
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=9237 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (5249,5251);
-- Grimtotem Horn (9460): live 64% of 64
UPDATE `creature_loot_template` SET `Chance`=57 WHERE `ItemType`=0 AND `Item`=9460 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (7725);
-- Resilient Sinew (9591): live 46% of 87
UPDATE `creature_loot_template` SET `Chance`=35 WHERE `ItemType`=0 AND `Item`=9591 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2928);
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=9591 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2927);
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=9591 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (2929,5306,7808);
-- Fractured Elemental Shard (11266): live 51% of 61
UPDATE `creature_loot_template` SET `Chance`=52 WHERE `ItemType`=0 AND `Item`=11266 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (7039);
-- Webbed Diemetradon Scale (11830): live 56% of 43
UPDATE `creature_loot_template` SET `Chance`=55 WHERE `ItemType`=0 AND `Item`=11830 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (9164);
-- Webbed Pterrordax Scale (11831): live 50% of 48
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `ItemType`=0 AND `Item`=11831 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (9167);
-- Uncracked Chillwind Horn (12444): live 48% of 50
UPDATE `creature_loot_template` SET `Chance`=51 WHERE `ItemType`=0 AND `Item`=12444 AND ABS(`Chance`-20)<0.01 AND `Entry` IN (7448);
-- Lieutenant's Insignia (14544): live 10% of 137
UPDATE `creature_loot_template` SET `Chance`=8.7 WHERE `ItemType`=0 AND `Item`=14544 AND ABS(`Chance`-20)<0.01 AND `Entry` IN (3197);
-- Skeletal Fragments (14619): live 44% of 68
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `ItemType`=0 AND `Item`=14619 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1784);
UPDATE `creature_loot_template` SET `Chance`=42 WHERE `ItemType`=0 AND `Item`=14619 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1783);
UPDATE `creature_loot_template` SET `Chance`=44 WHERE `ItemType`=0 AND `Item`=14619 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (1785,15121);
-- Southsea Pirate Hat (20519): live 34% of 177
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=20519 AND ABS(`Chance`-50)<0.01 AND `Entry` IN (7857);
-- Silithus Venom Sample (22381): live 31% of 97
UPDATE `creature_loot_template` SET `Chance`=23 WHERE `ItemType`=0 AND `Item`=22381 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (11735,11737);
UPDATE `creature_loot_template` SET `Chance`=32 WHERE `ItemType`=0 AND `Item`=22381 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (11736);
UPDATE `creature_loot_template` SET `Chance`=33 WHERE `ItemType`=0 AND `Item`=22381 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (11739);
UPDATE `creature_loot_template` SET `Chance`=43 WHERE `ItemType`=0 AND `Item`=22381 AND ABS(`Chance`-80)<0.01 AND `Entry` IN (11738);
-- Scrawny Ursera Claw (251918): live 79% of 53
UPDATE `creature_loot_template` SET `Chance`=79 WHERE `ItemType`=0 AND `Item`=251918 AND ABS(`Chance`-57.14)<0.01 AND `Entry` IN (250926);
-- Prideclaw Pelt (252670): live 83% of 72
UPDATE `creature_loot_template` SET `Chance`=83 WHERE `ItemType`=0 AND `Item`=252670 AND ABS(`Chance`-51.28)<0.01 AND `Entry` IN (251245);
-- Harvester Gyrostabilizer (255010): live 18% of 57
UPDATE `creature_loot_template` SET `Chance`=14 WHERE `ItemType`=0 AND `Item`=255010 AND ABS(`Chance`-40)<0.01 AND `Entry` IN (36);
-- Al'Aketh Windstone Charm (255658): live 37% of 134
UPDATE `creature_loot_template` SET `Chance`=36 WHERE `ItemType`=0 AND `Item`=255658 AND ABS(`Chance`-25.64)<0.01 AND `Entry` IN (270201);
-- Pilfered Windstone (257945): live 52% of 115
UPDATE `creature_loot_template` SET `Chance`=53 WHERE `ItemType`=0 AND `Item`=257945 AND ABS(`Chance`-76)<0.01 AND `Entry` IN (251918);
-- Wind Hollow Essence (262357): live 46% of 72
UPDATE `creature_loot_template` SET `Chance`=46 WHERE `ItemType`=0 AND `Item`=262357 AND ABS(`Chance`-31.25)<0.01 AND `Entry` IN (251676);
-- Woodworker's Axe (263972): live 31% of 96
UPDATE `creature_loot_template` SET `Chance`=31 WHERE `ItemType`=0 AND `Item`=263972 AND ABS(`Chance`-100)<0.01 AND `Entry` IN (256434);
-- Pristine Shriekling Feather (265140): live 60% of 58
UPDATE `creature_loot_template` SET `Chance`=60 WHERE `ItemType`=0 AND `Item`=265140 AND ABS(`Chance`-34.15)<0.01 AND `Entry` IN (256092);
-- Bloody Heirloom (265141): live 92% of 56
UPDATE `creature_loot_template` SET `Chance`=90 WHERE `ItemType`=0 AND `Item`=265141 AND ABS(`Chance`-13.64)<0.01 AND `Entry` IN (252665);
UPDATE `creature_loot_template` SET `Chance`=92 WHERE `ItemType`=0 AND `Item`=265141 AND ABS(`Chance`-26.15)<0.01 AND `Entry` IN (252664);
-- Prized Lion Hide (266888): live 61% of 62
UPDATE `creature_loot_template` SET `Chance`=61 WHERE `ItemType`=0 AND `Item`=266888 AND ABS(`Chance`-40)<0.01 AND `Entry` IN (259055);
-- Twilight Finger Bone (267073): live 85% of 56
UPDATE `creature_loot_template` SET `Chance`=84 WHERE `ItemType`=0 AND `Item`=267073 AND ABS(`Chance`-25)<0.01 AND `Entry` IN (256798);
UPDATE `creature_loot_template` SET `Chance`=85 WHERE `ItemType`=0 AND `Item`=267073 AND ABS(`Chance`-25)<0.01 AND `Entry` IN (254560);
UPDATE `creature_loot_template` SET `Chance`=87 WHERE `ItemType`=0 AND `Item`=267073 AND ABS(`Chance`-25)<0.01 AND `Entry` IN (256952);
-- Mudfin Murloc Head (267266): live 47% of 36
UPDATE `creature_loot_template` SET `Chance`=52 WHERE `ItemType`=0 AND `Item`=267266 AND ABS(`Chance`-25)<0.01 AND `Entry` IN (258573);
-- Saltwater Murloc Eye (268344): live 52% of 71
UPDATE `creature_loot_template` SET `Chance`=63 WHERE `ItemType`=0 AND `Item`=268344 AND ABS(`Chance`-33)<0.01 AND `Entry` IN (255898);
-- Beast Entrails (268632): live 45% of 101
UPDATE `creature_loot_template` SET `Chance`=44 WHERE `ItemType`=0 AND `Item`=268632 AND ABS(`Chance`-3.5)<0.01 AND `Entry` IN (255901);
UPDATE `creature_loot_template` SET `Chance`=49 WHERE `ItemType`=0 AND `Item`=268632 AND ABS(`Chance`-7.71)<0.01 AND `Entry` IN (263343);
UPDATE `creature_loot_template` SET `Chance`=48 WHERE `ItemType`=0 AND `Item`=268632 AND ABS(`Chance`-8.55)<0.01 AND `Entry` IN (263348);
-- Savannah Lion Hide (269715): live 74% of 40
UPDATE `creature_loot_template` SET `Chance`=79 WHERE `ItemType`=0 AND `Item`=269715 AND ABS(`Chance`-4.08)<0.01 AND `Entry` IN (3416);
UPDATE `creature_loot_template` SET `Chance`=69 WHERE `ItemType`=0 AND `Item`=269715 AND ABS(`Chance`-31.42)<0.01 AND `Entry` IN (3241);
-- Naga Spinefin (286008): live 33% of 162
UPDATE `creature_loot_template` SET `Chance`=28 WHERE `ItemType`=0 AND `Item`=286008 AND ABS(`Chance`-100)<0.01 AND `Entry` IN (275663);
UPDATE `creature_loot_template` SET `Chance`=37 WHERE `ItemType`=0 AND `Item`=286008 AND ABS(`Chance`-100)<0.01 AND `Entry` IN (275662);
