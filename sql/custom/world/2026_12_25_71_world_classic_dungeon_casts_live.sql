-- Classic dungeons: boss and trash casts as on live.
-- Source: EG Link live combat logs (CC BY 4.0, Efficient Games, https://efficient.games), every wowf build to 1.60.1.71619: spells
-- cast and kills per creature. Changed: only the spell ids and how often they come are taken.
-- 1) removes timed casts (most from VMaNGOS spell lists) that live never shows in the kills given (11 kills or more, or where live
--    casts the same spell under another id); out-of-combat, low-health and passive rows are left alone, and so are the casts of
--    creatures with only a few live kills. 2) adds live casts we lacked; their timers are INFERRED from casts a kill, not from live timings.
-- Melee and loot are not touched here.

-- 1) casts live never shows
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=1706 AND `id` IN (4); -- Defias Prisoner: Rend 11977 (91 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=1707 AND `id` IN (3); -- Defias Captive: Rend 11977 (86 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=1711 AND `id` IN (3,4); -- Defias Convict: Rend 11977, Demoralizing Shout 13730 (39 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=1715 AND `id` IN (3); -- Defias Insurgent: Backhand 6253 (56 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=4814 AND `id` IN (2,3,4,5); -- Twilight Elementalist: 13728, 15039, 12548, 11824 (32 kills, 0 casts; its live shocks are rows 100-103)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=4850 AND `id` IN (5); -- Stonevault Cave Lurker: Deadly Poison 3583 (38 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=5228 AND `id` IN (2); -- Saturated Ooze: Slowing Poison 7992 (32 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=7246 AND `id` IN (1); -- Sandfury Shadowhunter: 18395 (139 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=4294 AND `id` IN (5); -- Scarlet Sorcerer: 8364 (79 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=9096 AND `id` IN (3); -- Rage Talon Dragonspawn: Charge 24023 (191 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=9199 AND `id` IN (1); -- Spirestone Enforcer: 15976 (24 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=9264 AND `id` IN (1); -- Firebrand Pyromancer: 15128 (12 kills, 0 casts; live casts 15096)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=8902 AND `id` IN (4); -- Shadowforge Citizen: Fire Blast 13339 (17 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=8933 AND `id` IN (3); -- Cave Creeper: 15656 (18 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=9956 AND `id` IN (2,3); -- Shadowforge Flame Keeper: Hamstring 9080, Strike 11976 (11 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=9717 AND `id` IN (4,5); -- Bloodaxe Summoner: Arcane Missiles 15790 (23 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=10495 AND `id` IN (2); -- Diseased Ghoul: Wandering Plague 3436 (227 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=11551 AND `id` IN (1); -- Necrofiend: Deadly Poison 3583 (62 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=10417 AND `id` IN (4); -- Venom Belcher: Slowing Poison 7992 (90 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=11793 AND `id` IN (1); -- Celebrian Dryad: Slowing Poison 7992 (15 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=11465 AND `id` IN (0); -- Warpwood Stomper: Thrash 3391 as a timed cast (11 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=3977 AND `id` IN (12); -- High Inquisitor Whitemane: Dominate Mind 14515 (14 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=1853 AND `id` IN (5); -- Darkmaster Gandling: Arcane Missiles 15790 (13 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=11519 AND `id` IN (1); -- Bazzalan: Poison 744 (18 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=6243 AND `id` IN (0,1); -- Gelihast: Net 12024 and its threat drop (6 kills, 0 casts; live Net is 6533, row 100)

-- 2) live casts we lacked (casts a kill on live in brackets)
-- Hakkari Sapper: Wing Flap 11019 (0.63), ours was 12882 (19 kills, never cast)
UPDATE `smart_scripts` SET `action_param1`=11019,`comment`='EG live: Hakkari Sapper - Wing Flap' WHERE `source_type`=0 AND `entryorguid`=8336 AND `id`=1 AND `action_param1`=12882;

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (8902,9096,9398,9541,10470,10487,10499,10500,14385,14519) AND `id` IN (100,101,102);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=4814 AND `id`=103;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(4814,0,103,0,0,0,100,0,5000,10000,20000,30000,11,2609,0,2,'EG live: Twilight Elementalist - Shock (0.5), INFERRED timer'),
(9096,0,100,0,0,0,100,0,5000,10000,20000,30000,11,12021,0,2,'EG live: Rage Talon Dragonspawn - Fixate (0.76), INFERRED timer'),
(8902,0,100,0,2,0,100,0,0,50,12000,18000,11,11642,0,1,'EG live: Shadowforge Citizen - Heal on itself under 50% health (0.71, health INFERRED), INFERRED timer'),
(9398,0,100,0,0,0,100,0,3000,6000,15000,20000,11,3631,0,1,'EG live: Twilight''s Hammer Executioner - Battle Fury (1.4), INFERRED timer'),
(9398,0,101,0,0,0,100,0,6000,10000,15000,20000,11,13459,0,2,'EG live: Twilight''s Hammer Executioner - Decimate (1.3), INFERRED timer'),
(9541,0,100,0,0,0,100,0,3000,5000,5000,8000,11,15581,0,2,'EG live: Blackbreath Crony - Sinister Strike (4.4), INFERRED timer'),
(9541,0,101,0,0,0,100,0,6000,9000,12000,16000,11,15583,0,2,'EG live: Blackbreath Crony - Rupture (1.9), INFERRED timer'),
(10470,0,100,0,0,0,100,0,6000,10000,20000,25000,11,12542,0,2,'EG live: Scholomance Neophyte - Fear (0.86), INFERRED timer'),
(10487,0,100,0,0,0,100,0,6000,12000,20000,30000,11,6726,0,5,'EG live: Risen Protector - Silence (0.59), INFERRED timer'),
(10499,0,100,0,0,0,100,0,4000,8000,10000,15000,11,17630,0,5,'EG live: Spectral Researcher - Mana Burn (1.09), INFERRED timer'),
(10500,0,100,0,0,0,100,0,4000,8000,10000,15000,11,17630,0,5,'EG live: Spectral Teacher - Mana Burn (1.2), INFERRED timer'),
(10500,0,101,0,0,0,100,0,8000,14000,25000,30000,11,8994,0,6,'EG live: Spectral Teacher - Banish (0.5), INFERRED timer'),
(14519,0,100,0,0,0,100,0,12000,15000,15000,15000,11,18376,0,2,'EG live: Aspect of Corruption - Corruption (1.33), INFERRED timer'),
(14385,0,100,0,0,0,100,0,3000,6000,15000,20000,11,89,0,2,'EG live: Doomguard Minion - Cripple (1.33), INFERRED timer'),
(14385,0,101,0,0,0,100,0,6000,10000,15000,20000,11,19482,0,1,'EG live: Doomguard Minion - War Stomp (1.25), INFERRED timer'),
(14385,0,102,0,0,0,100,0,8000,12000,15000,20000,11,19474,0,5,'EG live: Doomguard Minion - Rain of Fire (1.17), INFERRED timer');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (9398,14385) AND `AIName`='' AND `ScriptName`='';
-- War Master Voone: Thrash 3391 (1.0) comes from the Thrash aura 3417, which he lacked
INSERT IGNORE INTO `creature_template_addon` (`entry`) VALUES (9237);
UPDATE `creature_template_addon` SET `auras`='3417' WHERE `entry`=9237 AND (`auras` IS NULL OR `auras`='');
