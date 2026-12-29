-- Which creatures a hunter can tame, and the type and family of 149 creatures, as the client's creature cache has them on the live realms
-- (EG Link, builds 70888 to 71619; data from Efficient Games, https://efficient.games, CC BY 4.0). Un'Goro's old ravasaurs, a few rares and some
-- summons could be tamed and cannot on live; 31 Forever beasts (Hyjal, Un'Goro, Eastgrotto) were refused. The other rows only drop a false flag.
-- Safe to run again.

-- not tameable (239)
UPDATE `creature_template_difficulty` SET `TypeFlags` = `TypeFlags` & ~1 WHERE `Entry` IN (
582, 688, 689, 690, 1547, 1548, 1549, 1550, 1551, 1552, 1559, 2098, 2164, 2347, 2658, 2707, 2972, 2973, 2974, 3058, 3234, 3235, 3236, 3237, 3240,
3242, 3248, 3253, 3398, 3426, 3463, 3466, 3474, 3680, 3721, 3815, 3816, 3817, 3818, 3864, 4008, 4012, 4013, 4014, 4015, 4017, 4031, 4032, 4041, 4044,
4066, 4107, 4109, 4110, 4132, 4166, 4374, 4700, 4701, 4702, 4726, 4727, 4728, 4729, 4829, 4863, 5048, 5224, 5225, 5226, 5244, 5245, 5246, 5247, 5276,
5278, 5300, 5304, 5305, 5306, 5350, 5419, 5420, 5441, 5450, 5451, 5452, 5453, 5454, 5455, 5456, 5457, 5458, 5459, 5460, 5762, 5827, 5832, 5833, 5912,
5935, 5990, 5993, 6021, 6140, 6167, 6347, 6348, 6375, 6377, 6378, 6379, 6380, 6498, 6499, 6500, 6501, 6502, 6503, 6504, 6505, 6506, 6507, 6551, 6552,
6553, 6554, 6555, 6581, 6583, 6648, 7269, 7273, 7376, 7447, 7448, 7449, 7977, 8095, 8120, 8130, 8138, 8204, 8205, 8437, 8438, 8440, 8443, 8596, 8597,
8598, 8660, 8759, 8760, 8761, 8763, 8764, 8886, 8921, 8922, 8925, 8928, 8932, 9162, 9163, 9164, 9166, 9167, 9318, 9397, 9521, 9683, 9684, 10040,
10041, 10177, 10220, 10268, 10356, 10376, 10430, 10596, 10699, 10807, 10925, 10990, 11024, 11320, 11373, 11497, 11698, 11721, 11722, 11723, 11724,
11725, 11726, 11727, 11728, 11729, 11730, 11731, 11732, 11733, 11734, 11740, 11741, 11785, 11786, 11787, 11788, 11836, 11885, 11897, 12296, 12297,
12418, 12676, 12940, 13036, 13136, 13301, 13837, 13896, 14227, 14370, 14398, 14477, 14566, 14661, 15107, 15196, 15207, 15305, 252088, 252090, 252092,
264082, 271036);

-- tameable (31)
UPDATE `creature_template_difficulty` SET `TypeFlags` = `TypeFlags` | 1 WHERE `Entry` IN (
6867, 244525, 249053, 249224, 249225, 249474, 249493, 250034, 253214, 253215, 257017, 258329, 261786, 261898, 261934, 261980, 262114, 262115, 262299,
262300, 262301, 262685, 262689, 262696, 262697, 266851, 268530, 268831, 270196, 270298, 271732);

-- creature type and family
UPDATE `creature_template` SET `type` = 2, `family` = 0 WHERE `entry` = 29; -- Kanrethad
UPDATE `creature_template` SET `type` = 3, `family` = 0 WHERE `entry` = 89; -- Infernal
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 2462; -- Flesh Eating Worm
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 2540; -- Ambermill Serpent
UPDATE `creature_template` SET `type` = 7, `family` = 0 WHERE `entry` = 2615; -- Air Force Alarm Bot (Horde)
UPDATE `creature_template` SET `type` = 9, `family` = 0 WHERE `entry` = 2667; -- Ward of Laze
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 2707; -- Shadra
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 2992; -- Healing Ward V
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 3680; -- Serpentbloom Snake
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 4785; -- Illusionary Nightmare
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 5409; -- Enslaved Harvester
UPDATE `creature_template` SET `type` = 3, `family` = 15 WHERE `entry` = 5726; -- Jezelle's Felhunter
UPDATE `creature_template` SET `type` = 3, `family` = 15 WHERE `entry` = 5727; -- Jezelle's Felsteed
UPDATE `creature_template` SET `type` = 3, `family` = 15 WHERE `entry` = 5728; -- Jezelle's Succubus
UPDATE `creature_template` SET `type` = 3, `family` = 15 WHERE `entry` = 5729; -- Jezelle's Voidwalker
UPDATE `creature_template` SET `type` = 3, `family` = 15 WHERE `entry` = 5730; -- Jezelle's Imp
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 5762; -- Deviate Moccasin
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 5763; -- Nightmare Ectoplasm
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 5780; -- Cloned Ectoplasm
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 5914; -- Deviate Nightmare
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 6021; -- Boar Spirit
UPDATE `creature_template` SET `type` = 8, `family` = 8 WHERE `entry` = 6827; -- Strand Crab
UPDATE `creature_template` SET `type` = 1, `family` = 25 WHERE `entry` = 6867; -- Tracking Hound
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 7273; -- Gahz'rilla
UPDATE `creature_template` SET `type` = 3, `family` = 15 WHERE `entry` = 7767; -- Witherbark Felhunter
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 7768; -- Witherbark Bloodling
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 7769; -- Hazzali Parasite
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 8024; -- Sharpbeak's Father
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 8025; -- Sharpbeak's Mother
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 8120; -- Sul'lithuz Abomination
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 8138; -- Sul'lithuz Broodling
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 8156; -- Servant of Antu'sul
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 8437; -- Hakkari Minion
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 8438; -- Hakkari Bloodkeeper
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 8440; -- Shade of Hakkar
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 8443; -- Avatar of Hakkar
UPDATE `creature_template` SET `type` = 3, `family` = 16 WHERE `entry` = 8656; -- Hukku's Voidwalker
UPDATE `creature_template` SET `type` = 3, `family` = 17 WHERE `entry` = 8657; -- Hukku's Succubus
UPDATE `creature_template` SET `type` = 3, `family` = 23 WHERE `entry` = 8658; -- Hukku's Imp
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 8925; -- Dredge Worm
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 8928; -- Burrowing Thundersnout
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 8932; -- Borer Beetle
UPDATE `creature_template` SET `type` = 7, `family` = 0 WHERE `entry` = 8937; -- Pet Bomb
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 9032; -- Hedrum the Creeper
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 9157; -- Bloodpetal Pest
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 9297; -- Enraged Wyvern
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 9436; -- Spawn of Bael'Gar
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 9477; -- Cloned Ooze
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 9521; -- Enraged Felbat
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 9526; -- Enraged Gryphon
UPDATE `creature_template` SET `type` = 12, `family` = 0 WHERE `entry` = 9662; -- Sprite Darter Hatchling
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 9684; -- Lar'korwi
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 9937; -- Common Kitten
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 10040; -- Gorishi Hive Guard
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 10041; -- Gorishi Hive Queen
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 10177; -- Spire Scarab
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 10218; -- Superior Healing Ward
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 10259; -- Worg Pup
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 10268; -- Gizrul the Slavener
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 10290; -- Captured Felwood Ooze
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 10441; -- Plagued Rat
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 10461; -- Plagued Insect
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 10536; -- Plagued Maggot
UPDATE `creature_template` SET `type` = 3, `family` = 15 WHERE `entry` = 10656; -- Guardian Felhunter
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 10697; -- Bile Slime
UPDATE `creature_template` SET `type` = 6, `family` = 0 WHERE `entry` = 10699; -- Carrion Scarab
UPDATE `creature_template` SET `type` = 8, `family` = 24 WHERE `entry` = 10716; -- Belfry Bat
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 10718; -- Shahram
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 10925; -- Rotting Worm
UPDATE `creature_template` SET `type` = 1, `family` = 25 WHERE `entry` = 10979; -- Scarlet Hound
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 12257; -- Mechanical Yeti
UPDATE `creature_template` SET `type` = 8, `family` = 0 WHERE `entry` = 12297; -- Cured Gazelle
UPDATE `creature_template` SET `type` = 8, `family` = 0 WHERE `entry` = 12299; -- Cured Deer
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 13136; -- Hive'Ashi Drone
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 13178; -- War Rider
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 13301; -- Hive'Ashi Ambusher
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 14370; -- Cadaverous Worm
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 14396; -- Eye of Immol'thar
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 14434; -- Alarm-o-Bot
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 14566; -- Ancient Equine Spirit
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 14691; -- Basalt
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 14878; -- Jubling
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 14943; -- Guse's War Rider
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 14945; -- Mulverick's War Rider
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 15207; -- The Duke of Fathoms
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 15305; -- Lord Skwol
UPDATE `creature_template` SET `type` = 7, `family` = 0 WHERE `entry` = 16042; -- Lord Valthalak
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 16098; -- Empyrean
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 17075; -- Sandworm
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 17254; -- Ash'ana
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 17255; -- Hippogryph Hatchling
UPDATE `creature_template` SET `type` = 1, `family` = 4 WHERE `entry` = 244525; -- Hyjal Bear
UPDATE `creature_template` SET `type` = 1, `family` = 26 WHERE `entry` = 249053; -- Hyjal Owl
UPDATE `creature_template` SET `type` = 1, `family` = 2 WHERE `entry` = 249493; -- Nightsaber Guardian
UPDATE `creature_template` SET `type` = 7, `family` = 0 WHERE `entry` = 249790; -- Bandalar
UPDATE `creature_template` SET `type` = 1, `family` = 3 WHERE `entry` = 250034; -- Tunnelweb Matriarch
UPDATE `creature_template` SET `type` = 4, `family` = 0 WHERE `entry` = 250070; -- Old Gloomlurker
UPDATE `creature_template` SET `type` = 6, `family` = 0 WHERE `entry` = 250075; -- Gharalis the Abyssal
UPDATE `creature_template` SET `type` = 7, `family` = 0 WHERE `entry` = 250079; -- Valdrus Blackthorne
UPDATE `creature_template` SET `type` = 5, `family` = 0 WHERE `entry` = 250080; -- Basaltus
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 253214; -- Ravasaur Hunter
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 253215; -- Ravasaur Matriarch
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 253218; -- Izha'Rel
UPDATE `creature_template` SET `type` = 1, `family` = 26 WHERE `entry` = 253282; -- Shriekling Fledgling
UPDATE `creature_template` SET `type` = 1, `family` = 26 WHERE `entry` = 253283; -- Shriekling Matriarch
UPDATE `creature_template` SET `type` = 6, `family` = 0 WHERE `entry` = 254472; -- Kathris
UPDATE `creature_template` SET `type` = 1, `family` = 2 WHERE `entry` = 255207; -- Prowler
UPDATE `creature_template` SET `type` = 1, `family` = 2 WHERE `entry` = 255683; -- Shalla'kal
UPDATE `creature_template` SET `type` = 1, `family` = 2 WHERE `entry` = 255685; -- Solstice
UPDATE `creature_template` SET `type` = 1, `family` = 2 WHERE `entry` = 255771; -- Whisperfur
UPDATE `creature_template` SET `type` = 1, `family` = 2 WHERE `entry` = 255773; -- Brie
UPDATE `creature_template` SET `type` = 6, `family` = 3 WHERE `entry` = 256035; -- Viktor the Vile
UPDATE `creature_template` SET `type` = 7, `family` = 0 WHERE `entry` = 256409; -- The Wild King
UPDATE `creature_template` SET `type` = 1, `family` = 7 WHERE `entry` = 257753; -- Curious Crow
UPDATE `creature_template` SET `type` = 1, `family` = 4 WHERE `entry` = 258329; -- Bloated Grizzly
UPDATE `creature_template` SET `type` = 5, `family` = 0 WHERE `entry` = 259907; -- Amethrax
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 261786; -- Ironhide Ravasaur
UPDATE `creature_template` SET `type` = 2, `family` = 0 WHERE `entry` = 261790; -- Astraea
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 261811; -- Tor'Rel
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 261898; -- Ravasaur Juvenile
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 261934; -- Ravasaur Stalker
UPDATE `creature_template` SET `type` = 1, `family` = 9 WHERE `entry` = 261993; -- King Op
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 262081; -- Bolt
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 262114; -- Ravasaur Trapper
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 262115; -- Ravasaur Assassin
UPDATE `creature_template` SET `type` = 1, `family` = 9 WHERE `entry` = 262299; -- Eastgrotto Gorilla
UPDATE `creature_template` SET `type` = 1, `family` = 9 WHERE `entry` = 262300; -- Eastgrotto Dweller
UPDATE `creature_template` SET `type` = 1, `family` = 9 WHERE `entry` = 262301; -- Eastgrotto Silverback
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 263277; -- [DNT] Kill Credit: Drained Crystal
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 263458; -- [DNT] Kill Credit: Pillar of Assimilation
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 263460; -- [DNT] Kill Credit: Regrowth Vestibule
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 263461; -- [DNT] Kill Credit: The Doors
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 263462; -- [DNT] Kill Credit: Destroyed Watcher
UPDATE `creature_template` SET `type` = 1, `family` = 21 WHERE `entry` = 263615; -- Krek the Noxious
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 263806; -- [DNT] Kill Credit: Work Stations Disrupted [Vessel]
UPDATE `creature_template` SET `type` = 10, `family` = 0 WHERE `entry` = 264352; -- [DNT] Kill Credit: Work Stations Disrupted [Slime]
UPDATE `creature_template` SET `type` = 1, `family` = 1 WHERE `entry` = 265893; -- Dendarro
UPDATE `creature_template` SET `type` = 1, `family` = 3 WHERE `entry` = 266851; -- Ukorsbane
UPDATE `creature_template` SET `type` = 1, `family` = 7 WHERE `entry` = 267113; -- Marrosis
UPDATE `creature_template` SET `type` = 1, `family` = 7 WHERE `entry` = 267158; -- Jereman
UPDATE `creature_template` SET `type` = 1, `family` = 7 WHERE `entry` IN (259944, 278025); -- the raid's two copies of Jereman (2026_12_26_17), same as 267158
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 268530; -- Bloodtalon Matriarch
UPDATE `creature_template` SET `type` = 1, `family` = 1 WHERE `entry` = 268831; -- Plains Prowler
UPDATE `creature_template` SET `type` = 1, `family` = 26 WHERE `entry` = 270196; -- Jai'vhanel
UPDATE `creature_template` SET `type` = 1, `family` = 26 WHERE `entry` = 270298; -- Child of Jai'vhanel
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 270764; -- Druid of the Talon
UPDATE `creature_template` SET `type` = 1, `family` = 0 WHERE `entry` = 270765; -- Druid of the Claw
UPDATE `creature_template` SET `type` = 1, `family` = 26 WHERE `entry` = 271419; -- Blackmaw Screecher
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 271732; -- Thicket Stalker
UPDATE `creature_template` SET `type` = 1, `family` = 11 WHERE `entry` = 272561; -- Vitrix
