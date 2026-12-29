-- WoW Forever: loot that live has and we lack, and a few rates that are far off.
-- Counts in the comments are looted corpses, objects or containers in the live data (Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0, builds 70790 to 71309),
-- helped by LibForeverLoot (MIT, by Danpiel). Clam pearls: 308 Thick-shelled and 318 Big-mouth clams. Safe to run again.

DELETE FROM `item_loot_template` WHERE `ItemType`=0 AND (`Entry`,`Item`) IN ((271994,272016),(271994,272015),(271994,7076),(271994,7082),(271994,7080),(271994,13464),(271994,16203),(271994,15409),(293714,13463),(293714,13465),(293714,16203),(293714,10620),(293714,13468),(293714,248822),(293714,20520),(249900,13467));
INSERT INTO `item_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(271994,0,272016,67,0,1,1,1,1,'Gold Nugget: Undermine Satchel, live 6 opened'),
(271994,0,272015,33,0,1,1,1,1,'Huge Quartz Gem: Undermine Satchel, live 6 opened'),
(271994,0,7076,17,0,1,2,4,6,'Essence of Earth: Undermine Satchel, live 6 opened'),
(271994,0,7082,17,0,1,2,4,6,'Essence of Air: Undermine Satchel, live 6 opened'),
(271994,0,7080,17,0,1,2,3,5,'Essence of Water: Undermine Satchel, live 6 opened'),
(271994,0,13464,17,0,1,2,5,7,'Golden Sansam: Undermine Satchel, live 6 opened'),
(271994,0,16203,16,0,1,2,1,1,'Greater Eternal Essence: Undermine Satchel, live 6 opened'),
(271994,0,15409,16,0,1,2,1,1,'Refined Deeprock Salt: Undermine Satchel, live 6 opened'),
(293714,0,13463,30,0,1,1,6,7,'Dreamfoil: Damaged Undermine Supply Crate, live 4 opened'),
(293714,0,13465,15,0,1,1,5,7,'Mountain Silversage: Damaged Undermine Supply Crate, live 4 opened'),
(293714,0,16203,15,0,1,1,2,3,'Greater Eternal Essence: Damaged Undermine Supply Crate, live 4 opened'),
(293714,0,10620,25,0,1,1,5,6,'Thorium Ore: Damaged Undermine Supply Crate, live 4 opened'),
(293714,0,13468,15,0,1,0,1,1,'Black Lotus: Damaged Undermine Supply Crate, live 4 opened'),
(293714,0,248822,15,0,1,0,1,1,'Death Lotus: Damaged Undermine Supply Crate, live 4 opened'),
(293714,0,20520,15,0,1,0,1,1,'Dark Rune: Damaged Undermine Supply Crate, named in the hotfix of 11 December, chance a guess'),
(249900,0,13467,100,0,1,0,1,1,'Icecap: Regurgitated Seed Pod, live 1 opened');

DELETE FROM `gameobject_loot_template` WHERE `ItemType`=0 AND (`Entry`,`Item`) IN ((640104,269739),(649094,271893),(137455,6456),(145374,275997),(139206,291005),(13646,274964));
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(640104,0,269739,32,0,1,1,1,1,'Bloody Tuft of Fur: Sprung Trap, live 19 of 59'),
(649094,0,271893,33,0,1,1,1,1,'Bad Rock: Rock Pile, live 20 of 60'),
(137455,0,6456,36,0,1,1,1,1,'Acidic Slime: Construct Parts, live 5 of 14'),
(145374,0,275997,100,1,1,0,1,1,'Cracked Sentry Core: Fragmented Sentry, live 16 of 16'),
(139206,0,291005,100,0,1,0,5,5,'Camper''s Lure: Fishing Rack, live 2 of 2'),
(13646,0,274964,18,0,1,0,1,3,'Mote of Unstable Magic: Supply Crate, live 5 of 28');

DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND (`Entry`,`Item`) IN ((8961,277959),(5423,255645),(7443,3730),(10806,3730),(256801,4603),(258574,4603),(249229,12662),(5278,11474),(260235,12206),(254566,256036),(254566,256037),(254567,256037),(254567,256036),(272228,5567),(272228,4306),(248362,755),(249491,10450),(249493,274151),(249493,4581),(249493,1688),(257017,4582),(257017,4583),(260429,2589),(244525,11411),(244525,11409),(253272,260347),(249228,272973),(244525,249796),(7153,249796),(7154,249796),(7155,249796),(7156,249796),(7157,249796),(7158,249796),(252063,249796),(252096,249796),(252116,249796),(259876,249796));
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8961,0,277959,52,1,1,0,1,1,'Putrescent Wolf Organs: live 7 of 13'),
(5423,0,255645,4.5,0,1,0,1,1,'Swollen Venom Sac: live 2 of 45'),
(7443,0,3730,38,0,1,0,1,1,'Big Bear Meat: live 5 of 13'),
(10806,0,3730,45,0,1,0,1,1,'Big Bear Meat: live 2 of 2'),
(256801,0,4603,11,0,1,0,2,3,'Raw Spotted Yellowtail: live 4 of 36'),
(258574,0,4603,7,0,1,0,1,3,'Raw Spotted Yellowtail: live 3 of 42'),
(249229,0,12662,9,0,1,0,1,1,'Demonic Rune: live 2 of 22'),
(5278,0,11474,5,0,1,0,1,1,'Sprite Darter Egg: live 4 of 73'),
(260235,0,12206,37,0,1,0,1,1,'Tender Crab Meat: live 3 of 8'),
(254566,0,256036,70,0,1,0,1,1,'Handful of Dirt: live 5 of 7'),
(254566,0,256037,30,0,1,0,1,1,'Grass Clippings: live 2 of 7'),
(254567,0,256037,70,0,1,0,1,1,'Grass Clippings: live 2 of 2'),
(254567,0,256036,30,0,1,0,1,1,'Handful of Dirt: as Rowdy Rose'),
(272228,0,5567,55,0,1,0,1,1,'Silver Hook: live 5 of 9'),
(272228,0,4306,33,0,1,0,2,3,'Silk Cloth: live 3 of 9'),
(248362,0,755,80,0,1,0,1,1,'Melted Candle: live 4 of 5'),
(249491,0,10450,42,0,1,0,1,1,'Undamaged Hippogryph Feather: live 3 of 7'),
(249493,0,274151,60,0,1,0,1,1,'Tender Nightsaber Haunch: live 2 of 3'),
(249493,0,4581,30,0,1,0,1,1,'Patch of Fine Fur: live 1 of 3'),
(249493,0,1688,20,0,1,0,1,1,'Long Soft Tail: live 1 of 3'),
(257017,0,4582,27,0,1,0,1,1,'Soft Bushy Tail: live 7 of 26'),
(257017,0,4583,8,0,1,0,1,1,'Thick Furry Mane: live 2 of 26'),
(260429,0,2589,70,0,1,0,2,3,'Linen Cloth: live 4 of 5'),
(244525,0,11411,35,0,1,0,1,1,'Large Bear Bone: live 2 of 5'),
(244525,0,11409,35,0,1,0,1,1,'Bear Flank: live 2 of 5'),
(253272,0,260347,10,0,1,0,1,1,'Tattered Journal: live 1 of 10'),
(249228,0,272973,4,1,1,0,1,1,'Drop of Stolen Life: live 1 of 25'),
(244525,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(7153,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(7154,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(7155,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(7156,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(7157,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(7158,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(252063,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(252096,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(252116,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess'),
(259876,0,249796,12,0,1,0,1,1,'Hyjal Berries: Blizzard hotfix of 16 December (Hyjal Bears and Deadwood Furbolgs), chance a guess');

-- One of the two, never both: 40 + 19 of 59 traps, 40 + 20 of 60 rock piles, 22 + 16 of 38 bundles, 5 + 5 + 4 of 14 construct parts.
UPDATE `gameobject_loot_template` SET `Chance`=68,`GroupId`=1 WHERE `Entry`=640104 AND `ItemType`=0 AND `Item`=269719;
UPDATE `gameobject_loot_template` SET `Chance`=67,`GroupId`=1 WHERE `Entry`=649094 AND `ItemType`=0 AND `Item`=271892;
UPDATE `gameobject_loot_template` SET `Chance`=42,`GroupId`=1,`MaxCount`=2 WHERE `Entry`=140476 AND `ItemType`=0 AND `Item`=271877;
UPDATE `gameobject_loot_template` SET `Chance`=58,`GroupId`=1,`MaxCount`=2 WHERE `Entry`=140476 AND `ItemType`=0 AND `Item`=271629;
UPDATE `gameobject_loot_template` SET `Chance`=36,`GroupId`=1 WHERE `Entry`=137455 AND `ItemType`=0 AND `Item`=260880;
UPDATE `gameobject_loot_template` SET `Chance`=28,`GroupId`=1 WHERE `Entry`=137455 AND `ItemType`=0 AND `Item`=260927;

-- Harvest Sentry, Nightsaber Guardian, Twilight Worg and Hyjal Bear had no loot at all.
UPDATE `creature_template_difficulty` SET `LootID`=`Entry` WHERE `Entry` IN (244525,249493,257017,272228) AND `DifficultyID`=0 AND `LootID`=0;

-- Heavy Bronze Lockbox gave a Small Pocket Watch (reference 2011) every time; the other lockboxes and live (0 of 4) do not.
UPDATE `item_loot_template` SET `Chance`=12 WHERE `Entry`=4633 AND `ItemType`=1 AND `Item`=2011 AND `Chance`=100;

-- Rates far from live.

UPDATE `creature_loot_template` SET `Chance`=40 WHERE `Entry`=11744 AND `ItemType`=0 AND `Item`=7069 AND ABS(`Chance`-11.4326)<0.01; -- Elemental Air

UPDATE `creature_loot_template` SET `Chance`=38 WHERE `Entry`=11744 AND `ItemType`=0 AND `Item`=7081 AND ABS(`Chance`-10.7815)<0.01; -- Breath of Wind

UPDATE `creature_loot_template` SET `Chance`=30 WHERE `Entry`=6518 AND `ItemType`=0 AND `Item`=10286 AND ABS(`Chance`-9.8248)<0.01; -- Heart of the Wild

UPDATE `creature_loot_template` SET `Chance`=28 WHERE `Entry`=3118 AND `ItemType`=0 AND `Item`=277661 AND ABS(`Chance`-8)<0.01; -- Dull Storm Orb

UPDATE `creature_loot_template` SET `Chance`=60 WHERE `Entry`=8957 AND `ItemType`=0 AND `Item`=277958 AND ABS(`Chance`-14)<0.01; -- Putrescent Bear Organs

UPDATE `item_loot_template` SET `Chance`=8.4 WHERE `Entry`=5524 AND `ItemType`=0 AND `Item`=5498 AND ABS(`Chance`-5)<0.01; -- Small Lustrous Pearl

UPDATE `item_loot_template` SET `Chance`=2.5 WHERE `Entry`=5524 AND `ItemType`=0 AND `Item`=5500 AND ABS(`Chance`-3)<0.01; -- Iridescent Pearl

UPDATE `item_loot_template` SET `Chance`=6.3 WHERE `Entry`=7973 AND `ItemType`=0 AND `Item`=7971 AND ABS(`Chance`-4)<0.01; -- Black Pearl

UPDATE `item_loot_template` SET `Chance`=4 WHERE `Entry`=7973 AND `ItemType`=0 AND `Item`=5500 AND ABS(`Chance`-3)<0.01; -- Iridescent Pearl

UPDATE `item_loot_template` SET `Chance`=1.6 WHERE `Entry`=7973 AND `ItemType`=0 AND `Item`=5498 AND ABS(`Chance`-1)<0.01; -- Small Lustrous Pearl

UPDATE `item_loot_template` SET `Chance`=0.9 WHERE `Entry`=7973 AND `ItemType`=0 AND `Item`=13926 AND ABS(`Chance`-0.5)<0.01; -- Golden Pearl

UPDATE `gameobject_loot_template` SET `Chance`=8 WHERE `Entry`=13646 AND `ItemType`=0 AND `Item`=13820 AND ABS(`Chance`-2.3)<0.01; -- Clout Mace
