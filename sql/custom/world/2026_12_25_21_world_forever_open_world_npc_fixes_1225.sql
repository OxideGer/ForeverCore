-- Open-world NPC fixes from player reports (BUGS rows 970, 973) and the missing Deepscar Yetis outside Barrow Deeps. Safe to run again.

-- 1) Row 970 (VempirE, Freewind Post, Portuguese client): translated creature and object names still carry the
--    "[Deprecated for 4.x]" tag of their Cataclysm-era source (ptBR, esES, esMX, itIT, zhTW, some deDE/frFR/koKR/zhCN).
--    Strip the tag and keep the name; English names never had it.
UPDATE `creature_template_locale` SET `Name` = TRIM(REGEXP_REPLACE(`Name`, '^\\[[^]]*4\\.x[^]]*\\] ?|[[:space:]]?\\([^)]*4\\.x[^)]*\\)$|（[^）]*4\\.x[^）]*）$', ''))
 WHERE `Name` REGEXP '^\\[[^]]*4\\.x[^]]*\\]|\\([^)]*4\\.x[^)]*\\)$|（[^）]*4\\.x[^）]*）$';
UPDATE `gameobject_template_locale` SET `name` = TRIM(REGEXP_REPLACE(`name`, '^\\[[^]]*4\\.x[^]]*\\] ?|[[:space:]]?\\([^)]*4\\.x[^)]*\\)$|（[^）]*4\\.x[^）]*）$', ''))
 WHERE `name` REGEXP '^\\[[^]]*4\\.x[^]]*\\]|\\([^)]*4\\.x[^)]*\\)$|（[^）]*4\\.x[^）]*）$';

-- 2) Row 973 (TERAN): Booty Bay and Stromgarde NPCs in the water or on a wall.
--    Captain Aransas: Russian name (Wowhead ru, classic): "Капитан Аранзас".
DELETE FROM `creature_template_locale` WHERE `entry`=218229 AND `locale`='ruRU';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`NameAlt`,`Title`,`TitleAlt`,`VerifiedBuild`) VALUES (218229,'ruRU','Капитан Аранзас',NULL,NULL,NULL,0);
--    Anastasia Miller (rogue quests 96784/96786, Stromgarde): z 86.49 is the top of the wall; the ground under her is 80.82 (PC heights 12-25).
UPDATE `creature` SET `position_z`=80.82 WHERE `guid`=920010034 AND `id`=266847;

--    Captain Aransas: our spot (-14424.6 466) is over open water, so he dropped to the sea floor (-16.3). Live players talk to him at
--    -14431.8 452.7, where the lowest walkway is at 3.69 (the Bruiser and Old Man Heming stand on it); upper walkway 15.37.
UPDATE `creature` SET `position_x`=-14431.8, `position_y`=452.7, `position_z`=3.69 WHERE `guid`=47610005 AND `id`=218229;
--    Dudd Fizzlescroll: 20.51 is no walkable floor (the ground there has only 27.63, 22.72 and the water floor -1.76), so he fell
--    into the water; his live x/y has the walkway at 22.72.
UPDATE `creature` SET `position_z`=22.72 WHERE `guid`=26087300 AND `id`=260873;

