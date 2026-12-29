-- Upper Blackrock Spire creatures carry live health (WoW Forever hotfix of 17 November 2026: "enemy health and damage corrected to
-- intended, higher levels"). Live max health (EG Link combat logs, clients 71139-71427, data from Efficient Games, CC BY 4.0) is exactly
-- 1.5x ours for these 27 entries at every level seen, while their live health modifier equals our vanilla multiplier and the Lower
-- Blackrock Spire mobs, UBRS event summons (Summoned Blackhand Veteran/Dreadweaver, Spectral Assassin) and Goraluk Anvilcrack match
-- at 1.0. So the raise is per creature, not per map: their multipliers go up by half. Drakkisath 173574 live = 4629 x 25 x 1.5.
-- Re-runnable: each row changes only while it still holds the old value.
UPDATE `creature_classic_stats` SET `health_multiplier` = 7.5 WHERE `entry` = 9096 AND ABS(`health_multiplier` - 5) < 0.001; -- Rage Talon Dragonspawn
UPDATE `creature_classic_stats` SET `health_multiplier` = 12 WHERE `entry` = 9816 AND ABS(`health_multiplier` - 8) < 0.001; -- Pyroguard Emberseer
UPDATE `creature_classic_stats` SET `health_multiplier` = 4.5 WHERE `entry` = 9817 AND ABS(`health_multiplier` - 3) < 0.001; -- Blackhand Dreadweaver
UPDATE `creature_classic_stats` SET `health_multiplier` = 4.5 WHERE `entry` = 9818 AND ABS(`health_multiplier` - 3) < 0.001; -- Blackhand Summoner
UPDATE `creature_classic_stats` SET `health_multiplier` = 4.5 WHERE `entry` = 9819 AND ABS(`health_multiplier` - 3) < 0.001; -- Blackhand Veteran
UPDATE `creature_classic_stats` SET `health_multiplier` = 4.5 WHERE `entry` = 10083 AND ABS(`health_multiplier` - 3) < 0.001; -- Rage Talon Flamescale
UPDATE `creature_classic_stats` SET `health_multiplier` = 1.5 WHERE `entry` = 10161 AND ABS(`health_multiplier` - 1) < 0.001; -- Rookery Whelp
UPDATE `creature_classic_stats` SET `health_multiplier` = 5.25 WHERE `entry` = 10258 AND ABS(`health_multiplier` - 3.5) < 0.001; -- Rookery Guardian
UPDATE `creature_classic_stats` SET `health_multiplier` = 12 WHERE `entry` = 10264 AND ABS(`health_multiplier` - 8) < 0.001; -- Solakar Flamewreath
UPDATE `creature_classic_stats` SET `health_multiplier` = 3.75 WHERE `entry` = 10316 AND ABS(`health_multiplier` - 2.5) < 0.001; -- Blackhand Incarcerator
UPDATE `creature_classic_stats` SET `health_multiplier` = 7.5 WHERE `entry` = 10317 AND ABS(`health_multiplier` - 5) < 0.001; -- Blackhand Elite
UPDATE `creature_classic_stats` SET `health_multiplier` = 7.5 WHERE `entry` = 10318 AND ABS(`health_multiplier` - 5) < 0.001; -- Blackhand Assassin
UPDATE `creature_classic_stats` SET `health_multiplier` = 6 WHERE `entry` = 10319 AND ABS(`health_multiplier` - 4) < 0.001; -- Blackhand Iron Guard
UPDATE `creature_classic_stats` SET `health_multiplier` = 15 WHERE `entry` = 10339 AND ABS(`health_multiplier` - 10) < 0.001; -- Gyth
UPDATE `creature_classic_stats` SET `health_multiplier` = 37.5 WHERE `entry` = 10363 AND ABS(`health_multiplier` - 25) < 0.001; -- General Drakkisath
UPDATE `creature_classic_stats` SET `health_multiplier` = 9 WHERE `entry` = 10366 AND ABS(`health_multiplier` - 6) < 0.001; -- Rage Talon Dragon Guard
UPDATE `creature_classic_stats` SET `health_multiplier` = 9 WHERE `entry` = 10371 AND ABS(`health_multiplier` - 6) < 0.001; -- Rage Talon Captain
UPDATE `creature_classic_stats` SET `health_multiplier` = 9 WHERE `entry` = 10372 AND ABS(`health_multiplier` - 6) < 0.001; -- Rage Talon Fire Tongue
UPDATE `creature_classic_stats` SET `health_multiplier` = 15 WHERE `entry` = 10429 AND ABS(`health_multiplier` - 10) < 0.001; -- Warchief Rend Blackhand
UPDATE `creature_classic_stats` SET `health_multiplier` = 37.5 WHERE `entry` = 10430 AND ABS(`health_multiplier` - 25) < 0.001; -- The Beast
UPDATE `creature_classic_stats` SET `health_multiplier` = 2.25 WHERE `entry` = 10442 AND ABS(`health_multiplier` - 1.5) < 0.001; -- Chromatic Whelp
UPDATE `creature_classic_stats` SET `health_multiplier` = 7.5 WHERE `entry` = 10447 AND ABS(`health_multiplier` - 5) < 0.001; -- Chromatic Dragonspawn
UPDATE `creature_classic_stats` SET `health_multiplier` = 4.5 WHERE `entry` = 10509 AND ABS(`health_multiplier` - 3) < 0.001; -- Jed Runewatcher
UPDATE `creature_classic_stats` SET `health_multiplier` = 4.5 WHERE `entry` = 10683 AND ABS(`health_multiplier` - 3) < 0.001; -- Rookery Hatcher
UPDATE `creature_classic_stats` SET `health_multiplier` = 4.5 WHERE `entry` = 10742 AND ABS(`health_multiplier` - 3) < 0.001; -- Blackhand Dragon Handler
UPDATE `creature_classic_stats` SET `health_multiplier` = 12 WHERE `entry` = 10814 AND ABS(`health_multiplier` - 8) < 0.001; -- Chromatic Elite Guard
UPDATE `creature_classic_stats` SET `health_multiplier` = 67.5 WHERE `entry` = 16042 AND ABS(`health_multiplier` - 45) < 0.001; -- Lord Valthalak

-- Lord Valthalak is an elite on live (hotfix of 10 December 2026: Rend, Emberseer and Valthalak classified as Elite; EG creature cache
-- classification 1). Rend and Emberseer moved in 2026_12_26_64.
UPDATE `creature_template` SET `Classification` = 1 WHERE `entry` = 16042 AND `Classification` = 3;

-- Shaper's Terrace: Nanaya and Bolt have live health modifiers 17 and 13 (EG creature cache and combat logs, client 71542: 78693 and
-- 60177 at level 62, the same 4629 base as Snowtalon and Vitrix at 13).
UPDATE `creature_template_difficulty` SET `HealthModifier` = 17 WHERE `Entry` = 261809 AND `DifficultyID` = 0 AND `HealthModifier` = 16;
UPDATE `creature_template_difficulty` SET `HealthModifier` = 13 WHERE `Entry` = 262081 AND `DifficultyID` = 0 AND `HealthModifier` = 12;
