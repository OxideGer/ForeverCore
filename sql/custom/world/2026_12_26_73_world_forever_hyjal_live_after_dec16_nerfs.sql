-- Hyjal Summit at the live strength after Blizzard's 16 December 2026 raid nerfs ("Even More Raid Nerfs": Hyjal bosses lost 0-40%
-- health and 0-30% melee, all raid trash 15% health and 10% melee). Our Hyjal health and melee came from live logs taken before it
-- (EG Link 71427, wowsims EV-0287 of 12-13), so bosses hit 1.3-1.6x and trash 1.1-1.2x as hard as live now, and boss health sat
-- anywhere from 0.3x to 1.8x live (best guesses at x0.75 of the old live values).
-- Sources: EG Link (data from Efficient Games, https://efficient.games, CC BY 4.0) builds 71542 and 71619 (collected to 24 Dec):
-- creature_details hpMultiplier and combat log maxHealth / melee, all after the nerf; wowsims EV-0287 (MIT) for the full-attack-power
-- swings of Bandalar, Ancient of Decay and Basaltus; the nerf percentages from the 16 Dec hotfix notes for bosses with no live swings.
-- Safe to run again (absolute values).
--
-- 1. Boss health = live: Forever curve at 63 (4763) x the live hpMultiplier (creature_classic_stats.health_multiplier_forever, used in
--    raids too, as Onyxia). Forever-path bosses (Stormwraith, Sylvestris, the Council) take it as their HealthModifier.
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 243.36 WHERE `entry` = 249787; -- Anara Chillwind: 1,159,124
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 316.0 WHERE `entry` = 249790; -- Bandalar: 1,505,108
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 300.0 WHERE `entry` = 250070; -- Old Gloomlurker: 1,428,900
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 55.2 WHERE `entry` = 250073; -- Ala''ro (ally): 262,918
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 338.8 WHERE `entry` = 250074; -- Tracker Stillwind (hpMultiplier only, 71619): 1,613,704
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 126.0 WHERE `entry` = 250075; -- Gharalis the Abyssal: 600,138
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 215.7938 WHERE `entry` = 250076; -- Ancient of Decay: 1,027,826
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 753.4207 WHERE `entry` = 250077; -- Kathris the Haunted: 3,588,543
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 130.0 WHERE `entry` = 254472; -- Kathris, spirit: 619,190
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 559.2 WHERE `entry` = 250078; -- Nythus the Dreambound (hpMultiplier only, 71619): 2,663,470
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 501.6 WHERE `entry` = 250079; -- Valdrus Blackthorne (hpMultiplier only, 71619): 2,389,121
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 111.0 WHERE `entry` = 250080; -- Basaltus: 528,693
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 102.0 WHERE `entry` = 250081; -- Vaelorian: 485,826
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 90.0 WHERE `entry` = 261790; -- Astraea: 428,670
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 192.0 WHERE `entry` = 253861; -- Elder Minderel: 914,496
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 52.8 WHERE `entry` = 254160; -- Huntress Aelandra (Minderel event): 251,486
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 52.8 WHERE `entry` = 254161; -- Huntress Sylandris (Minderel event): 251,486
UPDATE `creature_template_difficulty` SET `HealthModifier` = 415.8 WHERE `Entry` = 250071 AND `DifficultyID` = 0; -- Stormwraith: 1,980,455
UPDATE `creature_template_difficulty` SET `HealthModifier` = 415.8 WHERE `Entry` = 257638 AND `DifficultyID` = 0; -- Sylvestris Dusksong: 1,980,455
UPDATE `creature_template_difficulty` SET `HealthModifier` = 446.25 WHERE `Entry` = 250082 AND `DifficultyID` = 0; -- Elder Sendariel: 2,125,489
UPDATE `creature_template_difficulty` SET `HealthModifier` = 446.25 WHERE `Entry` = 250083 AND `DifficultyID` = 0; -- Lady Starsong: 2,125,489
UPDATE `creature_template_difficulty` SET `HealthModifier` = 446.25 WHERE `Entry` = 250084 AND `DifficultyID` = 0; -- Baelin Ashleaf: 2,125,489
UPDATE `creature_template_difficulty` SET `HealthModifier` = 446.25 WHERE `Entry` = 250085 AND `DifficultyID` = 0; -- Mave Whisperwind: 2,125,489
--
-- 2. Boss melee, per hit before armor (creature_classic_melee, as world 2026_12_18_87). Rows that came from the old live swings
--    take the 16 Dec cut; bosses with new live swings take the EG mid x 1.10 +-3.6% rule of 2026_12_18_87.
DELETE FROM `creature_classic_melee` WHERE `entry` IN (249790,250070,250076,250080,250081,261790,249787,250075,250077,254472,253861,250071);
INSERT INTO `creature_classic_melee` (`entry`,`dmg_min`,`dmg_max`,`attack_ms`,`ranged_attack_ms`) VALUES
(249790,3790,4080,0,0) /* Bandalar, EV-0287 full-AP: 5414-5829 x 0.7 (16 Dec: melee -30%) */,
(250070,3584,3852,0,0) /* Old Gloomlurker: 5120-5503 x 0.7 (16 Dec: melee -30%) */,
(250076,5202,5595,3000,0) /* Ancient of Decay, EV-0287 full-AP, 3.0 s swing: 7431-7993 x 0.7 (16 Dec: melee -30%) */,
(250080,6502,6995,0,0) /* Basaltus, EV-0287 full-AP: 8127-8744 x 0.8 (16 Dec: melee -20%) */,
(250081,3386,3638,0,0) /* Vaelorian: 4232-4548 x 0.8 (16 Dec: melee -20%) */,
(261790,2482,2668,0,0) /* Astraea: 3103-3335 x 0.8 (16 Dec: melee -20%) */,
(249787,4462,4789,0,0) /* Anara Chillwind: EG 71542 3604-4800 (96 hits) mid x 1.10 = 4622 +-3.6% */,
(250075,3965,4256,0,0) /* Gharalis the Abyssal: EG 71542 3325-4144 (33 hits) mid x 1.10 = 4108 +-3.6% */,
(250077,4849,5204,0,0) /* Kathris the Haunted: EG 71542 3977-5156 (23 hits) mid x 1.10 = 5023 +-3.6% */,
(254472,4117,4419,0,0) /* Kathris, spirit: EG 71542 3392-4363 (16 hits) mid x 1.10 = 4265 +-3.6% */,
(253861,4338,4656,0,0) /* Elder Minderel: EG 71542 3567-4605 (21 hits) mid x 1.10 = 4495 +-3.6% */,
(250071,4024,4319,0,0) /* Stormwraith (no melee change on 16 Dec): EG 71542 3166-4414 (39 hits) mid x 1.10 = 4169 +-3.6% */;
-- No live swings: the 16 Dec percentage on our own figure (INFERRED).
UPDATE `creature_classic_stats` SET `damage_multiplier` = 41.65 WHERE `entry` = 250074; -- Tracker Stillwind: 49 x 0.85 (16 Dec: melee -15%)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 40.84 WHERE `entry` = 250078; -- Nythus the Dreambound: 54.45 x 0.75 (16 Dec: melee -25%)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 41.92 WHERE `entry` = 250079; -- Valdrus Blackthorne: 59.89 x 0.7 (16 Dec: melee -30%)
--
-- 3. Trash: health = live maxHealth (EG 71542) over the Forever curve at the creature's level; melee rows of 2026_12_18_87 (EG 71427)
--    take the 10% cut (Ghoul 341-549 -> 307-514 live).
UPDATE `creature_template_difficulty` SET `HealthModifier` = 18.0624 WHERE `Entry` = 253745 AND `DifficultyID` = 0; -- Steelbark Ancient: 83,611 at 62
UPDATE `creature_template_difficulty` SET `HealthModifier` = 20.2298 WHERE `Entry` = 256478 AND `DifficultyID` = 0; -- Druid of the Claw: 90,953 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 16.5999 WHERE `Entry` = 263338 AND `DifficultyID` = 0; -- Rotting Keeper: 76,841 at 62
UPDATE `creature_template_difficulty` SET `HealthModifier` = 12.1997 WHERE `Entry` = 263407 AND `DifficultyID` = 0; -- Spectral Mauler: 54,850 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 17.3399 WHERE `Entry` = 263450 AND `DifficultyID` = 0; -- Mistborn Ravager: 77,960 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 7.1997 WHERE `Entry` = 264192 AND `DifficultyID` = 0; -- Ghoul: 32,370 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 10.7998 WHERE `Entry` = 264193 AND `DifficultyID` = 0; -- Banshee: 48,556 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 14.4497 WHERE `Entry` = 265016 AND `DifficultyID` = 0; -- Seeping Wretch: 64,966 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 14.4497 WHERE `Entry` = 265018 AND `DifficultyID` = 0; -- Sunless Atrocity: 64,966 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 18.0601 WHERE `Entry` = 265265 AND `DifficultyID` = 0; -- Howling Matriarch: 83,600 at 62
UPDATE `creature_template_difficulty` SET `HealthModifier` = 18.7798 WHERE `Entry` = 265271 AND `DifficultyID` = 0; -- Blackthorne Sentinel: 84,434 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 17.3399 WHERE `Entry` = 265272 AND `DifficultyID` = 0; -- Blackthorne Ranger: 77,960 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 7.1997 WHERE `Entry` = 276773 AND `DifficultyID` = 0; -- Crypt Fiend: 32,370 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 18.0601 WHERE `Entry` = 276781 AND `DifficultyID` = 0; -- Abomination: 83,600 at 62
UPDATE `creature_template_difficulty` SET `HealthModifier` = 12.9998 WHERE `Entry` = 276806 AND `DifficultyID` = 0; -- Giant Infernal: 58,447 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 9.03 WHERE `Entry` = 257495 AND `DifficultyID` = 0; -- Mist-Forgotten Horror (16 Dec: -30%): 39,416 at 60
UPDATE `creature_template_difficulty` SET `HealthModifier` = 6.5599 WHERE `Entry` = 249823 AND `DifficultyID` = 0; -- Treant (Bandalar Force of Nature): 28,634 at 60
UPDATE `creature_template_difficulty` SET `HealthModifier` = 2.625 WHERE `Entry` = 275929 AND `DifficultyID` = 0; -- Council Treant: 5.25 x 0.5 (16 Dec: Treant health -50%; no live log, INFERRED)
UPDATE `creature_classic_melee` SET `dmg_min` = 2460, `dmg_max` = 2643 WHERE `entry` = 253745; -- was 2733-2937
UPDATE `creature_classic_melee` SET `dmg_min` = 1986, `dmg_max` = 2135 WHERE `entry` = 256478; -- was 2207-2372
UPDATE `creature_classic_melee` SET `dmg_min` = 2051, `dmg_max` = 2205 WHERE `entry` = 263338; -- was 2279-2450
UPDATE `creature_classic_melee` SET `dmg_min` = 1814, `dmg_max` = 1950 WHERE `entry` = 263407; -- was 2016-2167
UPDATE `creature_classic_melee` SET `dmg_min` = 1745, `dmg_max` = 1876 WHERE `entry` = 263450; -- was 1939-2084
UPDATE `creature_classic_melee` SET `dmg_min` = 425, `dmg_max` = 456 WHERE `entry` = 264192; -- was 472-507
UPDATE `creature_classic_melee` SET `dmg_min` = 1030, `dmg_max` = 1107 WHERE `entry` = 264193; -- was 1144-1230
UPDATE `creature_classic_melee` SET `dmg_min` = 1729, `dmg_max` = 1858 WHERE `entry` = 265016; -- was 1921-2065
UPDATE `creature_classic_melee` SET `dmg_min` = 2179, `dmg_max` = 2342 WHERE `entry` = 265018; -- was 2421-2602
UPDATE `creature_classic_melee` SET `dmg_min` = 2149, `dmg_max` = 2309 WHERE `entry` = 265265; -- was 2388-2566
UPDATE `creature_classic_melee` SET `dmg_min` = 3208, `dmg_max` = 3447 WHERE `entry` = 265271; -- was 3564-3830
UPDATE `creature_classic_melee` SET `dmg_min` = 2907, `dmg_max` = 3124 WHERE `entry` = 265272; -- was 3230-3471
UPDATE `creature_classic_melee` SET `dmg_min` = 620, `dmg_max` = 666 WHERE `entry` = 276773; -- was 689-740
UPDATE `creature_classic_melee` SET `dmg_min` = 2288, `dmg_max` = 2459 WHERE `entry` = 276781; -- was 2542-2732
UPDATE `creature_classic_melee` SET `dmg_min` = 1321, `dmg_max` = 1419 WHERE `entry` = 276806; -- was 1468-1577
-- Treant 249823: live swings fell 20% (EG 71427 1179-1576 -> 71542 943-1259, 125 hits): EG mid rule.
UPDATE `creature_classic_melee` SET `dmg_min` = 1169, `dmg_max` = 1255 WHERE `entry` = 249823; -- was 1461-1570
--
-- 4. Elder Minderel's event adds had the full trash numbers of the creatures they were copied from (world 2026_12_17_87); live they are
--    weak (EG 71542): Blackthorne Sentinel 270731 8,541 health at 61 and 496-814 swings (213 hits), Druid of the Talon 270764 18,516
--    and 707-1014 (112 hits), Druid of the Claw 270765 27,774 (its 13 logged swings, 8,062-49,464, are not usable: Talon swings, INFERRED).
UPDATE `creature_template_difficulty` SET `HealthModifier` = 1.9 WHERE `Entry` = 270731 AND `DifficultyID` = 0; -- 8,542 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 4.1183 WHERE `Entry` = 270764 AND `DifficultyID` = 0; -- 18,516 at 61
UPDATE `creature_template_difficulty` SET `HealthModifier` = 6.1775 WHERE `Entry` = 270765 AND `DifficultyID` = 0; -- 27,774 at 61
UPDATE `creature_classic_melee` SET `dmg_min` = 695, `dmg_max` = 746 WHERE `entry` = 270731; -- EG mid 655 x 1.10, was 3564-3830
UPDATE `creature_classic_melee` SET `dmg_min` = 914, `dmg_max` = 981 WHERE `entry` IN (270764,270765); -- EG mid 860.5 x 1.10, was 2207-2372
