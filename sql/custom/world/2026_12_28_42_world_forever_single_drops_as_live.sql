-- Single creatures whose drops differ from live by far more than chance (Efficient Games, https://efficient.games, licensed under CC BY 4.0).
-- Behind each line: seen on live of corpses looted, and our old chance. Quest-only items and bosses are not touched. Safe to run again.
-- 1. Oozes: Extinguished Torch and Broken Arrow never drop (0 of 231 corpses, ours expects 74 each); from level 40 on none of their old junk
--    does (0 of 87 on four kinds, 43 % each on ours), below that half as often.
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND `Item` IN (7296,3673);
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND `Item` IN (3669,3670,3674) AND `Entry` IN (1806,1808,2655,2656,4468,4469,5228,5235,6556,6557,6559,7086,7092,7093,8212,8606,8607,8766,9477,9621,12221,12222,12387,14235,14345);
UPDATE `creature_loot_template` SET `Chance`=ROUND(`Chance`*0.5,2),`Comment`='half the VMaNGOS chance [ooze live 1225]' WHERE `ItemType`=0 AND `Item` IN (3670,3674) AND `Entry` IN (1030,1031,1032,1033,3295,3638,3640,3928,4020,4021,4541,5763,6218,6219,14433,271749,271750) AND IFNULL(`Comment`,'') NOT LIKE '%[ooze live 1225]';
-- 2. Turtle Scale comes from skinning only (429 there, 0 of 781 corpses). Four humanoids dropped ore and stone nearly every time (0 of 60 on live).
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND `Item`=8167;
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND `Item` IN (2770,2771,2835,2836,3858,7912) AND `Entry` IN (1731,1732,2054,4645) AND `Chance`>20;
-- 3. Bone Fragments, Crypt Fiend Parts, Core of Elements, Dark Iron Scraps, Savage Frond: 0 on live where ours expects 718. Their Argent Dawn quests
--    work here, so they now drop only for players who are on one of those quests and no longer fill everybody's bags.
--    An Argent Dawn Commission is not the key: the same corpses gave 1,084 Scourgestones, so their looters wore one.
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `ItemType`=0 AND `Item` IN (22525,22526,22527,22528,22529);
-- 4. Never seen where ours drops them often
DELETE FROM `creature_loot_template` WHERE `Entry`=456 AND `ItemType`=0 AND `Item`=1468; -- Murloc Minor Oracle: Murloc Fin, 0 of 12, ours 77 %
DELETE FROM `creature_loot_template` WHERE `Entry`=1400 AND `ItemType`=0 AND `Item`=2924; -- Wetlands Crocolisk: Crocolisk Meat, 0 of 15, ours 50 %
DELETE FROM `creature_loot_template` WHERE `Entry`=3640 AND `ItemType`=0 AND `Item`=3671; -- Evolving Ectoplasm: Lifeless Skull, 0 of 51, ours 25 %
DELETE FROM `creature_loot_template` WHERE `Entry`=4140 AND `ItemType`=0 AND `Item`=4867; -- Scorpid Reaver: Broken Scorpid Leg, 0 of 24, ours 30 %
DELETE FROM `creature_loot_template` WHERE `Entry`=4645 AND `ItemType`=0 AND `Item`=7912; -- Magram Mauler: Solid Stone, 0 of 11, ours 97 %
DELETE FROM `creature_loot_template` WHERE `Entry`=5423 AND `ItemType`=0 AND `Item`=4872; -- Scorpid Tail Lasher: Dry Scorpid Eye, 0 of 43, ours 26 %
DELETE FROM `creature_loot_template` WHERE `Entry`=6006 AND `ItemType`=0 AND `Item`=4338; -- Shadowsworn Adept: Mageweave Cloth, 0 of 13, ours 73 %
DELETE FROM `creature_loot_template` WHERE `Entry`=6195 AND `ItemType`=0 AND `Item`=7973; -- Spitelash Siren: Big-mouth Clam, 0 of 12, ours 74 %
DELETE FROM `creature_loot_template` WHERE `Entry`=260428 AND `ItemType`=0 AND `Item`=1413; -- Shadowvale Lurcher: Feeble Sword, 0 of 49, ours 20 %
DELETE FROM `creature_loot_template` WHERE `Entry`=260428 AND `ItemType`=0 AND `Item`=2635; -- Shadowvale Lurcher: Loose Chain Belt, 0 of 49, ours 20 %
DELETE FROM `creature_loot_template` WHERE `Entry`=260428 AND `ItemType`=0 AND `Item`=4663; -- Shadowvale Lurcher: Journeyman's Belt, 0 of 49, ours 20 %
DELETE FROM `creature_loot_template` WHERE `Entry`=260430 AND `ItemType`=0 AND `Item`=1411; -- Shadowvale Mystic: Withered Staff, 0 of 38, ours 50 %
DELETE FROM `creature_loot_template` WHERE `Entry`=260809 AND `ItemType`=0 AND `Item`=2319; -- Highland Tortoise: Medium Leather, 0 of 12, ours 100 %
-- 5. Live share
UPDATE `creature_loot_template` SET `Chance`=55.01 WHERE `Entry`=113 AND `ItemType`=0 AND `Item`=769; -- Stonetusk Boar: Chunk of Boar Meat, 39 of 61, ours 75.8 %
UPDATE `creature_loot_template` SET `Chance`=52.05 WHERE `Entry`=524 AND `ItemType`=0 AND `Item`=769; -- Rockhide Boar: Chunk of Boar Meat, 10 of 17, ours 77.7 %
UPDATE `creature_loot_template` SET `Chance`=11.81 WHERE `Entry`=539 AND `ItemType`=0 AND `Item`=1081; -- Pygmy Venom Web Spider: Crisp Spider Meat, 4 of 29, ours 37.1 %
UPDATE `creature_loot_template` SET `Chance`=25.86 WHERE `Entry`=684 AND `ItemType`=0 AND `Item`=1688; -- Shadowmaw Panther: Long Soft Tail, 18 of 42, ours 45.8 %
UPDATE `creature_loot_template` SET `Chance`=13.73 WHERE `Entry`=1417 AND `ItemType`=0 AND `Item`=770; -- Young Wetlands Crocolisk: Pointy Crocolisk Tooth, 7 of 37, ours 40.7 %
UPDATE `creature_loot_template` SET `Chance`=43.43 WHERE `Entry`=1547 AND `ItemType`=0 AND `Item`=2672; -- Decrepit Darkhound: Stringy Wolf Meat, 27 of 51, ours 71.6 %
UPDATE `creature_loot_template` SET `Chance`=50.34 WHERE `Entry`=1548 AND `ItemType`=0 AND `Item`=2672; -- Cursed Darkhound: Stringy Wolf Meat, 24 of 42, ours 78.5 %
UPDATE `creature_loot_template` SET `Chance`=24.28 WHERE `Entry`=1553 AND `ItemType`=0 AND `Item`=12223; -- Greater Duskbat: Meaty Bat Wing, 33 of 105, ours 39.0 %
UPDATE `creature_loot_template` SET `Chance`=49.27 WHERE `Entry`=1555 AND `ItemType`=0 AND `Item`=1476; -- Vicious Night Web Spider: Snapped Spider Limb, 29 of 50, ours 69.3 %
UPDATE `creature_loot_template` SET `Chance`=36.44 WHERE `Entry`=1557 AND `ItemType`=0 AND `Item`=4096; -- Elder Mistvale Gorilla: Coarse Gorilla Hair, 35 of 73, ours 51.6 %
UPDATE `creature_loot_template` SET `Chance`=29.29 WHERE `Entry`=1797 AND `ItemType`=0 AND `Item`=3173; -- Giant Grizzled Bear: Bear Meat, 39 of 103, ours 45.0 %
UPDATE `creature_loot_template` SET `Chance`=28 WHERE `Entry`=1907 AND `ItemType`=0 AND `Item`=7973; -- Naga Explorer: Big-mouth Clam, 35 of 125, ours 44.0 %
UPDATE `creature_loot_template` SET `Chance`=27.63 WHERE `Entry`=2042 AND `ItemType`=0 AND `Item`=4814; -- Nightsaber: Discolored Fang, 6 of 15, ours 59.8 %
UPDATE `creature_loot_template` SET `Chance`=39.27 WHERE `Entry`=2407 AND `ItemType`=0 AND `Item`=3731; -- Hulking Mountain Lion: Lion Meat, 10 of 21, ours 65.9 %
UPDATE `creature_loot_template` SET `Chance`=14.12 WHERE `Entry`=2729 AND `ItemType`=0 AND `Item`=4582; -- Elder Crag Coyote: Soft Bushy Tail, 26 of 133, ours 28.5 %
UPDATE `creature_loot_template` SET `Chance`=21.72 WHERE `Entry`=2729 AND `ItemType`=0 AND `Item`=12203; -- Elder Crag Coyote: Red Wolf Meat, 40 of 133, ours 46.4 %
UPDATE `creature_loot_template` SET `Chance`=52.74 WHERE `Entry`=2959 AND `ItemType`=0 AND `Item`=2672; -- Prairie Stalker: Stringy Wolf Meat, 11 of 18, ours 76.8 %
UPDATE `creature_loot_template` SET `Chance`=33.29 WHERE `Entry`=3035 AND `ItemType`=0 AND `Item`=4814; -- Flatland Cougar: Discolored Fang, 7 of 15, ours 61.7 %
UPDATE `creature_loot_template` SET `Chance`=34.9 WHERE `Entry`=3098 AND `ItemType`=0 AND `Item`=4865; -- Mottled Boar: Ruined Pelt, 42 of 104, ours 48.6 %
UPDATE `creature_loot_template` SET `Chance`=28.42 WHERE `Entry`=3106 AND `ItemType`=0 AND `Item`=4873; -- Pygmy Surf Crawler: Dry Hardened Barnacle, 43 of 90, ours 47.1 %
UPDATE `creature_loot_template` SET `Chance`=9.25 WHERE `Entry`=3106 AND `ItemType`=0 AND `Item`=4874; -- Pygmy Surf Crawler: Clean Fishbones, 14 of 90, ours 20.5 %
UPDATE `creature_loot_template` SET `Chance`=3.33 WHERE `Entry`=3110 AND `ItemType`=0 AND `Item`=2924; -- Dreadmaw Crocolisk: Crocolisk Meat, 0 of 14, ours 41.4 %
UPDATE `creature_loot_template` SET `Chance`=25.59 WHERE `Entry`=3121 AND `ItemType`=0 AND `Item`=4814; -- Durotar Tiger: Discolored Fang, 21 of 55, ours 56.4 %
UPDATE `creature_loot_template` SET `Chance`=52.34 WHERE `Entry`=3125 AND `ItemType`=0 AND `Item`=5466; -- Clattering Scorpid: Scorpid Stinger, 17 of 27, ours 71.7 %
UPDATE `creature_loot_template` SET `Chance`=30.71 WHERE `Entry`=3130 AND `ItemType`=0 AND `Item`=4879; -- Thunder Lizard: Squashed Rabbit Carcass, 22 of 51, ours 55.7 %
UPDATE `creature_loot_template` SET `Chance`=35.29 WHERE `Entry`=3131 AND `ItemType`=0 AND `Item`=4879; -- Lightning Hide: Squashed Rabbit Carcass, 11 of 23, ours 60.4 %
UPDATE `creature_loot_template` SET `Chance`=31.48 WHERE `Entry`=3238 AND `ItemType`=0 AND `Item`=5470; -- Stormhide: Thunder Lizard Tail, 13 of 31, ours 52.9 %
UPDATE `creature_loot_template` SET `Chance`=39.28 WHERE `Entry`=3239 AND `ItemType`=0 AND `Item`=5470; -- Thunderhead: Thunder Lizard Tail, 14 of 27, ours 59.2 %
UPDATE `creature_loot_template` SET `Chance`=21.38 WHERE `Entry`=3241 AND `ItemType`=0 AND `Item`=5134; -- Savannah Patriarch: Small Furry Paw, 6 of 20, ours 59.5 %
UPDATE `creature_loot_template` SET `Chance`=18.68 WHERE `Entry`=3242 AND `ItemType`=0 AND `Item`=5118; -- Zhevra Runner: Large Flat Tooth, 10 of 30, ours 43.4 %
UPDATE `creature_loot_template` SET `Chance`=11.85 WHERE `Entry`=3255 AND `ItemType`=0 AND `Item`=5123; -- Sunscale Screecher: Steel Arrowhead, 13 of 45, ours 28.2 %
UPDATE `creature_loot_template` SET `Chance`=3.68 WHERE `Entry`=3256 AND `ItemType`=0 AND `Item`=3180; -- Sunscale Scytheclaw: Flecked Raptor Scale, 7 of 93, ours 10.7 %
UPDATE `creature_loot_template` SET `Chance`=14.21 WHERE `Entry`=3256 AND `ItemType`=0 AND `Item`=5124; -- Sunscale Scytheclaw: Small Raptor Tooth, 27 of 93, ours 36.4 %
UPDATE `creature_loot_template` SET `Chance`=22.4 WHERE `Entry`=3416 AND `ItemType`=0 AND `Item`=5135; -- Savannah Matriarch: Thin Black Claw, 9 of 30, ours 64.4 %
UPDATE `creature_loot_template` SET `Chance`=10.6 WHERE `Entry`=3425 AND `ItemType`=0 AND `Item`=5134; -- Savannah Prowler: Small Furry Paw, 9 of 37, ours 31.2 %
UPDATE `creature_loot_template` SET `Chance`=16.89 WHERE `Entry`=3426 AND `ItemType`=0 AND `Item`=5120; -- Zhevra Charger: Long Tail Hair, 3 of 10, ours 44.3 %
UPDATE `creature_loot_template` SET `Chance`=29.19 WHERE `Entry`=3632 AND `ItemType`=0 AND `Item`=5124; -- Deviate Creeper: Small Raptor Tooth, 8 of 21, ours 58.4 %
UPDATE `creature_loot_template` SET `Chance`=43.88 WHERE `Entry`=3633 AND `ItemType`=0 AND `Item`=5124; -- Deviate Slayer: Small Raptor Tooth, 12 of 23, ours 71.6 %
UPDATE `creature_loot_template` SET `Chance`=42.51 WHERE `Entry`=3636 AND `ItemType`=0 AND `Item`=5124; -- Deviate Ravager: Small Raptor Tooth, 24 of 47, ours 70.0 %
UPDATE `creature_loot_template` SET `Chance`=46.72 WHERE `Entry`=3637 AND `ItemType`=0 AND `Item`=5124; -- Deviate Guardian: Small Raptor Tooth, 23 of 41, ours 70.3 %
UPDATE `creature_loot_template` SET `Chance`=26.45 WHERE `Entry`=4067 AND `ItemType`=0 AND `Item`=5136; -- Twilight Runner: Torn Furry Ear, 5 of 13, ours 57.6 %
UPDATE `creature_loot_template` SET `Chance`=22.87 WHERE `Entry`=4133 AND `ItemType`=0 AND `Item`=6302; -- Silithid Hive Drone: Delicate Insect Wing, 8 of 22, ours 43.5 %
UPDATE `creature_loot_template` SET `Chance`=9.52 WHERE `Entry`=4287 AND `ItemType`=0 AND `Item`=4306; -- Scarlet Gallant: Silk Cloth, 6 of 63, ours 28.7 %
UPDATE `creature_loot_template` SET `Chance`=8.87 WHERE `Entry`=4378 AND `ItemType`=0 AND `Item`=4585; -- Darkmist Recluse: Dripping Spider Mandible, 2 of 16, ours 38.4 %
UPDATE `creature_loot_template` SET `Chance`=32.26 WHERE `Entry`=5048 AND `ItemType`=0 AND `Item`=6444; -- Deviate Adder: Forked Tongue, 7 of 18, ours 67.7 %
UPDATE `creature_loot_template` SET `Chance`=53.41 WHERE `Entry`=5053 AND `ItemType`=0 AND `Item`=3401; -- Deviate Crocolisk: Rough Crocolisk Scale, 31 of 56, ours 74.9 %
UPDATE `creature_loot_template` SET `Chance`=10.81 WHERE `Entry`=5226 AND `ItemType`=0 AND `Item`=6826; -- Murk Worm: Brilliant Scale, 2 of 12, ours 40.5 %
UPDATE `creature_loot_template` SET `Chance`=17.41 WHERE `Entry`=5247 AND `ItemType`=0 AND `Item`=6302; -- Zukk'ash Tunneler: Delicate Insect Wing, 9 of 30, ours 37.5 %
UPDATE `creature_loot_template` SET `Chance`=6.8 WHERE `Entry`=5419 AND `ItemType`=0 AND `Item`=11386; -- Glasshide Basilisk: Squishy Basilisk Eye, 2 of 20, ours 35.6 %
UPDATE `creature_loot_template` SET `Chance`=11.21 WHERE `Entry`=5420 AND `ItemType`=0 AND `Item`=11386; -- Glasshide Gazer: Squishy Basilisk Eye, 4 of 26, ours 36.1 %
UPDATE `creature_loot_template` SET `Chance`=2.78 WHERE `Entry`=5424 AND `ItemType`=0 AND `Item`=4867; -- Scorpid Dunestalker: Broken Scorpid Leg, 0 of 17, ours 40.6 %
UPDATE `creature_loot_template` SET `Chance`=20.59 WHERE `Entry`=5426 AND `ItemType`=0 AND `Item`=12203; -- Blisterpaw Hyena: Red Wolf Meat, 10 of 43, ours 44.4 %
UPDATE `creature_loot_template` SET `Chance`=13.17 WHERE `Entry`=5456 AND `ItemType`=0 AND `Item`=6302; -- Centipaar Stinger: Delicate Insect Wing, 4 of 18, ours 40.9 %
UPDATE `creature_loot_template` SET `Chance`=40.71 WHERE `Entry`=5461 AND `ItemType`=0 AND `Item`=4791; -- Sea Elemental: Enchanted Water, 14 of 23, ours 57.4 %
UPDATE `creature_loot_template` SET `Chance`=36.91 WHERE `Entry`=5755 AND `ItemType`=0 AND `Item`=6444; -- Deviate Viper: Forked Tongue, 12 of 27, ours 67.0 %
UPDATE `creature_loot_template` SET `Chance`=27.74 WHERE `Entry`=5756 AND `ItemType`=0 AND `Item`=6444; -- Deviate Venomwing: Forked Tongue, 6 of 19, ours 67.6 %
UPDATE `creature_loot_template` SET `Chance`=2.63 WHERE `Entry`=5763 AND `ItemType`=0 AND `Item`=3671; -- Nightmare Ectoplasm: Lifeless Skull, 0 of 18, ours 36.2 %
UPDATE `creature_loot_template` SET `Chance`=24.99 WHERE `Entry`=6551 AND `ItemType`=0 AND `Item`=11018; -- Gorishi Wasp: Un'Goro Soil, 5 of 16, ours 55.0 %
UPDATE `creature_loot_template` SET `Chance`=2.94 WHERE `Entry`=6559 AND `ItemType`=0 AND `Item`=3676; -- Glutinous Ooze: Slimy Ichor, 0 of 16, ours 42.8 %
UPDATE `creature_loot_template` SET `Chance`=9.03 WHERE `Entry`=7269 AND `ItemType`=0 AND `Item`=6300; -- Scarab: Husk Fragment, 6 of 38, ours 24.4 %
UPDATE `creature_loot_template` SET `Chance`=15.05 WHERE `Entry`=7269 AND `ItemType`=0 AND `Item`=6302; -- Scarab: Delicate Insect Wing, 10 of 38, ours 37.8 %
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=7286 AND `ItemType`=0 AND `Item`=1520; -- Zul'Farrak Zombie: Troll Sweat, 2 of 40, ours 30.9 %
UPDATE `creature_loot_template` SET `Chance`=22.06 WHERE `Entry`=7448 AND `ItemType`=0 AND `Item`=6826; -- Chillwind Chimaera: Brilliant Scale, 10 of 26, ours 39.5 %
UPDATE `creature_loot_template` SET `Chance`=26.53 WHERE `Entry`=8886 AND `ItemType`=0 AND `Item`=6444; -- Deviate Python: Forked Tongue, 5 of 14, ours 62.6 %
UPDATE `creature_loot_template` SET `Chance`=30.14 WHERE `Entry`=8921 AND `ItemType`=0 AND `Item`=12203; -- Bloodhound: Red Wolf Meat, 28 of 77, ours 45.6 %
UPDATE `creature_loot_template` SET `Chance`=26.81 WHERE `Entry`=9164 AND `ItemType`=0 AND `Item`=5133; -- Elder Diemetradon: Seeping Gizzard, 16 of 42, ours 47.5 %
UPDATE `creature_loot_template` SET `Chance`=11.58 WHERE `Entry`=9167 AND `ItemType`=0 AND `Item`=11018; -- Frenzied Pterrordax: Un'Goro Soil, 6 of 40, ours 34.9 %
UPDATE `creature_loot_template` SET `Chance`=54.49 WHERE `Entry`=10375 AND `ItemType`=0 AND `Item`=12586; -- Spire Spiderling: Immature Venom Sac, 84 of 153, ours 95.9 %
UPDATE `creature_loot_template` SET `Chance`=18.06 WHERE `Entry`=10381 AND `ItemType`=0 AND `Item`=6530; -- Ravaged Cadaver: Nightcrawlers, 13 of 72, ours 47.6 %
UPDATE `creature_loot_template` SET `Chance`=14.61 WHERE `Entry`=10382 AND `ItemType`=0 AND `Item`=6530; -- Mangled Cadaver: Nightcrawlers, 13 of 89, ours 47.2 %
UPDATE `creature_loot_template` SET `Chance`=12.3 WHERE `Entry`=10405 AND `ItemType`=0 AND `Item`=6530; -- Plague Ghoul: Nightcrawlers, 15 of 122, ours 49.2 %
UPDATE `creature_loot_template` SET `Chance`=12.94 WHERE `Entry`=10406 AND `ItemType`=0 AND `Item`=6530; -- Ghoul Ravener: Nightcrawlers, 11 of 85, ours 48.7 %
UPDATE `creature_loot_template` SET `Chance`=10.71 WHERE `Entry`=10407 AND `ItemType`=0 AND `Item`=6530; -- Fleshflayer Ghoul: Nightcrawlers, 6 of 56, ours 49.5 %
UPDATE `creature_loot_template` SET `Chance`=18.66 WHERE `Entry`=10409 AND `ItemType`=0 AND `Item`=4552; -- Rockwing Screecher: Smooth Stone Chip, 7 of 25, ours 43.9 %
UPDATE `creature_loot_template` SET `Chance`=9.35 WHERE `Entry`=10480 AND `ItemType`=0 AND `Item`=6530; -- Unstable Corpse: Nightcrawlers, 10 of 107, ours 35.8 %
UPDATE `creature_loot_template` SET `Chance`=5.8 WHERE `Entry`=10481 AND `ItemType`=0 AND `Item`=6530; -- Reanimated Corpse: Nightcrawlers, 4 of 69, ours 35.1 %
UPDATE `creature_loot_template` SET `Chance`=25.98 WHERE `Entry`=11320 AND `ItemType`=0 AND `Item`=3676; -- Earthborer: Slimy Ichor, 10 of 33, ours 54.2 %
UPDATE `creature_loot_template` SET `Chance`=23.18 WHERE `Entry`=12218 AND `ItemType`=0 AND `Item`=3676; -- Vile Larva: Slimy Ichor, 11 of 37, ours 51.0 %
UPDATE `creature_loot_template` SET `Chance`=6.7 WHERE `Entry`=248395 AND `ItemType`=0 AND `Item`=10286; -- Tainted Shrubbery: Heart of the Wild, 7 of 32, ours 17.6 %
UPDATE `creature_loot_template` SET `Chance`=39.97 WHERE `Entry`=251245 AND `ItemType`=0 AND `Item`=252671; -- Prideclaw: Hoarder's Foot, 54 of 105, ours 55.2 %
UPDATE `creature_loot_template` SET `Chance`=59.72 WHERE `Entry`=251707 AND `ItemType`=0 AND `Item`=4775; -- Ornery Galestrider: Cracked Bill, 78 of 107, ours 70.7 %
UPDATE `creature_loot_template` SET `Chance`=4.17 WHERE `Entry`=255267 AND `ItemType`=0 AND `Item`=4304; -- Slavering Hound: Thick Leather, 0 of 11, ours 37.4 %
UPDATE `creature_loot_template` SET `Chance`=38.07 WHERE `Entry`=256092 AND `ItemType`=0 AND `Item`=252671; -- Shadowgale Shriekling: Hoarder's Foot, 48 of 99, ours 56.8 %
UPDATE `creature_loot_template` SET `Chance`=68.75 WHERE `Entry`=259046 AND `ItemType`=0 AND `Item`=770; -- Freshwater Crocolisk: Pointy Crocolisk Tooth, 11 of 16, ours 100.0 %
UPDATE `creature_loot_template` SET `Chance`=15.72 WHERE `Entry`=259054 AND `ItemType`=0 AND `Item`=1688; -- Wildplains Patriarch: Long Soft Tail, 7 of 22, ours 40.6 %
UPDATE `creature_loot_template` SET `Chance`=22.73 WHERE `Entry`=259055 AND `ItemType`=0 AND `Item`=1688; -- Wildplains Huntress: Long Soft Tail, 20 of 49, ours 39.1 %
UPDATE `creature_loot_template` SET `Chance`=6.75 WHERE `Entry`=260152 AND `ItemType`=0 AND `Item`=7079; -- Frost Elemental: Globe of Water, 4 of 47, ours 33.3 %
UPDATE `creature_loot_template` SET `Chance`=3.37 WHERE `Entry`=260152 AND `ItemType`=0 AND `Item`=15325; -- Frost Elemental: Sharpshooter Harquebus, 2 of 47, ours 22.2 %
UPDATE `creature_loot_template` SET `Chance`=34.21 WHERE `Entry`=260430 AND `ItemType`=0 AND `Item`=2589; -- Shadowvale Mystic: Linen Cloth, 13 of 38, ours 100.0 %
UPDATE `creature_loot_template` SET `Chance`=33.33 WHERE `Entry`=260431 AND `ItemType`=0 AND `Item`=2589; -- Shadowvale Lurcher: Linen Cloth, 10 of 30, ours 100.0 %
UPDATE `creature_loot_template` SET `Chance`=27.88 WHERE `Entry`=260801 AND `ItemType`=0 AND `Item`=1697; -- Thicket Hunter: Keen Raptor Tooth, 6 of 19, ours 60.0 %
UPDATE `creature_loot_template` SET `Chance`=38.33 WHERE `Entry`=266849 AND `ItemType`=0 AND `Item`=2590; -- Ridgeshade Lurker: Forest Spider Webbing, 10 of 25, ours 71.4 %
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=2554 AND `ItemType`=0 AND `Item`=216483; -- Witherbark Axe Thrower: Witherbark Mallet, 7 of 85, ours 0.0 %
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `ItemType`=0 AND `Item`=216483 AND `Entry`=2555; -- Witherbark Witch Doctor and Headhunter: 6 of 140, ours 0.01 %
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `ItemType`=0 AND `Item`=216483 AND `Entry`=2556;
UPDATE `creature_loot_template` SET `Chance`=12 WHERE `ItemType`=0 AND `Item`=12820; -- Winterfall Firewater, 31 of 249, ours 4.6 %
-- 6. Waylaid Crates: the white Journeyman and Expert crates 134 on live where ours expects 74, Artisan 91 for 26; the green crates 32 for 20 on ordinary
--    creatures and 50 for 87 on elites. Sealed Writs already match.
UPDATE `creature_loot_template` l JOIN `creature_template` t ON t.`entry`=l.`Entry`
SET l.`Chance`=ROUND(l.`Chance`*CASE WHEN l.`Item` IN (9248621,9248631) THEN 1.8 WHEN l.`Item`=9248641 THEN 3.5 WHEN t.`Classification`=0 THEN 1.6 ELSE 0.57 END,4),
    l.`Comment`=CONCAT(LEFT(IFNULL(l.`Comment`,''),200),' [crate rate live 1225]')
WHERE l.`ItemType`=1 AND l.`Item` IN (9248621,9248631,9248641,9248612,9248622,9248632,9248642) AND IFNULL(l.`Comment`,'') NOT LIKE '%[crate rate live 1225]';
-- 7. Open-world creatures of the new zones that had no loot table at all. World drops as the neighbour named behind the line, plus what live gave.
UPDATE `creature_template_difficulty` SET `LootID`=`Entry` WHERE `LootID`=0 AND `Entry` IN (253525,255850,255849,272315,260969,256800,256433,267065,218029,271898,263681,255174,259263,272389);
UPDATE `creature_template_difficulty` SET `GoldMin`=60,`GoldMax`=305 WHERE `Entry`=260969 AND `GoldMax`=0; -- two solo kills on live gave 182 on average
DELETE FROM `creature_loot_template` WHERE `Entry` IN (253525,255850,255849,272315,260969,256800,256433,267065,218029,271898,263681,255174,259263,272389);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 253525,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=256799 AND `QuestRequired`=0 AND `ItemType`=1; -- Bristleback Thornweaver (42, 43) as Twilight Champion
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 255850,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=256799 AND `QuestRequired`=0 AND `ItemType`=1; -- Bolder'ok Brute (42, 44) as Twilight Champion
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255850,0,4306,14,1,0,1,2,'live 2 of 5'),(255850,0,4338,17,1,0,1,2,'live 1 of 5');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 255849,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=256799 AND `QuestRequired`=0 AND `ItemType`=1; -- Bolder'ok Magus (40, 41) as Twilight Champion
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255849,0,4306,14,1,0,1,2,'usual share of the level'),(255849,0,4338,17,1,0,1,2,'usual share of the level');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 272315,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=256799 AND `QuestRequired`=0 AND `ItemType`=1; -- Brineshell Snapper (42, 43) as Twilight Champion
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (272315,0,4306,14,1,0,1,2,'usual share of the level'),(272315,0,4338,17,1,0,1,2,'usual share of the level');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 260969,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=256952 AND `QuestRequired`=0 AND `ItemType`=1; -- Twilight Instigator (39, 40) as Twilight Raider
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (260969,0,4338,17,1,0,1,2,'usual share of the level');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 256800,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=258042 AND `QuestRequired`=0 AND `ItemType`=1; -- Twilight Enforcer (45, 45) as Twilight Grunt
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (256800,0,4306,14,1,0,1,2,'usual share of the level'),(256800,0,4338,17,1,0,1,2,'usual share of the level');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 256433,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=2554 AND `QuestRequired`=0 AND `ItemType`=1; -- Woodworker (32, 33) as Witherbark Axe Thrower
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (256433,0,4306,25,1,0,1,2,'live 1 of 4');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 267065,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=2319 AND `QuestRequired`=0 AND `ItemType`=1; -- Syndicate Smuggler (35, 35) as Syndicate Wizard
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (267065,0,4306,25,1,0,1,2,'usual share of the level');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 218029,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=2556 AND `QuestRequired`=0 AND `ItemType`=1; -- Witherbark Champion (34, 35) as Witherbark Headhunter
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (218029,0,4306,25,1,0,1,2,'live 1 of 2');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 271898,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=539 AND `QuestRequired`=0 AND `ItemType`=1; -- Greater Tarantula (19, 19) as Pygmy Venom Web Spider
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (271898,0,3931,50,1,0,1,1,'live 3 of 4 (INFERRED)'),(271898,0,1081,35,1,0,1,1,'live 2 of 4 (INFERRED)');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 263681,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=769 AND `QuestRequired`=0 AND `ItemType`=1; -- Bear (41, 42) as Deathstrike Tarantula
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (263681,0,11407,40,1,0,1,1,'live 1 of 2, usual share of the family'),(263681,0,11406,15,1,0,1,1,'usual share of the family');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 255174,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=769 AND `QuestRequired`=0 AND `ItemType`=1; -- Blind Screecher (41, 42) as Deathstrike Tarantula
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255174,0,5637,25,1,0,1,1,'live 2 of 5 (INFERRED)'),(255174,0,8146,25,1,0,1,1,'live 2 of 5 (INFERRED)');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 259263,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=259267 AND `QuestRequired`=0 AND IFNULL(`Comment`,'') NOT LIKE 'Everlake%'; -- Coyote Prowler (36, 37) as Plains Coyote
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT 272389,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment` FROM `creature_loot_template` WHERE `Entry`=263343 AND `QuestRequired`=0 AND `ItemType`=1; -- Marsh Owl (34, 36) as Low Plains Buzzard
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (272389,0,12207,35,1,0,1,1,'live 1 of 1, usual share of the family'),(272389,0,17056,30,1,0,1,1,'live 1 of 1, usual share of the family');
-- 8. Cloth live drops that these Forever creatures lack; Slavering Hound gives leather by skinning only.
DELETE FROM `creature_loot_template` WHERE `Entry`=255267 AND `ItemType`=0 AND `Item`=4304;
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND (`Entry`,`Item`) IN ((253525,4306),(253525,4338),(256799,4306),(260969,4306),(254560,4338),(257926,4338),(258042,4338),(255770,4338),(256952,4338),(260995,4338),(256383,4338),(271351,2592),(258687,4306),(250618,2592));
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(253525,0,4306,29,1,0,1,2,'live 6 of 20'),
(253525,0,4338,14,1,0,1,2,'live 3 of 20'),
(256799,0,4306,8,1,0,1,2,'live 5 of 60'),
(260969,0,4306,18,1,0,1,2,'live 3 of 16'),
(254560,0,4338,7,1,0,1,2,'live 5 of 73'),
(257926,0,4338,5,1,0,1,2,'live 4 of 74'),
(258042,0,4338,5,1,0,1,2,'live 3 of 65'),
(255770,0,4338,4,1,0,1,2,'live 3 of 69'),
(256952,0,4338,2.5,1,0,1,2,'live 2 of 86'),
(260995,0,4338,15,1,0,1,2,'live 2 of 12'),
(256383,0,4338,7,1,0,1,2,'live 2 of 28'),
(271351,0,2592,22,1,0,1,2,'live 2 of 8'),
(258687,0,4306,5,1,0,1,2,'live 2 of 40'),
(250618,0,2592,3.5,1,0,1,2,'live 2 of 58');
-- 9. Opened Craftsman's Writs are not a drop on live: 0 in 24,000 corpses of level 20 and up, ours expects 147. They come out of a Sealed Writ
--    (Open Letter, spell_loot_template, which holds all 141), and Sealed Writs already drop at the live rate.
DELETE FROM `creature_loot_template` WHERE `ItemType`=1 AND `Item` IN (9500001,9500002,9500003);
-- 10. Stratholme and Scholomance: Righteous Orb from Archivist Galford 10 of 12 (ours 18 %), Viewing Room Key from Rattlegore 4 of 24, Bottled
--     Screams from Baroness Anastari 19 of 27, Lich's Index Finger from Ras Frostwhisper 15 of 19 (ours always). The shares hold in every live build.
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=10811 AND `ItemType`=0 AND `Item`=12811;
UPDATE `creature_loot_template` SET `Chance`=17 WHERE `Entry`=11622 AND `ItemType`=0 AND `Item`=13873;
UPDATE `creature_loot_template` SET `Chance`=70 WHERE `Entry`=10436 AND `ItemType`=0 AND `Item`=273131;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=10508 AND `ItemType`=0 AND `Item`=273125;

-- 11. The Sealed Writ rows follow the crate chances (2026_12_26_80, 0.42 x the creature's crate chance): worked out again here,
--    after the crate rates above changed, so a new install and a second run give the same rows.
DROP TEMPORARY TABLE IF EXISTS `tmp_sealed_writ`;
CREATE TEMPORARY TABLE `tmp_sealed_writ` (`Entry` INT UNSIGNED NOT NULL, `Item` INT UNSIGNED NOT NULL, `Chance` FLOAT NOT NULL, PRIMARY KEY (`Entry`,`Item`));
INSERT INTO `tmp_sealed_writ` (`Entry`,`Item`,`Chance`)
SELECT `Entry`, CASE WHEN `Item` < 9248630 THEN 262888 WHEN `Item` < 9248640 THEN 262889 ELSE 262890 END AS `writ`, ROUND(SUM(`Chance`) * 0.42, 4)
FROM `creature_loot_template`
WHERE `ItemType` = 1 AND `Item` IN (9248621,9248622,9248631,9248632,9248641,9248642)
GROUP BY `Entry`, `writ`;
DELETE FROM `tmp_sealed_writ` WHERE `Chance` < 0.001;

-- Rows of an earlier run of this file, then the old rows with a lower rate.
DELETE FROM `creature_loot_template` WHERE `ItemType` = 0 AND `Item` IN (262888,262889,262890) AND `Comment` LIKE 'Sealed Writ, 0.42 x %';
DELETE l FROM `creature_loot_template` l JOIN `tmp_sealed_writ` w ON w.`Entry` = l.`Entry`
WHERE l.`ItemType` = 0 AND l.`Item` IN (262888,262889,262890) AND l.`Chance` < 0.1;
DELETE l FROM `creature_loot_template` l JOIN `tmp_sealed_writ` w ON w.`Entry` = l.`Entry` AND w.`Item` = l.`Item`
WHERE l.`ItemType` = 0 AND l.`Chance` < w.`Chance`;
DELETE w FROM `tmp_sealed_writ` w JOIN `creature_loot_template` l ON l.`Entry` = w.`Entry` AND l.`Item` = w.`Item` AND l.`ItemType` = 0;

INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT `Entry`, 0, `Item`, `Chance`, 0, 1, 0, 1, 1, 'Sealed Writ, 0.42 x the creature''s crate chance' FROM `tmp_sealed_writ`;
DROP TEMPORARY TABLE `tmp_sealed_writ`;
