-- Classic 1.60: dungeon creature melee as live, third pass of 2026_12_19_70 / _72, with the new live builds 71427, 71542 and 71619,
-- and only live data that holds up. Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (EG Link, all wowf
-- builds to 71619). Its DATASETS.md says a creature's melee low/high is the hit before armor; it does not say whether blocks,
-- absorbs, crits/crushing or debuffs are left out, and it names players, not tanks. Finding via wowsims/forever (MIT, EV-0287/0294).
-- Trusted creature = 30+ live swings, 2+ logging sessions, median high/low 2.2 or less per build and level (no crit/crush mix),
-- and per-build means within 35 % of each other. Untrusted: a boss (encounter boss or boss rank) takes the median scale of its
-- dungeon's trusted bosses if it has 3+ (INFERRED), else keeps its row; any other elite takes its dungeon's elite median
-- (INFERRED); a normal creature keeps its row; a new Forever creature with no row keeps its live value only if spread and builds
-- agree. Target mid = hit-weighted live mid / 1.096 / 1.10 in high-level dungeons (1.096 = the same ratio for trusted untouched
-- dungeon normal creatures, where VMaNGOS matches live); our spread kept (1.28 for new rows); only moves of more than 10 % from the
-- row before the melee files (2026_10_11_01 + 2026_12_12_36 / 2026_12_13_30) are written.
-- Step 0 backs up the 21 rows _72 changed that _70's backup did not hold. Step 1 puts every backed-up row back, step 2 removes rows
-- _70/_72 added that this pass does not keep, step 3 sets this pass. Anvilrage Patrol 222525 stays as 2026_12_13_36/_19_71.
-- Safe to run again.
INSERT IGNORE INTO `creature_classic_melee_backup_1219` (`entry`,`dmg_min`,`dmg_max`,`attack_ms`,`ranged_attack_ms`) VALUES
(1853,873,1039,2000,2000),(4978,78,101,2000,1576),(6021,117,151,2000,2000),(6215,146,189,1400,1540),(6224,38,48,2000,1881),(6493,146,189,2000,2000),(7012,43,57,1510,1661),(7275,259,334,1266,1393),(7309,85,109,1510,1661),(7361,193,249,1341,1475),(7915,64,75,1710,1881),(8922,271,336,2000,2000),(8996,44.85,44.85,2000,2000),(9030,344,444,2000,2000),(9476,354,456,2000,2000),(10383,165,198,2000,2000),(10441,46.86,46.86,2000,2000),(10506,571,737,3000,2000),(11121,588,669,1133,1246),(11439,125,145,1166,1283),(14514,115.64,139.16,1410,1551);
UPDATE `creature_classic_melee` m JOIN `creature_classic_melee_backup_1219` b ON b.`entry` = m.`entry`
  SET m.`dmg_min` = b.`dmg_min`, m.`dmg_max` = b.`dmg_max`, m.`attack_ms` = b.`attack_ms`, m.`ranged_attack_ms` = b.`ranged_attack_ms` WHERE m.`entry` <> 222525;
DELETE FROM `creature_classic_melee` WHERE `attack_ms` = 0 AND `ranged_attack_ms` = 0 AND `entry` IN (250656,255065,255071,255276,257016,258968,258972,260042,261603,271780);

