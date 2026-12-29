-- Creature run and walk speeds as live: the speed of every creature move in the 16 Forever captures of 5-16 Dec 2026 (builds
-- 71309-71427, ON_MONSTER_MOVE path length / move time, moves of 4 yd and 0.6 s or more, snared creatures left out) against
-- creature_template. 290 run and 855 walk speeds were compared; these differ by more than 8 % (10+ moves, 60 %+ at one speed).
-- Live walk 1.67 yd/s (rate 0.66667) is the Desolace centaurs', plainstriders' and others' slow stroll.
UPDATE `creature_template` SET `speed_walk` = 1.2 WHERE `entry` = 478; -- Riverpaw Outrunner: was 1.0, live 32 moves
UPDATE `creature_template` SET `speed_walk` = 1.4 WHERE `entry` = 1811; -- Plaguewing Vulture: was 1.2, live 12 moves
UPDATE `creature_template` SET `speed_walk` = 1.12 WHERE `entry` = 2041; -- Ancient Protector: was 1.0, live 89 moves
UPDATE `creature_template` SET `speed_walk` = 1.6 WHERE `entry` = 2242; -- Syndicate Spy: was 1.0, live 23 moves
UPDATE `creature_template` SET `speed_run` = 1.14286 WHERE `entry` = 2386; -- Southshore Guard: was 1.42857, live 39 moves
UPDATE `creature_template` SET `speed_walk` = 1.0 WHERE `entry` = 2433; -- Helcular's Remains: was 1.68, live 25 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 2956; -- Adult Plainstrider: was 1.0, live 45 moves
UPDATE `creature_template` SET `speed_walk` = 1.4 WHERE `entry` = 2962; -- Windfury Harpy: was 1.0, live 17 moves
UPDATE `creature_template` SET `speed_walk` = 1.0 WHERE `entry` = 3128; -- Kul Tiras Sailor: was 0.92, live 13 moves
UPDATE `creature_template` SET `speed_walk` = 1.0 WHERE `entry` = 4396; -- Mudrock Tortoise: was 1.12, live 76 moves
UPDATE `creature_template` SET `speed_walk` = 1.0 WHERE `entry` = 4398; -- Mudrock Burrower: was 1.47, live 41 moves
UPDATE `creature_template` SET `speed_walk` = 1.0 WHERE `entry` = 4402; -- Muckshell Snapclaw: was 1.19, live 23 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 4654; -- Maraudine Scout: was 1.0, live 498 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 4655; -- Maraudine Wrangler: was 1.0, live 681 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 4656; -- Maraudine Mauler: was 1.0, live 583 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 4657; -- Maraudine Windchaser: was 1.0, live 314 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 4725; -- Crazed Sandstrider: was 1.2, live 74 moves
UPDATE `creature_template` SET `speed_walk` = 1.0 WHERE `entry` = 6127; -- Haldarr Felsworn: was 1.1, live 46 moves
UPDATE `creature_template` SET `speed_run` = 1.0 WHERE `entry` = 7156; -- Deadwood Den Watcher: was 1.14286, live 10 moves
UPDATE `creature_template` SET `speed_walk` = 1.0 WHERE `entry` = 8096; -- Westfall Brigade Guard: was 1.14, live 84 moves
UPDATE `creature_template` SET `speed_walk` = 1.0 WHERE `entry` = 10988; -- Kodo Spirit: was 1.89, live 20 moves
UPDATE `creature_template` SET `speed_run` = 1.0 WHERE `entry` = 11553; -- Timbermaw Woodbender: was 1.14286, live 57 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 11553; -- Timbermaw Woodbender: was 1.0, live 15 moves
UPDATE `creature_template` SET `speed_run` = 1.0 WHERE `entry` = 11558; -- Kernda: was 1.14286, live 10 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 11559; -- Outcast Necromancer: was 1.0, live 258 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 11560; -- Centaur Spectre: was 1.47, live 40 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 11685; -- Maraudine Priest: was 1.0, live 218 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 11686; -- Ghostly Raider: was 1.0, live 52 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 11687; -- Ghostly Marauder: was 1.0, live 73 moves
UPDATE `creature_template` SET `speed_run` = 1.42857 WHERE `entry` = 253272; -- Magram Necromancer: was 1.14286, live 77 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 253272; -- Magram Necromancer: was 1.0, live 149 moves
UPDATE `creature_template` SET `speed_run` = 1.0 WHERE `entry` = 253394; -- Corpsefeeder: was 1.14286, live 13 moves
UPDATE `creature_template` SET `speed_run` = 1.14286 WHERE `entry` = 253524; -- Bristleback Nomad: was 0.85714, live 37 moves
UPDATE `creature_template` SET `speed_run` = 1.14286 WHERE `entry` = 253526; -- Bristleback Skullcrusher: was 0.85714, live 32 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 254283; -- Outcast Scout: was 1.0, live 15 moves
UPDATE `creature_template` SET `speed_walk` = 1.2 WHERE `entry` = 255769; -- Redridge Brute: was 1.0, live 49 moves
UPDATE `creature_template` SET `speed_run` = 1.0 WHERE `entry` = 258964; -- Nar'gurk: was 1.14286, live 14 moves
UPDATE `creature_template` SET `speed_walk` = 1.6 WHERE `entry` = 260325; -- Shadetooth: was 1.0, live 15 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 260808; -- Highland Horror: was 1.0, live 40 moves
UPDATE `creature_template` SET `speed_walk` = 0.66667 WHERE `entry` = 263348; -- Roving Tallstrider: was 1.0, live 90 moves
UPDATE `creature_template` SET `speed_run` = 1.38571 WHERE `entry` = 269863; -- Stormwind Crier: was 1.14286, live 422 moves
UPDATE `creature_template` SET `speed_run` = 0.85714 WHERE `entry` = 271486; -- Wendigo Shaman: was 1.14286, live 18 moves
UPDATE `creature_template` SET `speed_run` = 0.85714 WHERE `entry` = 271530; -- Elder Wendigo: was 1.0, live 102 moves
UPDATE `creature_template` SET `speed_run` = 0.85714 WHERE `entry` = 271587; -- Frosthowl: was 1.14286, live 19 moves
UPDATE `creature_template` SET `speed_run` = 1.14286 WHERE `entry` = 276003; -- Minor Ice Elemental: was 1.0, live 82 moves
UPDATE `creature_template` SET `speed_walk` = 1.55556 WHERE `entry` = 276003; -- Minor Ice Elemental: was 1.0, live 248 moves