-- 3) NPCs far from where live players talk to them (EG Link npcs.json, the player's spot when the window opened).
--    Sergeant Ulka (Dustwallow, Kor'kron Elite): 265 yd off; live -2697.5 -4665.9 in 3 builds, surface 10.16 there (our 12-11 spot was a guess).
UPDATE `creature` SET `position_x`=-2697.5, `position_y`=-4665.9, `position_z`=10.16 WHERE `guid`=48120200 AND `id`=260383;
--    Karana (Swamp of Sorrows, the Draenei camp): 45 yd off; live -10120.0 -2834.4 (2 sightings), ground 21.99.
UPDATE `creature` SET `position_y`=-2834.4, `position_z`=21.99 WHERE `guid`=920006039 AND `id`=254775;


-- 4) Deepscar Yeti 274259 (Winterspring, outside Barrow Deeps): on live since 71346 next to the Ice Elemental 274257 and the
--    Deepscar Brute 274258 we already have; level 62 elite, model 6767 at scale 2, health x7.9 (creature_details 71542/71619),
--    casts Smash and Knock Away (combat logs), 3 spawns (combat log). Template copied from the Brute 274258.
--    Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0, EG Link (github.com/JIVESCORP/eg-link-output-wowf).
DELETE FROM `creature_template` WHERE `entry`=274259;
CREATE TEMPORARY TABLE `tmp_owc1225c` AS SELECT * FROM `creature_template` WHERE `entry`=274258;
UPDATE `tmp_owc1225c` SET `entry`=274259, `name`='Deepscar Yeti';
INSERT INTO `creature_template` SELECT * FROM `tmp_owc1225c`;
DROP TEMPORARY TABLE `tmp_owc1225c`;
DELETE FROM `creature_template_difficulty` WHERE `Entry`=274259;
CREATE TEMPORARY TABLE `tmp_owc1225c` AS SELECT * FROM `creature_template_difficulty` WHERE `Entry`=274258;
UPDATE `tmp_owc1225c` SET `Entry`=274259, `HealthModifier`=7.9;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_owc1225c`;
DROP TEMPORARY TABLE `tmp_owc1225c`;
DELETE FROM `creature_template_model` WHERE `CreatureID`=274259;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (274259,0,6767,2,1,0);
DELETE FROM `creature_classic_level` WHERE `entry`=274259;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (274259,62,62);
-- Melee: live 1082-1419 before armor at level 62 (37 hits, build 71619), divided by 1.2 for the 1 December outdoor +20 % our core adds.
DELETE FROM `creature_classic_melee` WHERE `entry`=274259;
INSERT INTO `creature_classic_melee` (`entry`,`dmg_min`,`dmg_max`,`attack_ms`,`ranged_attack_ms`) VALUES (274259,901.67,1182.50,0,0);
-- Spells: the same Smash / Knock Away timers as the raid's Deepscar Yeti 266590 (raids thread, from live casts per kill).
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (274258,274259);
DELETE FROM `smart_scripts` WHERE `entryorguid`=274259 AND `source_type`=0;
CREATE TEMPORARY TABLE `tmp_owc1225c` AS SELECT * FROM `smart_scripts` WHERE `entryorguid`=266590 AND `source_type`=0;
UPDATE `tmp_owc1225c` SET `entryorguid`=274259;
INSERT INTO `smart_scripts` SELECT * FROM `tmp_owc1225c`;
DROP TEMPORARY TABLE `tmp_owc1225c`;
-- The outdoor Deepscar Brute casts War Stomp and Cleave on live too (71619 combat log): the raid Brute 266598's timers.
DELETE FROM `smart_scripts` WHERE `entryorguid`=274258 AND `source_type`=0;
CREATE TEMPORARY TABLE `tmp_owc1225c` AS SELECT * FROM `smart_scripts` WHERE `entryorguid`=266598 AND `source_type`=0;
UPDATE `tmp_owc1225c` SET `entryorguid`=274258;
INSERT INTO `smart_scripts` SELECT * FROM `tmp_owc1225c`;
DROP TEMPORARY TABLE `tmp_owc1225c`;

--    Spots: creature combat-log spots 6069.5 -3830.95 / 6075.32 -3817.9 (71619) and two player spots where Yetis died
--    (6011.9 -3895.1, 6246.2 -3777.6). Heights INFERRED from the ground surfaces there: the cave floor that runs on from the portal
--    (693.8) at 690-697, sloping down to ~672 in the west; the upper surfaces are the mountain top over the cave.
DELETE FROM `creature` WHERE `guid` BETWEEN 27425900 AND 27425902 AND `id`=274259;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(27425900,274259,1,0,0,'0',0,0,0,-1,0,0,6072.4,-3824.4,690.23,0,600,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(27425901,274259,1,0,0,'0',0,0,0,-1,0,0,6011.9,-3895.1,672.83,0,600,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(27425902,274259,1,0,0,'0',0,0,0,-1,0,0,6246.2,-3777.6,694.19,0,600,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);
--    Our Ice Elemental and Deepscar Brute (2026_11_05_99) stand on the mountain top (841.49 / 884.00) over the cave they live in
--    on live (EG uiMap 1452 Barrow Deeps outside): down to the cave floor under the same x/y (686.46 / 696.07, INFERRED as above).
UPDATE `creature` SET `position_z`=686.46 WHERE `guid`=27425700 AND `id`=274257;
UPDATE `creature` SET `position_z`=696.07 WHERE `guid`=27425800 AND `id`=274258;

-- 5) owc-1225a gave Juvenile Paletusk 266862 its live display 144906 (EG creature_details 71619; CreatureDisplayInfo has it,
--    same model file 66 as 6807 at scale 0.5 instead of 0.75), but creature_model_info had no row, which dev logged at startup.
--    Bounds = 6807's times 0.5/0.75.
DELETE FROM `creature_model_info` WHERE `DisplayID`=144906;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES (144906,0.306168,0.557823,0,0);
