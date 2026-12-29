-- Open-world creatures, vendors and trainers as live Forever (12-25 sweep against the newest live data, builds 71542 and 71619).
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/),
-- EG Link all wowf builds (github.com/JIVESCORP/eg-link-output-wowf): creatures, creature_details, vendors, trainers.
-- Safe to run again.

-- 1) Levels as live (creature_classic_level; levels seen in 10 % or more of the live sightings, 5+ sightings).
DELETE FROM `creature_classic_level` WHERE `entry` IN (14942,259352,257058,267121,263614,5748,3578,13840,268168,249217,249974,260049,260050,260052,260054,266862);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(14942,60,60),   -- Kartra Bloodsnarl: live 60 (27 sightings), ours 61
(259352,38,38),  -- Watcher Cornelius: live 38 (9), ours 39
(257058,42,42),  -- Gobam: live 42 (7), ours 41
(267121,60,60),  -- Yashiro: live 60 (7), ours 61
(263614,40,40),  -- Wounded Soldier: live 40 (7), ours 39
(5748,19,20),    -- Killian Sanatha: live 19-20 (6), ours 18
(3578,15,16),    -- Dalaran Miner: live 15-16 (6), ours 15
(13840,61,62),   -- Warmaster Laggrond: live 61-62 (6, 62 in every build since 71139), ours 61
(268168,57,59),  -- Lisbael Highfeather: live 57-59 (5), ours 56
(249217,56,57),  -- Barkskin Shaman: live 56-57 (5), ours 56
(249974,57,58),  -- Battlescarred Steelbeak: live 57-58 (5), ours 57
(260049,40,40),  -- Sentry Hartley: live 40 (3), ours 39; the four sentries of the post are all 40 live (17 sightings)
(260050,40,40),  -- Sentry Denning: live 40 (4), ours 39
(260052,40,40),  -- Sentry Gant: live 40 (5), ours 41
(260054,40,40),  -- Sentry Shaw: live 40 (5), ours 39
(266862,33,34);  -- Juvenile Paletusk: live 33-34 (54), ours had no row (area level)

-- 2) Juvenile Paletusk: live model 144906 (every build), ours the old boar 6807.
UPDATE `creature_template_model` SET `CreatureDisplayID`=144906 WHERE `CreatureID`=266862 AND `Idx`=0;

-- 3) Health as live: build 71542 lowered the two Deepscar elites in Winterspring (71346 13.0 / 15.0).
UPDATE `creature_template_difficulty` SET `HealthModifier`=9.3 WHERE `Entry`=274257 AND `DifficultyID`=0;  -- Ice Elemental
UPDATE `creature_template_difficulty` SET `HealthModifier`=10.8 WHERE `Entry`=274258 AND `DifficultyID`=0; -- Deepscar Brute

-- 4) Vendors as live.
-- Nelanna Keeneye (Winterspring, Watchers quartermaster): the four Initiate's Signets, new in 71619, for 8 Enchanted Thorium Bar
--    + 1 Azerothian Diamond each (ItemExtendedCost 11688 is exactly that cost).
DELETE FROM `npc_vendor` WHERE `entry`=266861 AND `item` IN (275968,275969,275970,275971) AND `type`=1;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(266861,3,275968,0,0,11688,1,NULL,0,0,0), -- Initiate's Signet of Ferocity
(266861,4,275969,0,0,11688,1,NULL,0,0,0), -- Initiate's Signet of Brilliance
(266861,5,275970,0,0,11688,1,NULL,0,0,0), -- Initiate's Signet of Resolve
(266861,6,275971,0,0,11688,1,NULL,0,0,0); -- Initiate's Signet of Vigilance
-- Winter Veil vendors: the Winter Veil tailoring patterns, 50 silver each (as Khole 13435 in 2026_12_17_30).
DELETE FROM `npc_vendor` WHERE `entry`=13420 AND `item` IN (34261,34262) AND `type`=1;
DELETE FROM `npc_vendor` WHERE `entry`=13433 AND `item` IN (34262,34319) AND `type`=1;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(13420,11,34261,0,0,0,1,NULL,0,0,0), -- Penney Copperpinch: Pattern: Green Winter Clothes
(13420,12,34262,0,0,0,1,NULL,0,0,0), -- Penney Copperpinch: Pattern: Winter Boots
(13433,11,34262,0,0,0,1,NULL,0,0,0), -- Wulmort Jinglepocket: Pattern: Winter Boots
(13433,12,34319,0,0,0,1,NULL,0,0,0); -- Wulmort Jinglepocket: Pattern: Red Winter Clothes

-- 5) Trainers as live: Serge Hinott (Tarren Mill alchemy) teaches Magenta Dye like the other alchemy trainers (15 silver, 120).
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002391 AND `SpellId`=1249631;
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(1002391,1249631,1500,171,120,0,0,0,0,0);