-- 465 trusted creatures
UPDATE `creature_classic_melee` SET `dmg_min` = 44.60, `dmg_max` = 54.24 WHERE `entry` = 575; -- Fire Elemental map 189 L35-36: 42 swings, 6 logging sessions, 2 builds, spread 1.65, builds agree to 1.08, x1.21 (was 37-45)
UPDATE `creature_classic_melee` SET `dmg_min` = 45.17, `dmg_max` = 58.60 WHERE `entry` = 622; -- Goblin Engineer map 36 L18-19: 317 swings, 8 logging sessions, 4 builds, spread 1.6, builds agree to 1.14, x0.61 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 45.15, `dmg_max` = 58.57 WHERE `entry` = 634; -- Defias Overseer map 36 L17-18: 542 swings, 10 logging sessions, 4 builds, spread 1.65, builds agree to 1.11, x0.61 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 50.14, `dmg_max` = 65.37 WHERE `entry` = 636; -- Defias Blackguard map 36 L19-21: 789 swings, 8 logging sessions, 4 builds, spread 1.56, builds agree to 1.15, x0.63 (was 79-103)
UPDATE `creature_classic_melee` SET `dmg_min` = 43.18, `dmg_max` = 56.02 WHERE `entry` = 641; -- Goblin Woodcarver map 36 L18-19: 777 swings, 7 logging sessions, 4 builds, spread 1.96, builds agree to 1.14, x0.58 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 105.44, `dmg_max` = 137.47 WHERE `entry` = 642; -- Sneed's Shredder map 36 L20-20: 118 swings, 7 logging sessions, 4 builds, spread 1.31, builds agree to 1.17, x1.33 (was 79-103)
UPDATE `creature_classic_melee` SET `dmg_min` = 120.42, `dmg_max` = 154.99 WHERE `entry` = 644; -- Rhahk'Zor map 36 L19-19: 93 swings, 8 logging sessions, 4 builds, spread 1.43, builds agree to 1.14, x0.54 (was 222.2-286)
UPDATE `creature_classic_melee` SET `dmg_min` = 75.67, `dmg_max` = 97.93 WHERE `entry` = 645; -- Cookie map 36 L20-20: 99 swings, 6 logging sessions, 4 builds, spread 1.4, builds agree to 1.21, x0.89 (was 85-110)
UPDATE `creature_classic_melee` SET `dmg_min` = 92.61, `dmg_max` = 119.66 WHERE `entry` = 647; -- Captain Greenskin map 36 L20-20: 76 swings, 7 logging sessions, 4 builds, spread 1.51, builds agree to 1.11, x0.55 (was 169.1-218.5)
UPDATE `creature_classic_melee` SET `dmg_min` = 48.27, `dmg_max` = 62.93 WHERE `entry` = 657; -- Defias Pirate map 36 L19-20: 1782 swings, 8 logging sessions, 4 builds, spread 1.68, builds agree to 1.11, x0.61 (was 79-103)
UPDATE `creature_classic_melee` SET `dmg_min` = 74.69, `dmg_max` = 96.11 WHERE `entry` = 1663; -- Dextren Ward map 34 L26-26: 38 swings, 5 logging sessions, 3 builds, spread 1.68, builds agree to 1.02, x0.58 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 63.67, `dmg_max` = 81.93 WHERE `entry` = 1666; -- Kam Deepfury map 34 L27-27: 48 swings, 5 logging sessions, 3 builds, spread 1.32, builds agree to 1.1, x0.49 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 53.95, `dmg_max` = 69.43 WHERE `entry` = 1706; -- Defias Prisoner map 34 L23-24: 869 swings, 5 logging sessions, 3 builds, spread 1.91, builds agree to 1.11, x0.53 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.12, `dmg_max` = 74.80 WHERE `entry` = 1707; -- Defias Captive map 34 L23-24: 711 swings, 5 logging sessions, 3 builds, spread 1.93, builds agree to 1.2, x0.58 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 97.40, `dmg_max` = 125.34 WHERE `entry` = 1715; -- Defias Insurgent map 34 L25-26: 498 swings, 5 logging sessions, 3 builds, spread 1.92, builds agree to 1.08, x0.50 (was 194.79-250.66)
UPDATE `creature_classic_melee` SET `dmg_min` = 107.25, `dmg_max` = 138.46 WHERE `entry` = 1717; -- Hamhock map 34 L28-28: 30 swings, 4 logging sessions, 3 builds, spread 1.78, builds agree to 1.0, x0.80 (was 134-173)
UPDATE `creature_classic_melee` SET `dmg_min` = 30.49, `dmg_max` = 39.55 WHERE `entry` = 1729; -- Defias Evoker map 36 L17-18: 198 swings, 11 logging sessions, 4 builds, spread 1.66, builds agree to 1.22, x0.41 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.04, `dmg_max` = 57.14 WHERE `entry` = 1731; -- Goblin Craftsman map 36 L18-19: 738 swings, 8 logging sessions, 4 builds, spread 1.71, builds agree to 1.19, x0.60 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 34.06, `dmg_max` = 44.41 WHERE `entry` = 1732; -- Defias Squallshaper map 36 L19-20: 580 swings, 8 logging sessions, 4 builds, spread 1.81, builds agree to 1.19, x0.43 (was 79-103)
UPDATE `creature_classic_melee` SET `dmg_min` = 64.54, `dmg_max` = 83.52 WHERE `entry` = 1763; -- Gilnid map 36 L20-20: 120 swings, 8 logging sessions, 4 builds, spread 1.47, builds agree to 1.32, x0.76 (was 85-110)
UPDATE `creature_classic_melee` SET `dmg_min` = 250.91, `dmg_max` = 298.62 WHERE `entry` = 1853; -- Darkmaster Gandling map 289 L61-61: 170 swings, 13 logging sessions, 5 builds, spread 1.65, builds agree to 1.09, x0.29 (was 873-1039)
UPDATE `creature_classic_melee` SET `dmg_min` = 23.42, `dmg_max` = 30.31 WHERE `entry` = 2520; -- Remote-Controlled Golem map 36 L18-19: 549 swings, 8 logging sessions, 4 builds, spread 1.68, builds agree to 1.13, x0.34 (was 68-88)
UPDATE `creature_classic_melee` SET `dmg_min` = 321.88, `dmg_max` = 356.13 WHERE `entry` = 2748; -- Archaedas map 70 L47-47: 102 swings, 4 logging sessions, 3 builds, spread 1.56, builds agree to 1.11, x0.56 (was 579.04-640.64)
UPDATE `creature_classic_melee` SET `dmg_min` = 5.51, `dmg_max` = 7.02 WHERE `entry` = 3450; -- Defias Companion map 36 L14-15: 523 swings, 8 logging sessions, 4 builds, spread 1.8, builds agree to 1.11, x0.50 (was 11-14)
UPDATE `creature_classic_melee` SET `dmg_min` = 46.52, `dmg_max` = 58.66 WHERE `entry` = 3636; -- Deviate Ravager map 43 L18-19: 1519 swings, 11 logging sessions, 3 builds, spread 1.54, builds agree to 1.17, x0.47 (was 98.44-124.12)
UPDATE `creature_classic_melee` SET `dmg_min` = 45.59, `dmg_max` = 57.48 WHERE `entry` = 3637; -- Deviate Guardian map 43 L18-19: 1364 swings, 11 logging sessions, 3 builds, spread 1.71, builds agree to 1.18, x0.46 (was 98.9-124.7)
UPDATE `creature_classic_melee` SET `dmg_min` = 43.12, `dmg_max` = 55.94 WHERE `entry` = 3640; -- Evolving Ectoplasm map 43 L17-18: 1566 swings, 11 logging sessions, 3 builds, spread 1.32, builds agree to 1.18, x0.58 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 49.03, `dmg_max` = 63.45 WHERE `entry` = 3653; -- Kresh map 43 L20-20: 93 swings, 10 logging sessions, 3 builds, spread 1.44, builds agree to 1.19, x0.58 (was 85-110)
UPDATE `creature_classic_melee` SET `dmg_min` = 78.95, `dmg_max` = 101.89 WHERE `entry` = 3654; -- Mutanus the Devourer map 43 L22-22: 167 swings, 10 logging sessions, 3 builds, spread 1.32, builds agree to 1.15, x0.67 (was 117-151)
UPDATE `creature_classic_melee` SET `dmg_min` = 64.06, `dmg_max` = 82.46 WHERE `entry` = 3671; -- Lady Anacondra map 43 L20-20: 55 swings, 11 logging sessions, 3 builds, spread 1.21, builds agree to 1.23, x0.63 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 84.42, `dmg_max` = 108.65 WHERE `entry` = 3673; -- Lord Serpentis map 43 L21-21: 51 swings, 10 logging sessions, 3 builds, spread 1.3, builds agree to 1.19, x0.50 (was 169.68-218.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 62.29, `dmg_max` = 80.62 WHERE `entry` = 3674; -- Skum map 43 L21-21: 52 swings, 10 logging sessions, 3 builds, spread 1.28, builds agree to 1.12, x0.73 (was 85-110)
UPDATE `creature_classic_melee` SET `dmg_min` = 25.84, `dmg_max` = 33.52 WHERE `entry` = 3678; -- Disciple of Naralex map 43 L20-20: 325 swings, 22 logging sessions, 3 builds, spread 1.33, builds agree to 1.21, x0.35 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 41.72, `dmg_max` = 54.12 WHERE `entry` = 3851; -- Shadowfang Whitescalp map 33 L18-19: 243 swings, 5 logging sessions, 3 builds, spread 1.47, builds agree to 1.15, x0.56 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.66, `dmg_max` = 57.70 WHERE `entry` = 3853; -- Shadowfang Moonwalker map 33 L19-20: 530 swings, 5 logging sessions, 3 builds, spread 1.77, builds agree to 1.03, x0.50 (was 89-115)
UPDATE `creature_classic_melee` SET `dmg_min` = 46.64, `dmg_max` = 60.03 WHERE `entry` = 3855; -- Shadowfang Darksoul map 33 L20-21: 249 swings, 5 logging sessions, 3 builds, spread 1.53, builds agree to 1.18, x0.46 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 52.65, `dmg_max` = 67.77 WHERE `entry` = 3857; -- Shadowfang Glutton map 33 L21-22: 203 swings, 5 logging sessions, 3 builds, spread 1.56, builds agree to 1.05, x0.52 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 65.69, `dmg_max` = 84.55 WHERE `entry` = 3859; -- Shadowfang Ragetooth map 33 L23-24: 478 swings, 5 logging sessions, 3 builds, spread 1.95, builds agree to 1.14, x0.65 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 47.93, `dmg_max` = 56.41 WHERE `entry` = 3861; -- Bleak Worg map 33 L18-25: 394 swings, 5 logging sessions, 3 builds, spread 1.62, builds agree to 1.14, x0.33 (was 147-173)
UPDATE `creature_classic_melee` SET `dmg_min` = 25.64, `dmg_max` = 33.14 WHERE `entry` = 3862; -- Slavering Worg map 33 L18-25: 596 swings, 5 logging sessions, 3 builds, spread 1.91, builds agree to 1.05, x0.29 (was 89-115)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.76, `dmg_max` = 75.39 WHERE `entry` = 3863; -- Lupine Horror map 33 L24-25: 684 swings, 5 logging sessions, 3 builds, spread 1.63, builds agree to 1.05, x0.55 (was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 48.51, `dmg_max` = 62.44 WHERE `entry` = 3864; -- Fel Steed map 33 L19-20: 197 swings, 5 logging sessions, 3 builds, spread 1.61, builds agree to 1.05, x0.48 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 75.11, `dmg_max` = 96.37 WHERE `entry` = 3868; -- Blood Seeker map 33 L23-24: 77 swings, 5 logging sessions, 3 builds, spread 1.83, builds agree to 1.02, x0.71 (was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 53.80, `dmg_max` = 69.25 WHERE `entry` = 3873; -- Tormented Officer map 33 L23-24: 230 swings, 5 logging sessions, 3 builds, spread 1.58, builds agree to 1.1, x0.53 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 47.17, `dmg_max` = 60.71 WHERE `entry` = 3875; -- Haunted Servitor map 33 L20-21: 766 swings, 5 logging sessions, 3 builds, spread 1.84, builds agree to 1.15, x0.47 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 51.71, `dmg_max` = 66.55 WHERE `entry` = 3877; -- Wailing Guardsman map 33 L21-22: 607 swings, 5 logging sessions, 3 builds, spread 1.73, builds agree to 1.06, x0.51 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 123.65, `dmg_max` = 159.16 WHERE `entry` = 3886; -- Razorclaw the Butcher map 33 L22-22: 34 swings, 5 logging sessions, 3 builds, spread 1.22, builds agree to 1.0, x1.22 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 63.67, `dmg_max` = 81.86 WHERE `entry` = 3887; -- Baron Silverlaine map 33 L24-24: 42 swings, 5 logging sessions, 3 builds, spread 1.31, builds agree to 1.0, x0.57 (was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 48.30, `dmg_max` = 62.51 WHERE `entry` = 3914; -- Rethilgore map 33 L20-20: 35 swings, 5 logging sessions, 3 builds, spread 1.2, builds agree to 1.0, x0.57 (was 85-110)
UPDATE `creature_classic_melee` SET `dmg_min` = 49.56, `dmg_max` = 64.62 WHERE `entry` = 3947; -- Goblin Shipbuilder map 36 L19-20: 680 swings, 8 logging sessions, 4 builds, spread 1.64, builds agree to 1.09, x0.63 (was 79-103)
UPDATE `creature_classic_melee` SET `dmg_min` = 134.71, `dmg_max` = 173.26 WHERE `entry` = 3977; -- High Inquisitor Whitemane map 189 L42-42: 103 swings, 11 logging sessions, 3 builds, spread 1.15, builds agree to 1.11, x0.50 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 129.61, `dmg_max` = 166.29 WHERE `entry` = 4274; -- Fenrus the Devourer map 33 L25-25: 45 swings, 5 logging sessions, 3 builds, spread 1.27, builds agree to 1.0, x1.22 (was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 195.03, `dmg_max` = 250.97 WHERE `entry` = 4275; -- Archmage Arugal map 33 L24-24: 35 swings, 5 logging sessions, 3 builds, spread 1.28, builds agree to 1.05, x1.51 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 72.01, `dmg_max` = 92.39 WHERE `entry` = 4279; -- Odo the Blindwatcher map 33 L24-24: 32 swings, 5 logging sessions, 3 builds, spread 1.42, builds agree to 1.15, x0.68 (was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 83.52, `dmg_max` = 107.75 WHERE `entry` = 4286; -- Scarlet Soldier map 189 L35-36: 806 swings, 8 logging sessions, 3 builds, spread 1.72, builds agree to 1.18, x0.43 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 75.57, `dmg_max` = 97.50 WHERE `entry` = 4287; -- Scarlet Gallant map 189 L33-34: 1267 swings, 7 logging sessions, 4 builds, spread 1.66, builds agree to 1.13, x0.39 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 84.36, `dmg_max` = 108.84 WHERE `entry` = 4288; -- Scarlet Beastmaster map 189 L34-35: 210 swings, 6 logging sessions, 4 builds, spread 1.31, builds agree to 1.14, x0.44 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 38.52, `dmg_max` = 49.69 WHERE `entry` = 4289; -- Scarlet Evoker map 189 L36-37: 54 swings, 7 logging sessions, 3 builds, spread 1.37, builds agree to 1.25, x0.20 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 154.92, `dmg_max` = 199.88 WHERE `entry` = 4290; -- Scarlet Guardsman map 189 L36-37: 446 swings, 7 logging sessions, 3 builds, spread 1.74, builds agree to 1.07, x0.52 (was 295.29-380.97)
UPDATE `creature_classic_melee` SET `dmg_min` = 45.07, `dmg_max` = 58.14 WHERE `entry` = 4291; -- Scarlet Diviner map 189 L34-35: 115 swings, 6 logging sessions, 4 builds, spread 1.59, builds agree to 1.18, x0.56 (was 81.06-104.58)
UPDATE `creature_classic_melee` SET `dmg_min` = 79.23, `dmg_max` = 102.22 WHERE `entry` = 4292; -- Scarlet Protector map 189 L36-37: 685 swings, 7 logging sessions, 3 builds, spread 1.75, builds agree to 1.02, x0.41 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 40.97, `dmg_max` = 52.86 WHERE `entry` = 4293; -- Scarlet Scryer map 189 L30-31: 73 swings, 9 logging sessions, 4 builds, spread 1.31, builds agree to 1.11, x0.21 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 38.41, `dmg_max` = 49.55 WHERE `entry` = 4294; -- Scarlet Sorcerer map 189 L37-38: 222 swings, 11 logging sessions, 3 builds, spread 1.3, builds agree to 1.16, x0.49 (was 79.13-102.09)
UPDATE `creature_classic_melee` SET `dmg_min` = 46.42, `dmg_max` = 59.89 WHERE `entry` = 4296; -- Scarlet Adept map 189 L33-34: 70 swings, 5 logging sessions, 4 builds, spread 1.27, builds agree to 1.16, x0.24 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 85.84, `dmg_max` = 110.75 WHERE `entry` = 4298; -- Scarlet Defender map 189 L37-38: 2466 swings, 17 logging sessions, 5 builds, spread 1.88, builds agree to 1.12, x0.44 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 77.09, `dmg_max` = 99.46 WHERE `entry` = 4299; -- Scarlet Chaplain map 189 L34-36: 1385 swings, 18 logging sessions, 6 builds, spread 1.67, builds agree to 1.17, x0.40 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 73.87, `dmg_max` = 95.30 WHERE `entry` = 4300; -- Scarlet Wizard map 189 L38-39: 1011 swings, 12 logging sessions, 3 builds, spread 1.82, builds agree to 1.15, x0.38 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 148.51, `dmg_max` = 191.60 WHERE `entry` = 4301; -- Scarlet Centurion map 189 L38-39: 2926 swings, 12 logging sessions, 3 builds, spread 1.69, builds agree to 1.15, x0.77 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 103.99, `dmg_max` = 134.16 WHERE `entry` = 4302; -- Scarlet Champion map 189 L39-40: 1513 swings, 12 logging sessions, 3 builds, spread 1.69, builds agree to 1.13, x0.54 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 65.70, `dmg_max` = 74.76 WHERE `entry` = 4304; -- Scarlet Tracking Hound map 189 L33-34: 701 swings, 6 logging sessions, 4 builds, spread 1.62, builds agree to 1.12, x0.38 (was 174-198)
UPDATE `creature_classic_melee` SET `dmg_min` = 87.66, `dmg_max` = 113.09 WHERE `entry` = 4306; -- Scarlet Torturer map 189 L30-31: 570 swings, 9 logging sessions, 4 builds, spread 1.52, builds agree to 1.15, x0.45 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 47.24, `dmg_max` = 61.60 WHERE `entry` = 4417; -- Defias Taskmaster map 36 L18-18: 275 swings, 8 logging sessions, 4 builds, spread 1.47, builds agree to 1.12, x0.60 (was 79-103)
UPDATE `creature_classic_melee` SET `dmg_min` = 34.32, `dmg_max` = 44.52 WHERE `entry` = 4418; -- Defias Wizard map 36 L18-19: 42 swings, 8 logging sessions, 4 builds, spread 1.29, builds agree to 1.02, x0.46 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 73.99, `dmg_max` = 95.59 WHERE `entry` = 4421; -- Charlga Razorflank map 47 L33-33: 38 swings, 6 logging sessions, 5 builds, spread 1.49, builds agree to 1.0, x0.40 (was 185-239)
UPDATE `creature_classic_melee` SET `dmg_min` = 67.99, `dmg_max` = 87.71 WHERE `entry` = 4427; -- Ward Guardian map 47 L31-31: 117 swings, 6 logging sessions, 5 builds, spread 1.69, builds agree to 1.17, x0.35 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 56.91, `dmg_max` = 73.01 WHERE `entry` = 4435; -- Razorfen Warrior map 47 L24-25: 101 swings, 6 logging sessions, 5 builds, spread 1.57, builds agree to 1.26, x0.54 (was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 60.45, `dmg_max` = 77.78 WHERE `entry` = 4436; -- Razorfen Quilguard map 47 L25-26: 188 swings, 7 logging sessions, 5 builds, spread 1.81, builds agree to 1.18, x0.47 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 59.62, `dmg_max` = 76.71 WHERE `entry` = 4437; -- Razorfen Warden map 47 L25-26: 194 swings, 6 logging sessions, 5 builds, spread 1.7, builds agree to 1.18, x0.46 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 82.40, `dmg_max` = 106.03 WHERE `entry` = 4438; -- Razorfen Spearhide map 47 L29-30: 95 swings, 6 logging sessions, 5 builds, spread 1.71, builds agree to 1.29, x0.64 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 62.60, `dmg_max` = 80.56 WHERE `entry` = 4440; -- Razorfen Totemic map 47 L29-29: 183 swings, 5 logging sessions, 4 builds, spread 1.71, builds agree to 1.21, x0.49 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 60.97, `dmg_max` = 78.46 WHERE `entry` = 4442; -- Razorfen Defender map 47 L27-28: 829 swings, 6 logging sessions, 5 builds, spread 1.89, builds agree to 1.12, x0.47 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 72.00, `dmg_max` = 92.57 WHERE `entry` = 4508; -- Willix the Importer map 47 L27-27: 411 swings, 6 logging sessions, 5 builds, spread 1.32, builds agree to 1.01, x0.64 (was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 66.55, `dmg_max` = 85.92 WHERE `entry` = 4512; -- Rotting Agam'ar map 47 L28-28: 60 swings, 7 logging sessions, 5 builds, spread 1.31, builds agree to 1.15, x0.50 (was 134-173)
UPDATE `creature_classic_melee` SET `dmg_min` = 62.44, `dmg_max` = 80.36 WHERE `entry` = 4515; -- Death's Head Acolyte map 47 L28-29: 178 swings, 6 logging sessions, 5 builds, spread 1.67, builds agree to 1.12, x0.48 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 47.07, `dmg_max` = 60.57 WHERE `entry` = 4516; -- Death's Head Adept map 47 L27-28: 73 swings, 6 logging sessions, 5 builds, spread 1.64, builds agree to 1.21, x0.36 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 63.03, `dmg_max` = 81.10 WHERE `entry` = 4517; -- Death's Head Priest map 47 L26-27: 57 swings, 6 logging sessions, 5 builds, spread 1.23, builds agree to 1.01, x0.49 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 64.32, `dmg_max` = 83.04 WHERE `entry` = 4518; -- Death's Head Sage map 47 L29-30: 381 swings, 6 logging sessions, 5 builds, spread 1.76, builds agree to 1.04, x0.48 (was 134-173)
UPDATE `creature_classic_melee` SET `dmg_min` = 61.65, `dmg_max` = 79.34 WHERE `entry` = 4519; -- Death's Head Seer map 47 L28-29: 124 swings, 6 logging sessions, 5 builds, spread 1.61, builds agree to 1.07, x0.48 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 55.00, `dmg_max` = 70.77 WHERE `entry` = 4520; -- Razorfen Geomancer map 47 L25-26: 30 swings, 7 logging sessions, 5 builds, spread 1.76, builds agree to 1.0, x0.43 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 61.25, `dmg_max` = 78.75 WHERE `entry` = 4522; -- Razorfen Dustweaver map 47 L28-29: 97 swings, 6 logging sessions, 5 builds, spread 1.69, builds agree to 1.16, x0.44 (was 140-180)
UPDATE `creature_classic_melee` SET `dmg_min` = 60.24, `dmg_max` = 77.52 WHERE `entry` = 4523; -- Razorfen Groundshaker map 47 L27-28: 309 swings, 6 logging sessions, 5 builds, spread 1.65, builds agree to 1.18, x0.47 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 66.74, `dmg_max` = 86.10 WHERE `entry` = 4525; -- Razorfen Earthbreaker map 47 L30-31: 271 swings, 6 logging sessions, 5 builds, spread 1.68, builds agree to 1.21, x0.35 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 21.77, `dmg_max` = 27.80 WHERE `entry` = 4526; -- Wind Howler map 47 L25-26: 63 swings, 6 logging sessions, 5 builds, spread 1.79, builds agree to 1.04, x0.33 (was 65-83)
UPDATE `creature_classic_melee` SET `dmg_min` = 28.12, `dmg_max` = 32.07 WHERE `entry` = 4528; -- Stone Rumbler map 47 L21-28: 104 swings, 7 logging sessions, 5 builds, spread 1.54, builds agree to 1.21, x0.55 (was 50.84-57.97)
UPDATE `creature_classic_melee` SET `dmg_min` = 60.88, `dmg_max` = 78.34 WHERE `entry` = 4530; -- Razorfen Handler map 47 L25-26: 36 swings, 4 logging sessions, 3 builds, spread 1.71, builds agree to 1.0, x0.47 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 65.00, `dmg_max` = 83.64 WHERE `entry` = 4531; -- Razorfen Beast Trainer map 47 L28-29: 225 swings, 6 logging sessions, 5 builds, spread 1.48, builds agree to 1.22, x0.50 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 73.04, `dmg_max` = 94.23 WHERE `entry` = 4532; -- Razorfen Beastmaster map 47 L30-31: 229 swings, 6 logging sessions, 5 builds, spread 1.41, builds agree to 1.17, x0.38 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 28.75, `dmg_max` = 36.96 WHERE `entry` = 4534; -- Tamed Hyena map 47 L27-28: 197 swings, 6 logging sessions, 5 builds, spread 1.55, builds agree to 1.1, x0.52 (was 54.88-70.56)
UPDATE `creature_classic_melee` SET `dmg_min` = 73.18, `dmg_max` = 94.47 WHERE `entry` = 4538; -- Kraul Bat map 47 L30-31: 821 swings, 6 logging sessions, 5 builds, spread 1.7, builds agree to 1.15, x0.55 (was 134-173)
UPDATE `creature_classic_melee` SET `dmg_min` = 75.98, `dmg_max` = 98.36 WHERE `entry` = 4539; -- Greater Kraul Bat map 47 L32-32: 526 swings, 6 logging sessions, 5 builds, spread 1.71, builds agree to 1.13, x0.52 (was 146-189)
UPDATE `creature_classic_melee` SET `dmg_min` = 63.52, `dmg_max` = 81.74 WHERE `entry` = 4541; -- Blood of Agamaggan map 47 L27-27: 54 swings, 6 logging sessions, 5 builds, spread 1.77, builds agree to 1.01, x0.49 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 156.80, `dmg_max` = 201.99 WHERE `entry` = 4542; -- High Inquisitor Fairbanks map 189 L40-40: 108 swings, 11 logging sessions, 3 builds, spread 1.28, builds agree to 1.11, x0.68 (was 229-295)
UPDATE `creature_classic_melee` SET `dmg_min` = 67.32, `dmg_max` = 86.86 WHERE `entry` = 4623; -- Quilguard Champion map 47 L30-31: 1185 swings, 6 logging sessions, 5 builds, spread 1.92, builds agree to 1.07, x0.35 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 37.25, `dmg_max` = 43.70 WHERE `entry` = 4627; -- Arugal's Voidwalker map 33 L24-25: 142 swings, 5 logging sessions, 3 builds, spread 1.31, builds agree to 1.1, x0.72 (was 52-61)
UPDATE `creature_classic_melee` SET `dmg_min` = 83.11, `dmg_max` = 106.98 WHERE `entry` = 4798; -- Fallenroot Shadowstalker map 48 L23-24: 750 swings, 6 logging sessions, 3 builds, spread 1.89, builds agree to 1.19, x0.82 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 55.98, `dmg_max` = 72.06 WHERE `entry` = 4799; -- Fallenroot Hellcaller map 48 L24-25: 171 swings, 6 logging sessions, 3 builds, spread 1.55, builds agree to 1.11, x0.55 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 51.27, `dmg_max` = 66.00 WHERE `entry` = 4805; -- Blackfathom Sea Witch map 48 L23-24: 1143 swings, 6 logging sessions, 3 builds, spread 1.94, builds agree to 1.03, x0.51 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 50.82, `dmg_max` = 65.41 WHERE `entry` = 4807; -- Blackfathom Myrmidon map 48 L22-23: 1592 swings, 6 logging sessions, 3 builds, spread 1.86, builds agree to 1.14, x0.50 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 45.93, `dmg_max` = 59.11 WHERE `entry` = 4813; -- Twilight Shadowmage map 48 L26-27: 276 swings, 6 logging sessions, 3 builds, spread 1.53, builds agree to 1.14, x0.36 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 48.44, `dmg_max` = 62.33 WHERE `entry` = 4814; -- Twilight Elementalist map 48 L26-27: 370 swings, 6 logging sessions, 3 builds, spread 1.53, builds agree to 1.04, x0.38 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 61.93, `dmg_max` = 79.71 WHERE `entry` = 4815; -- Murkshallow Snapclaw map 48 L22-23: 178 swings, 5 logging sessions, 2 builds, spread 1.3, builds agree to 1.04, x0.61 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 53.25, `dmg_max` = 68.55 WHERE `entry` = 4818; -- Blindlight Murloc map 48 L22-23: 231 swings, 5 logging sessions, 2 builds, spread 1.73, builds agree to 1.03, x0.53 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.27, `dmg_max` = 74.77 WHERE `entry` = 4819; -- Blindlight Muckdweller map 48 L25-25: 474 swings, 6 logging sessions, 3 builds, spread 1.73, builds agree to 1.13, x0.55 (was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 56.55, `dmg_max` = 72.78 WHERE `entry` = 4820; -- Blindlight Oracle map 48 L25-25: 155 swings, 6 logging sessions, 3 builds, spread 1.66, builds agree to 1.14, x0.56 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 54.60, `dmg_max` = 70.11 WHERE `entry` = 4821; -- Skittering Crustacean map 48 L22-23: 91 swings, 4 logging sessions, 2 builds, spread 1.48, builds agree to 1.21, x0.57 (was 95-122)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.93, `dmg_max` = 75.77 WHERE `entry` = 4822; -- Snapping Crustacean map 48 L23-24: 91 swings, 4 logging sessions, 1 builds, spread 1.46, builds agree to 1.0, x0.53 (was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 25.97, `dmg_max` = 33.32 WHERE `entry` = 4823; -- Barbed Crustacean map 48 L25-26: 580 swings, 6 logging sessions, 3 builds, spread 1.79, builds agree to 1.03, x0.51 (was 50.88-65.28)
UPDATE `creature_classic_melee` SET `dmg_min` = 28.58, `dmg_max` = 36.75 WHERE `entry` = 4825; -- Aku'mai Snapjaw map 48 L26-27: 674 swings, 6 logging sessions, 3 builds, spread 1.47, builds agree to 1.25, x0.26 (was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 63.53, `dmg_max` = 81.68 WHERE `entry` = 4827; -- Deep Pool Threshfin map 48 L24-25: 95 swings, 5 logging sessions, 2 builds, spread 1.3, builds agree to 1.09, x0.57 (was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 181.64, `dmg_max` = 234.51 WHERE `entry` = 4829; -- Aku'mai map 48 L28-28: 131 swings, 6 logging sessions, 3 builds, spread 1.61, builds agree to 1.07, x0.55 (was 329.64-425.58)
UPDATE `creature_classic_melee` SET `dmg_min` = 68.23, `dmg_max` = 87.80 WHERE `entry` = 4830; -- Old Serra'kis map 48 L26-26: 57 swings, 5 logging sessions, 2 builds, spread 1.53, builds agree to 1.14, x0.53 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 64.16, `dmg_max` = 82.56 WHERE `entry` = 4832; -- Twilight Lord Kelris map 48 L27-27: 86 swings, 6 logging sessions, 3 builds, spread 1.28, builds agree to 1.34, x0.50 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 112.06, `dmg_max` = 144.58 WHERE `entry` = 4847; -- Shadowforge Relic Hunter map 70 L39-40: 66 swings, 3 logging sessions, 2 builds, spread 1.3, builds agree to 1.01, x0.58 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 178.62, `dmg_max` = 229.75 WHERE `entry` = 4848; -- Shadowforge Darkcaster map 70 L43-44: 49 swings, 4 logging sessions, 3 builds, spread 1.2, builds agree to 1.07, x0.66 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 163.74, `dmg_max` = 210.60 WHERE `entry` = 4849; -- Shadowforge Archaeologist map 70 L43-44: 120 swings, 4 logging sessions, 3 builds, spread 1.31, builds agree to 1.06, x0.61 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 111.55, `dmg_max` = 143.92 WHERE `entry` = 4850; -- Stonevault Cave Lurker map 70 L38-39: 243 swings, 4 logging sessions, 3 builds, spread 1.31, builds agree to 1.01, x0.58 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 94.94, `dmg_max` = 122.49 WHERE `entry` = 4852; -- Stonevault Oracle map 70 L37-38: 351 swings, 4 logging sessions, 3 builds, spread 1.32, builds agree to 1.09, x0.49 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 168.47, `dmg_max` = 216.70 WHERE `entry` = 4853; -- Stonevault Geomancer map 70 L43-44: 101 swings, 4 logging sessions, 3 builds, spread 1.29, builds agree to 1.04, x0.63 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 197.53, `dmg_max` = 254.08 WHERE `entry` = 4855; -- Stonevault Brawler map 70 L43-44: 789 swings, 4 logging sessions, 3 builds, spread 1.56, builds agree to 1.06, x0.73 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 362.87, `dmg_max` = 466.74 WHERE `entry` = 4857; -- Stone Keeper map 70 L46-46: 100 swings, 4 logging sessions, 3 builds, spread 1.29, builds agree to 1.03, x0.53 (was 688.64-885.76)
UPDATE `creature_classic_melee` SET `dmg_min` = 229.46, `dmg_max` = 295.14 WHERE `entry` = 4860; -- Stone Steward map 70 L44-44: 471 swings, 4 logging sessions, 3 builds, spread 1.6, builds agree to 1.08, x0.54 (was 422.33-543.22)
UPDATE `creature_classic_melee` SET `dmg_min` = 114.92, `dmg_max` = 143.28 WHERE `entry` = 4861; -- Shrike Bat map 70 L38-39: 121 swings, 4 logging sessions, 3 builds, spread 1.28, builds agree to 1.03, x0.75 (was 154-192)
UPDATE `creature_classic_melee` SET `dmg_min` = 125.50, `dmg_max` = 152.79 WHERE `entry` = 4863; -- Jadespine Basilisk map 70 L39-40: 107 swings, 4 logging sessions, 3 builds, spread 1.3, builds agree to 1.01, x0.51 (was 243.8-296.8)
UPDATE `creature_classic_melee` SET `dmg_min` = 68.65, `dmg_max` = 84.69 WHERE `entry` = 4887; -- Ghamoo-ra map 48 L25-25: 64 swings, 5 logging sessions, 2 builds, spread 1.32, builds agree to 1.0, x0.89 (was 77-95)
UPDATE `creature_classic_melee` SET `dmg_min` = 26.31, `dmg_max` = 30.86 WHERE `entry` = 4977; -- Murkshallow Softshell map 48 L25-25: 181 swings, 6 logging sessions, 3 builds, spread 1.86, builds agree to 1.03, x0.51 (was 52-61)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.70, `dmg_max` = 57.88 WHERE `entry` = 4978; -- Aku'mai Servant map 48 L26-26: 134 swings, 6 logging sessions, 3 builds, spread 1.33, builds agree to 1.14, x0.57 (was 78-101)
UPDATE `creature_classic_melee` SET `dmg_min` = 45.46, `dmg_max` = 58.98 WHERE `entry` = 5048; -- Deviate Adder map 43 L18-19: 961 swings, 10 logging sessions, 3 builds, spread 1.54, builds agree to 1.17, x0.61 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 51.26, `dmg_max` = 64.07 WHERE `entry` = 5056; -- Deviate Dreadfang map 43 L20-21: 1024 swings, 10 logging sessions, 3 builds, spread 1.52, builds agree to 1.13, x0.49 (was 104-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 14.79, `dmg_max` = 19.04 WHERE `entry` = 5097; -- Lupine Delusion map 33 L24-25: 96 swings, 5 logging sessions, 3 builds, spread 1.31, builds agree to 1.02, x0.15 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 222.04, `dmg_max` = 287.17 WHERE `entry` = 5226; -- Murk Worm map 109 L47-48: 848 swings, 5 logging sessions, 2 builds, spread 1.78, builds agree to 1.03, x0.74 (was 300-388)
UPDATE `creature_classic_melee` SET `dmg_min` = 229.14, `dmg_max` = 294.73 WHERE `entry` = 5228; -- Saturated Ooze map 109 L47-48: 273 swings, 5 logging sessions, 2 builds, spread 1.67, builds agree to 1.11, x0.53 (was 430.4-553.6)
UPDATE `creature_classic_melee` SET `dmg_min` = 235.95, `dmg_max` = 303.49 WHERE `entry` = 5256; -- Atal'ai Warrior map 109 L48-49: 287 swings, 5 logging sessions, 2 builds, spread 1.74, builds agree to 1.01, x0.52 (was 451.92-581.28)
UPDATE `creature_classic_melee` SET `dmg_min` = 230.40, `dmg_max` = 297.47 WHERE `entry` = 5259; -- Atal'ai Witch Doctor map 109 L49-50: 344 swings, 5 logging sessions, 2 builds, spread 1.79, builds agree to 1.02, x0.52 (was 440.92-569.27)
UPDATE `creature_classic_melee` SET `dmg_min` = 252.33, `dmg_max` = 324.55 WHERE `entry` = 5270; -- Atal'ai Corpse Eater map 109 L49-50: 387 swings, 5 logging sessions, 2 builds, spread 1.68, builds agree to 1.02, x0.52 (was 481.51-619.34)
UPDATE `creature_classic_melee` SET `dmg_min` = 246.67, `dmg_max` = 318.37 WHERE `entry` = 5271; -- Atal'ai Deathwalker map 109 L50-51: 697 swings, 5 logging sessions, 2 builds, spread 1.5, builds agree to 1.13, x0.72 (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 235.81, `dmg_max` = 304.08 WHERE `entry` = 5273; -- Atal'ai High Priest map 109 L50-51: 37 swings, 5 logging sessions, 2 builds, spread 1.48, builds agree to 1.0, x0.70 (was 335-432)
UPDATE `creature_classic_melee` SET `dmg_min` = 249.83, `dmg_max` = 320.67 WHERE `entry` = 5277; -- Nightmare Scalebane map 109 L50-51: 706 swings, 5 logging sessions, 2 builds, spread 1.81, builds agree to 1.05, x0.76 (was 328-421)
UPDATE `creature_classic_melee` SET `dmg_min` = 234.01, `dmg_max` = 302.14 WHERE `entry` = 5280; -- Nightmare Wyrmkin map 109 L50-51: 520 swings, 5 logging sessions, 2 builds, spread 1.77, builds agree to 1.03, x0.74 (was 316-408)
UPDATE `creature_classic_melee` SET `dmg_min` = 248.04, `dmg_max` = 319.05 WHERE `entry` = 5283; -- Nightmare Wanderer map 109 L49-50: 417 swings, 5 logging sessions, 2 builds, spread 1.73, builds agree to 1.02, x0.52 (was 476.13-612.42)
UPDATE `creature_classic_melee` SET `dmg_min` = 125.26, `dmg_max` = 161.11 WHERE `entry` = 5648; -- Sandfury Shadowcaster map 209 L43-44: 289 swings, 4 logging sessions, 2 builds, spread 1.6, builds agree to 1.01, x0.47 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 183.39, `dmg_max` = 235.88 WHERE `entry` = 5649; -- Sandfury Blood Drinker map 209 L44-45: 1852 swings, 4 logging sessions, 2 builds, spread 1.73, builds agree to 1.01, x0.68 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 172.07, `dmg_max` = 221.32 WHERE `entry` = 5650; -- Sandfury Witch Doctor map 209 L44-45: 1108 swings, 4 logging sessions, 2 builds, spread 1.76, builds agree to 1.01, x0.64 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 579.72, `dmg_max` = 735.18 WHERE `entry` = 5709; -- Shade of Eranikus map 109 L55-55: 262 swings, 5 logging sessions, 2 builds, spread 1.59, builds agree to 1.0, x0.81 (was 716-908)
UPDATE `creature_classic_melee` SET `dmg_min` = 304.14, `dmg_max` = 390.38 WHERE `entry` = 5710; -- Jammal'an the Prophet map 109 L54-54: 59 swings, 5 logging sessions, 2 builds, spread 1.39, builds agree to 1.0, x0.58 (was 521.52-669.39)
UPDATE `creature_classic_melee` SET `dmg_min` = 136.35, `dmg_max` = 175.99 WHERE `entry` = 5716; -- Zul'Lor map 109 L52-52: 40 swings, 5 logging sessions, 2 builds, spread 1.27, builds agree to 1.0, x0.40 (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 339.34, `dmg_max` = 437.86 WHERE `entry` = 5719; -- Morphaz map 109 L52-52: 57 swings, 5 logging sessions, 2 builds, spread 1.29, builds agree to 1.0, x0.57 (was 592.1-764)
UPDATE `creature_classic_melee` SET `dmg_min` = 180.96, `dmg_max` = 234.04 WHERE `entry` = 5720; -- Weaver map 109 L51-51: 61 swings, 5 logging sessions, 2 builds, spread 1.4, builds agree to 1.06, x0.60 (was 300-388)
UPDATE `creature_classic_melee` SET `dmg_min` = 323.59, `dmg_max` = 417.54 WHERE `entry` = 5721; -- Dreamscythe map 109 L53-53: 56 swings, 5 logging sessions, 2 builds, spread 1.44, builds agree to 1.11, x0.59 (was 548.7-708)
UPDATE `creature_classic_melee` SET `dmg_min` = 324.53, `dmg_max` = 419.72 WHERE `entry` = 5722; -- Hazzas map 109 L53-53: 68 swings, 5 logging sessions, 2 builds, spread 1.46, builds agree to 1.12, x0.59 (was 552-713.92)
UPDATE `creature_classic_melee` SET `dmg_min` = 48.71, `dmg_max` = 61.37 WHERE `entry` = 5755; -- Deviate Viper map 43 L19-20: 1030 swings, 11 logging sessions, 3 builds, spread 1.47, builds agree to 1.17, x0.49 (was 100-126)
UPDATE `creature_classic_melee` SET `dmg_min` = 54.35, `dmg_max` = 70.23 WHERE `entry` = 5756; -- Deviate Venomwing map 43 L20-21: 244 swings, 10 logging sessions, 3 builds, spread 1.3, builds agree to 1.09, x0.61 (was 89-115)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.99, `dmg_max` = 57.84 WHERE `entry` = 5761; -- Deviate Shambler map 43 L19-20: 1792 swings, 10 logging sessions, 3 builds, spread 1.47, builds agree to 1.17, x0.40 (was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 52.37, `dmg_max` = 67.66 WHERE `entry` = 5762; -- Deviate Moccasin map 43 L20-21: 315 swings, 10 logging sessions, 3 builds, spread 1.59, builds agree to 1.04, x0.59 (was 89-115)
UPDATE `creature_classic_melee` SET `dmg_min` = 30.97, `dmg_max` = 36.33 WHERE `entry` = 5763; -- Nightmare Ectoplasm map 43 L20-21: 460 swings, 10 logging sessions, 3 builds, spread 1.32, builds agree to 1.17, x0.60 (was 52-61)
UPDATE `creature_classic_melee` SET `dmg_min` = 318.97, `dmg_max` = 364.99 WHERE `entry` = 5775; -- Verdan the Everliving map 43 L21-21: 85 swings, 10 logging sessions, 3 builds, spread 1.32, builds agree to 1.17, x0.49 (was 653.25-747.5)
UPDATE `creature_classic_melee` SET `dmg_min` = 68.21, `dmg_max` = 87.77 WHERE `entry` = 6035; -- Razorfen Stalker map 47 L28-29: 227 swings, 6 logging sessions, 5 builds, spread 1.68, builds agree to 1.17, x0.53 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 24.63, `dmg_max` = 28.25 WHERE `entry` = 6047; -- Aqua Guardian map 48 L22-23: 235 swings, 6 logging sessions, 3 builds, spread 1.67, builds agree to 1.19, x0.72 (was 34-39)
UPDATE `creature_classic_melee` SET `dmg_min` = 59.06, `dmg_max` = 76.00 WHERE `entry` = 6206; -- Caverndeep Burrower map 90 L25-27: 509 swings, 4 logging sessions, 3 builds, spread 1.88, builds agree to 1.01, x0.46 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 70.51, `dmg_max` = 90.73 WHERE `entry` = 6211; -- Caverndeep Reaver map 90 L27-28: 80 swings, 4 logging sessions, 3 builds, spread 1.29, builds agree to 1.04, x0.55 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 76.03, `dmg_max` = 98.09 WHERE `entry` = 6212; -- Dark Iron Agent map 90 L32-33: 755 swings, 6 logging sessions, 3 builds, spread 1.73, builds agree to 1.04, x0.39 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 69.36, `dmg_max` = 89.25 WHERE `entry` = 6218; -- Irradiated Slime map 90 L27-28: 46 swings, 4 logging sessions, 3 builds, spread 1.27, builds agree to 1.12, x0.54 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 75.16, `dmg_max` = 96.72 WHERE `entry` = 6219; -- Corrosive Lurker map 90 L28-29: 52 swings, 4 logging sessions, 3 builds, spread 1.29, builds agree to 1.08, x0.58 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 65.72, `dmg_max` = 83.98 WHERE `entry` = 6220; -- Irradiated Horror map 90 L28-29: 84 swings, 5 logging sessions, 3 builds, spread 1.29, builds agree to 1.1, x0.73 (was 90-115)
UPDATE `creature_classic_melee` SET `dmg_min` = 42.00, `dmg_max` = 53.05 WHERE `entry` = 6222; -- Leprous Technician map 90 L29-30: 277 swings, 5 logging sessions, 3 builds, spread 1.72, builds agree to 1.12, x1.11 (was 38-48)
UPDATE `creature_classic_melee` SET `dmg_min` = 72.65, `dmg_max` = 93.48 WHERE `entry` = 6223; -- Leprous Defender map 90 L29-30: 286 swings, 5 logging sessions, 3 builds, spread 1.66, builds agree to 1.07, x0.56 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 42.03, `dmg_max` = 53.10 WHERE `entry` = 6224; -- Leprous Machinesmith map 90 L29-30: 372 swings, 7 logging sessions, 3 builds, spread 1.76, builds agree to 1.12, x1.11 (was 38-48)
UPDATE `creature_classic_melee` SET `dmg_min` = 71.29, `dmg_max` = 91.66 WHERE `entry` = 6225; -- Mechano-Tank map 90 L29-30: 52 swings, 4 logging sessions, 2 builds, spread 1.63, builds agree to 1.03, x0.51 (was 140-180)
UPDATE `creature_classic_melee` SET `dmg_min` = 103.17, `dmg_max` = 133.11 WHERE `entry` = 6226; -- Mechano-Flamewalker map 90 L30-31: 220 swings, 7 logging sessions, 3 builds, spread 1.55, builds agree to 1.31, x0.53 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 117.55, `dmg_max` = 151.66 WHERE `entry` = 6232; -- Arcane Nullifier X-21 map 90 L32-33: 431 swings, 6 logging sessions, 3 builds, spread 1.86, builds agree to 1.15, x0.61 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 67.28, `dmg_max` = 86.57 WHERE `entry` = 6233; -- Mechanized Sentry map 90 L25-29: 774 swings, 7 logging sessions, 3 builds, spread 1.76, builds agree to 1.04, x0.52 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 74.10, `dmg_max` = 95.60 WHERE `entry` = 6234; -- Mechanized Guardian map 90 L31-32: 361 swings, 6 logging sessions, 3 builds, spread 1.71, builds agree to 1.05, x0.38 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 71.90, `dmg_max` = 93.07 WHERE `entry` = 6392; -- Holdout Medic map 90 L29-30: 63 swings, 5 logging sessions, 3 builds, spread 1.26, builds agree to 1.01, x0.49 (was 146-189)
UPDATE `creature_classic_melee` SET `dmg_min` = 77.14, `dmg_max` = 99.52 WHERE `entry` = 6426; -- Anguished Dead map 189 L31-33: 417 swings, 9 logging sessions, 4 builds, spread 1.59, builds agree to 1.12, x0.40 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 79.61, `dmg_max` = 102.71 WHERE `entry` = 6427; -- Haunting Phantasm map 189 L32-33: 246 swings, 10 logging sessions, 4 builds, spread 1.59, builds agree to 1.11, x0.41 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 66.04, `dmg_max` = 85.20 WHERE `entry` = 6487; -- Arcanist Doan map 189 L37-37: 73 swings, 6 logging sessions, 4 builds, spread 1.32, builds agree to 1.14, x0.34 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 83.90, `dmg_max` = 108.62 WHERE `entry` = 6493; -- Illusionary Phantasm map 189 L32-33: 42 swings, 10 logging sessions, 4 builds, spread 1.15, builds agree to 1.02, x0.57 (was 146-189)
UPDATE `creature_classic_melee` SET `dmg_min` = 32.46, `dmg_max` = 38.03 WHERE `entry` = 6575; -- Scarlet Trainee map 189 L30-30: 143 swings, 7 logging sessions, 3 builds, spread 1.85, builds agree to 1.15, x0.51 (was 64-75)
UPDATE `creature_classic_melee` SET `dmg_min` = 113.75, `dmg_max` = 141.85 WHERE `entry` = 7011; -- Earthen Rocksmasher map 70 L42-43: 266 swings, 4 logging sessions, 3 builds, spread 1.32, builds agree to 1.01, x1.34 (was 85-106)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.84, `dmg_max` = 78.00 WHERE `entry` = 7012; -- Earthen Sculptor map 70 L42-43: 42 swings, 4 logging sessions, 3 builds, spread 1.27, builds agree to 1.06, x1.37 (was 43-57)
UPDATE `creature_classic_melee` SET `dmg_min` = 126.58, `dmg_max` = 153.97 WHERE `entry` = 7022; -- Venomlash Scorpid map 70 L39-40: 42 swings, 4 logging sessions, 3 builds, spread 1.28, builds agree to 1.05, x0.74 (was 171-208)
UPDATE `creature_classic_melee` SET `dmg_min` = 125.51, `dmg_max` = 161.86 WHERE `entry` = 7030; -- Shadowforge Geologist map 70 L40-41: 86 swings, 4 logging sessions, 3 builds, spread 1.3, builds agree to 1.04, x0.48 (was 259-334)
UPDATE `creature_classic_melee` SET `dmg_min` = 70.56, `dmg_max` = 86.09 WHERE `entry` = 7175; -- Stonevault Ambusher map 70 L35-35: 110 swings, 4 logging sessions, 3 builds, spread 1.85, builds agree to 1.02, x1.41 (was 50-61)
UPDATE `creature_classic_melee` SET `dmg_min` = 338.47, `dmg_max` = 435.36 WHERE `entry` = 7206; -- Ancient Stone Keeper map 70 L44-44: 46 swings, 4 logging sessions, 3 builds, spread 1.28, builds agree to 1.0, x0.52 (was 648.29-833.86)
UPDATE `creature_classic_melee` SET `dmg_min` = 183.17, `dmg_max` = 235.60 WHERE `entry` = 7246; -- Sandfury Shadowhunter map 209 L45-46: 1476 swings, 4 logging sessions, 2 builds, spread 1.75, builds agree to 1.0, x0.68 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 205.05, `dmg_max` = 263.74 WHERE `entry` = 7247; -- Sandfury Soul Eater map 209 L45-46: 121 swings, 4 logging sessions, 2 builds, spread 1.24, builds agree to 1.02, x0.76 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 264.39, `dmg_max` = 340.07 WHERE `entry` = 7267; -- Chief Ukorz Sandscalp map 209 L48-48: 34 swings, 4 logging sessions, 2 builds, spread 1.25, builds agree to 1.2, x0.49 (was 538-692)
UPDATE `creature_classic_melee` SET `dmg_min` = 169.40, `dmg_max` = 215.60 WHERE `entry` = 7268; -- Sandfury Guardian map 209 L45-46: 206 swings, 4 logging sessions, 2 builds, spread 1.64, builds agree to 1.02, x0.53 (was 322.3-410.2)
UPDATE `creature_classic_melee` SET `dmg_min` = 218.18, `dmg_max` = 280.63 WHERE `entry` = 7272; -- Theka the Martyr map 209 L45-46: 52 swings, 4 logging sessions, 2 builds, spread 1.35, builds agree to 1.01, x0.52 (was 416.95-536.3)
UPDATE `creature_classic_melee` SET `dmg_min` = 272.80, `dmg_max` = 353.22 WHERE `entry` = 7273; -- Gahz'rilla map 209 L46-46: 34 swings, 4 logging sessions, 2 builds, spread 1.41, builds agree to 1.0, x0.54 (was 507.02-656.5)
UPDATE `creature_classic_melee` SET `dmg_min` = 88.59, `dmg_max` = 119.99 WHERE `entry` = 7276; -- Zul'Farrak Dead Hero map 209 L45-46: 120 swings, 4 logging sessions, 2 builds, spread 1.58, builds agree to 1.0, x1.17 (was 75.6-102.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 167.98, `dmg_max` = 216.06 WHERE `entry` = 7286; -- Zul'Farrak Zombie map 209 L43-44: 1209 swings, 4 logging sessions, 2 builds, spread 1.75, builds agree to 1.02, x0.62 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 187.43, `dmg_max` = 241.08 WHERE `entry` = 7290; -- Shadowforge Sharpshooter map 70 L43-44: 82 swings, 4 logging sessions, 3 builds, spread 1.3, builds agree to 1.03, x0.70 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 260.86, `dmg_max` = 335.53 WHERE `entry` = 7320; -- Stonevault Mauler map 70 L44-45: 484 swings, 4 logging sessions, 3 builds, spread 1.94, builds agree to 1.01, x0.53 (was 494.96-636.64)
UPDATE `creature_classic_melee` SET `dmg_min` = 148.23, `dmg_max` = 190.66 WHERE `entry` = 7321; -- Stonevault Flameweaver map 70 L44-45: 180 swings, 4 logging sessions, 3 builds, spread 1.3, builds agree to 1.03, x0.55 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 152.68, `dmg_max` = 196.98 WHERE `entry` = 7328; -- Withered Reaver map 129 L35-36: 496 swings, 6 logging sessions, 4 builds, spread 1.67, builds agree to 1.28, x0.79 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 100.79, `dmg_max` = 130.03 WHERE `entry` = 7329; -- Withered Quilguard map 129 L35-36: 1604 swings, 6 logging sessions, 4 builds, spread 1.93, builds agree to 1.13, x0.52 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 100.85, `dmg_max` = 130.11 WHERE `entry` = 7332; -- Withered Spearhide map 129 L34-35: 606 swings, 8 logging sessions, 4 builds, spread 1.66, builds agree to 1.18, x0.52 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 84.13, `dmg_max` = 108.54 WHERE `entry` = 7337; -- Death's Head Necromancer map 129 L36-37: 201 swings, 8 logging sessions, 4 builds, spread 1.44, builds agree to 1.12, x0.44 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 69.60, `dmg_max` = 89.79 WHERE `entry` = 7341; -- Skeletal Frostweaver map 129 L37-38: 145 swings, 6 logging sessions, 4 builds, spread 1.48, builds agree to 1.18, x0.36 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 104.42, `dmg_max` = 134.32 WHERE `entry` = 7342; -- Skeletal Summoner map 129 L39-40: 79 swings, 6 logging sessions, 4 builds, spread 1.59, builds agree to 1.03, x0.52 (was 199-256)
UPDATE `creature_classic_melee` SET `dmg_min` = 82.45, `dmg_max` = 103.91 WHERE `entry` = 7344; -- Splinterbone Warrior map 129 L37-38: 837 swings, 6 logging sessions, 4 builds, spread 1.51, builds agree to 1.11, x1.13 (was 73-92)
UPDATE `creature_classic_melee` SET `dmg_min` = 195.67, `dmg_max` = 251.19 WHERE `entry` = 7345; -- Splinterbone Captain map 129 L39-40: 111 swings, 6 logging sessions, 4 builds, spread 1.52, builds agree to 1.09, x0.55 (was 354.75-455.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 100.28, `dmg_max` = 124.03 WHERE `entry` = 7346; -- Splinterbone Centurion map 129 L38-39: 1332 swings, 6 logging sessions, 4 builds, spread 1.92, builds agree to 1.1, x1.32 (was 76-94)
UPDATE `creature_classic_melee` SET `dmg_min` = 112.94, `dmg_max` = 145.70 WHERE `entry` = 7347; -- Boneflayer Ghoul map 129 L38-39: 788 swings, 6 logging sessions, 4 builds, spread 1.64, builds agree to 1.23, x0.59 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 98.55, `dmg_max` = 127.14 WHERE `entry` = 7348; -- Thorn Eater Ghoul map 129 L37-38: 728 swings, 6 logging sessions, 4 builds, spread 1.49, builds agree to 1.12, x0.51 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 52.42, `dmg_max` = 62.25 WHERE `entry` = 7349; -- Tomb Fiend map 129 L35-35: 393 swings, 6 logging sessions, 4 builds, spread 1.54, builds agree to 1.12, x0.66 (was 80-95)
UPDATE `creature_classic_melee` SET `dmg_min` = 92.52, `dmg_max` = 120.22 WHERE `entry` = 7351; -- Tomb Reaver map 129 L37-37: 261 swings, 6 logging sessions, 4 builds, spread 1.31, builds agree to 1.12, x0.52 (was 177-230)
UPDATE `creature_classic_melee` SET `dmg_min` = 89.34, `dmg_max` = 115.27 WHERE `entry` = 7352; -- Frozen Soul map 129 L37-38: 239 swings, 6 logging sessions, 4 builds, spread 1.47, builds agree to 1.13, x0.46 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 151.76, `dmg_max` = 195.79 WHERE `entry` = 7353; -- Freezing Spirit map 129 L39-40: 228 swings, 6 logging sessions, 4 builds, spread 1.46, builds agree to 1.13, x0.79 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 151.99, `dmg_max` = 195.83 WHERE `entry` = 7355; -- Tuten'kash map 129 L40-40: 93 swings, 6 logging sessions, 4 builds, spread 1.3, builds agree to 1.21, x0.73 (was 208-268)
UPDATE `creature_classic_melee` SET `dmg_min` = 117.66, `dmg_max` = 151.05 WHERE `entry` = 7356; -- Plaguemaw the Rotting map 129 L40-40: 99 swings, 5 logging sessions, 4 builds, spread 1.44, builds agree to 1.12, x0.55 (was 215-276)
UPDATE `creature_classic_melee` SET `dmg_min` = 86.20, `dmg_max` = 111.06 WHERE `entry` = 7357; -- Mordresh Fire Eye map 129 L39-39: 34 swings, 6 logging sessions, 4 builds, spread 1.28, builds agree to 1.0, x0.41 (was 208-268)
UPDATE `creature_classic_melee` SET `dmg_min` = 138.86, `dmg_max` = 169.55 WHERE `entry` = 7396; -- Earthen Stonebreaker map 70 L44-45: 628 swings, 4 logging sessions, 3 builds, spread 1.32, builds agree to 1.08, x1.46 (was 95-116)
UPDATE `creature_classic_melee` SET `dmg_min` = 86.92, `dmg_max` = 110.50 WHERE `entry` = 7397; -- Earthen Stonecarver map 70 L44-45: 77 swings, 4 logging sessions, 3 builds, spread 1.28, builds agree to 1.1, x1.47 (was 59-75)
UPDATE `creature_classic_melee` SET `dmg_min` = 99.68, `dmg_max` = 128.21 WHERE `entry` = 7604; -- Sergeant Bly map 209 L45-45: 305 swings, 4 logging sessions, 2 builds, spread 1.58, builds agree to 1.13, x0.37 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 69.64, `dmg_max` = 89.58 WHERE `entry` = 7606; -- Oro Eyegouge map 209 L44-44: 38 swings, 4 logging sessions, 2 builds, spread 1.28, builds agree to 1.01, x0.52 (was 134.5-173)
UPDATE `creature_classic_melee` SET `dmg_min` = 84.06, `dmg_max` = 107.91 WHERE `entry` = 7607; -- Weegli Blastfuse map 209 L43-43: 97 swings, 4 logging sessions, 2 builds, spread 1.26, builds agree to 1.03, x0.39 (was 215-276)
UPDATE `creature_classic_melee` SET `dmg_min` = 87.42, `dmg_max` = 112.44 WHERE `entry` = 7608; -- Murta Grimgut map 209 L44-44: 99 swings, 4 logging sessions, 2 builds, spread 1.27, builds agree to 1.03, x0.32 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 85.59, `dmg_max` = 102.24 WHERE `entry` = 7788; -- Sandfury Drudge map 209 L44-45: 735 swings, 4 logging sessions, 2 builds, spread 2.1, builds agree to 1.17, x0.79 (was 108-129)
UPDATE `creature_classic_melee` SET `dmg_min` = 119.26, `dmg_max` = 153.39 WHERE `entry` = 7789; -- Sandfury Cretin map 209 L43-45: 113 swings, 4 logging sessions, 2 builds, spread 1.88, builds agree to 1.11, x0.44 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 42.26, `dmg_max` = 54.33 WHERE `entry` = 7998; -- Blastmaster Emi Shortfuse map 90 L27-27: 77 swings, 4 logging sessions, 3 builds, spread 1.3, builds agree to 1.01, x0.38 (was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 245.38, `dmg_max` = 305.06 WHERE `entry` = 8095; -- Sul'lithuz Sandcrawler map 209 L45-47: 277 swings, 4 logging sessions, 2 builds, spread 1.3, builds agree to 1.06, x0.52 (was 472.86-587.88)
UPDATE `creature_classic_melee` SET `dmg_min` = 250.05, `dmg_max` = 322.46 WHERE `entry` = 8120; -- Sul'lithuz Abomination map 209 L47-47: 44 swings, 4 logging sessions, 2 builds, spread 1.27, builds agree to 1.03, x0.52 (was 481.74-621.24)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.71, `dmg_max` = 52.97 WHERE `entry` = 8138; -- Sul'lithuz Broodling map 209 L39-39: 40 swings, 4 logging sessions, 2 builds, spread 1.55, builds agree to 1.0, x0.49 (was 92-109)
UPDATE `creature_classic_melee` SET `dmg_min` = 238.23, `dmg_max` = 306.85 WHERE `entry` = 8156; -- Servant of Antu'sul map 209 L48-48: 60 swings, 4 logging sessions, 2 builds, spread 1.31, builds agree to 1.01, x0.52 (was 454.41-585.31)
UPDATE `creature_classic_melee` SET `dmg_min` = 318.74, `dmg_max` = 439.03 WHERE `entry` = 8317; -- Atal'ai Deathwalker's Spirit map 109 L50-51: 156 swings, 5 logging sessions, 2 builds, spread 1.31, builds agree to 1.01, x0.68 (was 469-646)
UPDATE `creature_classic_melee` SET `dmg_min` = 232.49, `dmg_max` = 299.87 WHERE `entry` = 8336; -- Hakkari Sapper map 109 L49-50: 125 swings, 5 logging sessions, 2 builds, spread 1.73, builds agree to 1.06, x0.53 (was 441.6-569.6)
UPDATE `creature_classic_melee` SET `dmg_min` = 235.95, `dmg_max` = 303.92 WHERE `entry` = 8384; -- Deep Lurker map 109 L47-49: 539 swings, 5 logging sessions, 2 builds, spread 1.69, builds agree to 1.03, x0.52 (was 449.55-579.05)
UPDATE `creature_classic_melee` SET `dmg_min` = 236.73, `dmg_max` = 304.49 WHERE `entry` = 8438; -- Hakkari Bloodkeeper map 109 L49-50: 59 swings, 5 logging sessions, 2 builds, spread 1.67, builds agree to 1.02, x0.52 (was 454.61-584.74)
UPDATE `creature_classic_melee` SET `dmg_min` = 388.83, `dmg_max` = 555.47 WHERE `entry` = 8440; -- Shade of Hakkar map 109 L49-49: 41 swings, 5 logging sessions, 2 builds, spread 1.68, builds agree to 1.0, x0.53 (was 737.45-1053.5)
UPDATE `creature_classic_melee` SET `dmg_min` = 248.40, `dmg_max` = 319.50 WHERE `entry` = 8497; -- Nightmare Suppressor map 109 L49-50: 126 swings, 5 logging sessions, 2 builds, spread 1.28, builds agree to 1.11, x0.53 (was 470.75-605.5)
UPDATE `creature_classic_melee` SET `dmg_min` = 273.18, `dmg_max` = 351.91 WHERE `entry` = 8567; -- Glutton map 129 L40-40: 81 swings, 6 logging sessions, 4 builds, spread 1.35, builds agree to 1.05, x0.51 (was 533.57-687.35)
UPDATE `creature_classic_melee` SET `dmg_min` = 819.55, `dmg_max` = 999.45 WHERE `entry` = 8580; -- Atal'alarion map 109 L50-50: 34 swings, 5 logging sessions, 2 builds, spread 1.37, builds agree to 1.0, x0.58 (was 1402.2-1710)
UPDATE `creature_classic_melee` SET `dmg_min` = 88.48, `dmg_max` = 105.67 WHERE `entry` = 8876; -- Sandfury Acolyte map 209 L42-44: 42 swings, 4 logging sessions, 2 builds, spread 1.21, builds agree to 1.0, x0.86 (was 103-123)
UPDATE `creature_classic_melee` SET `dmg_min` = 141.69, `dmg_max` = 169.24 WHERE `entry` = 8877; -- Sandfury Zealot map 209 L44-45: 90 swings, 4 logging sessions, 2 builds, spread 1.6, builds agree to 1.16, x1.31 (was 108-129)
UPDATE `creature_classic_melee` SET `dmg_min` = 245.81, `dmg_max` = 317.27 WHERE `entry` = 8891; -- Anvilrage Guardsman map 230 L50-51: 2308 swings, 8 logging sessions, 3 builds, spread 1.72, builds agree to 1.27, x0.71 (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 363.46, `dmg_max` = 399.81 WHERE `entry` = 8893; -- Anvilrage Soldier map 230 L52-53: 728 swings, 7 logging sessions, 3 builds, spread 1.97, builds agree to 1.04, x0.36 (was 1000-1100)
UPDATE `creature_classic_melee` SET `dmg_min` = 251.76, `dmg_max` = 304.86 WHERE `entry` = 8894; -- Anvilrage Medic map 230 L52-53: 310 swings, 7 logging sessions, 3 builds, spread 2.08, builds agree to 1.04, x0.57 (was 441-534)
UPDATE `creature_classic_melee` SET `dmg_min` = 367.89, `dmg_max` = 405.80 WHERE `entry` = 8895; -- Anvilrage Officer map 230 L53-54: 358 swings, 7 logging sessions, 3 builds, spread 1.87, builds agree to 1.13, x0.53 (was 689-760)
UPDATE `creature_classic_melee` SET `dmg_min` = 155.39, `dmg_max` = 193.09 WHERE `entry` = 8896; -- Shadowforge Peasant map 230 L52-54: 705 swings, 6 logging sessions, 2 builds, spread 1.95, builds agree to 1.06, x1.14 (was 136-169)
UPDATE `creature_classic_melee` SET `dmg_min` = 171.37, `dmg_max` = 207.69 WHERE `entry` = 8897; -- Doomforge Craftsman map 230 L52-54: 565 swings, 6 logging sessions, 2 builds, spread 1.71, builds agree to 1.09, x1.13 (was 151-183)
UPDATE `creature_classic_melee` SET `dmg_min` = 337.95, `dmg_max` = 360.76 WHERE `entry` = 8898; -- Anvilrage Marshal map 230 L54-55: 188 swings, 6 logging sessions, 2 builds, spread 1.46, builds agree to 1.07, x0.42 (was 800-854)
UPDATE `creature_classic_melee` SET `dmg_min` = 318.97, `dmg_max` = 411.69 WHERE `entry` = 8899; -- Doomforge Dragoon map 230 L54-55: 313 swings, 7 logging sessions, 3 builds, spread 1.55, builds agree to 1.06, x0.50 (was 636.4-821.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 107.19, `dmg_max` = 133.69 WHERE `entry` = 8901; -- Anvilrage Reservist map 230 L54-55: 2122 swings, 7 logging sessions, 3 builds, spread 2.06, builds agree to 1.03, x1.20 (was 89-111)
UPDATE `creature_classic_melee` SET `dmg_min` = 347.67, `dmg_max` = 447.68 WHERE `entry` = 8903; -- Anvilrage Captain map 230 L55-56: 213 swings, 4 logging sessions, 3 builds, spread 1.43, builds agree to 1.13, x0.49 (was 703.08-905.31)
UPDATE `creature_classic_melee` SET `dmg_min` = 315.52, `dmg_max` = 407.24 WHERE `entry` = 8905; -- Warbringer Construct map 230 L53-54: 292 swings, 5 logging sessions, 2 builds, spread 1.51, builds agree to 1.07, x0.50 (was 636.4-821.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 372.41, `dmg_max` = 480.67 WHERE `entry` = 8906; -- Ragereaver Golem map 230 L54-55: 146 swings, 6 logging sessions, 2 builds, spread 1.44, builds agree to 1.11, x0.53 (was 705.2-910.2)
UPDATE `creature_classic_melee` SET `dmg_min` = 352.76, `dmg_max` = 455.30 WHERE `entry` = 8907; -- Wrath Hammer Construct map 230 L55-56: 112 swings, 5 logging sessions, 2 builds, spread 1.46, builds agree to 1.03, x0.53 (was 660.48-852.48)
UPDATE `creature_classic_melee` SET `dmg_min` = 519.99, `dmg_max` = 671.26 WHERE `entry` = 8908; -- Molten War Golem map 230 L55-56: 111 swings, 4 logging sessions, 2 builds, spread 1.45, builds agree to 1.1, x0.56 (was 932.8-1204.16)
UPDATE `creature_classic_melee` SET `dmg_min` = 266.49, `dmg_max` = 344.55 WHERE `entry` = 8909; -- Fireguard map 230 L50-52: 100 swings, 7 logging sessions, 3 builds, spread 1.34, builds agree to 1.01, x0.52 (was 508.86-657.92)
UPDATE `creature_classic_melee` SET `dmg_min` = 322.80, `dmg_max` = 417.36 WHERE `entry` = 8910; -- Blazing Fireguard map 230 L52-54: 284 swings, 6 logging sessions, 3 builds, spread 1.48, builds agree to 1.14, x0.55 (was 586.08-757.76)
UPDATE `creature_classic_melee` SET `dmg_min` = 354.77, `dmg_max` = 458.70 WHERE `entry` = 8911; -- Fireguard Destroyer map 230 L54-56: 691 swings, 6 logging sessions, 3 builds, spread 1.64, builds agree to 1.04, x0.53 (was 667.26-862.72)
UPDATE `creature_classic_melee` SET `dmg_min` = 242.46, `dmg_max` = 312.95 WHERE `entry` = 8912; -- Twilight's Hammer Torturer map 230 L50-51: 472 swings, 7 logging sessions, 2 builds, spread 1.72, builds agree to 1.04, x0.70 (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 241.87, `dmg_max` = 312.19 WHERE `entry` = 8913; -- Twilight Emissary map 230 L52-53: 351 swings, 6 logging sessions, 2 builds, spread 2.17, builds agree to 1.08, x0.70 (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 285.18, `dmg_max` = 368.08 WHERE `entry` = 8914; -- Twilight Bodyguard map 230 L53-54: 200 swings, 6 logging sessions, 2 builds, spread 1.65, builds agree to 1.09, x0.49 (was 584.8-754.8)
UPDATE `creature_classic_melee` SET `dmg_min` = 299.83, `dmg_max` = 371.75 WHERE `entry` = 8922; -- Bloodhound Mastiff map 230 L54-55: 90 swings, 5 logging sessions, 2 builds, spread 1.58, builds agree to 1.05, x1.11 (was 271-336)
UPDATE `creature_classic_melee` SET `dmg_min` = 454.90, `dmg_max` = 587.14 WHERE `entry` = 8929; -- Princess Moira Bronzebeard map 230 L59-59: 70 swings, 4 logging sessions, 3 builds, spread 1.4, builds agree to 1.06, x0.52 (was 873.76-1127.76)
UPDATE `creature_classic_melee` SET `dmg_min` = 614.93, `dmg_max` = 727.97 WHERE `entry` = 8983; -- Golem Lord Argelmach map 230 L57-57: 50 swings, 5 logging sessions, 2 builds, spread 1.47, builds agree to 1.07, x0.50 (was 1229.44-1455.44)
UPDATE `creature_classic_melee` SET `dmg_min` = 531.16, `dmg_max` = 630.53 WHERE `entry` = 9017; -- Lord Incendius map 230 L55-55: 40 swings, 6 logging sessions, 3 builds, spread 1.32, builds agree to 1.0, x1.18 (was 449-533)
UPDATE `creature_classic_melee` SET `dmg_min` = 266.45, `dmg_max` = 342.00 WHERE `entry` = 9018; -- High Interrogator Gerstahn map 230 L52-52: 57 swings, 5 logging sessions, 2 builds, spread 1.46, builds agree to 1.0, x0.81 (was 328-421)
UPDATE `creature_classic_melee` SET `dmg_min` = 672.79, `dmg_max` = 1161.76 WHERE `entry` = 9019; -- Emperor Dagran Thaurissan map 230 L59-59: 133 swings, 4 logging sessions, 3 builds, spread 1.3, builds agree to 1.27, x0.51 (was 1319.01-2277.66)
UPDATE `creature_classic_melee` SET `dmg_min` = 347.70, `dmg_max` = 449.69 WHERE `entry` = 9020; -- Commander Gor'shak map 230 L54-54: 95 swings, 4 logging sessions, 1 builds, spread 1.32, builds agree to 1.0, x0.52 (was 663-857.48)
UPDATE `creature_classic_melee` SET `dmg_min` = 671.58, `dmg_max` = 891.12 WHERE `entry` = 9033; -- General Angerforge map 230 L57-57: 72 swings, 5 logging sessions, 2 builds, spread 1.63, builds agree to 1.02, x1.17 (was 572.65-759.85)
UPDATE `creature_classic_melee` SET `dmg_min` = 368.38, `dmg_max` = 472.82 WHERE `entry` = 9039; -- Doom'rel map 230 L57-57: 30 swings, 3 logging sessions, 2 builds, spread 1.34, builds agree to 1.02, x1.12 (was 328-421)
UPDATE `creature_classic_melee` SET `dmg_min` = 455.68, `dmg_max` = 585.87 WHERE `entry` = 9042; -- Verek map 230 L55-55: 64 swings, 6 logging sessions, 2 builds, spread 1.32, builds agree to 1.22, x1.55 (was 294-378)
UPDATE `creature_classic_melee` SET `dmg_min` = 295.62, `dmg_max` = 381.55 WHERE `entry` = 9045; -- Scarshield Acolyte map 229 L54-55: 173 swings, 21 logging sessions, 4 builds, spread 1.64, builds agree to 1.06, x0.52 (was 571.04-737.04)
UPDATE `creature_classic_melee` SET `dmg_min` = 467.60, `dmg_max` = 603.53 WHERE `entry` = 9056; -- Fineous Darkvire map 230 L54-54: 62 swings, 5 logging sessions, 2 builds, spread 1.54, builds agree to 1.0, x1.36 (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 863.89, `dmg_max` = 1012.46 WHERE `entry` = 9096; -- Rage Talon Dragonspawn map 229 L58-59: 2170 swings, 11 logging sessions, 3 builds, spread 1.75, builds agree to 1.04, x0.50 (was 1714.98-2009.9)
UPDATE `creature_classic_melee` SET `dmg_min` = 322.81, `dmg_max` = 415.82 WHERE `entry` = 9097; -- Scarshield Legionnaire map 229 L54-55: 1194 swings, 23 logging sessions, 5 builds, spread 1.72, builds agree to 1.12, x0.53 (was 612.42-788.88)
UPDATE `creature_classic_melee` SET `dmg_min` = 289.84, `dmg_max` = 374.10 WHERE `entry` = 9098; -- Scarshield Spellbinder map 229 L54-55: 209 swings, 23 logging sessions, 4 builds, spread 1.55, builds agree to 1.09, x0.55 (was 529.76-683.76)
UPDATE `creature_classic_melee` SET `dmg_min` = 882.24, `dmg_max` = 1138.53 WHERE `entry` = 9196; -- Highlord Omokk map 229 L59-59: 73 swings, 7 logging sessions, 3 builds, spread 1.62, builds agree to 1.06, x2.27 (was 389-502)
UPDATE `creature_classic_melee` SET `dmg_min` = 477.32, `dmg_max` = 614.85 WHERE `entry` = 9197; -- Spirestone Battle Mage map 229 L57-58: 148 swings, 6 logging sessions, 2 builds, spread 1.32, builds agree to 1.16, x0.52 (was 923.94-1190.16)
UPDATE `creature_classic_melee` SET `dmg_min` = 425.77, `dmg_max` = 548.45 WHERE `entry` = 9198; -- Spirestone Mystic map 229 L55-56: 161 swings, 7 logging sessions, 3 builds, spread 1.66, builds agree to 1.01, x0.52 (was 814.2-1048.8)
UPDATE `creature_classic_melee` SET `dmg_min` = 458.74, `dmg_max` = 592.09 WHERE `entry` = 9199; -- Spirestone Enforcer map 229 L54-55: 248 swings, 5 logging sessions, 2 builds, spread 1.64, builds agree to 1.08, x0.56 (was 822.16-1061.16)
UPDATE `creature_classic_melee` SET `dmg_min` = 473.07, `dmg_max` = 609.38 WHERE `entry` = 9200; -- Spirestone Reaver map 229 L55-56: 170 swings, 7 logging sessions, 3 builds, spread 1.61, builds agree to 1.0, x0.53 (was 899.16-1158.24)
UPDATE `creature_classic_melee` SET `dmg_min` = 423.05, `dmg_max` = 546.02 WHERE `entry` = 9201; -- Spirestone Ogre Magus map 229 L54-55: 243 swings, 7 logging sessions, 3 builds, spread 1.67, builds agree to 1.03, x0.53 (was 804.96-1038.96)
UPDATE `creature_classic_melee` SET `dmg_min` = 573.43, `dmg_max` = 738.66 WHERE `entry` = 9218; -- Spirestone Battle Lord map 229 L58-58: 46 swings, 4 logging sessions, 2 builds, spread 1.48, builds agree to 1.09, x0.51 (was 1125.72-1450.08)
UPDATE `creature_classic_melee` SET `dmg_min` = 311.73, `dmg_max` = 402.34 WHERE `entry` = 9239; -- Smolderthorn Mystic map 229 L55-56: 140 swings, 5 logging sessions, 2 builds, spread 1.71, builds agree to 1.03, x0.54 (was 581.36-750.36)
UPDATE `creature_classic_melee` SET `dmg_min` = 312.72, `dmg_max` = 403.62 WHERE `entry` = 9240; -- Smolderthorn Shadow Priest map 229 L55-56: 336 swings, 7 logging sessions, 3 builds, spread 1.71, builds agree to 1.02, x0.53 (was 591.68-763.68)
UPDATE `creature_classic_melee` SET `dmg_min` = 354.20, `dmg_max` = 456.25 WHERE `entry` = 9241; -- Smolderthorn Headhunter map 229 L56-57: 209 swings, 5 logging sessions, 2 builds, spread 1.65, builds agree to 1.03, x0.51 (was 690.3-889.2)
UPDATE `creature_classic_melee` SET `dmg_min` = 275.40, `dmg_max` = 355.46 WHERE `entry` = 9257; -- Scarshield Warlock map 229 L54-55: 58 swings, 10 logging sessions, 2 builds, spread 1.44, builds agree to 1.09, x0.80 (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 529.90, `dmg_max` = 682.58 WHERE `entry` = 9259; -- Firebrand Grunt map 229 L56-57: 618 swings, 7 logging sessions, 3 builds, spread 1.71, builds agree to 1.12, x0.57 (was 931.02-1199.28)
UPDATE `creature_classic_melee` SET `dmg_min` = 335.18, `dmg_max` = 433.60 WHERE `entry` = 9260; -- Firebrand Legionnaire map 229 L57-58: 46 swings, 4 logging sessions, 2 builds, spread 1.37, builds agree to 1.0, x0.52 (was 638.97-826.59)
UPDATE `creature_classic_melee` SET `dmg_min` = 133.81, `dmg_max` = 172.36 WHERE `entry` = 9261; -- Firebrand Darkweaver map 229 L56-57: 191 swings, 7 logging sessions, 3 builds, spread 1.55, builds agree to 1.1, x0.38 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 131.06, `dmg_max` = 168.82 WHERE `entry` = 9262; -- Firebrand Invoker map 229 L56-57: 177 swings, 7 logging sessions, 3 builds, spread 1.67, builds agree to 1.01, x0.37 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 121.00, `dmg_max` = 156.52 WHERE `entry` = 9263; -- Firebrand Dreadweaver map 229 L57-58: 56 swings, 4 logging sessions, 2 builds, spread 1.29, builds agree to 1.02, x0.34 (was 361-467)
UPDATE `creature_classic_melee` SET `dmg_min` = 329.33, `dmg_max` = 424.22 WHERE `entry` = 9266; -- Smolderthorn Witch Doctor map 229 L56-57: 131 swings, 5 logging sessions, 2 builds, spread 1.63, builds agree to 1.06, x0.55 (was 598.26-770.64)
UPDATE `creature_classic_melee` SET `dmg_min` = 336.64, `dmg_max` = 433.63 WHERE `entry` = 9267; -- Smolderthorn Axe Thrower map 229 L55-56: 363 swings, 5 logging sessions, 2 builds, spread 1.62, builds agree to 1.0, x0.52 (was 644.28-829.92)
UPDATE `creature_classic_melee` SET `dmg_min` = 409.46, `dmg_max` = 527.44 WHERE `entry` = 9268; -- Smolderthorn Berserker map 229 L57-58: 290 swings, 7 logging sessions, 3 builds, spread 1.79, builds agree to 1.07, x0.53 (was 768.18-989.52)
UPDATE `creature_classic_melee` SET `dmg_min` = 376.94, `dmg_max` = 486.52 WHERE `entry` = 9398; -- Twilight's Hammer Executioner map 230 L55-56: 256 swings, 5 logging sessions, 2 builds, spread 1.52, builds agree to 1.16, x0.47 (was 804.96-1038.96)
UPDATE `creature_classic_melee` SET `dmg_min` = 302.46, `dmg_max` = 390.38 WHERE `entry` = 9445; -- Dark Guard map 230 L53-53: 90 swings, 2 logging sessions, 1 builds, spread 1.71, builds agree to 1.0, x0.52 (was 577.92-745.92)
UPDATE `creature_classic_melee` SET `dmg_min` = 436.01, `dmg_max` = 561.64 WHERE `entry` = 9476; -- Watchman Doomgrip map 230 L55-55: 95 swings, 5 logging sessions, 2 builds, spread 1.53, builds agree to 1.0, x1.23 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 714.21, `dmg_max` = 921.83 WHERE `entry` = 9502; -- Phalanx map 230 L55-55: 33 swings, 3 logging sessions, 2 builds, spread 1.28, builds agree to 1.0, x2.08 (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 292.06, `dmg_max` = 376.96 WHERE `entry` = 9541; -- Blackbreath Crony map 230 L53-53: 131 swings, 3 logging sessions, 2 builds, spread 1.61, builds agree to 1.01, x0.52 (was 560.72-723.72)
UPDATE `creature_classic_melee` SET `dmg_min` = 828.26, `dmg_max` = 1014.67 WHERE `entry` = 9568; -- Overlord Wyrmthalak map 229 L60-60: 84 swings, 7 logging sessions, 3 builds, spread 1.31, builds agree to 1.05, x1.12 (was 742-909)
UPDATE `creature_classic_melee` SET `dmg_min` = 374.00, `dmg_max` = 481.76 WHERE `entry` = 9692; -- Bloodaxe Raider map 229 L57-58: 273 swings, 7 logging sessions, 3 builds, spread 1.58, builds agree to 1.06, x0.55 (was 683.22-880.08)
UPDATE `creature_classic_melee` SET `dmg_min` = 355.37, `dmg_max` = 457.76 WHERE `entry` = 9693; -- Bloodaxe Evoker map 229 L58-59: 300 swings, 8 logging sessions, 3 builds, spread 1.58, builds agree to 1.03, x0.50 (was 704.46-907.44)
UPDATE `creature_classic_melee` SET `dmg_min` = 271.28, `dmg_max` = 336.44 WHERE `entry` = 9696; -- Bloodaxe Worg map 229 L56-57: 551 swings, 7 logging sessions, 3 builds, spread 1.66, builds agree to 1.06, x1.33 (was 204-253)
UPDATE `creature_classic_melee` SET `dmg_min` = 102.34, `dmg_max` = 122.13 WHERE `entry` = 9701; -- Spire Scorpid map 229 L58-58: 525 swings, 7 logging sessions, 3 builds, spread 1.67, builds agree to 1.02, x0.68 (was 150-179)
UPDATE `creature_classic_melee` SET `dmg_min` = 398.78, `dmg_max` = 513.69 WHERE `entry` = 9716; -- Bloodaxe Warmonger map 229 L57-58: 780 swings, 8 logging sessions, 3 builds, spread 1.83, builds agree to 1.09, x0.50 (was 803.58-1035.12)
UPDATE `creature_classic_melee` SET `dmg_min` = 351.22, `dmg_max` = 452.42 WHERE `entry` = 9717; -- Bloodaxe Summoner map 229 L57-58: 112 swings, 7 logging sessions, 3 builds, spread 1.25, builds agree to 1.06, x0.51 (was 686.76-884.64)
UPDATE `creature_classic_melee` SET `dmg_min` = 486.85, `dmg_max` = 630.05 WHERE `entry` = 9736; -- Quartermaster Zigris map 229 L59-59: 58 swings, 7 logging sessions, 3 builds, spread 1.54, builds agree to 1.08, x1.43 (was 340-440)
UPDATE `creature_classic_melee` SET `dmg_min` = 1017.85, `dmg_max` = 1256.38 WHERE `entry` = 9816; -- Pyroguard Emberseer map 229 L60-60: 82 swings, 11 logging sessions, 3 builds, spread 1.48, builds agree to 1.04, x0.53 (was 1922.96-2373.6)
UPDATE `creature_classic_melee` SET `dmg_min` = 658.70, `dmg_max` = 701.28 WHERE `entry` = 9817; -- Blackhand Dreadweaver map 229 L59-60: 430 swings, 11 logging sessions, 3 builds, spread 1.53, builds agree to 1.01, x0.52 (was 1270.29-1352.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 626.88, `dmg_max` = 678.63 WHERE `entry` = 9818; -- Blackhand Summoner map 229 L59-60: 207 swings, 11 logging sessions, 3 builds, spread 1.48, builds agree to 1.08, x0.56 (was 1115.89-1208)
UPDATE `creature_classic_melee` SET `dmg_min` = 652.59, `dmg_max` = 699.65 WHERE `entry` = 9819; -- Blackhand Veteran map 229 L59-60: 1985 swings, 11 logging sessions, 3 builds, spread 1.54, builds agree to 1.16, x0.48 (was 1356.16-1453.96)
UPDATE `creature_classic_melee` SET `dmg_min` = 872.23, `dmg_max` = 1123.55 WHERE `entry` = 9938; -- Magmus map 230 L57-57: 39 swings, 4 logging sessions, 3 builds, spread 1.3, builds agree to 1.07, x2.46 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 296.19, `dmg_max` = 381.95 WHERE `entry` = 10043; -- Ribbly's Crony map 230 L48-52: 179 swings, 5 logging sessions, 2 builds, spread 1.32, builds agree to 1.01, x0.48 (was 623.1-803.52)
UPDATE `creature_classic_melee` SET `dmg_min` = 592.52, `dmg_max` = 715.48 WHERE `entry` = 10083; -- Rage Talon Flamescale map 229 L58-59: 399 swings, 11 logging sessions, 3 builds, spread 1.53, builds agree to 1.01, x0.52 (was 1132.2-1367.15)
UPDATE `creature_classic_melee` SET `dmg_min` = 376.55, `dmg_max` = 486.91 WHERE `entry` = 10161; -- Rookery Whelp map 229 L56-57: 1390 swings, 11 logging sessions, 3 builds, spread 1.55, builds agree to 1.01, x1.30 (was 290-375)
UPDATE `creature_classic_melee` SET `dmg_min` = 100.95, `dmg_max` = 120.62 WHERE `entry` = 10177; -- Spire Scarab map 229 L58-58: 647 swings, 7 logging sessions, 3 builds, spread 1.64, builds agree to 1.03, x0.66 (was 154-184)
UPDATE `creature_classic_melee` SET `dmg_min` = 376.15, `dmg_max` = 484.53 WHERE `entry` = 10220; -- Halycon map 229 L59-59: 261 swings, 8 logging sessions, 3 builds, spread 1.61, builds agree to 1.11, x0.54 (was 693.84-893.76)
UPDATE `creature_classic_melee` SET `dmg_min` = 601.29, `dmg_max` = 794.94 WHERE `entry` = 10258; -- Rookery Guardian map 229 L58-59: 140 swings, 6 logging sessions, 3 builds, spread 1.36, builds agree to 1.07, x0.51 (was 1167.62-1543.66)
UPDATE `creature_classic_melee` SET `dmg_min` = 943.44, `dmg_max` = 1099.91 WHERE `entry` = 10264; -- Solakar Flamewreath map 229 L60-60: 34 swings, 6 logging sessions, 3 builds, spread 1.25, builds agree to 1.07, x0.77 (was 1224-1427)
UPDATE `creature_classic_melee` SET `dmg_min` = 745.22, `dmg_max` = 963.03 WHERE `entry` = 10268; -- Gizrul the Slavener map 229 L60-60: 101 swings, 8 logging sessions, 3 builds, spread 1.76, builds agree to 1.08, x0.55 (was 1365.44-1764.53)
UPDATE `creature_classic_melee` SET `dmg_min` = 295.29, `dmg_max` = 431.09 WHERE `entry` = 10316; -- Blackhand Incarcerator map 229 L59-60: 448 swings, 11 logging sessions, 3 builds, spread 1.52, builds agree to 1.05, x0.79 (was 374-546)
UPDATE `creature_classic_melee` SET `dmg_min` = 1206.35, `dmg_max` = 1377.07 WHERE `entry` = 10317; -- Blackhand Elite map 229 L60-61: 1008 swings, 12 logging sessions, 3 builds, spread 1.51, builds agree to 1.01, x0.53 (was 2283.38-2606.52)
UPDATE `creature_classic_melee` SET `dmg_min` = 967.80, `dmg_max` = 1280.83 WHERE `entry` = 10319; -- Blackhand Iron Guard map 229 L60-61: 1442 swings, 12 logging sessions, 3 builds, spread 1.54, builds agree to 1.01, x0.53 (was 1840.02-2435.16)
UPDATE `creature_classic_melee` SET `dmg_min` = 864.34, `dmg_max` = 1058.24 WHERE `entry` = 10339; -- Gyth map 229 L62-62: 123 swings, 11 logging sessions, 3 builds, spread 1.43, builds agree to 1.06, x0.56 (was 1538.55-1883.7)
UPDATE `creature_classic_melee` SET `dmg_min` = 1745.31, `dmg_max` = 2289.46 WHERE `entry` = 10363; -- General Drakkisath map 229 L62-62: 397 swings, 12 logging sessions, 3 builds, spread 1.6, builds agree to 1.01, x0.53 (was 3262.81-4280.09)
UPDATE `creature_classic_melee` SET `dmg_min` = 994.25, `dmg_max` = 1261.24 WHERE `entry` = 10366; -- Rage Talon Dragon Guard map 229 L60-61: 873 swings, 12 logging sessions, 3 builds, spread 1.51, builds agree to 1.0, x0.52 (was 1900.26-2410.56)
UPDATE `creature_classic_melee` SET `dmg_min` = 997.09, `dmg_max` = 1300.37 WHERE `entry` = 10371; -- Rage Talon Captain map 229 L62-62: 337 swings, 12 logging sessions, 3 builds, spread 1.47, builds agree to 1.06, x0.54 (was 1833.11-2390.67)
UPDATE `creature_classic_melee` SET `dmg_min` = 973.75, `dmg_max` = 1288.71 WHERE `entry` = 10372; -- Rage Talon Fire Tongue map 229 L60-61: 265 swings, 12 logging sessions, 3 builds, spread 1.46, builds agree to 1.04, x0.48 (was 2015.26-2667.08)
UPDATE `creature_classic_melee` SET `dmg_min` = 270.84, `dmg_max` = 348.87 WHERE `entry` = 10374; -- Spire Spider map 229 L57-58: 501 swings, 7 logging sessions, 3 builds, spread 1.67, builds agree to 1.02, x0.77 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 108.27, `dmg_max` = 133.70 WHERE `entry` = 10375; -- Spire Spiderling map 229 L55-56: 4262 swings, 8 logging sessions, 3 builds, spread 1.72, builds agree to 1.01, x0.82 (was 132-163)
UPDATE `creature_classic_melee` SET `dmg_min` = 345.47, `dmg_max` = 445.02 WHERE `entry` = 10381; -- Ravaged Cadaver map 329 L56-57: 1082 swings, 16 logging sessions, 5 builds, spread 1.69, builds agree to 1.11, x0.50 (was 690.3-889.2)
UPDATE `creature_classic_melee` SET `dmg_min` = 330.92, `dmg_max` = 426.27 WHERE `entry` = 10382; -- Mangled Cadaver map 329 L55-56: 1850 swings, 16 logging sessions, 5 builds, spread 1.71, builds agree to 1.11, x0.57 (was 584.1-752.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 105.87, `dmg_max` = 127.05 WHERE `entry` = 10383; -- Broken Cadaver map 329 L55-56: 35 swings, 16 logging sessions, 5 builds, spread 1.21, builds agree to 1.0, x0.64 (was 165-198)
UPDATE `creature_classic_melee` SET `dmg_min` = 343.30, `dmg_max` = 443.10 WHERE `entry` = 10384; -- Spectral Citizen map 329 L55-56: 114 swings, 7 logging sessions, 4 builds, spread 1.46, builds agree to 1.03, x0.53 (was 653.6-843.6)
UPDATE `creature_classic_melee` SET `dmg_min` = 350.03, `dmg_max` = 450.88 WHERE `entry` = 10385; -- Ghostly Citizen map 329 L55-55: 62 swings, 5 logging sessions, 3 builds, spread 1.64, builds agree to 1.03, x0.53 (was 661.98-852.72)
UPDATE `creature_classic_melee` SET `dmg_min` = 348.64, `dmg_max` = 427.99 WHERE `entry` = 10394; -- Black Guard Sentry map 329 L58-59: 455 swings, 10 logging sessions, 4 builds, spread 1.57, builds agree to 1.05, x0.53 (was 655.4-804.56)
UPDATE `creature_classic_melee` SET `dmg_min` = 265.66, `dmg_max` = 342.21 WHERE `entry` = 10398; -- Thuzadin Shadowcaster map 329 L58-59: 368 swings, 14 logging sessions, 4 builds, spread 1.85, builds agree to 1.11, x0.75 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 100.14, `dmg_max` = 129.45 WHERE `entry` = 10399; -- Thuzadin Acolyte map 329 L59-60: 941 swings, 10 logging sessions, 4 builds, spread 1.68, builds agree to 1.1, x0.61 (was 164-212)
UPDATE `creature_classic_melee` SET `dmg_min` = 295.29, `dmg_max` = 382.00 WHERE `entry` = 10400; -- Thuzadin Necromancer map 329 L60-61: 624 swings, 10 logging sessions, 4 builds, spread 1.84, builds agree to 1.12, x0.51 (was 581.21-751.87)
UPDATE `creature_classic_melee` SET `dmg_min` = 445.88, `dmg_max` = 574.35 WHERE `entry` = 10405; -- Plague Ghoul map 329 L57-58: 1447 swings, 20 logging sessions, 5 builds, spread 1.77, builds agree to 1.09, x0.52 (was 863.76-1112.64)
UPDATE `creature_classic_melee` SET `dmg_min` = 332.77, `dmg_max` = 428.65 WHERE `entry` = 10406; -- Ghoul Ravener map 329 L58-59: 1196 swings, 10 logging sessions, 4 builds, spread 1.69, builds agree to 1.11, x0.50 (was 665.52-857.28)
UPDATE `creature_classic_melee` SET `dmg_min` = 499.82, `dmg_max` = 644.65 WHERE `entry` = 10407; -- Fleshflayer Ghoul map 329 L59-60: 724 swings, 10 logging sessions, 4 builds, spread 1.66, builds agree to 1.11, x0.52 (was 966.24-1246.23)
UPDATE `creature_classic_melee` SET `dmg_min` = 294.42, `dmg_max` = 379.26 WHERE `entry` = 10408; -- Rockwing Gargoyle map 329 L56-58: 814 swings, 11 logging sessions, 4 builds, spread 1.64, builds agree to 1.13, x0.51 (was 580.56-747.84)
UPDATE `creature_classic_melee` SET `dmg_min` = 310.11, `dmg_max` = 399.46 WHERE `entry` = 10409; -- Rockwing Screecher map 329 L58-59: 243 swings, 10 logging sessions, 4 builds, spread 1.66, builds agree to 1.1, x0.51 (was 605.34-779.76)
UPDATE `creature_classic_melee` SET `dmg_min` = 388.21, `dmg_max` = 500.06 WHERE `entry` = 10412; -- Crypt Crawler map 329 L58-59: 372 swings, 10 logging sessions, 4 builds, spread 1.65, builds agree to 1.16, x0.49 (was 796.5-1026)
UPDATE `creature_classic_melee` SET `dmg_min` = 402.34, `dmg_max` = 518.93 WHERE `entry` = 10413; -- Crypt Beast map 329 L59-60: 278 swings, 10 logging sessions, 4 builds, spread 1.66, builds agree to 1.18, x0.76 (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 855.81, `dmg_max` = 1104.60 WHERE `entry` = 10414; -- Patchwork Horror map 329 L57-58: 117 swings, 14 logging sessions, 4 builds, spread 1.52, builds agree to 1.06, x0.53 (was 1606.48-2073.48)
UPDATE `creature_classic_melee` SET `dmg_min` = 604.69, `dmg_max` = 779.91 WHERE `entry` = 10416; -- Bile Spewer map 329 L59-60: 415 swings, 10 logging sessions, 4 builds, spread 1.64, builds agree to 1.13, x0.50 (was 1209.12-1559.49)
UPDATE `creature_classic_melee` SET `dmg_min` = 627.87, `dmg_max` = 811.00 WHERE `entry` = 10417; -- Venom Belcher map 329 L60-61: 765 swings, 10 logging sessions, 4 builds, spread 1.67, builds agree to 1.16, x0.48 (was 1297.92-1676.48)
UPDATE `creature_classic_melee` SET `dmg_min` = 372.37, `dmg_max` = 479.66 WHERE `entry` = 10418; -- Crimson Guardsman map 329 L57-58: 2085 swings, 8 logging sessions, 4 builds, spread 1.7, builds agree to 1.03, x0.52 (was 711.54-916.56)
UPDATE `creature_classic_melee` SET `dmg_min` = 264.48, `dmg_max` = 340.69 WHERE `entry` = 10419; -- Crimson Conjuror map 329 L57-58: 225 swings, 8 logging sessions, 4 builds, spread 1.72, builds agree to 1.09, x0.75 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 343.81, `dmg_max` = 442.87 WHERE `entry` = 10420; -- Crimson Initiate map 329 L57-58: 213 swings, 8 logging sessions, 4 builds, spread 1.42, builds agree to 1.11, x0.52 (was 665.52-857.28)
UPDATE `creature_classic_melee` SET `dmg_min` = 357.32, `dmg_max` = 460.27 WHERE `entry` = 10421; -- Crimson Defender map 329 L58-59: 756 swings, 8 logging sessions, 4 builds, spread 1.62, builds agree to 1.06, x0.54 (was 665.52-857.28)
UPDATE `creature_classic_melee` SET `dmg_min` = 270.42, `dmg_max` = 348.34 WHERE `entry` = 10422; -- Crimson Sorcerer map 329 L58-59: 160 swings, 8 logging sessions, 4 builds, spread 1.62, builds agree to 1.07, x0.76 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 272.04, `dmg_max` = 350.42 WHERE `entry` = 10423; -- Crimson Priest map 329 L58-59: 62 swings, 8 logging sessions, 4 builds, spread 1.58, builds agree to 1.08, x0.77 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 383.43, `dmg_max` = 494.53 WHERE `entry` = 10424; -- Crimson Gallant map 329 L59-60: 1039 swings, 8 logging sessions, 4 builds, spread 1.69, builds agree to 1.01, x0.73 (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 290.96, `dmg_max` = 374.76 WHERE `entry` = 10425; -- Crimson Battle Mage map 329 L59-60: 147 swings, 8 logging sessions, 4 builds, spread 1.74, builds agree to 1.05, x0.52 (was 559-720)
UPDATE `creature_classic_melee` SET `dmg_min` = 378.89, `dmg_max` = 488.68 WHERE `entry` = 10426; -- Crimson Inquisitor map 329 L59-60: 196 swings, 8 logging sessions, 4 builds, spread 1.45, builds agree to 1.04, x0.72 (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 1674.00, `dmg_max` = 2195.92 WHERE `entry` = 10430; -- The Beast map 229 L62-62: 195 swings, 12 logging sessions, 3 builds, spread 1.51, builds agree to 1.01, x0.52 (was 3206.36-4206.04)
UPDATE `creature_classic_melee` SET `dmg_min` = 407.61, `dmg_max` = 526.75 WHERE `entry` = 10432; -- Vectus map 289 L60-60: 39 swings, 4 logging sessions, 3 builds, spread 1.41, builds agree to 1.12, x0.49 (was 826.88-1068.56)
UPDATE `creature_classic_melee` SET `dmg_min` = 570.22, `dmg_max` = 735.98 WHERE `entry` = 10433; -- Marduk Blackpool map 289 L58-58: 83 swings, 4 logging sessions, 3 builds, spread 1.39, builds agree to 1.18, x0.49 (was 1155.84-1491.84)
UPDATE `creature_classic_melee` SET `dmg_min` = 901.55, `dmg_max` = 1160.86 WHERE `entry` = 10435; -- Magistrate Barthilas map 329 L58-58: 103 swings, 10 logging sessions, 4 builds, spread 1.56, builds agree to 1.1, x2.42 (was 372-479)
UPDATE `creature_classic_melee` SET `dmg_min` = 779.38, `dmg_max` = 1007.17 WHERE `entry` = 10437; -- Nerub'enkan map 329 L60-60: 93 swings, 10 logging sessions, 4 builds, spread 1.3, builds agree to 1.12, x1.43 (was 544-703)
UPDATE `creature_classic_melee` SET `dmg_min` = 454.76, `dmg_max` = 588.55 WHERE `entry` = 10438; -- Maleki the Pallid map 329 L61-61: 68 swings, 10 logging sessions, 4 builds, spread 1.7, builds agree to 1.07, x0.75 (was 605-783)
UPDATE `creature_classic_melee` SET `dmg_min` = 1057.85, `dmg_max` = 1602.62 WHERE `entry` = 10439; -- Ramstein the Gorger map 329 L61-61: 104 swings, 10 logging sessions, 4 builds, spread 1.56, builds agree to 1.12, x0.52 (was 2039.88-3090.38)
UPDATE `creature_classic_melee` SET `dmg_min` = 761.25, `dmg_max` = 985.22 WHERE `entry` = 10440; -- Baron Rivendare map 329 L62-62: 132 swings, 10 logging sessions, 4 builds, spread 1.61, builds agree to 1.09, x0.51 (was 1494.35-1934.01)
UPDATE `creature_classic_melee` SET `dmg_min` = 41.86, `dmg_max` = 41.86 WHERE `entry` = 10441; -- Plagued Rat map 329 L55-55: 1086 swings, 13 logging sessions, 5 builds, spread 1.71, builds agree to 1.24, x0.89 (was 46.86-46.86)
UPDATE `creature_classic_melee` SET `dmg_min` = 612.33, `dmg_max` = 768.80 WHERE `entry` = 10447; -- Chromatic Dragonspawn map 229 L59-60: 821 swings, 11 logging sessions, 3 builds, spread 1.51, builds agree to 1.05, x0.52 (was 1185.74-1488.74)
UPDATE `creature_classic_melee` SET `dmg_min` = 384.66, `dmg_max` = 495.50 WHERE `entry` = 10464; -- Wailing Banshee map 329 L58-59: 416 swings, 10 logging sessions, 4 builds, spread 1.66, builds agree to 1.12, x0.51 (was 761.1-980.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 354.30, `dmg_max` = 456.21 WHERE `entry` = 10469; -- Scholomance Adept map 289 L58-59: 850 swings, 15 logging sessions, 5 builds, spread 1.7, builds agree to 1.13, x0.51 (was 695.64-895.73)
UPDATE `creature_classic_melee` SET `dmg_min` = 253.72, `dmg_max` = 326.82 WHERE `entry` = 10470; -- Scholomance Neophyte map 289 L57-58: 165 swings, 11 logging sessions, 5 builds, spread 1.74, builds agree to 1.2, x0.72 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 331.52, `dmg_max` = 427.04 WHERE `entry` = 10471; -- Scholomance Acolyte map 289 L57-58: 251 swings, 19 logging sessions, 5 builds, spread 1.51, builds agree to 1.1, x0.50 (was 665.52-857.28)
UPDATE `creature_classic_melee` SET `dmg_min` = 338.15, `dmg_max` = 435.59 WHERE `entry` = 10476; -- Scholomance Necrolyte map 289 L57-58: 275 swings, 19 logging sessions, 5 builds, spread 1.68, builds agree to 1.12, x0.46 (was 739.86-953.04)
UPDATE `creature_classic_melee` SET `dmg_min` = 353.39, `dmg_max` = 455.21 WHERE `entry` = 10477; -- Scholomance Necromancer map 289 L58-59: 827 swings, 14 logging sessions, 5 builds, spread 1.71, builds agree to 1.12, x0.50 (was 700.92-902.88)
UPDATE `creature_classic_melee` SET `dmg_min` = 49.25, `dmg_max` = 63.18 WHERE `entry` = 10480; -- Unstable Corpse map 289 L58-59: 1496 swings, 14 logging sessions, 5 builds, spread 1.68, builds agree to 1.13, x0.50 (was 99-127)
UPDATE `creature_classic_melee` SET `dmg_min` = 720.60, `dmg_max` = 928.23 WHERE `entry` = 10486; -- Risen Warrior map 289 L59-61: 244 swings, 13 logging sessions, 5 builds, spread 1.55, builds agree to 1.21, x0.50 (was 1437.24-1851.36)
UPDATE `creature_classic_melee` SET `dmg_min` = 370.44, `dmg_max` = 477.78 WHERE `entry` = 10487; -- Risen Protector map 289 L58-60: 296 swings, 13 logging sessions, 5 builds, spread 1.6, builds agree to 1.13, x0.70 (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 371.83, `dmg_max` = 478.96 WHERE `entry` = 10489; -- Risen Guard map 289 L57-59: 907 swings, 14 logging sessions, 5 builds, spread 1.65, builds agree to 1.12, x0.50 (was 743.4-957.6)
UPDATE `creature_classic_melee` SET `dmg_min` = 272.10, `dmg_max` = 350.50 WHERE `entry` = 10495; -- Diseased Ghoul map 289 L58-59: 2582 swings, 20 logging sessions, 5 builds, spread 1.69, builds agree to 1.16, x0.51 (was 531-684)
UPDATE `creature_classic_melee` SET `dmg_min` = 371.09, `dmg_max` = 478.62 WHERE `entry` = 10498; -- Spectral Tutor map 289 L58-60: 412 swings, 14 logging sessions, 5 builds, spread 1.67, builds agree to 1.21, x0.70 (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 350.14, `dmg_max` = 450.98 WHERE `entry` = 10499; -- Spectral Researcher map 289 L58-60: 87 swings, 11 logging sessions, 5 builds, spread 1.4, builds agree to 1.07, x0.63 (was 559-720)
UPDATE `creature_classic_melee` SET `dmg_min` = 350.40, `dmg_max` = 452.76 WHERE `entry` = 10500; -- Spectral Teacher map 289 L58-61: 143 swings, 11 logging sessions, 5 builds, spread 1.64, builds agree to 1.1, x0.54 (was 649.8-839.61)
UPDATE `creature_classic_melee` SET `dmg_min` = 625.98, `dmg_max` = 808.94 WHERE `entry` = 10502; -- Lady Illucia Barov map 289 L60-60: 112 swings, 13 logging sessions, 5 builds, spread 1.61, builds agree to 1.04, x1.15 (was 544-703)
UPDATE `creature_classic_melee` SET `dmg_min` = 472.21, `dmg_max` = 609.38 WHERE `entry` = 10503; -- Jandice Barov map 289 L61-61: 111 swings, 10 logging sessions, 4 builds, spread 1.61, builds agree to 1.11, x1.21 (was 389-502)
UPDATE `creature_classic_melee` SET `dmg_min` = 476.92, `dmg_max` = 616.31 WHERE `entry` = 10505; -- Instructor Malicia map 289 L60-60: 146 swings, 13 logging sessions, 5 builds, spread 1.64, builds agree to 1.13, x0.88 (was 544-703)
UPDATE `creature_classic_melee` SET `dmg_min` = 1155.63, `dmg_max` = 1491.59 WHERE `entry` = 10506; -- Kirtonos the Herald map 289 L60-60: 115 swings, 7 logging sessions, 4 builds, spread 1.65, builds agree to 1.14, x2.02 (was 571-737)
UPDATE `creature_classic_melee` SET `dmg_min` = 706.02, `dmg_max` = 912.37 WHERE `entry` = 10507; -- The Ravenian map 289 L60-60: 151 swings, 13 logging sessions, 5 builds, spread 1.63, builds agree to 1.12, x1.30 (was 544-703)
UPDATE `creature_classic_melee` SET `dmg_min` = 421.00, `dmg_max` = 479.36 WHERE `entry` = 10508; -- Ras Frostwhisper map 289 L62-62: 133 swings, 14 logging sessions, 5 builds, spread 1.61, builds agree to 1.13, x0.69 (was 606-690)
UPDATE `creature_classic_melee` SET `dmg_min` = 774.99, `dmg_max` = 1001.50 WHERE `entry` = 10584; -- Urok Doomhowl map 229 L60-60: 64 swings, 4 logging sessions, 1 builds, spread 1.71, builds agree to 1.0, x0.52 (was 1479.68-1912.16)
UPDATE `creature_classic_melee` SET `dmg_min` = 437.71, `dmg_max` = 563.78 WHERE `entry` = 10596; -- Mother Smolderweb map 229 L59-59: 179 swings, 8 logging sessions, 3 builds, spread 1.57, builds agree to 1.04, x0.78 (was 559-720)
UPDATE `creature_classic_melee` SET `dmg_min` = 463.93, `dmg_max` = 599.00 WHERE `entry` = 10601; -- Urok Enforcer map 229 L54-55: 274 swings, 4 logging sessions, 1 builds, spread 1.72, builds agree to 1.0, x0.52 (was 884.8-1142.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 424.43, `dmg_max` = 547.81 WHERE `entry` = 10602; -- Urok Ogre Magus map 229 L54-55: 252 swings, 4 logging sessions, 1 builds, spread 1.75, builds agree to 1.0, x0.52 (was 811.84-1047.84)
UPDATE `creature_classic_melee` SET `dmg_min` = 491.21, `dmg_max` = 526.64 WHERE `entry` = 10681; -- Summoned Blackhand Veteran map 229 L59-60: 40 swings, 5 logging sessions, 2 builds, spread 1.41, builds agree to 1.0, x0.59 (was 832-892)
UPDATE `creature_classic_melee` SET `dmg_min` = 574.15, `dmg_max` = 676.00 WHERE `entry` = 10683; -- Rookery Hatcher map 229 L58-59: 177 swings, 6 logging sessions, 3 builds, spread 1.49, builds agree to 1.06, x0.52 (was 1097.43-1292.11)
UPDATE `creature_classic_melee` SET `dmg_min` = 652.90, `dmg_max` = 822.86 WHERE `entry` = 10742; -- Blackhand Dragon Handler map 229 L59-60: 362 swings, 11 logging sessions, 3 builds, spread 1.53, builds agree to 1.0, x0.51 (was 1269.96-1600.56)
UPDATE `creature_classic_melee` SET `dmg_min` = 933.71, `dmg_max` = 1204.97 WHERE `entry` = 10808; -- Timmy the Cruel map 329 L58-58: 152 swings, 8 logging sessions, 4 builds, spread 1.47, builds agree to 1.02, x0.53 (was 1765.8-2278.8)
UPDATE `creature_classic_melee` SET `dmg_min` = 649.73, `dmg_max` = 839.63 WHERE `entry` = 10811; -- Archivist Galford map 329 L60-60: 60 swings, 8 logging sessions, 4 builds, spread 1.39, builds agree to 1.02, x0.53 (was 1234.88-1595.81)
UPDATE `creature_classic_melee` SET `dmg_min` = 803.28, `dmg_max` = 1036.17 WHERE `entry` = 10812; -- Grand Crusader Dathrohan map 329 L62-62: 105 swings, 8 logging sessions, 4 builds, spread 1.28, builds agree to 1.28, x0.58 (was 1393.92-1798.06)
UPDATE `creature_classic_melee` SET `dmg_min` = 1395.91, `dmg_max` = 1864.54 WHERE `entry` = 10814; -- Chromatic Elite Guard map 229 L59-60: 307 swings, 12 logging sessions, 3 builds, spread 1.52, builds agree to 1.16, x0.49 (was 2823.53-3771.45)
UPDATE `creature_classic_melee` SET `dmg_min` = 645.54, `dmg_max` = 815.77 WHERE `entry` = 10899; -- Goraluk Anvilcrack map 229 L61-61: 55 swings, 11 logging sessions, 3 builds, spread 1.54, builds agree to 1.1, x0.82 (was 785-992)
UPDATE `creature_classic_melee` SET `dmg_min` = 405.53, `dmg_max` = 524.06 WHERE `entry` = 10901; -- Lorekeeper Polkelt map 289 L60-60: 141 swings, 14 logging sessions, 5 builds, spread 1.62, builds agree to 1.29, x0.75 (was 544-703)
UPDATE `creature_classic_melee` SET `dmg_min` = 98.38, `dmg_max` = 117.24 WHERE `entry` = 11030; -- Mindless Undead map 329 L56-57: 1787 swings, 8 logging sessions, 3 builds, spread 1.72, builds agree to 1.11, x0.67 (was 146-174)
UPDATE `creature_classic_melee` SET `dmg_min` = 674.67, `dmg_max` = 870.81 WHERE `entry` = 11032; -- Malor the Zealous map 329 L60-60: 54 swings, 8 logging sessions, 4 builds, spread 1.25, builds agree to 1.05, x0.53 (was 1279.04-1650.88)
UPDATE `creature_classic_melee` SET `dmg_min` = 911.16, `dmg_max` = 1174.38 WHERE `entry` = 11058; -- Ezra Grimm map 329 L61-61: 99 swings, 6 logging sessions, 3 builds, spread 1.64, builds agree to 1.01, x0.53 (was 1731.6-2231.84)
UPDATE `creature_classic_melee` SET `dmg_min` = 621.43, `dmg_max` = 802.10 WHERE `entry` = 11120; -- Crimson Hammersmith map 329 L60-60: 57 swings, 7 logging sessions, 3 builds, spread 1.6, builds agree to 1.03, x0.52 (was 1199.1-1547.7)
UPDATE `creature_classic_melee` SET `dmg_min` = 755.36, `dmg_max` = 859.42 WHERE `entry` = 11121; -- Black Guard Swordsmith map 329 L61-62: 59 swings, 7 logging sessions, 4 builds, spread 1.19, builds agree to 1.12, x1.28 (was 588-669)
UPDATE `creature_classic_melee` SET `dmg_min` = 368.64, `dmg_max` = 475.46 WHERE `entry` = 11257; -- Scholomance Handler map 289 L59-60: 381 swings, 14 logging sessions, 5 builds, spread 1.6, builds agree to 1.22, x0.70 (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 115.95, `dmg_max` = 138.94 WHERE `entry` = 11263; -- Spectral Projection map 289 L58-60: 333 swings, 13 logging sessions, 5 builds, spread 1.32, builds agree to 1.13, x0.50 (was 232-278)
UPDATE `creature_classic_melee` SET `dmg_min` = 34.43, `dmg_max` = 44.02 WHERE `entry` = 11318; -- Ragefire Trogg map 389 L13-15: 2786 swings, 18 logging sessions, 7 builds, spread 1.84, builds agree to 1.2, x0.56 (was 61-78)
UPDATE `creature_classic_melee` SET `dmg_min` = 28.22, `dmg_max` = 36.09 WHERE `entry` = 11319; -- Ragefire Shaman map 389 L13-15: 612 swings, 18 logging sessions, 7 builds, spread 1.69, builds agree to 1.21, x0.46 (was 61-78)
UPDATE `creature_classic_melee` SET `dmg_min` = 28.79, `dmg_max` = 36.88 WHERE `entry` = 11320; -- Earthborer map 389 L13-14: 1381 swings, 20 logging sessions, 7 builds, spread 1.75, builds agree to 1.19, x0.51 (was 57-73)
UPDATE `creature_classic_melee` SET `dmg_min` = 32.93, `dmg_max` = 43.22 WHERE `entry` = 11321; -- Molten Elemental map 389 L13-15: 1173 swings, 18 logging sessions, 7 builds, spread 1.84, builds agree to 1.24, x0.51 (was 64-84)
UPDATE `creature_classic_melee` SET `dmg_min` = 30.70, `dmg_max` = 40.30 WHERE `entry` = 11322; -- Searing Blade Cultist map 389 L13-15: 3171 swings, 18 logging sessions, 7 builds, spread 1.96, builds agree to 1.21, x0.48 (was 64-84)
UPDATE `creature_classic_melee` SET `dmg_min` = 34.06, `dmg_max` = 43.62 WHERE `entry` = 11323; -- Searing Blade Enforcer map 389 L13-15: 2370 swings, 18 logging sessions, 7 builds, spread 1.84, builds agree to 1.14, x0.60 (was 57-73)
UPDATE `creature_classic_melee` SET `dmg_min` = 25.22, `dmg_max` = 32.29 WHERE `entry` = 11324; -- Searing Blade Warlock map 389 L13-15: 339 swings, 18 logging sessions, 7 builds, spread 1.33, builds agree to 1.24, x0.44 (was 57-73)
UPDATE `creature_classic_melee` SET `dmg_min` = 52.88, `dmg_max` = 61.34 WHERE `entry` = 11439; -- Illusion of Jandice Barov map 289 L61-61: 138 swings, 10 logging sessions, 4 builds, spread 1.31, builds agree to 1.11, x0.42 (was 125-145)
UPDATE `creature_classic_melee` SET `dmg_min` = 395.20, `dmg_max` = 510.09 WHERE `entry` = 11451; -- Wildspawn Satyr map 429 L55-56: 81 swings, 3 logging sessions, 1 builds, spread 1.52, builds agree to 1.0, x0.52 (was 753.36-972.36)
UPDATE `creature_classic_melee` SET `dmg_min` = 393.75, `dmg_max` = 508.21 WHERE `entry` = 11454; -- Wildspawn Betrayer map 429 L55-56: 57 swings, 3 logging sessions, 1 builds, spread 1.28, builds agree to 1.0, x0.53 (was 749.92-967.92)
UPDATE `creature_classic_melee` SET `dmg_min` = 238.09, `dmg_max` = 306.69 WHERE `entry` = 11455; -- Wildspawn Felsworn map 429 L55-56: 34 swings, 3 logging sessions, 1 builds, spread 1.54, builds agree to 1.0, x0.67 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 275.96, `dmg_max` = 355.48 WHERE `entry` = 11456; -- Wildspawn Shadowstalker map 429 L56-56: 124 swings, 4 logging sessions, 1 builds, spread 1.45, builds agree to 1.0, x0.78 (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 351.85, `dmg_max` = 453.24 WHERE `entry` = 11461; -- Warpwood Guardian map 429 L57-58: 286 swings, 3 logging sessions, 1 builds, spread 1.69, builds agree to 1.0, x0.52 (was 672.6-866.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 319.90, `dmg_max` = 412.90 WHERE `entry` = 11462; -- Warpwood Treant map 429 L54-55: 351 swings, 3 logging sessions, 1 builds, spread 1.8, builds agree to 1.0, x0.52 (was 612.32-790.32)
UPDATE `creature_classic_melee` SET `dmg_min` = 320.48, `dmg_max` = 412.82 WHERE `entry` = 11464; -- Warpwood Tangler map 429 L55-56: 100 swings, 3 logging sessions, 1 builds, spread 1.57, builds agree to 1.0, x0.52 (was 612.42-788.88)
UPDATE `creature_classic_melee` SET `dmg_min` = 462.69, `dmg_max` = 596.01 WHERE `entry` = 11465; -- Warpwood Stomper map 429 L57-58: 205 swings, 3 logging sessions, 1 builds, spread 1.64, builds agree to 1.0, x0.52 (was 881.46-1135.44)
UPDATE `creature_classic_melee` SET `dmg_min` = 51.67, `dmg_max` = 66.51 WHERE `entry` = 11517; -- Oggleflint map 389 L16-16: 181 swings, 18 logging sessions, 7 builds, spread 1.63, builds agree to 1.13, x0.51 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 48.64, `dmg_max` = 63.10 WHERE `entry` = 11519; -- Bazzalan map 389 L16-16: 200 swings, 18 logging sessions, 7 builds, spread 1.7, builds agree to 1.35, x0.66 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 54.71, `dmg_max` = 70.97 WHERE `entry` = 11520; -- Taragaman the Hungerer map 389 L16-16: 167 swings, 18 logging sessions, 7 builds, spread 1.47, builds agree to 1.21, x0.74 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 103.03, `dmg_max` = 132.89 WHERE `entry` = 11551; -- Necrofiend map 289 L58-60: 387 swings, 16 logging sessions, 5 builds, spread 1.56, builds agree to 1.19, x0.51 (was 200.64-258.78)
UPDATE `creature_classic_melee` SET `dmg_min` = 35.28, `dmg_max` = 42.34 WHERE `entry` = 11598; -- Risen Guardian map 289 L59-61: 394 swings, 15 logging sessions, 5 builds, spread 1.53, builds agree to 1.11, x0.21 (was 165-198)
UPDATE `creature_classic_melee` SET `dmg_min` = 685.52, `dmg_max` = 882.95 WHERE `entry` = 11622; -- Rattlegore map 289 L61-61: 197 swings, 14 logging sessions, 5 builds, spread 1.6, builds agree to 1.26, x1.23 (was 559-720)
UPDATE `creature_classic_melee` SET `dmg_min` = 231.89, `dmg_max` = 300.25 WHERE `entry` = 11784; -- Theradrim Guardian map 349 L47-48: 238 swings, 3 logging sessions, 3 builds, spread 1.63, builds agree to 1.05, x0.53 (was 434.23-562.25)
UPDATE `creature_classic_melee` SET `dmg_min` = 134.89, `dmg_max` = 173.50 WHERE `entry` = 11791; -- Putridus Trickster map 349 L44-45: 270 swings, 4 logging sessions, 3 builds, spread 1.41, builds agree to 1.07, x0.50 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 184.50, `dmg_max` = 237.31 WHERE `entry` = 11792; -- Putridus Shadowstalker map 349 L42-44: 159 swings, 4 logging sessions, 3 builds, spread 1.32, builds agree to 1.15, x0.69 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 177.77, `dmg_max` = 228.65 WHERE `entry` = 11793; -- Celebrian Dryad map 349 L45-46: 105 swings, 3 logging sessions, 3 builds, spread 1.62, builds agree to 1.1, x0.66 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 224.49, `dmg_max` = 288.75 WHERE `entry` = 11794; -- Sister of Celebrian map 349 L46-47: 32 swings, 3 logging sessions, 3 builds, spread 1.31, builds agree to 1.0, x0.53 (was 422.33-543.22)
UPDATE `creature_classic_melee` SET `dmg_min` = 454.57, `dmg_max` = 586.72 WHERE `entry` = 12201; -- Princess Theradras map 349 L51-51: 102 swings, 3 logging sessions, 3 builds, spread 1.31, builds agree to 1.13, x0.55 (was 832.48-1074.48)
UPDATE `creature_classic_melee` SET `dmg_min` = 430.74, `dmg_max` = 556.13 WHERE `entry` = 12203; -- Landslide map 349 L50-50: 34 swings, 3 logging sessions, 3 builds, spread 1.61, builds agree to 1.0, x1.48 (was 292-377)
UPDATE `creature_classic_melee` SET `dmg_min` = 439.31, `dmg_max` = 565.06 WHERE `entry` = 12206; -- Primordial Behemoth map 349 L48-49: 299 swings, 3 logging sessions, 3 builds, spread 1.66, builds agree to 1.06, x0.53 (was 823.14-1058.76)
UPDATE `creature_classic_melee` SET `dmg_min` = 180.30, `dmg_max` = 232.27 WHERE `entry` = 12219; -- Barbed Lasher map 349 L44-45: 552 swings, 3 logging sessions, 3 builds, spread 1.73, builds agree to 1.03, x0.52 (was 348.08-448.4)
UPDATE `creature_classic_melee` SET `dmg_min` = 195.29, `dmg_max` = 252.39 WHERE `entry` = 12220; -- Constrictor Vine map 349 L45-46: 1852 swings, 3 logging sessions, 3 builds, spread 1.72, builds agree to 1.03, x0.52 (was 377.6-488)
UPDATE `creature_classic_melee` SET `dmg_min` = 172.60, `dmg_max` = 222.01 WHERE `entry` = 12221; -- Noxious Slime map 349 L46-47: 314 swings, 3 logging sessions, 3 builds, spread 1.69, builds agree to 1.09, x0.64 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 290.74, `dmg_max` = 373.96 WHERE `entry` = 12222; -- Creeping Sludge map 349 L45-46: 402 swings, 3 logging sessions, 3 builds, spread 1.69, builds agree to 1.04, x0.51 (was 567.59-730.06)
UPDATE `creature_classic_melee` SET `dmg_min` = 309.83, `dmg_max` = 398.51 WHERE `entry` = 12223; -- Cavern Lurker map 349 L45-46: 58 swings, 4 logging sessions, 3 builds, spread 1.25, builds agree to 1.0, x0.52 (was 591.8-761.2)
UPDATE `creature_classic_melee` SET `dmg_min` = 658.65, `dmg_max` = 951.89 WHERE `entry` = 13021; -- Warpwood Crusher map 429 L56-56: 219 swings, 3 logging sessions, 1 builds, spread 1.82, builds agree to 1.0, x0.57 (was 1159-1675)
UPDATE `creature_classic_melee` SET `dmg_min` = 162.18, `dmg_max` = 208.60 WHERE `entry` = 13141; -- Deeprot Stomper map 349 L43-44: 94 swings, 4 logging sessions, 3 builds, spread 1.52, builds agree to 1.12, x0.60 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 189.97, `dmg_max` = 244.34 WHERE `entry` = 13142; -- Deeprot Tangler map 349 L44-45: 144 swings, 4 logging sessions, 3 builds, spread 1.7, builds agree to 1.07, x0.71 (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 539.68, `dmg_max` = 696.80 WHERE `entry` = 13196; -- Phase Lasher map 429 L54-55: 217 swings, 3 logging sessions, 1 builds, spread 1.72, builds agree to 1.0, x0.52 (was 1030.16-1330.08)
UPDATE `creature_classic_melee` SET `dmg_min` = 527.30, `dmg_max` = 680.82 WHERE `entry` = 13197; -- Fel Lash map 429 L56-56: 105 swings, 3 logging sessions, 1 builds, spread 1.67, builds agree to 1.0, x0.52 (was 1008.04-1301.52)
UPDATE `creature_classic_melee` SET `dmg_min` = 603.48, `dmg_max` = 779.71 WHERE `entry` = 13280; -- Hydrospawn map 429 L57-57: 44 swings, 3 logging sessions, 1 builds, spread 1.48, builds agree to 1.0, x0.52 (was 1152.6-1489.2)
UPDATE `creature_classic_melee` SET `dmg_min` = 594.50, `dmg_max` = 765.80 WHERE `entry` = 13285; -- Death Lash map 429 L57-58: 205 swings, 3 logging sessions, 1 builds, spread 1.49, builds agree to 1.0, x0.52 (was 1136.34-1463.76)
UPDATE `creature_classic_melee` SET `dmg_min` = 226.01, `dmg_max` = 292.65 WHERE `entry` = 13323; -- Subterranean Diemetradon map 349 L46-48: 959 swings, 3 logging sessions, 3 builds, spread 1.71, builds agree to 1.03, x0.52 (was 434.23-562.25)
UPDATE `creature_classic_melee` SET `dmg_min` = 222.63, `dmg_max` = 271.76 WHERE `entry` = 13533; -- Spewed Larva map 349 L45-47: 120 swings, 3 logging sessions, 3 builds, spread 1.3, builds agree to 1.04, x0.52 (was 428.13-522.6)
UPDATE `creature_classic_melee` SET `dmg_min` = 612.07, `dmg_max` = 790.24 WHERE `entry` = 13596; -- Rotgrip map 349 L50-50: 43 swings, 3 logging sessions, 3 builds, spread 1.41, builds agree to 1.0, x0.58 (was 1054.12-1360.97)
UPDATE `creature_classic_melee` SET `dmg_min` = 80.60, `dmg_max` = 104.13 WHERE `entry` = 13696; -- Noxxious Scion map 349 L46-46: 82 swings, 3 logging sessions, 3 builds, spread 1.57, builds agree to 1.08, x0.50 (was 161-208)
UPDATE `creature_classic_melee` SET `dmg_min` = 81.73, `dmg_max` = 100.88 WHERE `entry` = 13743; -- Corrupt Force of Nature map 349 L44-49: 143 swings, 3 logging sessions, 3 builds, spread 1.38, builds agree to 1.13, x1.28 (was 64-79)
UPDATE `creature_classic_melee` SET `dmg_min` = 371.04, `dmg_max` = 478.55 WHERE `entry` = 14511; -- Shadowed Spirit map 289 L60-60: 77 swings, 3 logging sessions, 2 builds, spread 1.65, builds agree to 1.07, x0.70 (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 376.57, `dmg_max` = 485.10 WHERE `entry` = 14512; -- Corrupted Spirit map 289 L59-60: 357 swings, 4 logging sessions, 3 builds, spread 1.54, builds agree to 1.23, x0.46 (was 816.86-1052.28)
UPDATE `creature_classic_melee` SET `dmg_min` = 418.64, `dmg_max` = 539.30 WHERE `entry` = 14513; -- Malicious Spirit map 289 L59-60: 173 swings, 4 logging sessions, 3 builds, spread 1.45, builds agree to 1.19, x0.48 (was 873.73-1125.54)
UPDATE `creature_classic_melee` SET `dmg_min` = 98.12, `dmg_max` = 118.07 WHERE `entry` = 14514; -- Banal Spirit map 289 L60-60: 222 swings, 4 logging sessions, 3 builds, spread 1.7, builds agree to 1.24, x0.85 (was 115.64-139.16)
UPDATE `creature_classic_melee` SET `dmg_min` = 2236.93, `dmg_max` = 2476.05 WHERE `entry` = 16042; -- Lord Valthalak map 229 L63-63: 128 swings, 2 logging sessions, 1 builds, spread 1.52, builds agree to 1.0, x2.17 (was 1029-1139)

-- 199 creatures with no classic row (swing time unchanged: 0)
INSERT INTO `creature_classic_melee` (`entry`,`dmg_min`,`dmg_max`,`attack_ms`,`ranged_attack_ms`) VALUES
(245999,98.98,126.70,0,0),
(246003,144.87,185.44,0,0),
(246008,154.92,198.30,0,0),
(246016,118.49,151.66,0,0),
(246017,180.31,230.80,0,0),
(246020,62.44,79.93,0,0),
(246600,46.52,59.55,0,0),
(246602,17.24,22.07,0,0),
(246664,162.26,207.69,0,0),
(246683,51.60,66.04,0,0),
(246888,71.62,91.68,0,0),
(246890,36.15,46.28,0,0),
(246931,53.23,68.14,0,0),
(246990,54.00,69.12,0,0),
(246992,47.15,60.36,0,0),
(246993,31.90,40.84,0,0),
(247001,74.12,94.87,0,0),
(247003,79.10,101.25,0,0),
(247016,46.35,59.33,0,0),
(247032,158.81,203.27,0,0),
(247126,90.86,116.30,0,0),
(247195,356.94,456.88,0,0),
(247198,584.71,748.43,0,0),
(247206,368.75,472.00,0,0),
(247207,527.48,675.17,0,0),
(247209,351.19,449.52,0,0),
(247234,475.24,608.31,0,0),
(247235,188.99,241.90,0,0),
(247237,314.93,403.11,0,0),
(247248,187.66,240.21,0,0),
(247249,61.68,78.95,0,0),
(247432,202.38,259.04,0,0),
(247996,301.39,385.78,0,0),
(248216,290.93,372.39,0,0),
(248765,304.86,390.22,0,0),
(249061,181.44,232.24,0,0),
(249064,90.14,115.37,0,0),
(249065,183.12,234.40,0,0),
(250023,227.16,290.77,0,0),
(250027,224.03,286.76,0,0),
(250187,82.93,106.14,0,0),
(250483,47.08,60.26,0,0),
(250484,29.46,37.71,0,0),
(250488,47.64,60.98,0,0),
(250618,21.69,27.76,0,0),
(250620,27.80,35.59,0,0),
(250622,49.58,63.46,0,0),
(250623,20.82,26.65,0,0),
(250624,32.25,41.28,0,0),
(250625,12.73,16.30,0,0),
(250626,42.19,54.01,0,0),
(250627,51.21,65.55,0,0),
(250630,26.66,34.13,0,0),
(250631,48.16,61.65,0,0),
(250649,21.15,27.07,0,0),
(250651,13.85,17.73,0,0),
(250652,16.41,21.01,0,0),
(250654,22.26,28.49,0,0),
(250657,54.84,70.20,0,0),
(250660,74.53,95.40,0,0),
(250689,37.86,48.46,0,0),
(250735,39.57,50.65,0,0),
(253201,1065.21,1363.47,0,0),
(253214,222.36,284.62,0,0),
(253215,75.34,96.44,0,0),
(254856,30.81,39.44,0,0),
(255066,42.68,54.63,0,0),
(255068,76.02,97.30,0,0),
(255069,50.36,64.46,0,0),
(255070,107.04,137.01,0,0),
(255072,47.78,61.16,0,0),
(255109,44.61,57.10,0,0),
(255262,162.12,207.52,0,0),
(255267,175.52,224.66,0,0),
(255271,172.01,220.17,0,0),
(255309,269.58,345.06,0,0),
(255347,318.72,407.97,0,0),
(255364,162.56,208.08,0,0),
(255366,153.21,196.11,0,0),
(255367,149.90,191.87,0,0),
(255369,149.00,190.72,0,0),
(255373,231.58,296.42,0,0),
(255377,269.27,344.67,0,0),
(255391,527.04,674.61,0,0),
(255394,376.16,481.48,0,0),
(255702,595.20,761.85,0,0),
(255964,37.94,48.57,0,0),
(255995,238.27,304.99,0,0),
(255997,400.54,512.70,0,0),
(256035,68.36,87.50,0,0),
(256040,34.72,44.44,0,0),
(256097,59.34,75.95,0,0),
(256236,563.65,721.47,0,0),
(257885,271.34,347.31,0,0),
(257888,128.26,164.18,0,0),
(257900,58.09,74.36,0,0),
(258038,170.34,218.04,0,0),
(258040,128.89,164.98,0,0),
(258042,183.86,235.34,0,0),
(258100,142.92,182.94,0,0),
(258102,168.52,215.70,0,0),
(258104,230.75,295.36,0,0),
(258152,224.25,287.04,0,0),
(258264,379.94,486.32,0,0),
(258329,286.56,366.79,0,0),
(258508,217.07,277.85,0,0),
(258516,218.19,279.28,0,0),
(258668,339.27,434.27,0,0),
(258687,209.45,268.10,0,0),
(258792,85.48,109.41,0,0),
(258797,125.06,160.07,0,0),
(258799,85.81,109.84,0,0),
(258804,46.71,59.79,0,0),
(258818,74.08,94.82,0,0),
(258849,71.98,92.14,0,0),
(258897,111.86,143.18,0,0),
(258905,206.23,263.97,0,0),
(258924,181.71,232.58,0,0),
(258964,292.81,374.80,0,0),
(258966,348.21,445.71,0,0),
(259256,195.32,250.01,0,0),
(259281,466.07,596.57,0,0),
(259283,211.18,270.31,0,0),
(259285,210.83,269.87,0,0),
(259979,85.80,109.83,0,0),
(259981,49.40,63.23,0,0),
(259987,87.55,112.07,0,0),
(260205,98.31,125.84,0,0),
(260213,89.62,114.72,0,0),
(260214,52.08,66.66,0,0),
(260243,148.11,189.58,0,0),
(260322,151.36,193.74,0,0),
(260325,101.41,129.80,0,0),
(260326,193.82,248.09,0,0),
(260353,48.20,61.70,0,0),
(260796,41.39,52.98,0,0),
(260798,41.60,53.25,0,0),
(260799,46.41,59.40,0,0),
(260800,86.07,110.17,0,0),
(260801,68.51,87.69,0,0),
(260802,136.52,174.74,0,0),
(260810,41.42,53.01,0,0),
(261306,47.71,61.07,0,0),
(261311,67.78,86.76,0,0),
(261316,29.21,37.39,0,0),
(261319,50.21,64.27,0,0),
(261771,279.86,358.22,0,0),
(261779,659.80,844.54,0,0),
(261783,443.14,567.22,0,0),
(261786,345.82,442.65,0,0),
(261809,988.42,1265.18,0,0),
(261898,160.09,204.91,0,0),
(261934,154.24,197.43,0,0),
(261968,190.33,243.63,0,0),
(261974,529.15,677.31,0,0),
(262065,212.03,271.39,0,0),
(262067,193.96,248.27,0,0),
(262081,522.96,669.39,0,0),
(262682,308.97,395.48,0,0),
(262684,525.87,673.12,0,0),
(262685,231.09,295.80,0,0),
(263055,0.80,1.02,0,0),
(263196,47.74,61.11,0,0),
(263229,93.92,120.22,0,0),
(263389,31.43,40.24,0,0),
(263390,23.20,29.70,0,0),
(263396,36.53,46.76,0,0),
(263397,36.67,46.94,0,0),
(263438,24.19,30.96,0,0),
(263466,40.39,51.70,0,0),
(263467,26.10,33.40,0,0),
(263470,23.15,29.63,0,0),
(263899,100.04,128.05,0,0),
(264773,278.63,356.65,0,0),
(268300,72.32,92.57,0,0),
(268321,85.56,109.52,0,0),
(268462,92.14,117.94,0,0),
(268478,92.11,117.90,0,0),
(268864,182.22,233.25,0,0),
(268865,92.05,117.83,0,0),
(268878,95.03,121.64,0,0),
(269104,379.52,485.79,0,0),
(269133,27.93,35.75,0,0),
(269134,42.59,54.51,0,0),
(269467,7.03,8.99,0,0),
(269475,51.43,65.83,0,0),
(271732,68.45,87.62,0,0),
(271784,256.35,328.13,0,0),
(272317,430.52,551.07,0,0),
(272318,435.66,557.65,0,0),
(272319,297.69,381.04,0,0),
(272561,521.87,667.99,0,0),
(274715,58.30,74.63,0,0),
(275044,80.37,102.88,0,0),
(275045,82.31,105.35,0,0),
(275046,33.43,42.80,0,0),
(275049,37.00,47.36,0,0),
(277474,84.15,107.71,0,0),
(278644,309.83,396.59,0,0)
ON DUPLICATE KEY UPDATE `dmg_min` = VALUES(`dmg_min`), `dmg_max` = VALUES(`dmg_max`);
-- 245999: Arcane Anomaly map 2959 L30-30: 98 swings, 14 logging sessions, 4 builds, spread 1.17, builds agree to 1.12
-- 246003: Fel Ancient map 2959 L32-32: 211 swings, 14 logging sessions, 4 builds, spread 1.26, builds agree to 1.11
-- 246008: Mana Devourer map 2959 L31-31: 157 swings, 14 logging sessions, 4 builds, spread 1.4, builds agree to 1.12
-- 246016: Arcanic Enigma map 2959 L30-30: 226 swings, 13 logging sessions, 4 builds, spread 1.38, builds agree to 1.16
-- 246017: Unstable Sentinel map 2959 L31-31: 190 swings, 14 logging sessions, 4 builds, spread 1.42, builds agree to 1.08
-- 246020: Shade of the Archmage map 2959 L33-33: 55 swings, 13 logging sessions, 4 builds, spread 1.39, builds agree to 1.12
-- 246600: Mana Echo map 2959 L29-30: 381 swings, 13 logging sessions, 4 builds, spread 1.65, builds agree to 1.08
-- 246602: Mana Fiend map 2959 L26-27: 2085 swings, 14 logging sessions, 4 builds, spread 1.81, builds agree to 1.11
-- 246664: Fragmented Sentry map 2959 L30-30: 871 swings, 14 logging sessions, 4 builds, spread 1.45, builds agree to 1.06
-- 246683: Mana Phantom map 2959 L28-28: 751 swings, 14 logging sessions, 4 builds, spread 1.75, builds agree to 1.15
-- 246888: Arcane Elemental map 2959 L26-26: 266 swings, 14 logging sessions, 4 builds, spread 1.72, builds agree to 1.21
-- 246890: Arcane Manaling map 2959 L27-28: 1815 swings, 14 logging sessions, 4 builds, spread 1.76, builds agree to 1.15
-- 246931: Mana Wraith map 2959 L27-28: 382 swings, 14 logging sessions, 4 builds, spread 1.54, builds agree to 1.13
-- 246990: Phantasm map 2959 L26-26: 331 swings, 14 logging sessions, 4 builds, spread 1.69, builds agree to 1.16
-- 246992: Arcane Echo map 2959 L29-29: 383 swings, 14 logging sessions, 4 builds, spread 1.88, builds agree to 1.17
-- 246993: Mana Stalker map 2959 L29-30: 121 swings, 13 logging sessions, 4 builds, spread 1.3, builds agree to 1.05
-- 247001: Saturated Remnant map 2959 L29-30: 709 swings, 13 logging sessions, 4 builds, spread 1.64, builds agree to 1.1
-- 247003: Seeking Remnant map 2959 L29-29: 1181 swings, 14 logging sessions, 4 builds, spread 1.78, builds agree to 1.06
-- 247016: Suffused Treant map 2959 L26-26: 1061 swings, 14 logging sessions, 4 builds, spread 1.71, builds agree to 1.14
-- 247032: Lyn the Ignored map 2959 L31-31: 94 swings, 9 logging sessions, 3 builds, spread 1.29, builds agree to 1.1
-- 247126: Atrexis the Grave Knight map 2959 L29-29: 389 swings, 14 logging sessions, 4 builds, spread 1.95, builds agree to 1.17
-- 247195: Withermaw map 2974 L58-58: 77 swings, 6 logging sessions, 4 builds, spread 1.34, builds agree to 1.15
-- 247198: Bonesnout the Unbroken map 2974 L58-58: 47 swings, 6 logging sessions, 4 builds, spread 1.28, builds agree to 1.0
-- 247206: Impaan the Imprisoner map 2974 L57-57: 44 swings, 6 logging sessions, 4 builds, spread 1.57, builds agree to 1.13
-- 247207: Blackmaw Behemoth map 2974 L59-59: 84 swings, 6 logging sessions, 4 builds, spread 1.51, builds agree to 1.33
-- 247209: Elder Shaman Bloodmane map 2974 L59-59: 33 swings, 6 logging sessions, 4 builds, spread 1.33, builds agree to 1.0
-- 247234: Varrox Bleakhoof map 2974 L60-60: 26 swings, 6 logging sessions, 4 builds, spread 1.39, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 247235: Legashi Subjugator map 2974 L55-55: 296 swings, 6 logging sessions, 4 builds, spread 1.99, builds agree to 1.13
-- 247237: Blackmaw Berserker map 2974 L55-57: 562 swings, 6 logging sessions, 4 builds, spread 2.04, builds agree to 1.12
-- 247248: Legashi Summoner map 2974 L55-57: 139 swings, 6 logging sessions, 4 builds, spread 1.78, builds agree to 1.11
-- 247249: Felfire Imp map 2974 L55-56: 102 swings, 6 logging sessions, 4 builds, spread 1.53, builds agree to 1.23
-- 247432: Imp map 2974 L56-56: 77 swings, 4 logging sessions, 3 builds, spread 1.31, builds agree to 1.12
-- 247996: Clawbert map 2974 L58-58: 30 swings, 6 logging sessions, 4 builds, spread 1.29, builds agree to 1.0
-- 248216: Feral Spirit map 2974 L58-58: 98 swings, 6 logging sessions, 4 builds, spread 1.56, builds agree to 1.13
-- 248765: Elder Bramblesnap map 2974 L59-59: 26 swings, 5 logging sessions, 4 builds, spread 1.24, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 249061: Ethereal Wolf map 2974 L55-57: 330 swings, 5 logging sessions, 4 builds, spread 1.64, builds agree to 1.12
-- 249064: Ethereal Spider map 2974 L55-56: 454 swings, 5 logging sessions, 4 builds, spread 1.72, builds agree to 1.11
-- 249065: Ethereal Bear map 2974 L56-57: 97 swings, 5 logging sessions, 4 builds, spread 1.37, builds agree to 1.3
-- 250023: Blackmaw Thrall map 2974 L55-57: 675 swings, 6 logging sessions, 4 builds, spread 1.69, builds agree to 1.1
-- 250027: Blackmaw Headhunter map 2974 L55-57: 596 swings, 6 logging sessions, 4 builds, spread 1.7, builds agree to 1.11
-- 250187: Bladetooth Frenzy map 2970 L35-36: 591 swings, 4 logging sessions, 3 builds, spread 1.73, builds agree to 1.01
-- 250483: Witherfang map 2999 L17-17: 120 swings, 7 logging sessions, 2 builds, spread 1.4, builds agree to 1.11
-- 250484: Spider map 2999 L15-16: 564 swings, 7 logging sessions, 2 builds, spread 1.96, builds agree to 1.1
-- 250488: Tarantula map 2999 L17-17: 49 swings, 5 logging sessions, 1 builds, spread 1.7, builds agree to 1.0
-- 250618: Skeleton map 2999 L15-16: 1747 swings, 7 logging sessions, 2 builds, spread 1.87, builds agree to 1.0
-- 250620: Shrieking Banshee map 2999 L16-16: 258 swings, 7 logging sessions, 2 builds, spread 2.08, builds agree to 1.13
-- 250622: Ragged Ghoul map 2999 L15-16: 1467 swings, 7 logging sessions, 2 builds, spread 2.0, builds agree to 1.05
-- 250623: Mangled Cadaver map 2999 L16-16: 92 swings, 5 logging sessions, 1 builds, spread 1.74, builds agree to 1.0
-- 250624: Skeletal Mage map 2999 L16-17: 533 swings, 7 logging sessions, 2 builds, spread 1.85, builds agree to 1.03
-- 250625: Broodling map 2999 L14-14: 489 swings, 7 logging sessions, 2 builds, spread 2.0, builds agree to 1.03
-- 250626: Skeletal Soldier map 2999 L15-15: 1288 swings, 7 logging sessions, 2 builds, spread 2.06, builds agree to 1.07
-- 250627: Ghoul map 2999 L16-16: 1046 swings, 7 logging sessions, 2 builds, spread 1.92, builds agree to 1.03
-- 250630: Plague Ghoul map 2999 L16-16: 256 swings, 8 logging sessions, 2 builds, spread 2.19, builds agree to 1.1
-- 250631: The Abandoned map 2999 L18-18: 59 swings, 7 logging sessions, 2 builds, spread 1.52, builds agree to 1.04
-- 250649: Mindless Undead map 2999 L16-16: 634 swings, 7 logging sessions, 2 builds, spread 2.2, builds agree to 1.12
-- 250651: Vengeful Citizen map 2999 L14-15: 40 swings, 4 logging sessions, 1 builds, spread 1.51, builds agree to 1.0
-- 250652: Spiteful Phantom map 2999 L14-14: 16 swings, 4 logging sessions, 1 builds, spread 1.41, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 250654: Ghostly Citizen map 2999 L14-15: 104 swings, 5 logging sessions, 1 builds, spread 1.68, builds agree to 1.0
-- 250657: Rath'mael map 2999 L20-20: 99 swings, 7 logging sessions, 2 builds, spread 1.22, builds agree to 1.0
-- 250660: The Baron map 2999 L17-17: 125 swings, 7 logging sessions, 2 builds, spread 1.4, builds agree to 1.06
-- 250689: Living Monstrosity map 2999 L16-17: 102 swings, 7 logging sessions, 2 builds, spread 1.84, builds agree to 1.08
-- 250735: Venom Lurker map 2999 L16-16: 328 swings, 7 logging sessions, 2 builds, spread 2.01, builds agree to 1.09
-- 253201: Titanosaur map 3001 L61-61: 16 swings, 1 logging sessions, 1 builds, spread 1.24, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 253214: Ravasaur Hunter map 3001 L60-61: 4956 swings, 1 logging sessions, 1 builds, spread 1.65, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 253215: Ravasaur Matriarch map 3001 L59-60: 44 swings, 1 logging sessions, 1 builds, spread 1.53, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 254856: Angry Tome map 2959 L27-28: 1175 swings, 11 logging sessions, 3 builds, spread 1.65, builds agree to 1.05
-- 255066: Fallen Mage map 2959 L29-29: 171 swings, 14 logging sessions, 4 builds, spread 1.68, builds agree to 1.04
-- 255068: Mindless Horror map 2959 L28-28: 423 swings, 14 logging sessions, 4 builds, spread 1.72, builds agree to 1.24
-- 255069: Fallen Warrior map 2959 L29-29: 778 swings, 14 logging sessions, 4 builds, spread 1.73, builds agree to 1.16
-- 255070: Skeletal Warder map 2959 L29-29: 212 swings, 14 logging sessions, 4 builds, spread 1.42, builds agree to 1.09
-- 255072: Dark Caster map 2959 L28-29: 93 swings, 14 logging sessions, 4 builds, spread 1.36, builds agree to 1.24
-- 255109: Flesh Golem map 2999 L15-16: 200 swings, 7 logging sessions, 2 builds, spread 1.85, builds agree to 1.07
-- 255262: Alcaz Chaplain map 2994 L48-49: 90 swings, 8 logging sessions, 2 builds, spread 1.39, builds agree to 1.0
-- 255267: Slavering Hound map 2994 L47-47: 629 swings, 8 logging sessions, 2 builds, spread 1.33, builds agree to 1.01
-- 255271: Defias Truthfinder map 2994 L48-49: 239 swings, 7 logging sessions, 2 builds, spread 1.42, builds agree to 1.0
-- 255309: Defias Bounty Hunter map 2994 L48-49: 560 swings, 8 logging sessions, 2 builds, spread 1.45, builds agree to 1.13
-- 255347: Legashi Slayer map 2974 L55-57: 912 swings, 6 logging sessions, 4 builds, spread 1.71, builds agree to 1.09
-- 255364: Renegade Conjurer map 2994 L48-49: 49 swings, 8 logging sessions, 2 builds, spread 1.4, builds agree to 1.06
-- 255366: Molten Servitor map 2994 L48-49: 28 swings, 7 logging sessions, 2 builds, spread 1.2, builds agree to 1.06 (few swings or sessions: only live value there is)
-- 255367: Frozen Servitor map 2994 L48-49: 27 swings, 6 logging sessions, 2 builds, spread 1.21, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 255369: Arcane Servitor map 2994 L48-49: 47 swings, 7 logging sessions, 2 builds, spread 1.31, builds agree to 1.03
-- 255373: Strashaz Enchantress map 2994 L48-49: 239 swings, 8 logging sessions, 2 builds, spread 1.22, builds agree to 1.09
-- 255377: Alcaz Jailer map 2994 L48-49: 957 swings, 8 logging sessions, 2 builds, spread 1.62, builds agree to 1.03
-- 255391: Overseer Wrex map 2994 L50-50: 119 swings, 8 logging sessions, 2 builds, spread 1.32, builds agree to 1.04
-- 255394: Blackmaw Champion map 2974 L57-57: 303 swings, 6 logging sessions, 4 builds, spread 1.66, builds agree to 1.12
-- 255702: Blazeroar map 2994 L53-53: 140 swings, 7 logging sessions, 2 builds, spread 1.28, builds agree to 1.01
-- 255964: Fallen Necromancer map 2999 L15-17: 423 swings, 7 logging sessions, 2 builds, spread 1.86, builds agree to 1.04
-- 255995: Strashaz Soldier map 2994 L48-49: 858 swings, 8 logging sessions, 2 builds, spread 1.33, builds agree to 1.09
-- 255997: Tidemistress Ca'zass map 2994 L50-50: 62 swings, 8 logging sessions, 2 builds, spread 1.21, builds agree to 1.08
-- 256035: Viktor the Vile map 2999 L19-19: 118 swings, 7 logging sessions, 2 builds, spread 1.4, builds agree to 1.04
-- 256040: Deep Widow map 2999 L15-16: 364 swings, 7 logging sessions, 2 builds, spread 1.9, builds agree to 1.0
-- 256097: Bjork map 2999 L19-19: 98 swings, 7 logging sessions, 2 builds, spread 1.29, builds agree to 1.09
-- 256236: The Questioner map 2994 L51-51: 124 swings, 7 logging sessions, 2 builds, spread 1.3, builds agree to 1.0
-- 257885: Krol'dok Centurion map 3039 L42-42: 566 swings, 4 logging sessions, 3 builds, spread 1.04, builds agree to 1.2
-- 257888: Krol'dok Shaman map 3039 L40-41: 65 swings, 4 logging sessions, 3 builds, spread 1.03, builds agree to 1.01
-- 257900: Redridge Prisoner map 3039 L38-39: 144 swings, 4 logging sessions, 3 builds, spread 1.03, builds agree to 1.13
-- 258038: Shadowhide Bully map 3039 L40-41: 515 swings, 4 logging sessions, 3 builds, spread 1.19, builds agree to 1.05
-- 258040: Shadowhide Curseweaver map 3039 L40-41: 101 swings, 4 logging sessions, 3 builds, spread 1.23, builds agree to 1.06
-- 258042: Twilight Grunt map 3039 L40-41: 1778 swings, 4 logging sessions, 3 builds, spread 1.35, builds agree to 1.01
-- 258100: Twilight Warlock map 3039 L41-42: 83 swings, 4 logging sessions, 3 builds, spread 1.42, builds agree to 1.03
-- 258102: Twilight Outrider map 3039 L41-42: 345 swings, 4 logging sessions, 3 builds, spread 1.03, builds agree to 1.02
-- 258104: Twilight Lieutenant map 3039 L41-42: 759 swings, 4 logging sessions, 3 builds, spread 1.33, builds agree to 1.0
-- 258152: Blackmaw Spearfisher map 2974 L55-57: 93 swings, 5 logging sessions, 3 builds, spread 1.41, builds agree to 1.19
-- 258264: Depraved Owlbeast map 2974 L56-57: 222 swings, 6 logging sessions, 4 builds, spread 1.46, builds agree to 1.14
-- 258329: Bloated Grizzly map 2974 L55-57: 94 swings, 6 logging sessions, 4 builds, spread 1.3, builds agree to 1.24
-- 258508: Blackmaw Shaman map 2974 L56-57: 128 swings, 6 logging sessions, 4 builds, spread 1.53, builds agree to 1.17
-- 258516: Blackmaw Druid map 2974 L56-57: 41 swings, 5 logging sessions, 4 builds, spread 1.69, builds agree to 1.06
-- 258668: Legashi Ritualist map 2974 L56-57: 99 swings, 6 logging sessions, 4 builds, spread 1.36, builds agree to 1.19
-- 258687: Krol'dok Brute map 3039 L40-41: 1010 swings, 4 logging sessions, 3 builds, spread 1.35, builds agree to 1.09
-- 258792: Risen Sentry map 2970 L37-38: 815 swings, 5 logging sessions, 3 builds, spread 1.75, builds agree to 1.08
-- 258797: Champion of the Deep map 2970 L38-39: 558 swings, 5 logging sessions, 3 builds, spread 1.74, builds agree to 1.09
-- 258799: Brinescale Explorer map 2970 L37-38: 916 swings, 5 logging sessions, 3 builds, spread 1.78, builds agree to 1.05
-- 258804: Brinescale Sorceress map 2970 L37-38: 197 swings, 5 logging sessions, 3 builds, spread 1.76, builds agree to 1.14
-- 258818: Chasm Crawler map 2970 L36-37: 566 swings, 5 logging sessions, 3 builds, spread 1.74, builds agree to 1.02
-- 258849: Saltscale Muckdweller map 2970 L37-38: 994 swings, 5 logging sessions, 3 builds, spread 1.76, builds agree to 1.01
-- 258897: Makrura Snapper map 2970 L36-37: 154 swings, 5 logging sessions, 3 builds, spread 1.63, builds agree to 1.08
-- 258905: Zul'Alai map 2970 L37-37: 45 swings, 5 logging sessions, 3 builds, spread 1.63, builds agree to 1.11
-- 258924: Var'Taka map 2970 L38-38: 42 swings, 5 logging sessions, 3 builds, spread 1.58, builds agree to 1.04
-- 258964: Nar'gurk map 3039 L44-44: 22 swings, 4 logging sessions, 3 builds, spread 1.05, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 258966: Slavecrusher Grox map 3039 L42-42: 56 swings, 4 logging sessions, 3 builds, spread 1.06, builds agree to 1.0
-- 259256: Tunk map 3039 L41-41: 24 swings, 4 logging sessions, 3 builds, spread 1.06, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 259281: War Handler Ashka map 3039 L43-43: 48 swings, 4 logging sessions, 3 builds, spread 1.02, builds agree to 1.0
-- 259283: Snarlfang map 3039 L43-43: 64 swings, 4 logging sessions, 3 builds, spread 1.05, builds agree to 1.0
-- 259285: Terrorhowl map 3039 L43-43: 57 swings, 4 logging sessions, 3 builds, spread 1.05, builds agree to 1.0
-- 259979: Saltseer Murderer map 2970 L37-38: 829 swings, 5 logging sessions, 3 builds, spread 1.82, builds agree to 1.05
-- 259981: Saltseer Cultist map 2970 L37-38: 113 swings, 5 logging sessions, 3 builds, spread 1.54, builds agree to 1.03
-- 259987: Saltseer Manhunter map 2970 L37-38: 396 swings, 5 logging sessions, 3 builds, spread 1.75, builds agree to 1.02
-- 260205: Deathless Watcher map 2970 L39-39: 17 swings, 4 logging sessions, 2 builds, spread 1.65, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 260213: Deathless Guardian map 2970 L39-39: 82 swings, 5 logging sessions, 3 builds, spread 1.58, builds agree to 1.13
-- 260214: Deathless Sorcerer map 2970 L39-39: 34 swings, 5 logging sessions, 3 builds, spread 1.67, builds agree to 1.13
-- 260243: Min'loth the Serpent map 2970 L40-40: 48 swings, 5 logging sessions, 3 builds, spread 1.68, builds agree to 1.19
-- 260322: Saltspine map 2998 L28-28: 80 swings, 5 logging sessions, 2 builds, spread 1.25, builds agree to 1.0
-- 260325: Shadetooth map 2998 L29-29: 124 swings, 5 logging sessions, 2 builds, spread 1.8, builds agree to 1.16
-- 260326: Relic Guardian map 2998 L31-31: 77 swings, 5 logging sessions, 2 builds, spread 1.07, builds agree to 1.0
-- 260353: Saltseer Coroner map 2970 L37-38: 59 swings, 5 logging sessions, 3 builds, spread 1.63, builds agree to 1.1
-- 260796: Marsh Crocolisk map 2998 L26-26: 862 swings, 5 logging sessions, 2 builds, spread 1.5, builds agree to 1.11
-- 260798: Young Crocolisk map 2998 L26-26: 83 swings, 5 logging sessions, 2 builds, spread 1.47, builds agree to 1.07
-- 260799: Young Riptooth map 2998 L26-26: 277 swings, 5 logging sessions, 2 builds, spread 1.47, builds agree to 1.09
-- 260800: Thicket Lurker map 2998 L27-27: 1020 swings, 4 logging sessions, 1 builds, spread 1.65, builds agree to 1.0
-- 260801: Thicket Hunter map 2998 L27-28: 636 swings, 5 logging sessions, 2 builds, spread 1.47, builds agree to 1.09
-- 260802: Thicket Matriarch map 2998 L27-28: 115 swings, 5 logging sessions, 2 builds, spread 1.29, builds agree to 1.0
-- 260810: Highland Snapper map 2998 L26-26: 74 swings, 5 logging sessions, 2 builds, spread 1.24, builds agree to 1.04
-- 261306: Faldrim Anvilmar map 3065 L16-16: 61 swings, 6 logging sessions, 2 builds, spread 1.29, builds agree to 1.18
-- 261311: Plunder map 3065 L16-16: 71 swings, 6 logging sessions, 2 builds, spread 1.28, builds agree to 1.18
-- 261316: Magmatus map 3065 L16-16: 82 swings, 7 logging sessions, 2 builds, spread 1.22, builds agree to 1.13
-- 261319: Durgen Dirgehammer map 3065 L16-16: 77 swings, 6 logging sessions, 2 builds, spread 1.3, builds agree to 1.19
-- 261771: Diemetradon map 3001 L59-59: 18 swings, 1 logging sessions, 1 builds, spread 1.33, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 261779: Tar Walker map 3001 L60-60: 22 swings, 1 logging sessions, 1 builds, spread 1.62, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 261783: Thunderstomp Stegodon map 3001 L59-60: 18 swings, 1 logging sessions, 1 builds, spread 1.39, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 261786: Ironhide Ravasaur map 3001 L59-60: 4835 swings, 1 logging sessions, 1 builds, spread 1.58, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 261809: Nanaya map 3001 L62-62: 15 swings, 1 logging sessions, 1 builds, spread 1.21, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 261898: Ravasaur Juvenile map 3001 L60-61: 37 swings, 1 logging sessions, 1 builds, spread 1.58, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 261934: Ravasaur Stalker map 3001 L58-60: 205 swings, 1 logging sessions, 1 builds, spread 1.65, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 261968: Azurepetal Sporecaller map 3001 L59-59: 935 swings, 1 logging sessions, 1 builds, spread 1.32, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 261974: Cinder map 3001 L61-61: 22 swings, 1 logging sessions, 1 builds, spread 1.4, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 262065: Riding Wolf map 3039 L41-42: 327 swings, 4 logging sessions, 3 builds, spread 1.04, builds agree to 1.14
-- 262067: Twilight Peon map 3039 L38-39: 58 swings, 3 logging sessions, 2 builds, spread 1.18, builds agree to 1.04
-- 262081: Bolt map 3001 L62-62: 15 swings, 1 logging sessions, 1 builds, spread 1.28, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 262682: Creeping Sludge map 3001 L60-60: 23 swings, 1 logging sessions, 1 builds, spread 1.61, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 262684: Seeping Slime map 3001 L60-60: 107 swings, 1 logging sessions, 1 builds, spread 1.68, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 262685: Ravasaur Trapper map 3001 L59-59: 15 swings, 1 logging sessions, 1 builds, spread 1.69, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 263055: Crab map 2970 L1-1: 22 swings, 5 logging sessions, 3 builds, spread 1.0, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 263196: Profane Necromancer map 2970 L37-38: 268 swings, 5 logging sessions, 3 builds, spread 1.77, builds agree to 1.02
-- 263229: Drowned Spirit map 2970 L37-38: 218 swings, 4 logging sessions, 3 builds, spread 1.31, builds agree to 1.07
-- 263389: Enraged Apparition map 3065 L13-14: 803 swings, 7 logging sessions, 2 builds, spread 1.38, builds agree to 1.23
-- 263390: Tormented Soul map 3065 L13-14: 689 swings, 8 logging sessions, 2 builds, spread 1.27, builds agree to 1.24
-- 263396: Dark Iron Looter map 3065 L14-15: 1480 swings, 8 logging sessions, 2 builds, spread 1.23, builds agree to 1.14
-- 263397: Dark Iron Engineer map 3065 L14-15: 56 swings, 8 logging sessions, 2 builds, spread 1.38, builds agree to 1.11
-- 263438: Dark Iron Summoner map 3065 L14-15: 47 swings, 8 logging sessions, 2 builds, spread 1.48, builds agree to 1.0
-- 263466: Lesser Stone Golem map 3065 L14-15: 466 swings, 6 logging sessions, 2 builds, spread 1.23, builds agree to 1.18
-- 263467: Fiery Assistant map 3065 L14-15: 184 swings, 8 logging sessions, 2 builds, spread 1.52, builds agree to 1.11
-- 263470: Bloodhound Runt map 3065 L14-15: 484 swings, 8 logging sessions, 2 builds, spread 1.22, builds agree to 1.14
-- 263899: Undying Offering map 2970 L37-38: 218 swings, 4 logging sessions, 3 builds, spread 1.68, builds agree to 1.11
-- 264773: Bossman Toof map 3039 L42-42: 42 swings, 4 logging sessions, 3 builds, spread 1.03, builds agree to 1.0
-- 268300: Mindless Gorger map 2970 L37-38: 1189 swings, 5 logging sessions, 3 builds, spread 1.75, builds agree to 1.01
-- 268321: Bound Elemental map 2970 L37-38: 81 swings, 5 logging sessions, 3 builds, spread 1.35, builds agree to 1.18
-- 268462: Mana-Rich Frenzy map 2970 L35-36: 143 swings, 4 logging sessions, 3 builds, spread 1.63, builds agree to 1.03
-- 268478: Deathless Guardian map 2970 L39-39: 57 swings, 5 logging sessions, 3 builds, spread 1.31, builds agree to 1.12
-- 268864: Legashi Plaguebringer map 2974 L55-57: 25 swings, 5 logging sessions, 4 builds, spread 1.24, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 268865: Festering Swarmer map 2974 L55-56: 1003 swings, 5 logging sessions, 4 builds, spread 1.72, builds agree to 1.11
-- 268878: Flesh Maggot map 2974 L55-55: 241 swings, 6 logging sessions, 4 builds, spread 1.52, builds agree to 1.06
-- 269104: Moontouched Wanderer map 2974 L55-55: 27 swings, 5 logging sessions, 3 builds, spread 1.24, builds agree to 1.09 (few swings or sessions: only live value there is)
-- 269133: Skeleton map 2959 L29-31: 4403 swings, 14 logging sessions, 4 builds, spread 1.62, builds agree to 1.08
-- 269134: Kirin Tor Necromancer map 2959 L29-29: 766 swings, 14 logging sessions, 4 builds, spread 1.91, builds agree to 1.06
-- 269467: Arcane Manaling map 2959 L30-30: 1327 swings, 13 logging sessions, 4 builds, spread 1.92, builds agree to 1.19
-- 269475: Mana Phantom map 2959 L28-28: 366 swings, 13 logging sessions, 4 builds, spread 1.71, builds agree to 1.15
-- 271732: Thicket Stalker map 2998 L28-28: 92 swings, 4 logging sessions, 1 builds, spread 1.59, builds agree to 1.0
-- 271784: Alcaz Jailer map 2994 L48-49: 154 swings, 8 logging sessions, 2 builds, spread 1.03, builds agree to 1.09
-- 272317: Stone Guardian map 3001 L60-60: 19 swings, 1 logging sessions, 1 builds, spread 1.63, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 272318: Living Blaze map 3001 L59-60: 59 swings, 1 logging sessions, 1 builds, spread 1.49, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 272319: Scorching Elemental map 3001 L60-60: 16 swings, 1 logging sessions, 1 builds, spread 1.62, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 272561: Vitrix map 3001 L62-62: 24 swings, 1 logging sessions, 1 builds, spread 1.28, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 274715: Marsh Skulker map 2998 L27-27: 292 swings, 5 logging sessions, 2 builds, spread 1.46, builds agree to 1.1
-- 275044: Dragonmaw Warder map 2998 L27-27: 196 swings, 5 logging sessions, 2 builds, spread 1.49, builds agree to 1.09
-- 275045: Dragonmaw Saboteur map 2998 L27-27: 25 swings, 5 logging sessions, 2 builds, spread 1.16, builds agree to 1.0 (few swings or sessions: only live value there is)
-- 275046: Dragonmaw Thaumaturgist map 2998 L27-27: 100 swings, 5 logging sessions, 2 builds, spread 1.33, builds agree to 1.29
-- 275049: Captive Fire Elemental map 2998 L27-27: 112 swings, 5 logging sessions, 2 builds, spread 1.4, builds agree to 1.18
-- 277474: Blackmaw Devotee map 2974 L56-57: 902 swings, 6 logging sessions, 4 builds, spread 1.78, builds agree to 1.12
-- 278644: Warbringer Construct map 230 L53-54: 275 swings, 5 logging sessions, 2 builds, spread 1.62, builds agree to 1.05

-- 132 dungeon elites and bosses with no trusted live hits (INFERRED)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.16, `dmg_max` = 75.80 WHERE `entry` = 639; -- Edwin VanCleef map 36, boss without trusted live hits: x0.65 = median of the 4 trusted bosses of this dungeon (INFERRED; was 89-116)
UPDATE `creature_classic_melee` SET `dmg_min` = 61.37, `dmg_max` = 78.74 WHERE `entry` = 1696; -- Targorr the Dread map 34, boss without trusted live hits: x0.58 = median of the 3 trusted bosses of this dungeon (INFERRED; was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.12, `dmg_max` = 74.80 WHERE `entry` = 1708; -- Defias Inmate map 34, no live hits: x0.58 = median of the map's elites (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.12, `dmg_max` = 74.80 WHERE `entry` = 1711; -- Defias Convict map 34, no live hits: x0.58 = median of the map's elites (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 74.69, `dmg_max` = 96.11 WHERE `entry` = 1716; -- Bazil Thredd map 34, boss without trusted live hits: x0.58 = median of the 3 trusted bosses of this dungeon (INFERRED; was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 66.75, `dmg_max` = 85.74 WHERE `entry` = 1720; -- Bruegal Ironknuckle map 34, no live hits: x0.58 = median of the map's elites (was 116-149)
UPDATE `creature_classic_melee` SET `dmg_min` = 43.32, `dmg_max` = 56.74 WHERE `entry` = 3586; -- Miner Johnson map 36, no live hits: x0.61 = median of the map's elites (was 71-93)
UPDATE `creature_classic_melee` SET `dmg_min` = 57.52, `dmg_max` = 73.87 WHERE `entry` = 3669; -- Lord Cobrahn map 43, boss without trusted live hits: x0.61 = median of the 6 trusted bosses of this dungeon (INFERRED; was 95-122)
UPDATE `creature_classic_melee` SET `dmg_min` = 61.16, `dmg_max` = 78.72 WHERE `entry` = 3670; -- Lord Pythas map 43, boss without trusted live hits: x0.61 = median of the 6 trusted bosses of this dungeon (INFERRED; was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 55.63, `dmg_max` = 71.44 WHERE `entry` = 3840; -- Druid of the Fang map 43, no live hits: x0.59 = median of the map's elites (was 95-122)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.17, `dmg_max` = 57.58 WHERE `entry` = 3849; -- Deathstalker Adamant map 33, no live hits: x0.56 = median of the map's elites (was 79-103)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.17, `dmg_max` = 57.58 WHERE `entry` = 3850; -- Sorcerer Ashcrombe map 33, no live hits: x0.56 = median of the map's elites (was 79-103)
UPDATE `creature_classic_melee` SET `dmg_min` = 56.46, `dmg_max` = 72.68 WHERE `entry` = 3854; -- Shadowfang Wolfguard map 33, no live hits: x0.56 = median of the map's elites (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 53.11, `dmg_max` = 68.21 WHERE `entry` = 3865; -- Shadow Charger map 33, no live hits: x0.56 = median of the map's elites (was 95-122)
UPDATE `creature_classic_melee` SET `dmg_min` = 49.76, `dmg_max` = 64.29 WHERE `entry` = 3866; -- Vile Bat map 33, no live hits: x0.56 = median of the map's elites (was 89-115)
UPDATE `creature_classic_melee` SET `dmg_min` = 56.46, `dmg_max` = 72.68 WHERE `entry` = 3872; -- Deathsworn Captain map 33, no live hits: x0.56 = median of the map's elites (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 114.40, `dmg_max` = 147.59 WHERE `entry` = 3974; -- Houndmaster Loksey map 189, boss without trusted live hits: x0.59 = median of the 4 trusted bosses of this dungeon (INFERRED; was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 127.44, `dmg_max` = 163.60 WHERE `entry` = 3975; -- Herod map 189, boss without trusted live hits: x0.59 = median of the 4 trusted bosses of this dungeon (INFERRED; was 215-276)
UPDATE `creature_classic_melee` SET `dmg_min` = 110.96, `dmg_max` = 142.72 WHERE `entry` = 3976; -- Scarlet Commander Mograine map 189, no live hits: x0.41 = median of the map's elites (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 114.40, `dmg_max` = 147.59 WHERE `entry` = 3983; -- Interrogator Vishas map 189, boss without trusted live hits: x0.59 = median of the 4 trusted bosses of this dungeon (INFERRED; was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 79.61, `dmg_max` = 102.71 WHERE `entry` = 4295; -- Scarlet Myrmidon map 189, no live hits: x0.41 = median of the map's elites (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 79.61, `dmg_max` = 102.71 WHERE `entry` = 4297; -- Scarlet Conjuror map 189, no live hits: x0.41 = median of the map's elites (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 79.61, `dmg_max` = 102.71 WHERE `entry` = 4303; -- Scarlet Abbot map 189, no live hits: x0.41 = median of the map's elites (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 98.86, `dmg_max` = 126.43 WHERE `entry` = 4425; -- Blind Hunter map 47, no live hits: x0.48 = median of the map's elites (was 208-266)
UPDATE `creature_classic_melee` SET `dmg_min` = 94.59, `dmg_max` = 107.90 WHERE `entry` = 4511; -- Agam'ar map 47, no live hits: x0.48 = median of the map's elites (was 199-227)
UPDATE `creature_classic_melee` SET `dmg_min` = 79.61, `dmg_max` = 102.71 WHERE `entry` = 4540; -- Scarlet Monk map 189, no live hits: x0.41 = median of the map's elites (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 57.17, `dmg_max` = 73.35 WHERE `entry` = 4809; -- Twilight Acolyte map 48, no live hits: x0.54 = median of the map's elites (was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 69.57, `dmg_max` = 89.53 WHERE `entry` = 4810; -- Twilight Reaver map 48, no live hits: x0.54 = median of the map's elites (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 69.57, `dmg_max` = 89.53 WHERE `entry` = 4811; -- Twilight Aquamancer map 48, no live hits: x0.54 = median of the map's elites (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 54.47, `dmg_max` = 70.11 WHERE `entry` = 4812; -- Twilight Loreseeker map 48, no live hits: x0.54 = median of the map's elites (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 60.40, `dmg_max` = 77.66 WHERE `entry` = 4824; -- Aku'mai Fisher map 48, no live hits: x0.54 = median of the map's elites (was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 60.48, `dmg_max` = 77.76 WHERE `entry` = 4831; -- Lady Sarevess map 48, boss without trusted live hits: x0.54 = median of the 4 trusted bosses of this dungeon (INFERRED; was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 91.73, `dmg_max` = 118.35 WHERE `entry` = 4842; -- Earthcaller Halmgar map 47, no live hits: x0.48 = median of the map's elites (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 139.53, `dmg_max` = 180.67 WHERE `entry` = 4854; -- Grimlok map 70, boss without trusted live hits: x0.56 = median of the 3 trusted bosses of this dungeon (INFERRED; was 251-325)
UPDATE `creature_classic_melee` SET `dmg_min` = 246.67, `dmg_max` = 318.37 WHERE `entry` = 5711; -- Ogom the Wretched map 109, no live hits: x0.72 = median of the map's elites (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 246.67, `dmg_max` = 318.37 WHERE `entry` = 5712; -- Zolo map 109, no live hits: x0.72 = median of the map's elites (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 246.67, `dmg_max` = 318.37 WHERE `entry` = 5713; -- Gasher map 109, no live hits: x0.72 = median of the map's elites (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 246.67, `dmg_max` = 318.37 WHERE `entry` = 5715; -- Hukku map 109, no live hits: x0.72 = median of the map's elites (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 246.67, `dmg_max` = 318.37 WHERE `entry` = 5717; -- Mijan map 109, no live hits: x0.72 = median of the map's elites (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 57.97, `dmg_max` = 74.37 WHERE `entry` = 5912; -- Deviate Faerie Dragon map 43, no live hits: x0.59 = median of the map's elites (was 99-127)
UPDATE `creature_classic_melee` SET `dmg_min` = 101.91, `dmg_max` = 131.48 WHERE `entry` = 6227; -- Mechano-Frostwalker map 90, no live hits: x0.53 = median of the map's elites (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 85.02, `dmg_max` = 109.31 WHERE `entry` = 6228; -- Dark Iron Ambassador map 90, no live hits: x0.53 = median of the map's elites (was 161-207)
UPDATE `creature_classic_melee` SET `dmg_min` = 101.91, `dmg_max` = 131.48 WHERE `entry` = 6230; -- Peacekeeper Security Suit map 90, no live hits: x0.53 = median of the map's elites (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 69.57, `dmg_max` = 89.53 WHERE `entry` = 6243; -- Gelihast map 48, no live hits: x0.54 = median of the map's elites (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 68.12, `dmg_max` = 87.66 WHERE `entry` = 6329; -- Irradiated Pillager map 90, no live hits: x0.53 = median of the map's elites (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 73.93, `dmg_max` = 95.05 WHERE `entry` = 6407; -- Holdout Technician map 90, no live hits: x0.53 = median of the map's elites (was 140-180)
UPDATE `creature_classic_melee` SET `dmg_min` = 71.77, `dmg_max` = 92.39 WHERE `entry` = 6488; -- Fallen Champion map 189, no live hits: x0.41 = median of the map's elites (was 174-224)
UPDATE `creature_classic_melee` SET `dmg_min` = 68.47, `dmg_max` = 88.68 WHERE `entry` = 6489; -- Ironspine map 189, no live hits: x0.41 = median of the map's elites (was 166-215)
UPDATE `creature_classic_melee` SET `dmg_min` = 71.77, `dmg_max` = 92.39 WHERE `entry` = 6490; -- Azshir the Sleepless map 189, no live hits: x0.41 = median of the map's elites (was 174-224)
UPDATE `creature_classic_melee` SET `dmg_min` = 168.47, `dmg_max` = 216.70 WHERE `entry` = 6906; -- Baelog map 70, no live hits: x0.63 = median of the map's elites (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 120.87, `dmg_max` = 155.95 WHERE `entry` = 6907; -- Eric "The Swift" map 70, no live hits: x0.63 = median of the map's elites (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 134.65, `dmg_max` = 172.86 WHERE `entry` = 6908; -- Olaf map 70, no live hits: x0.63 = median of the map's elites (was 215-276)
UPDATE `creature_classic_melee` SET `dmg_min` = 110.62, `dmg_max` = 142.31 WHERE `entry` = 6910; -- Revelosh map 70, boss without trusted live hits: x0.56 = median of the 3 trusted bosses of this dungeon (INFERRED; was 199-256)
UPDATE `creature_classic_melee` SET `dmg_min` = 149.54, `dmg_max` = 192.34 WHERE `entry` = 7023; -- Obsidian Sentinel map 70, boss without trusted live hits: x0.56 = median of the 3 trusted bosses of this dungeon (INFERRED; was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 146.20, `dmg_max` = 200.68 WHERE `entry` = 7228; -- Ironaya map 70, boss without trusted live hits: x0.56 = median of the 3 trusted bosses of this dungeon (INFERRED; was 263-361)
UPDATE `creature_classic_melee` SET `dmg_min` = 140.76, `dmg_max` = 181.05 WHERE `entry` = 7271; -- Witch Doctor Zum'rah map 209, boss without trusted live hits: x0.52 = median of the 3 trusted bosses of this dungeon (INFERRED; was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 146.62, `dmg_max` = 188.58 WHERE `entry` = 7274; -- Sandfury Executioner map 209, no live hits: x0.55 = median of the map's elites (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 73.17, `dmg_max` = 82.57 WHERE `entry` = 7354; -- Ragglesnout map 129, no live hits: x0.52 = median of the map's elites (was 140-158)
UPDATE `creature_classic_melee` SET `dmg_min` = 142.47, `dmg_max` = 183.25 WHERE `entry` = 7358; -- Amnennar the Coldbringer map 129, boss without trusted live hits: x0.53 = median of the 4 trusted bosses of this dungeon (INFERRED; was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 146.62, `dmg_max` = 188.58 WHERE `entry` = 7605; -- Raven map 209, no live hits: x0.55 = median of the map's elites (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 140.76, `dmg_max` = 181.05 WHERE `entry` = 7795; -- Hydromancer Velratha map 209, boss without trusted live hits: x0.52 = median of the 3 trusted bosses of this dungeon (INFERRED; was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 76.31, `dmg_max` = 98.11 WHERE `entry` = 8130; -- Sul'lithuz Hatchling map 209, no live hits: x0.55 = median of the map's elites (was 140-180)
UPDATE `creature_classic_melee` SET `dmg_min` = 283.41, `dmg_max` = 365.07 WHERE `entry` = 9216; -- Spirestone Warlord map 229, no live hits: x0.80 = median of the map's elites (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 509.18, `dmg_max` = 654.89 WHERE `entry` = 9217; -- Spirestone Lord Magus map 229, no live hits: x0.80 = median of the map's elites (was 636-818)
UPDATE `creature_classic_melee` SET `dmg_min` = 509.18, `dmg_max` = 654.89 WHERE `entry` = 9219; -- Spirestone Butcher map 229, no live hits: x0.80 = median of the map's elites (was 636-818)
UPDATE `creature_classic_melee` SET `dmg_min` = 275.40, `dmg_max` = 355.46 WHERE `entry` = 9258; -- Scarshield Raider map 229, no live hits: x0.80 = median of the map's elites (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 297.82, `dmg_max` = 383.48 WHERE `entry` = 9264; -- Firebrand Pyromancer map 229, no live hits: x0.80 = median of the map's elites (was 372-479)
UPDATE `creature_classic_melee` SET `dmg_min` = 283.41, `dmg_max` = 365.07 WHERE `entry` = 9265; -- Smolderthorn Shadow Hunter map 229, no live hits: x0.80 = median of the map's elites (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 283.41, `dmg_max` = 365.07 WHERE `entry` = 9583; -- Bloodaxe Veteran map 229, no live hits: x0.80 = median of the map's elites (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 523.59, `dmg_max` = 675.70 WHERE `entry` = 9718; -- Ghok Bashguud map 229, no live hits: x0.80 = median of the map's elites (was 654-844)
UPDATE `creature_classic_melee` SET `dmg_min` = 59.26, `dmg_max` = 76.03 WHERE `entry` = 10000; -- Arugal map 33, no live hits: x0.56 = median of the map's elites (was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 22.35, `dmg_max` = 32.16 WHERE `entry` = 10080; -- Sandarr Dunereaver map 209, no live hits: x0.55 = median of the map's elites (was 41-59)
UPDATE `creature_classic_melee` SET `dmg_min` = 168.47, `dmg_max` = 216.70 WHERE `entry` = 10120; -- Vault Warder map 70, no live hits: x0.63 = median of the map's elites (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 268.20, `dmg_max` = 345.86 WHERE `entry` = 10257; -- Bijou map 229, no live hits: x0.80 = median of the map's elites (was 335-432)
UPDATE `creature_classic_melee` SET `dmg_min` = 240.18, `dmg_max` = 310.63 WHERE `entry` = 10299; -- Scarshield Infiltrator map 229, no live hits: x0.80 = median of the map's elites (was 300-388)
UPDATE `creature_classic_melee` SET `dmg_min` = 823.01, `dmg_max` = 1063.19 WHERE `entry` = 10376; -- Crystal Fang map 229, no live hits: x0.80 = median of the map's elites (was 1028-1328)
UPDATE `creature_classic_melee` SET `dmg_min` = 498.35, `dmg_max` = 643.14 WHERE `entry` = 10393; -- Skul map 329, no live hits: x0.76 = median of the map's elites (was 654-844)
UPDATE `creature_classic_melee` SET `dmg_min` = 402.34, `dmg_max` = 518.93 WHERE `entry` = 10415; -- Ash'ari Crystal map 329, no live hits: x0.76 = median of the map's elites (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 186.73, `dmg_max` = 240.53 WHERE `entry` = 10436; -- Baroness Anastari map 329, boss without trusted live hits: x0.53 = median of the 11 trusted bosses of this dungeon (INFERRED; was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 271.71, `dmg_max` = 350.39 WHERE `entry` = 10475; -- Scholomance Student map 289, no live hits: x0.81 = median of the map's elites (was 335-432)
UPDATE `creature_classic_melee` SET `dmg_min` = 428.25, `dmg_max` = 552.34 WHERE `entry` = 10478; -- Splintered Skeleton map 289, no live hits: x0.81 = median of the map's elites (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 1332.19, `dmg_max` = 1428.26 WHERE `entry` = 10509; -- Jed Runewatcher map 229, no live hits: x0.80 = median of the map's elites (was 1664-1784)
UPDATE `creature_classic_melee` SET `dmg_min` = 190.42, `dmg_max` = 246.33 WHERE `entry` = 10516; -- The Unforgiven map 329, boss without trusted live hits: x0.53 = median of the 11 trusted bosses of this dungeon (INFERRED; was 361-467)
UPDATE `creature_classic_melee` SET `dmg_min` = 167.74, `dmg_max` = 215.74 WHERE `entry` = 10558; -- Hearthsinger Forresten map 329, boss without trusted live hits: x0.53 = median of the 11 trusted bosses of this dungeon (INFERRED; was 318-409)
UPDATE `creature_classic_melee` SET `dmg_min` = 262.59, `dmg_max` = 337.05 WHERE `entry` = 10740; -- Awbee map 229, no live hits: x0.80 = median of the map's elites (was 328-421)
UPDATE `creature_classic_melee` SET `dmg_min` = 516.93, `dmg_max` = 667.79 WHERE `entry` = 10809; -- Stonespine map 329, boss without trusted live hits: x0.53 = median of the 11 trusted bosses of this dungeon (INFERRED; was 980-1266)
UPDATE `creature_classic_melee` SET `dmg_min` = 389.15, `dmg_max` = 501.74 WHERE `entry` = 11441; -- Gordok Brute map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 674-869)
UPDATE `creature_classic_melee` SET `dmg_min` = 204.39, `dmg_max` = 263.29 WHERE `entry` = 11444; -- Gordok Mage-Lord map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 493.08, `dmg_max` = 586.04 WHERE `entry` = 11445; -- Gordok Captain map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 854-1015)
UPDATE `creature_classic_melee` SET `dmg_min` = 304.86, `dmg_max` = 393.20 WHERE `entry` = 11446; -- Gordok Spirit map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 304.86, `dmg_max` = 393.20 WHERE `entry` = 11448; -- Gordok Warlock map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 519.06, `dmg_max` = 669.18 WHERE `entry` = 11450; -- Gordok Reaver map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 899-1159)
UPDATE `creature_classic_melee` SET `dmg_min` = 204.39, `dmg_max` = 263.29 WHERE `entry` = 11452; -- Wildspawn Rogue map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 204.39, `dmg_max` = 263.29 WHERE `entry` = 11453; -- Wildspawn Trickster map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 208.43, `dmg_max` = 269.64 WHERE `entry` = 11458; -- Petrified Treant map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 361-467)
UPDATE `creature_classic_melee` SET `dmg_min` = 63.51, `dmg_max` = 127.02 WHERE `entry` = 11466; -- Highborne Summoner map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 110-220)
UPDATE `creature_classic_melee` SET `dmg_min` = 416.87, `dmg_max` = 539.27 WHERE `entry` = 11467; -- Tsu'zee map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 722-934)
UPDATE `creature_classic_melee` SET `dmg_min` = 208.43, `dmg_max` = 269.64 WHERE `entry` = 11470; -- Eldreth Sorcerer map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 361-467)
UPDATE `creature_classic_melee` SET `dmg_min` = 211.32, `dmg_max` = 272.52 WHERE `entry` = 11484; -- Residual Monstrosity map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 366-472)
UPDATE `creature_classic_melee` SET `dmg_min` = 193.42, `dmg_max` = 249.43 WHERE `entry` = 11491; -- Old Ironbark map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 335-432)
UPDATE `creature_classic_melee` SET `dmg_min` = 7.39, `dmg_max` = 7.39 WHERE `entry` = 11494; -- Alzinn Trigger map 90, no live hits: x0.53 = median of the map's elites (was 14-14)
UPDATE `creature_classic_melee` SET `dmg_min` = 48.64, `dmg_max` = 63.10 WHERE `entry` = 11518; -- Jergosh the Invoker map 389, boss without trusted live hits: x0.66 = median of the 3 trusted bosses of this dungeon (INFERRED; was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 181.13, `dmg_max` = 232.98 WHERE `entry` = 11790; -- Putridus Satyr map 349, no live hits: x0.67 = median of the map's elites (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 163.63, `dmg_max` = 210.76 WHERE `entry` = 12207; -- Thessala Hydra map 349, no live hits: x0.67 = median of the map's elites (was 243-313)
UPDATE `creature_classic_melee` SET `dmg_min` = 181.13, `dmg_max` = 232.98 WHERE `entry` = 12224; -- Cavern Shambler map 349, no live hits: x0.67 = median of the map's elites (was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 217.58, `dmg_max` = 280.41 WHERE `entry` = 12225; -- Celebras the Cursed map 349, boss without trusted live hits: x0.77 = median of the 4 trusted bosses of this dungeon (INFERRED; was 284-366)
UPDATE `creature_classic_melee` SET `dmg_min` = 206.09, `dmg_max` = 265.08 WHERE `entry` = 12236; -- Lord Vyletongue map 349, boss without trusted live hits: x0.77 = median of the 4 trusted bosses of this dungeon (INFERRED; was 269-346)
UPDATE `creature_classic_melee` SET `dmg_min` = 185.85, `dmg_max` = 240.39 WHERE `entry` = 12237; -- Meshlok the Harvester map 349, no live hits: x0.67 = median of the map's elites (was 276-357)
UPDATE `creature_classic_melee` SET `dmg_min` = 158.91, `dmg_max` = 205.37 WHERE `entry` = 12242; -- Spirit of Maraudos map 349, no live hits: x0.67 = median of the map's elites (was 236-305)
UPDATE `creature_classic_melee` SET `dmg_min` = 163.63, `dmg_max` = 210.76 WHERE `entry` = 12243; -- Spirit of Veng map 349, no live hits: x0.67 = median of the map's elites (was 243-313)
UPDATE `creature_classic_melee` SET `dmg_min` = 69.57, `dmg_max` = 89.53 WHERE `entry` = 12902; -- Lorgus Jett map 48, no live hits: x0.54 = median of the map's elites (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 135.61, `dmg_max` = 174.68 WHERE `entry` = 13282; -- Noxxion map 349, boss without trusted live hits: x0.77 = median of the 4 trusted bosses of this dungeon (INFERRED; was 177-228)
UPDATE `creature_classic_melee` SET `dmg_min` = 223.71, `dmg_max` = 288.83 WHERE `entry` = 13601; -- Tinkerer Gizlock map 349, boss without trusted live hits: x0.77 = median of the 4 trusted bosses of this dungeon (INFERRED; was 292-377)
UPDATE `creature_classic_melee` SET `dmg_min` = 174.40, `dmg_max` = 224.90 WHERE `entry` = 13716; -- Celebras the Redeemed map 349, no live hits: x0.67 = median of the map's elites (was 259-334)
UPDATE `creature_classic_melee` SET `dmg_min` = 208.43, `dmg_max` = 269.64 WHERE `entry` = 14303; -- Petrified Guardian map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 361-467)
UPDATE `creature_classic_melee` SET `dmg_min` = 204.39, `dmg_max` = 263.29 WHERE `entry` = 14322; -- Stomper Kreeg map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 354-456)
UPDATE `creature_classic_melee` SET `dmg_min` = 322.76, `dmg_max` = 415.71 WHERE `entry` = 14324; -- Cho'Rush the Observer map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 559-720)
UPDATE `creature_classic_melee` SET `dmg_min` = 304.86, `dmg_max` = 393.20 WHERE `entry` = 14358; -- Shen'dralar Ancient map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 304.86, `dmg_max` = 393.20 WHERE `entry` = 14368; -- Lorekeeper Lydros map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 198.62, `dmg_max` = 256.36 WHERE `entry` = 14369; -- Shen'dralar Zealot map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 344-444)
UPDATE `creature_classic_melee` SET `dmg_min` = 163.98, `dmg_max` = 211.32 WHERE `entry` = 14371; -- Shen'dralar Provisioner map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 284-366)
UPDATE `creature_classic_melee` SET `dmg_min` = 304.86, `dmg_max` = 393.20 WHERE `entry` = 14381; -- Lorekeeper Javon map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 304.86, `dmg_max` = 393.20 WHERE `entry` = 14382; -- Lorekeeper Mykos map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 193.42, `dmg_max` = 249.43 WHERE `entry` = 14383; -- Lorekeeper Kildrath map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 335-432)
UPDATE `creature_classic_melee` SET `dmg_min` = 208.43, `dmg_max` = 269.64 WHERE `entry` = 14398; -- Eldreth Darter map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 361-467)
UPDATE `creature_classic_melee` SET `dmg_min` = 200.93, `dmg_max` = 259.82 WHERE `entry` = 14399; -- Arcane Torrent map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 348-450)
UPDATE `creature_classic_melee` SET `dmg_min` = 107.90, `dmg_max` = 151.50 WHERE `entry` = 14682; -- Sever map 33, no live hits: x0.56 = median of the map's elites (was 193-271)
UPDATE `creature_classic_melee` SET `dmg_min` = 318.52, `dmg_max` = 366.53 WHERE `entry` = 14684; -- Balzaphon map 329, no live hits: x0.76 = median of the map's elites (was 418-481)
UPDATE `creature_classic_melee` SET `dmg_min` = 1031.64, `dmg_max` = 1181.63 WHERE `entry` = 14686; -- Lady Falther'ess map 129, no live hits: x0.52 = median of the map's elites (was 1974-2261)
UPDATE `creature_classic_melee` SET `dmg_min` = 483.27, `dmg_max` = 555.44 WHERE `entry` = 14690; -- Revanchion map 429, no live hits: x0.58 = median of the map's elites (too few: all dungeons) (was 837-962)
UPDATE `creature_classic_melee` SET `dmg_min` = 546.67, `dmg_max` = 629.40 WHERE `entry` = 14695; -- Lord Blackwood map 289, no live hits: x0.81 = median of the map's elites (was 674-776)
UPDATE `creature_classic_melee` SET `dmg_min` = 315.51, `dmg_max` = 407.16 WHERE `entry` = 14861; -- Blood Steward of Kirtonos map 289, no live hits: x0.81 = median of the map's elites (was 389-502)
