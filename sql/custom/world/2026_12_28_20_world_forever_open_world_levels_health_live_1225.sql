-- Open-world creatures as live, part 4 (12-25): level ranges and health of ordinary creatures. Safe to run again.

-- Ordinary open-world creatures' level ranges as live (EG Link creatures, every client build up to 71619, levels of every
-- sighting; data from Efficient Games (https://efficient.games), licensed under CC BY 4.0). Only creatures seen 37+ times
-- whose live range sits inside ours with a level ours rolls that live never shows.
UPDATE `creature_classic_level` SET `level_min`=42, `level_max`=43 WHERE `entry`=1563 AND `level_min`=41 AND `level_max`=43; -- Bloodsail Swashbuckler 41-43, live 42:41 43:44
UPDATE `creature_classic_level` SET `level_min`=42, `level_max`=43 WHERE `entry`=1564 AND `level_min`=41 AND `level_max`=43; -- Bloodsail Warlock 41-43, live 42:68 43:49
UPDATE `creature_classic_level` SET `level_min`=44, `level_max`=45 WHERE `entry`=1565 AND `level_min`=43 AND `level_max`=45; -- Bloodsail Sea Dog 43-45, live 44:30 45:27
UPDATE `creature_classic_level` SET `level_min`=10, `level_max`=11 WHERE `entry`=2070 AND `level_min`=10 AND `level_max`=17; -- Moonstalker Runt 10-17, live 10:59 11:49 16:2 17:1
UPDATE `creature_classic_level` SET `level_min`=43, `level_max`=44 WHERE `entry`=4506 AND `level_min`=42 AND `level_max`=44; -- Bloodsail Swabby 42-44, live 43:20 44:26
UPDATE `creature_classic_level` SET `level_min`=1, `level_max`=1 WHERE `entry`=5403 AND `level_min`=1 AND `level_max`=2; -- White Stallion 1-2, live 1:37
UPDATE `creature_classic_level` SET `level_min`=57, `level_max`=58 WHERE `entry`=228610 AND `level_min`=57 AND `level_max`=59; -- Blackrock Bootlegger 57-59, live 57:25 58:16
UPDATE `creature_classic_level` SET `level_min`=58, `level_max`=59 WHERE `entry`=249490 AND `level_min`=57 AND `level_max`=59; -- Wildbreath Chimaerok 57-59, live 58:25 59:23
UPDATE `creature_classic_level` SET `level_min`=10, `level_max`=11 WHERE `entry`=259433 AND `level_min`=8 AND `level_max`=11; -- Tarnished Zealot 8-11, live 10:34 11:34
UPDATE `creature_classic_level` SET `level_min`=10, `level_max`=11 WHERE `entry`=259434 AND `level_min`=8 AND `level_max`=11; -- Tarnished Drudge 8-11, live 10:19 11:28
UPDATE `creature_classic_level` SET `level_min`=10, `level_max`=12 WHERE `entry`=260428 AND `level_min`=9 AND `level_max`=12; -- Shadowvale Lurcher 9-12, live 10:63 11:52 12:74
UPDATE `creature_classic_level` SET `level_min`=11, `level_max`=12 WHERE `entry`=260431 AND `level_min`=8 AND `level_max`=12; -- Shadowvale Lurcher 8-12, live 11:32 12:31
UPDATE `creature_classic_level` SET `level_min`=16, `level_max`=17 WHERE `entry`=261368 AND `level_min`=16 AND `level_max`=18; -- Kul Tiras Marine 16-18, live 16:29 17:41

-- Health as live: live health = the Forever health curve x the creature's live health modifier (Creature.cpp), and these
-- open-world creatures' live modifiers (EG Link creature_details hpMultiplier, builds 71346-71619; confirmed by the max
-- health in the 1-16 Dec captures for 13 of them) differ from their VMaNGOS health multiplier: mostly town and outpost
-- guards (Stormwind, Orgrimmar, Ironforge, Darnassus x3, outposts x2), Duskwood watchers, Argent medics.
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=3 WHERE `entry`=68; -- Stormwind City Guard: ours 2, live 3 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=494; -- Watcher Bukouris: ours 1.15, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=495; -- Watcher Keefer: ours 1.15, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=826; -- Watcher Jan: ours 1.15, live 2 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=827; -- Watcher Mocarski: ours 1.15, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=866; -- Stonard Grunt: ours 1.3, live 2 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=885; -- Watcher Keller: ours 1.15, live 2 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=886; -- Watcher Hartin: ours 1.15, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=999; -- Watcher Royce: ours 1.15, live 2 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=0.85 WHERE `entry`=1166; -- Stonesplinter Seer: ours 1, live 0.85 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=2386; -- Southshore Guard: ours 1.25, live 2 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=3 WHERE `entry`=2614; -- Argent Medic: ours 1.1, live 3
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=2621; -- Hammerfall Guardian: ours 1.25, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=3 WHERE `entry`=3296; -- Orgrimmar Grunt: ours 2, live 3 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=3 WHERE `entry`=4262; -- Darnassus Sentinel: ours 2, live 3 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=5385; -- Watcher Mahar Ba: ours 1.2, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=5546; -- Grunt Zuul: ours 1.3, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=5547; -- Grunt Tharlak: ours 1.3, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=3 WHERE `entry`=5595; -- Ironforge Guard: ours 2, live 3 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=5997; -- Nethergarde Engineer: ours 1.25, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=5998; -- Nethergarde Foreman: ours 1.25, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=5999; -- Nethergarde Soldier: ours 1.25, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=6000; -- Nethergarde Cleric: ours 1.3, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=6001; -- Nethergarde Analyst: ours 1.3, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=6002; -- Nethergarde Riftwatcher: ours 1.3, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=6087; -- Astranaar Sentinel: ours 1.15, live 2 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=7865; -- Wildhammer Sentry: ours 1.3, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=8310; -- Watcher Wollpert: ours 1.15, live 2 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=1.5 WHERE `entry`=8408; -- Warlord Krellian: ours 1.3, live 1.5 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=1.1 WHERE `entry`=11561; -- Undead Ravager: ours 1.15, live 1.1 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=11822; -- Moonglade Warden: ours 1.3, live 2 (captures agree)
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=12160; -- Shadowglen Sentinel: ours 1.3, live 2
UPDATE `creature_classic_stats` SET `health_multiplier_forever`=2 WHERE `entry`=14730; -- Revantusk Watcher: ours 1.3, live 2
