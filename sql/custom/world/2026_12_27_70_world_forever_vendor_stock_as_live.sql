-- WoW Forever: what vendors sell, as on live.
-- Live lists: Efficient Games (https://efficient.games), licensed under CC BY 4.0, 656 vendors over builds 70205-71619, and public Forever data,
-- 620 vendors, 150 of them not in the first. The two never disagree on anything below. Safe to run again.

-- 1. Recipes don't run out on live: each of these was seen on sale without a stock number at every visit (only 5640, 5643, 6474 and 6475 are
--    limited there). INFERRED for the vendors of the same recipes nobody has reported yet.
UPDATE `npc_vendor` SET `maxcount`=0,`incrtime`=0 WHERE `type`=1 AND `maxcount`>0 AND `item` IN (
  3735,4609,5489,5642,5771,5772,5786,5787,5788,5789,5973,6047,6053,6054,
  6055,6056,6057,6068,6270,6272,6274,6275,6342,6349,6377,6401,7088,7089,
  7114,7362,7451,7560,7613,7995,8385,8409,9301,9302,9305,10311,10314,10317,
  10321,10323,10325,10326,10602,10728,10858,11039,11101,11163,12162,12163,12164,12228,
  12229,12231,12232,12233,12240,13309,13310,13477,13478,14469,14472,14481,14488,15740,
  15756,16041,16042,16046,16047,16050,16217,16767,18647,18648,18649,18650,18651,18652,
  18731,22729);

-- 2. Limited goods of which live has had more in stock than ours ever held.
UPDATE `npc_vendor` SET `maxcount`=2 WHERE `type`=1 AND `maxcount` BETWEEN 1 AND 1 AND (`entry`,`item`) IN ((1198,11303),(1313,785),(1448,4363),(2626,6533),(3335,5643),(3413,4363),(3479,4765),(3495,4371),(3682,4766),(4574,6533),(5519,4363),(9544,4363),(13476,1478),(257008,6533));
UPDATE `npc_vendor` SET `maxcount`=3 WHERE `type`=1 AND `maxcount` BETWEEN 1 AND 2 AND (`entry`,`item`) IN ((1313,2449),(6730,4404),(8305,2449),(9544,4404));
UPDATE `npc_vendor` SET `maxcount`=4 WHERE `type`=1 AND `maxcount` BETWEEN 1 AND 3 AND (`entry`,`item`) IN ((2682,4364),(3346,10940),(5519,4357),(6730,4357),(11185,4364));
UPDATE `npc_vendor` SET `maxcount`=5 WHERE `type`=1 AND `maxcount` BETWEEN 1 AND 4 AND (`entry`,`item`) IN ((4200,6308));

-- 3. Limited on live, endless on ours. Restock time INFERRED (2 hours, the most common one). Railee Thriceforged had no restock time at all, so the
--    server threw her row away at start.
UPDATE `npc_vendor` SET `maxcount`=1,`incrtime`=7200 WHERE `type`=1 AND `maxcount`=0 AND (`entry`,`item`) IN ((262471,8489),(268745,277508),(3410,287063));
UPDATE `npc_vendor` SET `maxcount`=5,`incrtime`=7200 WHERE `type`=1 AND `maxcount`=0 AND `entry`=256675 AND `item` IN (4603,6289,6303,6308,6362,8959);
UPDATE `npc_vendor` SET `incrtime`=7200 WHERE `type`=1 AND `maxcount`>0 AND `incrtime`=0 AND `entry`=257422 AND `item`=11303;

