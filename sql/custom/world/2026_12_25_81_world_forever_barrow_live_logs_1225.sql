-- Barrow Deeps bosses from the newest live logs. EG Link (data from Efficient Games, https://efficient.games, CC BY 4.0), builds
-- 71542 and 71619 (collected to 24 Dec), now logs Ravus, Darlissa, Del'lynar Songwood and Sonya Darkhallow too. DBM-Vanilla
-- 80a1451 (facts only) for the timings. Safe to run again (absolute values, guarded rows).
--
-- 1. Health = live maxHealth (EG creature combat logs, which equal its hpMultiplier x 4763 after the live cuts) over our vanilla
--    stat path's per-point health at 63: 3331 (unit class 1) or 2665 (class 2), as in world 2026_12_14_80. Ravus and Darlissa
--    share one pool on live (Eternal Bondage 1292353/1292357, 100% shared damage), so both get the same 582,991.
UPDATE `creature_classic_stats` SET `health_multiplier` = 315.98 WHERE `entry` = 259866; -- Well of Sorrow (class 2): 842098, was 196 (522k)
UPDATE `creature_classic_stats` SET `health_multiplier` = 160.15 WHERE `entry` = 259867; -- Chillhowl (class 1): 533456, was 149.85
UPDATE `creature_classic_stats` SET `health_multiplier` = 193.02 WHERE `entry` = 259904; -- Elder Tangleclaw (class 2): 514404, was 171.58
UPDATE `creature_classic_stats` SET `health_multiplier` = 205.91 WHERE `entry` = 259907; -- Amethrax (class 1): 685872, was 257.38
UPDATE `creature_classic_stats` SET `health_multiplier` = 175.02 WHERE `entry` = 259905; -- Ravus (class 1): 582991, was 158
UPDATE `creature_classic_stats` SET `health_multiplier` = 218.76 WHERE `entry` = 259906; -- Darlissa (class 2): 582991, was 140
UPDATE `creature_classic_stats` SET `health_multiplier` = 200.19 WHERE `entry` = 259911; -- Del''lynar Songwood (class 1): 666820, was 315
UPDATE `creature_classic_stats` SET `health_multiplier` = 240.15 WHERE `entry` = 259912; -- Sonya Darkhallow (class 1): 799954, was 385
-- Khalith (308642) and Broodweaver Arrax (462964) already match.
--
-- 2. Melee: live swing before armor = EG mid x 1.10, over 127.722 (class 1) or 118.782 (class 2), as world 2026_12_19_86. These
--    four had no live swings then and used an INFERRED ratio.
UPDATE `creature_classic_stats` SET `damage_multiplier` = 15.05 WHERE `entry` = 259905; -- Ravus: 1515-1981 (67 hits), was 20.6
UPDATE `creature_classic_stats` SET `damage_multiplier` = 16.30 WHERE `entry` = 259906; -- Darlissa: 1524-1996 (65 hits), was 16.48
UPDATE `creature_classic_stats` SET `damage_multiplier` = 19.52 WHERE `entry` = 259911; -- Del''lynar: 1936-2598 (52 hits), was 26.78
-- Sonya: 3117-4591 (164 hits). The top is about 10% above the usual spread, which fits her Avatar of Vengeance buff 1285610
-- (+10% damage), so the base swing is taken as 3117-4174 (mid 3645.5; INFERRED).
UPDATE `creature_classic_stats` SET `damage_multiplier` = 31.40 WHERE `entry` = 259912; -- Sonya: was 28.85
--
-- 3. Torment of the Sayaad (EG 71619 kill, 218 s; DBM). Each boss casts Out With a Bang 7 times a kill: DBM's 30.33 s grid is per
--    boss, both at once (world 2026_12_19_87 had them alternate at 60.66 s each). Ravish 17 and Passion Nova 10 a boss a kill:
--    timers from those counts (INFERRED). Moonfire 8924 (Ravus) and Frost Trap 13810 (Darlissa) were our stand-ins and are not in
--    the live logs: removed. Wicked Discharge 1292412 is the pool a bomb leaves (DBM), not a cast; Primal Attraction (charm) still
--    not used.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (259905,259906) AND `id` IN (30,31,32,35);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259905,0,30,0,'',0,0,100,0,6000,9000,12000,14000,0,'',11,1292465,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Ravus - Ravish on victim (live: 17 a kill; timer INFERRED)'),
(259905,0,31,0,'',0,0,100,0,10000,14000,20000,23000,0,'',11,1293180,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ravus - Passion Nova around him (live: 10 a kill; timer INFERRED)'),
(259905,0,35,0,'',0,0,100,0,15750,15750,30330,30330,0,'',11,1292397,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ravus - Out With a Bang on one player (DBM: 15.75 s, then every 30.33 s, same time as Darlissa)'),
(259906,0,30,0,'',0,0,100,0,6000,9000,12000,14000,0,'',11,1292465,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Darlissa - Ravish on victim (live: 17 a kill; timer INFERRED)'),
(259906,0,31,0,'',0,0,100,0,10000,14000,20000,23000,0,'',11,1293180,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Darlissa - Passion Nova around her (live: 10 a kill; timer INFERRED)'),
(259906,0,35,0,'',0,0,100,0,15750,15750,30330,30330,0,'',11,1292407,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Darlissa - Out With a Bang on one player (DBM: 15.75 s, then every 30.33 s, same time as Ravus)');
--
-- 4. Del'lynar Songwood (DBM: "At 10% the boss casts Time Stop", once). Inexorable Advance is live spell 1297898 (8 a kill; 90 points
--    to players within 13 yd of him); it replaces the Overflowing Mana stand-in at the same DBM time. Its pool (areatrigger 43167) has
--    no data: the spell only logs that the areatrigger is missing. On live he leaves at 10% (Open Portal) instead of dying: not done.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259911 AND `id` IN (31,33);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259911,0,31,0,'',0,0,100,0,47900,47900,60500,60500,0,'',11,1297898,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Del''lynar Songwood - Inexorable Advance, blast near him (live spell; DBM timer)'),
(259911,0,33,0,'',2,0,100,1,0,10,0,0,0,'',11,1297966,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Del''lynar Songwood - Time Stop once at 10% (DBM)');
--
-- 5. Sonya Darkhallow: DBM says Enveloping Shadows comes at 75% and 50% (world 2026_12_19_87 guessed 66% and 33%).
UPDATE `smart_scripts` SET `event_param1` = 51, `event_param2` = 75, `comment` = 'Sonya Darkhallow - 75% health: Enveloping Shadows (DBM), phase 2' WHERE `source_type` = 0 AND `entryorguid` = 259912 AND `id` = 35;
UPDATE `smart_scripts` SET `event_param1` = 0, `event_param2` = 50, `comment` = 'Sonya Darkhallow - 50% health: Enveloping Shadows (DBM), phase 2' WHERE `source_type` = 0 AND `entryorguid` = 259912 AND `id` = 41;