-- 4. No vendor on live sells these cooked fish (only Bhalir Firebrew has Striped Yellowtail); they sell the raw fish, five of each. Three vendors had no
--    raw fish yet (INFERRED for them).
DELETE FROM `npc_vendor` WHERE `type`=1 AND `ExtendedCost`=0 AND `item` IN (787,4592,4593,4594,8957,21552) AND `entry` IN (
  383,1678,1684,2842,3086,3178,3497,3540,4200,4221,4255,4305,4307,5814,6727,6738,6791,6807,
  7943,8137,8931,10367,11187,12962,14731);
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry` IN (383,4255,10367) AND `item` IN (4603,6289,6303,6308,6362,8959);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(383,101,4603,5,7200,0,1,0,0),(383,102,6289,5,7200,0,1,0,0),(383,103,6303,5,7200,0,1,0,0),(383,104,6308,5,7200,0,1,0,0),(383,105,6362,5,7200,0,1,0,0),(383,106,8959,5,7200,0,1,0,0),
(4255,101,4603,5,7200,0,1,0,0),(4255,102,6289,5,7200,0,1,0,0),(4255,103,6303,5,7200,0,1,0,0),(4255,104,6308,5,7200,0,1,0,0),(4255,105,6362,5,7200,0,1,0,0),(4255,106,8959,5,7200,0,1,0,0),
(10367,101,4603,5,7200,0,1,0,0),(10367,102,6289,5,7200,0,1,0,0),(10367,103,6303,5,7200,0,1,0,0),(10367,104,6308,5,7200,0,1,0,0),(10367,105,6362,5,7200,0,1,0,0),(10367,106,8959,5,7200,0,1,0,0);

-- 5. Never seen at any live vendor, on sale at 49 and 26 vendors here: Lethargy Root and Arcane Dust.
DELETE FROM `npc_vendor` WHERE `type`=1 AND `item` IN (3777,17019);

-- 6. Leftovers of the 2024/25 season realms (runes, Scarlet Enclave and Ahn'Qiraj sets, season recipes, season reputation gear). None is on any live
--    list, in live loot or in the Forever item set of wowsims/forever (MIT).
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=1440 AND `item` IN (216748); -- Milton Sheaf
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=1684 AND `item` IN (208855); -- Khara Deepwater
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=2482 AND `item` IN (217282); -- Zarena Cromwind
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=2670 AND `item` IN (217258); -- Xizk Goodstitch
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=3180 AND `item` IN (209874); -- Dark Iron Entrepreneur
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=3291 AND `item` IN (208833); -- Greishan Ironstove
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=3364 AND `item` IN (215369,215370); -- Borya
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=3497 AND `item` IN (208773); -- Kilxx
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=3536 AND `item` IN (210330); -- Kris Legace
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=4047 AND `item` IN (216748); -- Zor Lonetree
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=4168 AND `item` IN (215369,215370); -- Elynna
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=5411 AND `item` IN (217280); -- Krinkle Goodsteel
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=6568 AND `item` IN (217244); -- Vizzklick
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=7852 AND `item` IN (217271); -- Pratt McGrubben
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=7854 AND `item` IN (217271); -- Jangdor Swiftstrider
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=9499 AND `item` IN (220168,227902); -- Plugger Spazzring
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=10856 AND `item` IN (227813,227814,227815,227816,227817,227818,227819,227859,227888); -- Argent Quartermaster Hasana
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=10857 AND `item` IN (227813,227814,227815,227816,227817,227818,227819,227859,227888); -- Argent Quartermaster Lightspark
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=11036 AND `item` IN (239512,239513,239514,239515,239516,239517,239518,239519,239520,239521,239522,239523,239524,239525,239526,239527,
  239529,239530,239531,239532,239533,239534,239535,239536,239537,239538,239539,239540,239541,239542,239543,239544,
  239547,239548,239549,239550,239551,239552,239553,239554,239555,239556,239557,239558,239559,239560,239561,239562,
  239565,239572,239574,239575,239577,239581,239582,239583,239584,239585,239586,239587,239588,239589,239590,239591,
  240020,240021,240022,240023,240024,240025,240026,240027,240028,240029,240030,240031,240032,240033,240034,240035,
  240036,240037,240038,240039,240040,240041,240042,240043,240044,240045,240046,240047,240048,240049,240050,240051,
  240052,240053,240054,240055,240056,240057,240058,240059,240060,240061,240062,240063,240064,240065,240066,240067,
  240068,240069,240070,240071,240072,240073,240074,240075,240076,240077,240078,240079,240080,240081,240082,240083,
  240084,240085,240086,240087,240088,240089,240090,240091,240092,240093,240095,240096,240097,240098,240099,240100,
  240101,240102,240103,240104,240105,240106,240107,240108,240109,240110,240122,240123,240124,240125,240126,240127,
  240128,240129,240130,240131,240134,240135,240136,240137,240138,240139,240140,240141,240142,240143,240144,240145,
  240146,240147,240148,240149,240150,240151,240152,240153,246055,246056,246057,246058,246059,246060,246061,246062); -- Leonid Barthalomew the Revered
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=11278 AND `item` IN (228313); -- Magnus Frostwake
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=11536 AND `item` IN (227813,227814,227815,227816,227817,227818,227819,227859,227888,233197,233198); -- Quartermaster Miranda Breechlock
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=11557 AND `item` IN (227803,227804,227805,227807,227808,227809,227810,227862,228190,233209,233217); -- Meilosh
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=11874 AND `item` IN (228309); -- Masat T'andr
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=12944 AND `item` IN (228981); -- Lokhtos Darkbargainer
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=12957 AND `item` IN (227898); -- Blimo Gadgetspring
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=13278 AND `item` IN (228979); -- Duke Hydraxis
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=14371 AND `item` IN (228303); -- Shen'dralar Provisioner
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=14753 AND `item` IN (211498,211500,211856,211857,212580,212581,212582,212583,237814,237815,237817,237818,237819,237825); -- Illiyana Moonblaze
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=14754 AND `item` IN (211499,211500,211856,211857,212584,212585,212586,212587); -- Kelm Hargunth
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=14921 AND `item` IN (232610); -- Rin'wosho the Trader
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=15192 AND `item` IN (234016,234017,234018,234019,234020,234021,234022,234023,234024,234025,234026,234027,234028,234029,234030,234031,
  234032,234033,234034,234035,234198,234199,234200,234201,234202,234436,234437,234438,234439,234440,234964,234965,
  234966,234967,234968); -- Anachronos
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=15282 AND `item` IN (233200,233250); -- Aurel Goldleaf
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=15419 AND `item` IN (234271,234272); -- Kania
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=17068 AND `item` IN (232434,232437,232443); -- Chief Expeditionary Requisitioner Enkles
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=17070 AND `item` IN (232434,232437,232443); -- Apothecary Quinard
-- These sold nothing else, so they are no vendors any more.
DELETE FROM `gossip_menu_option` WHERE `OptionNpc`=1 AND (`MenuID`,`OptionID`) IN ((5065,2),(6539,15),(6567,0));
UPDATE `creature_template` SET `npcflag`=`npcflag`&~128 WHERE `entry` IN (1440,4047,11036,13278,15192,15282,17068,17070) AND NOT EXISTS (SELECT 1 FROM `npc_vendor` v WHERE v.`entry`=`creature_template`.`entry`);

-- 7. The epic mounts vanilla took off sale (the first set of level 60 mounts, named below). Not sold on live by Lelanai (4 visits) and Zjolnir (2); INFERRED for the others.
DELETE FROM `npc_vendor` WHERE `type`=1 AND `item` IN (12302,12303,12330,12351,12353,12354,13317,13326,13327,13328,13329,8586); -- Reins of the Frostsaber, Reins of the Nightsaber, Horn of the Red Wolf, Horn of the Arctic Wolf, White Stallion Bridle, Palomino Bridle, Whistle of the Ivory Raptor, White Mechanostrider Mod A, Icy Blue Mechanostrider Mod A, Black Ram, Frost Ram, Whistle of the Mottled Red Raptor

-- 8. Goods these vendors don't have on live although the rest of their list was seen (up to 572 visits).
DELETE FROM `npc_vendor` WHERE `type`=1 AND `item`=8925 AND `entry` IN (1456,2381,2393,3367,4561,4775,4877,5100,5163,5817,6301,8363,8934,12028); -- Crystal Vial
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry`=14624 AND `item` IN (117,159,1179,1205,1645,1708,2287,2515,2519,3030,3033,3107,3108,3135,3137,3770,3771,4470,
  4471,4497,4498,4599,8766,8952,11284,11285,15326,15327); -- Master Smith Burninate: smithing goods only
DELETE FROM `npc_vendor` WHERE `type`=1 AND (`entry`,`item`) IN ((3322,3025),(4555,2947),(4555,3111),(1462,11285),(3168,277716),(11188,14526),(4610,250999),(1313,250999));

-- 9. Gorhak asks for Carved Centaur Totem (254432), not money (two recipes were even free).
UPDATE `npc_vendor` SET `ExtendedCost`=10963 WHERE `entry`=253139 AND `type`=1 AND `ExtendedCost`=0 AND `item` IN (249486,249489,252833,253974,254682,274491);
UPDATE `npc_vendor` SET `ExtendedCost`=10962 WHERE `entry`=253139 AND `type`=1 AND `ExtendedCost`=0 AND `item` IN (250979,250985,251390,251458,269901,269903);

-- 10. Lunar Festival: the two Coin of Ancestry prices (5 coins, 1 coin) had ids Forever's client doesn't have, so the server refused every one of these rows.
UPDATE `npc_vendor` SET `ExtendedCost`=11914 WHERE `ExtendedCost`=2581 AND `type`=1 AND `entry` IN (15864,15909);
UPDATE `npc_vendor` SET `ExtendedCost`=11915 WHERE `ExtendedCost`=2580 AND `type`=1 AND `entry` IN (15864,15909);

-- 11. Missing goods. Nelanna Keeneye's signets: 8 Enchanted Thorium Bars and an Azerothian Diamond. Formula: Enchant Boots - Speed: price INFERRED from the
--     other formulas of its skill. Rix Xizzix also has Filcher's Cowl 219343 on live; what he asks for it isn't known, so it is left out.
DELETE FROM `npc_vendor` WHERE `type`=1 AND (`entry`,`item`) IN ((266861,275968),(266861,275969),(266861,275970),(266861,275971),(266861,277519),
  (248199,289560),
  (214954,19141),(214954,11122),(214954,221315),(214954,221316),(214954,4984),
  (13420,34261),(13420,34262),
  (13432,34261),(13432,34262),
  (13429,34261),(13429,34262),
  (13433,34262),(13433,34319),
  (2803,11291),
  (3081,4536));
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(266861,200,275968,0,0,11688,1,0,71619),(266861,201,275969,0,0,11688,1,0,71619),(266861,202,275970,0,0,11688,1,0,71619),(266861,203,275971,0,0,11688,1,0,71619),(266861,204,277519,0,0,0,1,0,71619),
(248199,200,289560,0,0,11857,1,163433,71619),(214954,200,19141,0,0,0,1,0,71619),(214954,201,11122,0,0,0,1,0,71619),(214954,202,221315,0,0,0,1,0,71619),(214954,203,221316,0,0,0,1,0,71619),
(214954,204,4984,0,0,0,1,0,71619),(13420,200,34261,0,0,0,1,0,71619),(13420,201,34262,0,0,0,1,0,71619),(13432,200,34261,0,0,0,1,0,71619),(13432,201,34262,0,0,0,1,0,71619),
(13429,200,34261,0,0,0,1,0,71619),(13429,201,34262,0,0,0,1,0,71619),(13433,200,34262,0,0,0,1,0,71619),(13433,201,34319,0,0,0,1,0,71619),(2803,200,11291,0,0,0,1,0,71619),
(3081,200,4536,0,0,0,1,0,71619);

-- 12. Two vendors that still had the stock of a later expansion: Lenedil Moonwing (general goods) and Alfred Copperworth (drinks and cheese).
DELETE FROM `npc_vendor` WHERE `type`=1 AND `entry` IN (43411,32631);
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(43411,1,159,0,0,0,1,0,71619),(43411,2,1179,0,0,0,1,0,71619),(43411,3,1205,0,0,0,1,0,71619),(43411,4,1645,0,0,0,1,0,71619),(43411,5,1708,0,0,0,1,0,71619),(43411,6,2512,0,0,0,1,0,71619),
(43411,7,2515,0,0,0,1,0,71619),(43411,8,2516,0,0,0,1,0,71619),(43411,9,2519,0,0,0,1,0,71619),(43411,10,2946,0,0,0,1,0,71619),(43411,11,2947,0,0,0,1,0,71619),(43411,12,3030,0,0,0,1,0,71619),
(43411,13,3033,0,0,0,1,0,71619),(43411,14,3107,0,0,0,1,0,71619),(43411,15,3108,0,0,0,1,0,71619),(43411,16,3111,0,0,0,1,0,71619),(43411,17,3131,0,0,0,1,0,71619),(43411,18,3135,0,0,0,1,0,71619),
(43411,19,3137,0,0,0,1,0,71619),(43411,20,4470,0,0,0,1,0,71619),(43411,21,4471,0,0,0,1,0,71619),(43411,22,4496,0,0,0,1,0,71619),(43411,23,4497,0,0,0,1,0,71619),(43411,24,4498,0,0,0,1,0,71619),
(43411,25,5042,0,0,0,1,0,71619),(43411,26,5048,0,0,0,1,0,71619),(43411,27,11284,0,0,0,1,0,71619),(43411,28,11285,0,0,0,1,0,71619),(43411,29,11291,0,0,0,1,0,71619),(43411,30,15326,0,0,0,1,0,71619),
(43411,31,15327,0,0,0,1,0,71619),(32631,1,159,0,0,0,1,0,71619),(32631,2,414,0,0,0,1,0,71619),(32631,3,422,0,0,0,1,0,71619),(32631,4,1179,0,0,0,1,0,71619),(32631,5,1205,0,0,0,1,0,71619),
(32631,6,1645,0,0,0,1,0,71619),(32631,7,1707,0,0,0,1,0,71619),(32631,8,1708,0,0,0,1,0,71619),(32631,9,2070,0,0,0,1,0,71619),(32631,10,2593,0,0,0,1,0,71619),(32631,11,2594,0,0,0,1,0,71619),
(32631,12,2595,0,0,0,1,0,71619),(32631,13,2596,0,0,0,1,0,71619),(32631,14,2723,0,0,0,1,0,71619),(32631,15,3927,0,0,0,1,0,71619),(32631,16,8766,0,0,0,1,0,71619),(32631,17,8932,0,0,0,1,0,71619);
