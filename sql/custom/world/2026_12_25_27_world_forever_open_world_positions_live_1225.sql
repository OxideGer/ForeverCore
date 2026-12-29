-- Stormwind Criers after End of the Dark Horde 97883, as on live (BUGS-ALL row 950).
-- Source: 35 live sessions of 1-16 Dec 2026 (ruRU client, builds 71139/71309/71346): 61 sightings of a crier standing
-- next to Major Mattingly at the Stormwind gate (17 spawns in 15 sessions), and short-lived criers that ride into
-- Goldshire (12 rides), Lakeshire (9) and Ironforge (13): each one yells "Hear me!", rides to the town square, casts
-- Might of Stormwind 460939 about 2.5 s after it stops, waits about 7 s, rides back to where it appeared and is gone.
-- Since build 71309 the crier at the gate says the two Rend lines and Mattingly no longer casts himself.
-- Ours had: one crier standing still forever on the Westfall road (guid 46130022, a ride seen on live 11-22),
-- three criers that only stood where they appeared for 30 s, no Ironforge crier and nobody at the gate.
-- English yells: warcraft.wiki.gg Stormwind Crier quotes; Russian = live's lines word for word. The gate line's
-- English opening "Hear me, citizens of Stormwind!" is INFERRED from the Russian. No live data covers Westfall:
-- its ride runs from the 11-22 live spot to our Sentinel Hill stop (INFERRED).
-- Guids and path ids from block 48204000-48204999. Safe to run again.

-- the standing crier on the Westfall road goes; Westfall gets a riding crier like the other towns
DELETE FROM `creature_addon` WHERE `guid` = 46130022;
DELETE FROM `creature` WHERE `guid` = 46130022;

-- the crier at the Stormwind gate, next to Major Mattingly
DELETE FROM `creature_addon` WHERE `guid` = 48204000;
DELETE FROM `creature` WHERE `guid` = 48204000;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`,
  `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `ScriptName`, `VerifiedBuild`) VALUES
(48204000, 269863, 0, 1519, 0, '0', 0, 0, 0, -1, 0, 0, -8987.84, 548.32, 94.18, 0.623, 120, 0, 0, NULL, 0, '', 71346);

-- yells (Language 0 as live)
DELETE FROM `creature_text` WHERE `CreatureID` = 269863;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(269863, 0, 0, 'Hear me! I bring news from beyond our borders!', 14, 0, 100, 0, 0, 0, 0, 0, 0, 'Stormwind Crier - riding crier appears (live)'),
(269863, 1, 0, 'Remember this day, for great heroes of the Alliance have slain Rend Blackhand, cruel warchief of Blackrock''s Dark Horde!', 14, 0, 100, 0, 0, 0, 0, 0, 0, 'Stormwind Crier - Ironforge stop (live)'),
(269863, 2, 0, 'Bask in the glory of your King, and carry his blessing forth to all who threaten the shining city of Stormwind!', 14, 0, 100, 0, 0, 0, 0, 0, 0, 'Stormwind Crier - blessing (live)'),
(269863, 3, 0, 'Hear me, citizens of Stormwind! Remember this day, for great heroes of the Alliance have slain Rend Blackhand, cruel warchief of Blackrock''s Dark Horde!', 14, 0, 100, 0, 0, 0, 0, 0, 0, 'Stormwind Crier - gate crier (live, English opening INFERRED)');
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 269863;
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES
(269863, 0, 0, 'ruRU', 'Слушайте все! Я несу вести из других земель!'),
(269863, 1, 0, 'ruRU', 'Запомните этот день, ибо сегодня великие герои Альянса сразили Ренда Чернорука, жестокого вождя Темной Орды из клана Черной Горы!'),
(269863, 2, 0, 'ruRU', 'Да осенит вас слава нашего короля! Несите его благословение всем, кто угрожает светлому Штормграду!'),
(269863, 3, 0, 'ruRU', 'Услышьте меня, жители Штормграда! Запомните этот день, ибо сегодня великие герои Альянса сразили Ренда Чернорука, жестокого вождя Темной Орды из клана Черной Горы!');

-- the four rides (one way out, a wait at the stop, the same way back), speeds as measured on live
DELETE FROM `waypoint_path_node` WHERE `PathId` BETWEEN 48204001 AND 48204004;
DELETE FROM `waypoint_path` WHERE `PathId` BETWEEN 48204001 AND 48204004;
INSERT INTO `waypoint_path` (`PathId`, `MoveType`, `Flags`, `Velocity`, `Comment`) VALUES
(48204001, 1, 0, 9.6, 'Stormwind Crier ride, Goldshire (live)'),
(48204002, 1, 0, 8.0, 'Stormwind Crier ride, Lakeshire (live)'),
(48204003, 1, 0, 9.2, 'Stormwind Crier ride, Ironforge (live)'),
(48204004, 1, 0, 8.0, 'Stormwind Crier ride, Sentinel Hill (live, INFERRED)');
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(48204001, 1, -9442.70, 69.00, 56.10, NULL, 6900),
(48204001, 2, -9397.30, 99.60, 58.80, NULL, 0),
(48204002, 1, -9270.90, -2240.85, 63.95, NULL, 6800),
(48204002, 2, -9417.20, -2275.10, 67.90, NULL, 0),
(48204003, 1, -4991.54, -872.82, 496.99, NULL, 0),
(48204003, 2, -4985.10, -880.38, 501.07, NULL, 0),
(48204003, 3, -4987.25, -895.47, 501.77, NULL, 0),
(48204003, 4, -4993.40, -903.87, 501.79, NULL, 0),
(48204003, 5, -5000.82, -910.32, 501.79, NULL, 0),
(48204003, 6, -5008.47, -916.65, 501.79, NULL, 0),
(48204003, 7, -5013.25, -929.99, 501.79, NULL, 0),
(48204003, 8, -5009.60, -938.31, 501.79, NULL, 0),
(48204003, 9, -4997.92, -952.32, 501.79, NULL, 0),
(48204003, 10, -4989.73, -958.64, 501.79, NULL, 0),
(48204003, 11, -4982.73, -963.83, 501.79, NULL, 0),
(48204003, 12, -4976.06, -968.69, 502.86, NULL, 0),
(48204003, 13, -4966.97, -974.90, 502.90, NULL, 0),
(48204003, 14, -4954.45, -977.57, 501.58, NULL, 7300),
(48204003, 15, -4971.36, -971.99, 503.30, NULL, 0),
(48204003, 16, -4982.77, -963.74, 501.79, NULL, 0),
(48204003, 17, -4989.73, -958.66, 501.79, NULL, 0),
(48204003, 18, -4997.99, -952.24, 501.79, NULL, 0),
(48204003, 19, -5009.55, -938.40, 501.79, NULL, 0),
(48204003, 20, -5013.24, -929.92, 501.79, NULL, 0),
(48204003, 21, -5012.63, -923.87, 501.79, NULL, 0),
(48204003, 22, -5000.80, -910.27, 501.79, NULL, 0),
(48204003, 23, -4993.49, -903.87, 501.79, NULL, 0),
(48204003, 24, -4987.53, -895.66, 501.79, NULL, 0),
(48204003, 25, -4982.48, -887.74, 501.79, NULL, 0),
(48204003, 26, -4987.36, -877.82, 498.38, NULL, 0),
(48204003, 27, -4991.62, -872.76, 496.99, NULL, 0),
(48204003, 28, -5001.58, -860.49, 497.19, NULL, 0),
(48204003, 29, -5003.92, -857.64, 497.19, NULL, 0),
(48204004, 1, -10631.30, 1039.50, 34.30, NULL, 7000),
(48204004, 2, -10586.85, 986.92, 37.39, NULL, 0);

-- Mattingly: row 2 (his own cast) becomes the word to the gate crier; rows 3-5 summon at the live start points and
-- send each crier on its ride (stored target 1); new rows 9/10 for Ironforge. Rows 0/1 (VMaNGOS) stay.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 14394 AND `source_type` = 0 AND `id` IN (2, 3, 4, 5, 6, 7, 8, 9, 10);
DELETE FROM `smart_scripts` WHERE (`entryorguid` = 269863 AND `source_type` = 0) OR (`entryorguid` IN (26986300, 48204010, 48204011, 48204012) AND `source_type` = 9);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(14394, 0, 2, 0, '', 20, 0, 100, 0, 97883, 0, 0, 0, 0, '', 45, 2, 1, 0, 0, 0, 0, 0, '', 19, 269863, 30, 0, 0, '', 0, 0, 0, 0, 'Major Mattingly - On quest 97883 rewarded - Tell the gate crier (live: the crier yells and casts Might of Stormwind)'),
(14394, 0, 3, 6, '', 20, 0, 100, 0, 97883, 0, 0, 0, 0, '', 12, 269863, 3, 120000, 1, 0, 0, 0, '', 8, 0, 0, 0, 0, '', -9397.45, 99.75, 58.85, 3.69, 'Major Mattingly - On quest 97883 rewarded - Summon Stormwind Crier at Goldshire (live)'),
(14394, 0, 6, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 45, 1, 1, 0, 0, 0, 0, 0, '', 12, 1, 0, 0, 0, '', 0, 0, 0, 0, 'Major Mattingly - Linked - Send the Goldshire crier on its ride'),
(14394, 0, 4, 7, '', 20, 0, 100, 0, 97883, 0, 0, 0, 0, '', 12, 269863, 3, 120000, 1, 0, 0, 0, '', 8, 0, 0, 0, 0, '', -9417.29, -2275.18, 68.01, 6.21, 'Major Mattingly - On quest 97883 rewarded - Summon Stormwind Crier at Lakeshire (live)'),
(14394, 0, 7, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 45, 1, 2, 0, 0, 0, 0, 0, '', 12, 1, 0, 0, 0, '', 0, 0, 0, 0, 'Major Mattingly - Linked - Send the Lakeshire crier on its ride'),
(14394, 0, 5, 8, '', 20, 0, 100, 0, 97883, 0, 0, 0, 0, '', 12, 269863, 3, 120000, 1, 0, 0, 0, '', 8, 0, 0, 0, 0, '', -10586.85, 986.92, 37.39, 2.27, 'Major Mattingly - On quest 97883 rewarded - Summon Stormwind Crier at Sentinel Hill (live)'),
(14394, 0, 8, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 45, 1, 4, 0, 0, 0, 0, 0, '', 12, 1, 0, 0, 0, '', 0, 0, 0, 0, 'Major Mattingly - Linked - Send the Sentinel Hill crier on its ride'),
(14394, 0, 9, 10, '', 20, 0, 100, 0, 97883, 0, 0, 0, 0, '', 12, 269863, 3, 120000, 1, 0, 0, 0, '', 8, 0, 0, 0, 0, '', -5003.8, -857.82, 497.15, 5.41, 'Major Mattingly - On quest 97883 rewarded - Summon Stormwind Crier at Ironforge (live)'),
(14394, 0, 10, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 45, 1, 3, 0, 0, 0, 0, 0, '', 12, 1, 0, 0, 0, '', 0, 0, 0, 0, 'Major Mattingly - Linked - Send the Ironforge crier on its ride'),
(269863, 0, 0, 0, '', 54, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On just summoned - Yell (live)'),
(269863, 0, 1, 0, '', 38, 0, 100, 0, 1, 1, 0, 0, 0, '', 53, 1, 48204001, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On data 1 = 1 - Ride to Goldshire (live)'),
(269863, 0, 2, 0, '', 38, 0, 100, 0, 1, 2, 0, 0, 0, '', 53, 1, 48204002, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On data 1 = 2 - Ride to Lakeshire (live)'),
(269863, 0, 3, 0, '', 38, 0, 100, 0, 1, 3, 0, 0, 0, '', 53, 1, 48204003, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On data 1 = 3 - Ride to Ironforge (live)'),
(269863, 0, 4, 0, '', 38, 0, 100, 0, 1, 4, 0, 0, 0, '', 53, 1, 48204004, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On data 1 = 4 - Ride to Sentinel Hill (live)'),
(269863, 0, 5, 0, '', 40, 0, 100, 0, 1, 48204001, 0, 0, 0, '', 80, 48204010, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On Goldshire stop reached - Bless the town (live)'),
(269863, 0, 6, 0, '', 40, 0, 100, 0, 1, 48204002, 0, 0, 0, '', 80, 48204010, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On Lakeshire stop reached - Bless the town (live)'),
(269863, 0, 7, 0, '', 40, 0, 100, 0, 14, 48204003, 0, 0, 0, '', 80, 48204011, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On Ironforge stop reached - Bless the town (live)'),
(269863, 0, 8, 0, '', 40, 0, 100, 0, 1, 48204004, 0, 0, 0, '', 80, 48204010, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On Sentinel Hill stop reached - Bless the town (live)'),
(269863, 0, 9, 0, '', 58, 0, 100, 0, 4294967295, 0, 0, 0, 0, '', 41, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On ride ended - Despawn (live)'),
(269863, 0, 10, 0, '', 38, 0, 100, 0, 2, 1, 0, 0, 0, '', 80, 48204012, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - On data 2 = 1 (gate crier) - Rend yells and blessing (live)'),
(48204010, 9, 0, 0, '', 0, 0, 100, 0, 2500, 2500, 0, 0, 0, '', 11, 460939, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - Cast Might of Stormwind (live)'),
(48204011, 9, 0, 0, '', 0, 0, 100, 0, 1500, 1500, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - Yell Rend line (live)'),
(48204011, 9, 1, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 11, 460939, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - Cast Might of Stormwind (live)'),
(48204011, 9, 2, 0, '', 0, 0, 100, 0, 4500, 4500, 0, 0, 0, '', 1, 2, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - Yell blessing (live)'),
(48204012, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 3, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - Yell Rend line (live)'),
(48204012, 9, 1, 0, '', 0, 0, 100, 0, 6000, 6000, 0, 0, 0, '', 11, 460939, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - Cast Might of Stormwind (live)'),
(48204012, 9, 2, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 2, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Stormwind Crier - Yell blessing (live)');

-- Rares that drop live items and had no spawn (lead from the items thread). Positions from live data, one sighting
-- each: Twilight Forgemaster 258032 (6 Dec, standing before a fight), Mosh'gra 259801 (3 Dec, standing), Gul'gash 259758
-- (8 Dec, walking a 240 yd shore path and back; path below = the nodes he walked, then the same way back).
-- Respawn 5 h like Kargra the Blind, the nearest Forever rare (INFERRED). No real position for Bannerwing Survivor 256830
-- (only seen once, flying), Dreadwhisper 1849, Mad Marrius 257034, Kroog 262716, Sabella No-Eyes 269151, Braxton 260468,
-- Umbra 264172: not spawned.
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 48204001 AND 48204003;
DELETE FROM `creature` WHERE `guid` BETWEEN 48204001 AND 48204003;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`,
  `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `ScriptName`, `VerifiedBuild`) VALUES
(48204001, 258032, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -7953.40, -3285.00, 173.90, 4.82, 18000, 0, 0, NULL, 0, '', 71309),
(48204002, 259801, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -7656.00, -4922.80, 14.50, 2.54, 18000, 0, 0, NULL, 0, '', 71139),
(48204003, 259758, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -7451.20, -6093.40, -4.40, 4.30, 18000, 0, 0, NULL, 2, '', 71309);
INSERT INTO `creature_addon` (`guid`, `PathId`) VALUES (48204003, 48204020);
DELETE FROM `waypoint_path_node` WHERE `PathId` = 48204020;
DELETE FROM `waypoint_path` WHERE `PathId` = 48204020;
INSERT INTO `waypoint_path` (`PathId`, `MoveType`, `Flags`, `Velocity`, `Comment`) VALUES (48204020, 0, 0, NULL, 'Gul''gash shore walk (live 8 Dec)');
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(48204020, 1, -7455.67, -6112.12, -5.86, NULL, 0),
(48204020, 2, -7464.75, -6125.93, -5.77, NULL, 0),
(48204020, 3, -7472.23, -6138.54, -5.06, NULL, 0),
(48204020, 4, -7484.31, -6146.88, -3.99, NULL, 0),
(48204020, 5, -7493.08, -6160.98, -1.81, NULL, 0),
(48204020, 6, -7505.79, -6166.30, -2.42, NULL, 0),
(48204020, 7, -7518.49, -6175.89, -3.00, NULL, 0),
(48204020, 8, -7534.43, -6179.71, -2.49, NULL, 0),
(48204020, 9, -7544.07, -6183.46, -2.65, NULL, 0),
(48204020, 10, -7559.69, -6186.19, -2.40, NULL, 0),
(48204020, 11, -7573.10, -6189.83, -2.49, NULL, 0),
(48204020, 12, -7585.44, -6188.37, -2.00, NULL, 0),
(48204020, 13, -7607.94, -6193.30, -2.56, NULL, 0),
(48204020, 14, -7627.13, -6190.78, -2.36, NULL, 0),
(48204020, 15, -7647.37, -6189.52, -2.75, NULL, 0),
(48204020, 16, -7663.37, -6196.02, -3.68, NULL, 0),
(48204020, 17, -7647.37, -6189.52, -2.75, NULL, 0),
(48204020, 18, -7627.13, -6190.78, -2.36, NULL, 0),
(48204020, 19, -7607.94, -6193.30, -2.56, NULL, 0),
(48204020, 20, -7585.44, -6188.37, -2.00, NULL, 0),
(48204020, 21, -7573.10, -6189.83, -2.49, NULL, 0),
(48204020, 22, -7559.69, -6186.19, -2.40, NULL, 0),
(48204020, 23, -7544.07, -6183.46, -2.65, NULL, 0),
(48204020, 24, -7534.43, -6179.71, -2.49, NULL, 0),
(48204020, 25, -7518.49, -6175.89, -3.00, NULL, 0),
(48204020, 26, -7505.79, -6166.30, -2.42, NULL, 0),
(48204020, 27, -7493.08, -6160.98, -1.81, NULL, 0),
(48204020, 28, -7484.31, -6146.88, -3.99, NULL, 0),
(48204020, 29, -7472.23, -6138.54, -5.06, NULL, 0),
(48204020, 30, -7464.75, -6125.93, -5.77, NULL, 0),
(48204020, 31, -7455.67, -6112.12, -5.86, NULL, 0),
(48204020, 32, -7451.20, -6093.40, -4.40, NULL, 0);
-- levels as live (EG Link creatures.json; data from Efficient Games (https://efficient.games), licensed under CC BY 4.0)
DELETE FROM `creature_classic_level` WHERE `entry` IN (258032, 259801, 259758);
INSERT INTO `creature_classic_level` (`entry`, `level_min`, `level_max`) VALUES (258032, 46, 46), (259801, 41, 41), (259758, 49, 49);

-- Standing NPCs to their live spots. Source: the same 35 sessions; a spot counts only when the NPC stood there (no move) in
-- at least 2 sessions, nobody of that entry walks anywhere on live, and our spawn is the nearest one both ways. Only spawns
-- that were placed by hand (VerifiedBuild 0, mostly map-pin positions on a 0.1 % grid with a guessed height), standing
-- (MovementType 0), not in a pool, group or formation. Moved when more than 3 yd off or more than 1.5 yd off in height
-- (wrong floor: Dalaran, Forever towns, Southshore). Spawns already at live spots are left as they are. Each row only changes a spawn
-- that is still where this file found it.
UPDATE `creature` SET `position_x` = -341.60, `position_y` = 3.60, `position_z` = 56.28, `orientation` = 2.217 WHERE `guid` = 20016520 AND `id` = 232 AND ABS(`position_x` - -341.60) < 0.5 AND ABS(`position_y` - 3.60) < 0.5; -- Farmer Ray: 0.0 yd, height -4.1, 2 sessions
UPDATE `creature` SET `position_x` = -9372.68, `position_y` = -66.87, `position_z` = 69.39, `orientation` = 2.622 WHERE `guid` = 20079642 AND `id` = 807 AND ABS(`position_x` - -9375.80) < 0.5 AND ABS(`position_y` - -67.62) < 0.5; -- Lisa: 3.2 yd, height +0.2, 2 sessions
UPDATE `creature` SET `position_x` = -9370.93, `position_y` = -64.29, `position_z` = 69.68, `orientation` = 2.618 WHERE `guid` = 20079643 AND `id` = 810 AND ABS(`position_x` - -9372.78) < 0.5 AND ABS(`position_y` - -69.41) < 0.5; -- Aaron: 5.4 yd, height +0.5, 2 sessions
UPDATE `creature` SET `position_x` = -9373.76, `position_y` = -61.19, `position_z` = 69.41, `orientation` = 3.047 WHERE `guid` = 20079641 AND `id` = 811 AND ABS(`position_x` - -9370.07) < 0.5 AND ABS(`position_y` - -67.01) < 0.5; -- Jose: 6.9 yd, height +0.2, 2 sessions
UPDATE `creature` SET `position_x` = -969.95, `position_y` = -546.85, `position_z` = 2.97, `orientation` = 0.838 WHERE `guid` = 20015321 AND `id` = 2367 AND ABS(`position_x` - -902.07) < 0.5 AND ABS(`position_y` - -558.31) < 0.5; -- Donald Rabonne: 68.8 yd, height -4.0, 6 sessions
UPDATE `creature` SET `position_x` = -937.81, `position_y` = -533.74, `position_z` = 4.88, `orientation` = 4.426 WHERE `guid` = 20015361 AND `id` = 2383 AND ABS(`position_x` - -900.23) < 0.5 AND ABS(`position_y` - -553.43) < 0.5; -- Lindea Rabonne: 42.4 yd, height -2.1, 6 sessions
UPDATE `creature` SET `position_x` = -7162.94, `position_y` = -3353.36, `position_z` = 244.25, `orientation` = 1.047 WHERE `guid` = 20006857 AND `id` = 2785 AND ABS(`position_x` - -7164.42) < 0.5 AND ABS(`position_y` - -3357.41) < 0.5; -- Theldurin the Lost: 4.3 yd, height -0.7, 2 sessions
UPDATE `creature` SET `position_x` = -5652.87, `position_y` = -495.85, `position_z` = 396.82, `orientation` = 0.975 WHERE `guid` = 20000223 AND `id` = 2878 AND ABS(`position_x` - -5649.98) < 0.5 AND ABS(`position_y` - -497.14) < 0.5; -- Peria Lamenur: 3.2 yd, height +0.1, 15 sessions
UPDATE `creature` SET `position_x` = -936.89, `position_y` = -558.57, `position_z` = 3.99, `orientation` = 1.044 WHERE `guid` = 20015362 AND `id` = 3540 AND ABS(`position_x` - -931.45) < 0.5 AND ABS(`position_y` - -528.69) < 0.5; -- Hal McAllister: 30.4 yd, height -3.0, 6 sessions
UPDATE `creature` SET `position_x` = -4888.89, `position_y` = -981.26, `position_z` = 504.02, `orientation` = 5.672 WHERE `guid` = 20001749 AND `id` = 7292 AND ABS(`position_x` - -4886.97) < 0.5 AND ABS(`position_y` - -978.31) < 0.5; -- Dinita Stonemantle: 3.5 yd, height -0.0, 6 sessions
UPDATE `creature` SET `position_x` = -5042.52, `position_y` = -1264.58, `position_z` = 510.41, `orientation` = 4.468 WHERE `guid` = 20086263 AND `id` = 15351 AND ABS(`position_x` - -5049.99) < 0.5 AND ABS(`position_y` - -1270.26) < 0.5; -- Alliance Brigadier General: 9.4 yd, height -0.0, 3 sessions
UPDATE `creature` SET `position_x` = 308.34, `position_y` = 216.22, `position_z` = 92.28, `orientation` = 1.169 WHERE `guid` = 2899000 AND `id` = 28990 AND ABS(`position_x` - 312.80) < 0.5 AND ABS(`position_y` - 223.33) < 0.5; -- Anthony Durain: 8.4 yd, height -1.0, 3 sessions
UPDATE `creature` SET `position_x` = 261.91, `position_y` = 287.16, `position_z` = 96.17, `orientation` = 4.332 WHERE `guid` = 3273500 AND `id` = 32735 AND ABS(`position_x` - 268.00) < 0.5 AND ABS(`position_y` - 279.33) < 0.5; -- Alchemist Burroughs: 9.9 yd, height -6.3, 3 sessions
UPDATE `creature` SET `position_x` = -883.28, `position_y` = -480.33, `position_z` = 13.44, `orientation` = 0.389 WHERE `guid` = 24726400 AND `id` = 247264 AND ABS(`position_x` - -880.00) < 0.5 AND ABS(`position_y` - -475.73) < 0.5; -- Emissary Jacques: 5.6 yd, height +0.1, 6 sessions
UPDATE `creature` SET `position_x` = -9556.08, `position_y` = -723.78, `position_z` = 64.82, `orientation` = 1.216 WHERE `guid` = 24824200 AND `id` = 248242 AND ABS(`position_x` - -9555.16) < 0.5 AND ABS(`position_y` - -720.62) < 0.5; -- Hamish Bergwort: 3.3 yd, height +0.1, 9 sessions
UPDATE `creature` SET `position_x` = -9604.06, `position_y` = -1120.78, `position_z` = 42.72, `orientation` = 2.957 WHERE `guid` = 24826500 AND `id` = 248265 AND ABS(`position_x` - -9607.00) < 0.5 AND ABS(`position_y` - -1119.20) < 0.5; -- Ormin Pelford: 3.3 yd, height +0.2, 10 sessions
UPDATE `creature` SET `position_x` = -9775.45, `position_y` = -1406.12, `position_z` = 62.88, `orientation` = 1.564 WHERE `guid` = 24827700 AND `id` = 248277 AND ABS(`position_x` - -9772.73) < 0.5 AND ABS(`position_y` - -1393.97) < 0.5; -- Merell Ross: 12.4 yd, height +0.1, 4 sessions
UPDATE `creature` SET `position_x` = -8559.96, `position_y` = 1202.95, `position_z` = 5.39, `orientation` = 5.697 WHERE `guid` = 24921501 AND `id` = 249215 AND ABS(`position_x` - -8565.73) < 0.5 AND ABS(`position_y` - 1212.09) < 0.5; -- Stormwind Dock Worker: 10.8 yd, height +0.1, 3 sessions
UPDATE `creature` SET `position_x` = -8504.88, `position_y` = 1204.51, `position_z` = 5.51, `orientation` = 3.526 WHERE `guid` = 24921502 AND `id` = 249215 AND ABS(`position_x` - -8496.23) < 0.5 AND ABS(`position_y` - 1208.62) < 0.5; -- Stormwind Dock Worker: 9.6 yd, height +0.8, 3 sessions
UPDATE `creature` SET `position_x` = -670.60, `position_y` = -418.80, `position_z` = 66.81, `orientation` = 1.012 WHERE `guid` = 25149300 AND `id` = 251493 AND ABS(`position_x` - -670.93) < 0.5 AND ABS(`position_y` - -418.13) < 0.5; -- Captain McManus: 0.7 yd, height +35.2, 5 sessions
UPDATE `creature` SET `position_x` = 142.91, `position_y` = 160.35, `position_z` = 89.62, `orientation` = 4.730 WHERE `guid` = 25178500 AND `id` = 251785 AND ABS(`position_x` - 148.53) < 0.5 AND ABS(`position_y` - 167.33) < 0.5; -- Josie: 9.0 yd, height -0.7, 3 sessions
UPDATE `creature` SET `position_x` = 208.00, `position_y` = 344.00, `position_z` = 109.84, `orientation` = 5.838 WHERE `guid` = 41000900 AND `id` = 252001 AND ABS(`position_x` - 212.00) < 0.5 AND ABS(`position_y` - 340.93) < 0.5; -- Orton Bennet: 5.0 yd, height +11.0, 3 sessions
UPDATE `creature` SET `position_x` = 229.73, `position_y` = 357.42, `position_z` = 109.86, `orientation` = 4.580 WHERE `guid` = 25200400 AND `id` = 252004 AND ABS(`position_x` - 226.93) < 0.5 AND ABS(`position_y` - 352.13) < 0.5; -- Ninsianna: 6.0 yd, height +0.1, 3 sessions
UPDATE `creature` SET `position_x` = 327.26, `position_y` = 270.23, `position_z` = 93.54, `orientation` = 2.935 WHERE `guid` = 25216600 AND `id` = 252166 AND ABS(`position_x` - 324.00) < 0.5 AND ABS(`position_y` - 268.13) < 0.5; -- Thimble: 3.9 yd, height -6.3, 3 sessions
UPDATE `creature` SET `position_x` = 280.16, `position_y` = 274.09, `position_z` = 108.04, `orientation` = 1.162 WHERE `guid` = 25243800 AND `id` = 252438 AND ABS(`position_x` - 279.20) < 0.5 AND ABS(`position_y` - 279.33) < 0.5; -- Mister Tibbs: 5.3 yd, height +11.6, 3 sessions
UPDATE `creature` SET `position_x` = 312.37, `position_y` = 211.78, `position_z` = 94.09, `orientation` = 1.885 WHERE `guid` = 25246800 AND `id` = 252468 AND ABS(`position_x` - 312.80) < 0.5 AND ABS(`position_y` - 217.73) < 0.5; -- Potato: 6.0 yd, height +0.9, 3 sessions
UPDATE `creature` SET `position_x` = 215.82, `position_y` = 341.76, `position_z` = 99.96, `orientation` = 2.718 WHERE `guid` = 25249200 AND `id` = 252492 AND ABS(`position_x` - 215.73) < 0.5 AND ABS(`position_y` - 346.53) < 0.5; -- Chloe: 4.8 yd, height +0.9, 3 sessions
UPDATE `creature` SET `position_x` = 244.65, `position_y` = 228.62, `position_z` = 111.28, `orientation` = 1.250 WHERE `guid` = 25250500 AND `id` = 252505 AND ABS(`position_x` - 245.60) < 0.5 AND ABS(`position_y` - 223.33) < 0.5; -- Syrah: 5.4 yd, height +12.2, 3 sessions
UPDATE `creature` SET `position_x` = -2259.38, `position_y` = 771.73, `position_z` = 146.27, `orientation` = 0.193 WHERE `guid` = 25343100 AND `id` = 253431 AND ABS(`position_x` - -2266.27) < 0.5 AND ABS(`position_y` - 778.60) < 0.5; -- Gelkis Captive: 9.7 yd, height +0.6, 3 sessions
UPDATE `creature` SET `position_x` = -8143.27, `position_y` = -5663.48, `position_z` = 3.68, `orientation` = 4.461 WHERE `guid` = 25589100 AND `id` = 255891 AND ABS(`position_x` - -8141.53) < 0.5 AND ABS(`position_y` - -5655.27) < 0.5; -- Grungle: 8.4 yd, height +0.6, 4 sessions
UPDATE `creature` SET `position_x` = -8177.28, `position_y` = -5630.97, `position_z` = 3.27, `orientation` = 5.369 WHERE `guid` = 25589700 AND `id` = 255897 AND ABS(`position_x` - -8173.87) < 0.5 AND ABS(`position_y` - -5626.17) < 0.5; -- Friz Frazzlespark: 5.9 yd, height -0.7, 4 sessions
UPDATE `creature` SET `position_x` = -9605.45, `position_y` = -1912.52, `position_z` = 61.65, `orientation` = 3.725 WHERE `guid` = 25638900 AND `id` = 256389 AND ABS(`position_x` - -9608.81) < 0.5 AND ABS(`position_y` - -1907.02) < 0.5; -- Tamelyn Aldridge: 6.4 yd, height +0.8, 11 sessions
UPDATE `creature` SET `position_x` = -9600.98, `position_y` = -1892.49, `position_z` = 59.68, `orientation` = 2.382 WHERE `guid` = 25639000 AND `id` = 256390 AND ABS(`position_x` - -9603.02) < 0.5 AND ABS(`position_y` - -1885.31) < 0.5; -- Marcy Baker: 7.5 yd, height +1.1, 11 sessions
UPDATE `creature` SET `position_x` = -9602.20, `position_y` = -1903.70, `position_z` = 65.28, `orientation` = 2.949 WHERE `guid` = 25639100 AND `id` = 256391 AND ABS(`position_x` - -9605.92) < 0.5 AND ABS(`position_y` - -1902.68) < 0.5; -- Elaine Compton: 3.9 yd, height +5.0, 11 sessions
UPDATE `creature` SET `position_x` = -8501.42, `position_y` = -3888.60, `position_z` = 13.42, `orientation` = 1.866 WHERE `guid` = 25643800 AND `id` = 256438 AND ABS(`position_x` - -8490.73) < 0.5 AND ABS(`position_y` - -3880.17) < 0.5; -- Halligan Turner: 13.6 yd, height +0.1, 2 sessions
UPDATE `creature` SET `position_x` = -9624.62, `position_y` = -1919.25, `position_z` = 60.63, `orientation` = 1.372 WHERE `guid` = 25672900 AND `id` = 256729 AND ABS(`position_x` - -9623.29) < 0.5 AND ABS(`position_y` - -1915.70) < 0.5; -- Nina Surefire: 3.8 yd, height +0.3, 11 sessions
UPDATE `creature` SET `position_x` = -9658.43, `position_y` = -1908.16, `position_z` = 56.91, `orientation` = 1.367 WHERE `guid` = 25673000 AND `id` = 256730 AND ABS(`position_x` - -9652.25) < 0.5 AND ABS(`position_y` - -1907.02) < 0.5; -- Stondry Darkhammer: 6.3 yd, height +0.2, 11 sessions
UPDATE `creature` SET `position_x` = -9629.30, `position_y` = -1918.15, `position_z` = 60.77, `orientation` = 1.250 WHERE `guid` = 25673100 AND `id` = 256731 AND ABS(`position_x` - -9621.23) < 0.5 AND ABS(`position_y` - -1914.29) < 0.5; -- Kalsey Sanden: 9.0 yd, height +0.4, 11 sessions
UPDATE `creature` SET `position_x` = -9612.11, `position_y` = -1927.35, `position_z` = 62.61, `orientation` = 1.110 WHERE `guid` = 25673200 AND `id` = 256732 AND ABS(`position_x` - -9608.81) < 0.5 AND ABS(`position_y` - -1924.38) < 0.5; -- Alynsia: 4.4 yd, height +0.3, 11 sessions
UPDATE `creature` SET `position_x` = -9652.32, `position_y` = -1910.31, `position_z` = 57.73, `orientation` = 1.192 WHERE `guid` = 25673300 AND `id` = 256733 AND ABS(`position_x` - -9649.35) < 0.5 AND ABS(`position_y` - -1907.02) < 0.5; -- Fritz Fizzle: 4.4 yd, height +0.9, 11 sessions
UPDATE `creature` SET `position_x` = -9628.00, `position_y` = -1896.50, `position_z` = 58.63, `orientation` = 4.565 WHERE `guid` = 25673400 AND `id` = 256734 AND ABS(`position_x` - -9623.29) < 0.5 AND ABS(`position_y` - -1898.33) < 0.5; -- Daniel Stitchsong: 5.1 yd, height -0.4, 11 sessions
UPDATE `creature` SET `position_x` = -9621.83, `position_y` = -1864.09, `position_z` = 58.79, `orientation` = 0.429 WHERE `guid` = 25673600 AND `id` = 256736 AND ABS(`position_x` - -9617.50) < 0.5 AND ABS(`position_y` - -1863.60) < 0.5; -- Huey Sunnydale: 4.4 yd, height +0.1, 11 sessions
UPDATE `creature` SET `position_x` = -9686.22, `position_y` = -1876.53, `position_z` = 51.95, `orientation` = 4.554 WHERE `guid` = 25674200 AND `id` = 256742 AND ABS(`position_x` - -9681.21) < 0.5 AND ABS(`position_y` - -1880.97) < 0.5; -- Dianne Softstep: 6.7 yd, height -2.2, 11 sessions
UPDATE `creature` SET `position_x` = -7996.01, `position_y` = -4204.55, `position_z` = -45.52, `orientation` = 3.793 WHERE `guid` = 47222002 AND `id` = 256831 AND ABS(`position_x` - -7993.09) < 0.5 AND ABS(`position_y` - -4200.29) < 0.5; -- Apprentice Claire: 5.2 yd, height -72.9, 6 sessions
UPDATE `creature` SET `position_x` = -9057.26, `position_y` = -4872.94, `position_z` = 23.39, `orientation` = 0.890 WHERE `guid` = 25684000 AND `id` = 256840 AND ABS(`position_x` - -9066.27) < 0.5 AND ABS(`position_y` - -4869.57) < 0.5; -- Lieutenant Prenish: 9.6 yd, height -0.1, 9 sessions
UPDATE `creature` SET `position_x` = -8226.02, `position_y` = -5612.52, `position_z` = -4.89, `orientation` = 5.866 WHERE `guid` = 25729200 AND `id` = 257292 AND ABS(`position_x` - -8219.13) < 0.5 AND ABS(`position_y` - -5606.77) < 0.5; -- Brakkit: 9.0 yd, height -10.6, 4 sessions
UPDATE `creature` SET `position_x` = -8226.80, `position_y` = -5623.83, `position_z` = -4.85, `orientation` = 0.667 WHERE `guid` = 25729400 AND `id` = 257294 AND ABS(`position_x` - -8225.60) < 0.5 AND ABS(`position_y` - -5616.47) < 0.5; -- Lizi Pinchwhistle: 7.5 yd, height -10.6, 4 sessions
UPDATE `creature` SET `position_x` = -1471.87, `position_y` = -2619.19, `position_z` = 49.12, `orientation` = 5.659 WHERE `guid` = 25729600 AND `id` = 257296 AND ABS(`position_x` - -1462.93) < 0.5 AND ABS(`position_y` - -2623.47) < 0.5; -- Muggol Breezebeard: 9.9 yd, height +0.7, 2 sessions
UPDATE `creature` SET `position_x` = -9086.11, `position_y` = -5125.23, `position_z` = 61.18, `orientation` = 1.670 WHERE `guid` = 47200017 AND `id` = 257558 AND ABS(`position_x` - -9080.52) < 0.5 AND ABS(`position_y` - -5119.68) < 0.5; -- Demar Brant: 7.9 yd, height +8.5, 6 sessions
UPDATE `creature` SET `position_x` = -9089.23, `position_y` = -5129.41, `position_z` = 61.18, `orientation` = 1.670 WHERE `guid` = 25759100 AND `id` = 257591 AND ABS(`position_x` - -9085.67) < 0.5 AND ABS(`position_y` - -5121.77) < 0.5; -- Ashe Amberhall: 8.4 yd, height +17.5, 6 sessions
UPDATE `creature` SET `position_x` = -9215.79, `position_y` = -4968.55, `position_z` = 37.69, `orientation` = 4.763 WHERE `guid` = 25769900 AND `id` = 257699 AND ABS(`position_x` - -9208.53) < 0.5 AND ABS(`position_y` - -4976.27) < 0.5; -- Steed: 10.6 yd, height +0.9, 7 sessions
UPDATE `creature` SET `position_x` = -8827.15, `position_y` = -4554.10, `position_z` = 28.04, `orientation` = 3.343 WHERE `guid` = 25831700 AND `id` = 258317 AND ABS(`position_x` - -8820.53) < 0.5 AND ABS(`position_y` - -4559.17) < 0.5; -- Benjy Wheeler: 8.3 yd, height -0.6, 9 sessions
UPDATE `creature` SET `position_x` = -9617.01, `position_y` = -1888.42, `position_z` = 59.04, `orientation` = 5.933 WHERE `guid` = 25887801 AND `id` = 258878 AND ABS(`position_x` - -9614.60) < 0.5 AND ABS(`position_y` - -1885.31) < 0.5; -- Auctioneer Quickcoin: 3.9 yd, height +0.4, 6 sessions
UPDATE `creature` SET `position_x` = -9159.47, `position_y` = -5105.53, `position_z` = 42.52, `orientation` = 1.022 WHERE `guid` = 25928700 AND `id` = 259287 AND ABS(`position_x` - -9156.80) < 0.5 AND ABS(`position_y` - -5102.37) < 0.5; -- Melanie Sable: 4.1 yd, height +0.1, 6 sessions
UPDATE `creature` SET `position_x` = -8535.15, `position_y` = -4778.73, `position_z` = 32.80, `orientation` = 0.579 WHERE `guid` = 25935200 AND `id` = 259352 AND ABS(`position_x` - -8529.53) < 0.5 AND ABS(`position_y` - -4772.57) < 0.5; -- Watcher Cornelius: 8.3 yd, height +1.2, 4 sessions
UPDATE `creature` SET `position_x` = -8880.72, `position_y` = -3811.12, `position_z` = 48.53, `orientation` = 0.343 WHERE `guid` = 25935300 AND `id` = 259353 AND ABS(`position_x` - -8878.73) < 0.5 AND ABS(`position_y` - -3802.57) < 0.5; -- Cedric Dalton: 8.8 yd, height +0.3, 8 sessions
UPDATE `creature` SET `position_x` = -9217.69, `position_y` = -4973.48, `position_z` = 37.45, `orientation` = 4.936 WHERE `guid` = 25985900 AND `id` = 259859 AND ABS(`position_x` - -9215.00) < 0.5 AND ABS(`position_y` - -4976.27) < 0.5; -- Wheatley: 3.9 yd, height +0.2, 7 sessions
UPDATE `creature` SET `position_x` = -9188.10, `position_y` = -5009.69, `position_z` = 36.35, `orientation` = 0.935 WHERE `guid` = 25986000 AND `id` = 259860 AND ABS(`position_x` - -9182.67) < 0.5 AND ABS(`position_y` - -5005.37) < 0.5; -- Martha Wellsworth: 6.9 yd, height +0.1, 7 sessions
UPDATE `creature` SET `position_x` = -9117.89, `position_y` = -5009.68, `position_z` = 40.13, `orientation` = 4.465 WHERE `guid` = 25986100 AND `id` = 259861 AND ABS(`position_x` - -9118.00) < 0.5 AND ABS(`position_y` - -5005.37) < 0.5; -- Paige Armstrong: 4.3 yd, height +0.1, 8 sessions
UPDATE `creature` SET `position_x` = -9147.68, `position_y` = -5028.25, `position_z` = 36.41, `orientation` = 0.586 WHERE `guid` = 25986300 AND `id` = 259863 AND ABS(`position_x` - -9143.87) < 0.5 AND ABS(`position_y` - -5024.77) < 0.5; -- Cassandra Wheeler: 5.2 yd, height +0.1, 8 sessions
UPDATE `creature` SET `position_x` = -8170.50, `position_y` = -5745.06, `position_z` = 3.48, `orientation` = 1.947 WHERE `guid` = 25996100 AND `id` = 259961 AND ABS(`position_x` - -8167.40) < 0.5 AND ABS(`position_y` - -5742.57) < 0.5; -- Wharfmaster Whizzbuzz: 4.0 yd, height +0.1, 5 sessions
UPDATE `creature` SET `position_x` = -8219.17, `position_y` = -5724.07, `position_z` = 6.22, `orientation` = 4.154 WHERE `guid` = 25996200 AND `id` = 259962 AND ABS(`position_x` - -8210.61) < 0.5 AND ABS(`position_y` - -5712.06) < 0.5; -- Fimbo Greasemitz: 14.7 yd, height +0.2, 5 sessions
UPDATE `creature` SET `position_x` = -9090.68, `position_y` = -4888.10, `position_z` = 25.11, `orientation` = 0.271 WHERE `guid` = 26004700 AND `id` = 260047 AND ABS(`position_x` - -9085.67) < 0.5 AND ABS(`position_y` - -4879.27) < 0.5; -- Sentry Albright: 10.2 yd, height +0.1, 9 sessions
UPDATE `creature` SET `position_x` = -9235.67, `position_y` = -4987.25, `position_z` = 39.17, `orientation` = 3.380 WHERE `guid` = 26004800 AND `id` = 260048 AND ABS(`position_x` - -9227.93) < 0.5 AND ABS(`position_y` - -4976.27) < 0.5; -- Sentry Larsen: 13.4 yd, height +0.3, 7 sessions
UPDATE `creature` SET `position_x` = -9091.51, `position_y` = -5118.43, `position_z` = 59.88, `orientation` = 1.350 WHERE `guid` = 26004900 AND `id` = 260049 AND ABS(`position_x` - -9085.67) < 0.5 AND ABS(`position_y` - -5112.07) < 0.5; -- Sentry Hartley: 8.6 yd, height +0.1, 6 sessions
UPDATE `creature` SET `position_x` = -9079.78, `position_y` = -5072.72, `position_z` = 39.64, `orientation` = 1.725 WHERE `guid` = 26005000 AND `id` = 260050 AND ABS(`position_x` - -9079.20) < 0.5 AND ABS(`position_y` - -5063.57) < 0.5; -- Sentry Denning: 9.2 yd, height +1.1, 6 sessions
UPDATE `creature` SET `position_x` = -9237.01, `position_y` = -4975.35, `position_z` = 39.24, `orientation` = 3.521 WHERE `guid` = 26005100 AND `id` = 260051 AND ABS(`position_x` - -9227.93) < 0.5 AND ABS(`position_y` - -4976.27) < 0.5; -- Sentry Fleming: 9.1 yd, height +0.4, 7 sessions
UPDATE `creature` SET `position_x` = -9092.71, `position_y` = -5073.00, `position_z` = 39.76, `orientation` = 1.556 WHERE `guid` = 26005400 AND `id` = 260054 AND ABS(`position_x` - -9079.20) < 0.5 AND ABS(`position_y` - -5063.57) < 0.5; -- Sentry Shaw: 16.5 yd, height +1.2, 6 sessions
UPDATE `creature` SET `position_x` = -9130.06, `position_y` = -5016.36, `position_z` = 38.50, `orientation` = 2.822 WHERE `guid` = 26005500 AND `id` = 260055 AND ABS(`position_x` - -9130.93) < 0.5 AND ABS(`position_y` - -5005.37) < 0.5; -- Sentry Rigley: 11.0 yd, height +0.9, 8 sessions
UPDATE `creature` SET `position_x` = -9110.45, `position_y` = -5107.02, `position_z` = 43.78, `orientation` = 6.260 WHERE `guid` = 26005600 AND `id` = 260056 AND ABS(`position_x` - -9098.60) < 0.5 AND ABS(`position_y` - -5102.37) < 0.5; -- Sentry Brennan: 12.7 yd, height +4.0, 6 sessions
UPDATE `creature` SET `position_x` = -9069.82, `position_y` = -4860.98, `position_z` = 23.39, `orientation` = 0.733 WHERE `guid` = 26006200 AND `id` = 260062 AND ABS(`position_x` - -9079.20) < 0.5 AND ABS(`position_y` - -4859.87) < 0.5; -- Lieutenant Shelby: 9.4 yd, height -0.3, 9 sessions
UPDATE `creature` SET `position_x` = -8976.51, `position_y` = -4757.00, `position_z` = 22.44, `orientation` = 0.658 WHERE `guid` = 26006600 AND `id` = 260066 AND ABS(`position_x` - -8969.27) < 0.5 AND ABS(`position_y` - -4743.47) < 0.5; -- Sentry Gellin: 15.3 yd, height +0.7, 8 sessions
UPDATE `creature` SET `position_x` = -8960.48, `position_y` = -4771.12, `position_z` = 22.38, `orientation` = 1.112 WHERE `guid` = 26006700 AND `id` = 260067 AND ABS(`position_x` - -8956.33) < 0.5 AND ABS(`position_y` - -4762.87) < 0.5; -- Sentry Kalis: 9.2 yd, height +0.3, 9 sessions
UPDATE `creature` SET `position_x` = -9073.57, `position_y` = -4966.01, `position_z` = 41.24, `orientation` = 1.996 WHERE `guid` = 26007000 AND `id` = 260070 AND ABS(`position_x` - -9066.27) < 0.5 AND ABS(`position_y` - -4966.57) < 0.5; -- Bertrand Ironbrow: 7.3 yd, height +0.7, 9 sessions
UPDATE `creature` SET `position_x` = -9040.56, `position_y` = -5099.96, `position_z` = 39.90, `orientation` = 1.925 WHERE `guid` = 26008000 AND `id` = 260080 AND ABS(`position_x` - -9040.40) < 0.5 AND ABS(`position_y` - -5092.67) < 0.5; -- Ember Bladewhisper: 7.3 yd, height +0.5, 6 sessions
UPDATE `creature` SET `position_x` = -3610.60, `position_y` = -4451.39, `position_z` = 14.33, `orientation` = 3.684 WHERE `guid` = 26014600 AND `id` = 260146 AND ABS(`position_x` - -3615.33) < 0.5 AND ABS(`position_y` - -4450.50) < 0.5; -- Sully McCleary: 4.8 yd, height +0.7, 7 sessions
UPDATE `creature` SET `position_x` = -8163.93, `position_y` = -5769.48, `position_z` = 3.47, `orientation` = 2.753 WHERE `guid` = 26023100 AND `id` = 260231 AND ABS(`position_x` - -8164.17) < 0.5 AND ABS(`position_y` - -5761.97) < 0.5; -- Argo Brinewhistle: 7.5 yd, height +0.1, 5 sessions
UPDATE `creature` SET `position_x` = -8215.34, `position_y` = -5759.35, `position_z` = 5.83, `orientation` = 0.804 WHERE `guid` = 26035900 AND `id` = 260359 AND ABS(`position_x` - -8212.67) < 0.5 AND ABS(`position_y` - -5761.97) < 0.5; -- Sadi: 3.7 yd, height +7.3, 5 sessions
UPDATE `creature` SET `position_x` = -8165.41, `position_y` = -5676.75, `position_z` = 4.07, `orientation` = 3.329 WHERE `guid` = 26047100 AND `id` = 260471 AND ABS(`position_x` - -8160.93) < 0.5 AND ABS(`position_y` - -5674.67) < 0.5; -- Thrash: 4.9 yd, height +0.0, 5 sessions
UPDATE `creature` SET `position_x` = -8214.79, `position_y` = -5696.69, `position_z` = 6.15, `orientation` = 0.489 WHERE `guid` = 26052500 AND `id` = 260525 AND ABS(`position_x` - -8212.67) < 0.5 AND ABS(`position_y` - -5694.07) < 0.5; -- Tallow Sparksocket: 3.4 yd, height +0.5, 5 sessions
UPDATE `creature` SET `position_x` = -8169.09, `position_y` = -5577.26, `position_z` = 3.89, `orientation` = 0.242 WHERE `guid` = 26054000 AND `id` = 260540 AND ABS(`position_x` - -8167.40) < 0.5 AND ABS(`position_y` - -5567.97) < 0.5; -- Jasper Geartoggle: 9.4 yd, height +0.2, 4 sessions
UPDATE `creature` SET `position_x` = -8217.89, `position_y` = -5604.79, `position_z` = -4.85, `orientation` = 4.666 WHERE `guid` = 26054300 AND `id` = 260543 AND ABS(`position_x` - -8212.67) < 0.5 AND ABS(`position_y` - -5606.77) < 0.5; -- Mizzy: 5.6 yd, height -10.6, 4 sessions
UPDATE `creature` SET `position_x` = -8237.67, `position_y` = -5733.58, `position_z` = 5.80, `orientation` = 4.852 WHERE `guid` = 26055800 AND `id` = 260558 AND ABS(`position_x` - -8232.07) < 0.5 AND ABS(`position_y` - -5732.87) < 0.5; -- Krix: 5.6 yd, height +1.1, 5 sessions
UPDATE `creature` SET `position_x` = -8232.99, `position_y` = -5736.03, `position_z` = 5.74, `orientation` = 3.673 WHERE `guid` = 26055900 AND `id` = 260559 AND ABS(`position_x` - -8230.01) < 0.5 AND ABS(`position_y` - -5731.46) < 0.5; -- Gilliwigs: 5.5 yd, height +0.7, 5 sessions
UPDATE `creature` SET `position_x` = -8235.71, `position_y` = -5656.08, `position_z` = 4.13, `orientation` = 3.663 WHERE `guid` = 26056100 AND `id` = 260561 AND ABS(`position_x` - -8223.54) < 0.5 AND ABS(`position_y` - -5653.86) < 0.5; -- Dina Mite: 12.4 yd, height +0.1, 5 sessions
UPDATE `creature` SET `position_x` = -8108.94, `position_y` = -5663.92, `position_z` = 3.42, `orientation` = 2.668 WHERE `guid` = 26056200 AND `id` = 260562 AND ABS(`position_x` - -8109.20) < 0.5 AND ABS(`position_y` - -5655.27) < 0.5; -- Melbin Powderfuse: 8.6 yd, height +0.1, 4 sessions
UPDATE `creature` SET `position_x` = -8111.94, `position_y` = -5670.46, `position_z` = 3.44, `orientation` = 1.950 WHERE `guid` = 26056300 AND `id` = 260563 AND ABS(`position_x` - -8109.20) < 0.5 AND ABS(`position_y` - -5664.97) < 0.5; -- Mia Tanglewrench: 6.1 yd, height +0.1, 4 sessions
UPDATE `creature` SET `position_x` = -8112.31, `position_y` = -5652.92, `position_z` = 3.45, `orientation` = 4.919 WHERE `guid` = 26056500 AND `id` = 260565 AND ABS(`position_x` - -8107.14) < 0.5 AND ABS(`position_y` - -5653.86) < 0.5; -- Kor'gar: 5.3 yd, height +0.1, 4 sessions
UPDATE `creature` SET `position_x` = -8203.57, `position_y` = -5660.40, `position_z` = 3.28, `orientation` = 4.884 WHERE `guid` = 26056800 AND `id` = 260568 AND ABS(`position_x` - -8193.27) < 0.5 AND ABS(`position_y` - -5655.27) < 0.5; -- Jazzle Cheapshot: 11.5 yd, height -0.5, 5 sessions
UPDATE `creature` SET `position_x` = -8126.06, `position_y` = -5640.55, `position_z` = 4.17, `orientation` = 2.992 WHERE `guid` = 26057000 AND `id` = 260570 AND ABS(`position_x` - -8135.07) < 0.5 AND ABS(`position_y` - -5635.87) < 0.5; -- Stitch Pinwizzle: 10.2 yd, height +0.9, 4 sessions
UPDATE `creature` SET `position_x` = -8872.27, `position_y` = -3814.53, `position_z` = 48.55, `orientation` = 2.140 WHERE `guid` = 26086000 AND `id` = 260860 AND ABS(`position_x` - -8872.27) < 0.5 AND ABS(`position_y` - -3802.57) < 0.5; -- Sentry Childers: 12.0 yd, height +0.1, 8 sessions
UPDATE `creature` SET `position_x` = -8215.33, `position_y` = -5622.27, `position_z` = 5.75, `orientation` = 2.705 WHERE `guid` = 26228400 AND `id` = 262284 AND ABS(`position_x` - -8225.60) < 0.5 AND ABS(`position_y` - -5626.17) < 0.5; -- Spek: 11.0 yd, height +0.0, 4 sessions
UPDATE `creature` SET `position_x` = -8220.08, `position_y` = -5716.18, `position_z` = 6.12, `orientation` = 4.328 WHERE `guid` = 26312000 AND `id` = 263120 AND ABS(`position_x` - -8214.73) < 0.5 AND ABS(`position_y` - -5714.88) < 0.5; -- Gray Dawnbright: 5.5 yd, height +0.0, 5 sessions
UPDATE `creature` SET `position_x` = -8141.93, `position_y` = -5687.65, `position_z` = 2.82, `orientation` = 3.215 WHERE `guid` = 26332600 AND `id` = 263326 AND ABS(`position_x` - -8141.53) < 0.5 AND ABS(`position_y` - -5684.37) < 0.5; -- Madam Swyndle: 3.3 yd, height +0.1, 5 sessions
UPDATE `creature` SET `position_x` = -8037.46, `position_y` = -5196.94, `position_z` = 40.96, `orientation` = 2.740 WHERE `guid` = 26336700 AND `id` = 263367 AND ABS(`position_x` - -8038.07) < 0.5 AND ABS(`position_y` - -5189.67) < 0.5; -- Sleebo Fizzlespout: 7.3 yd, height -0.5, 2 sessions
UPDATE `creature` SET `position_x` = -8144.15, `position_y` = -5681.38, `position_z` = 2.82, `orientation` = 3.822 WHERE `guid` = 26338400 AND `id` = 263384 AND ABS(`position_x` - -8139.47) < 0.5 AND ABS(`position_y` - -5682.96) < 0.5; -- Mister Graphed: 4.9 yd, height +0.1, 4 sessions
UPDATE `creature` SET `position_x` = -726.25, `position_y` = -3969.13, `position_z` = 23.34, `orientation` = 1.414 WHERE `guid` = 26357000 AND `id` = 263570 AND ABS(`position_x` - -725.16) < 0.5 AND ABS(`position_y` - -3963.75) < 0.5; -- Creeg Bothunk: 5.5 yd, height -0.2, 4 sessions
UPDATE `creature` SET `position_x` = -9031.61, `position_y` = -5058.09, `position_z` = 41.74, `orientation` = 4.786 WHERE `guid` = 26361400 AND `id` = 263614 AND ABS(`position_x` - -9033.93) < 0.5 AND ABS(`position_y` - -5063.57) < 0.5; -- Wounded Soldier: 6.0 yd, height +1.2, 7 sessions
UPDATE `creature` SET `position_x` = -9036.67, `position_y` = -5058.04, `position_z` = 41.74, `orientation` = 4.786 WHERE `guid` = 48163000 AND `id` = 263614 AND ABS(`position_x` - -9037.20) < 0.5 AND ABS(`position_y` - -5053.90) < 0.5; -- Wounded Soldier: 4.2 yd, height +2.5, 6 sessions
UPDATE `creature` SET `position_x` = -9020.33, `position_y` = -5057.85, `position_z` = 41.74, `orientation` = 4.856 WHERE `guid` = 48163001 AND `id` = 263614 AND ABS(`position_x` - -9021.00) < 0.5 AND ABS(`position_y` - -5063.60) < 0.5; -- Wounded Soldier: 5.8 yd, height +0.9, 3 sessions
UPDATE `creature` SET `position_x` = -5037.66, `position_y` = -1269.55, `position_z` = 510.41, `orientation` = 2.862 WHERE `guid` = 26364300 AND `id` = 263643 AND ABS(`position_x` - -5045.14) < 0.5 AND ABS(`position_y` - -1263.87) < 0.5; -- Sean Guardoff: 9.4 yd, height -0.0, 3 sessions
UPDATE `creature` SET `position_x` = -8536.14, `position_y` = 1042.09, `position_z` = 59.86, `orientation` = 2.110 WHERE `guid` = 26706400 AND `id` = 267064 AND ABS(`position_x` - -8533.30) < 0.5 AND ABS(`position_y` - 1041.82) < 0.5; -- Stormwind Cannoneer: 2.9 yd, height +46.6, 3 sessions
UPDATE `creature` SET `position_x` = -9088.54, `position_y` = -4903.00, `position_z` = 24.99, `orientation` = 1.963 WHERE `guid` = 26866300 AND `id` = 268663 AND ABS(`position_x` - -9085.67) < 0.5 AND ABS(`position_y` - -4898.67) < 0.5; -- Penny Pinderton: 5.2 yd, height +0.1, 9 sessions
UPDATE `creature` SET `position_x` = -6102.70, `position_y` = -3437.93, `position_z` = 275.83, `orientation` = 2.775 WHERE `guid` = 26957700 AND `id` = 269577 AND ABS(`position_x` - -6105.17) < 0.5 AND ABS(`position_y` - -3427.39) < 0.5; -- Dorgaron: 10.8 yd, height +4.9, 2 sessions
UPDATE `creature` SET `position_x` = -9244.02, `position_y` = -4926.77, `position_z` = 60.41, `orientation` = 4.730 WHERE `guid` = 26968200 AND `id` = 269682 AND ABS(`position_x` - -9247.33) < 0.5 AND ABS(`position_y` - -4927.77) < 0.5; -- Dakotah: 3.5 yd, height +0.1, 7 sessions
UPDATE `creature` SET `position_x` = -9250.24, `position_y` = -4921.50, `position_z` = 63.78, `orientation` = 1.955 WHERE `guid` = 26968400 AND `id` = 269684 AND ABS(`position_x` - -9247.33) < 0.5 AND ABS(`position_y` - -4918.07) < 0.5; -- Selene: 4.5 yd, height +3.5, 5 sessions
UPDATE `creature` SET `position_x` = -9247.47, `position_y` = -4916.42, `position_z` = 61.90, `orientation` = 4.328 WHERE `guid` = 26968700 AND `id` = 269687 AND ABS(`position_x` - -9245.27) < 0.5 AND ABS(`position_y` - -4906.96) < 0.5; -- Katrixa: 9.7 yd, height +0.6, 5 sessions
UPDATE `creature` SET `position_x` = -9272.48, `position_y` = -4904.77, `position_z` = 61.55, `orientation` = 4.549 WHERE `guid` = 26969200 AND `id` = 269692 AND ABS(`position_x` - -9273.20) < 0.5 AND ABS(`position_y` - -4908.37) < 0.5; -- Sentry Dallon: 3.7 yd, height -0.3, 5 sessions
UPDATE `creature` SET `position_x` = -9279.25, `position_y` = -4911.40, `position_z` = 62.23, `orientation` = 0.378 WHERE `guid` = 26969300 AND `id` = 269693 AND ABS(`position_x` - -9273.20) < 0.5 AND ABS(`position_y` - -4908.37) < 0.5; -- Sentry Munch: 6.8 yd, height +0.4, 5 sessions
UPDATE `creature` SET `position_x` = -9135.09, `position_y` = -5119.43, `position_z` = 41.79, `orientation` = 6.260 WHERE `guid` = 26969500 AND `id` = 269695 AND ABS(`position_x` - -9137.40) < 0.5 AND ABS(`position_y` - -5112.07) < 0.5; -- Cady Lloydriel: 7.7 yd, height +0.1, 6 sessions
UPDATE `creature` SET `position_x` = -9137.08, `position_y` = -5121.25, `position_z` = 42.17, `orientation` = 4.590 WHERE `guid` = 26969700 AND `id` = 269697 AND ABS(`position_x` - -9137.40) < 0.5 AND ABS(`position_y` - -5112.07) < 0.5; -- Luna: 9.2 yd, height +0.5, 6 sessions
UPDATE `creature` SET `position_x` = -9137.08, `position_y` = -5121.83, `position_z` = 41.79, `orientation` = 0.332 WHERE `guid` = 26969800 AND `id` = 269698 AND ABS(`position_x` - -9130.93) < 0.5 AND ABS(`position_y` - -5121.77) < 0.5; -- Aedamas: 6.1 yd, height +0.1, 6 sessions
UPDATE `creature` SET `position_x` = -9173.20, `position_y` = -5040.74, `position_z` = 39.30, `orientation` = 6.015 WHERE `guid` = 26969900 AND `id` = 269699 AND ABS(`position_x` - -9169.73) < 0.5 AND ABS(`position_y` - -5034.47) < 0.5; -- Thaddeus Brillyard: 7.2 yd, height -0.2, 7 sessions
UPDATE `creature` SET `position_x` = -9073.49, `position_y` = -5004.53, `position_z` = 58.53, `orientation` = 2.286 WHERE `guid` = 27057000 AND `id` = 270570 AND ABS(`position_x` - -9072.73) < 0.5 AND ABS(`position_y` - -5005.37) < 0.5; -- Justine Kai: 1.1 yd, height +18.7, 8 sessions
UPDATE `creature` SET `position_x` = -9245.38, `position_y` = -4910.78, `position_z` = 66.12, `orientation` = 5.603 WHERE `guid` = 27057100 AND `id` = 270571 AND ABS(`position_x` - -9240.87) < 0.5 AND ABS(`position_y` - -4908.37) < 0.5; -- Donald Armstrong: 5.1 yd, height +4.8, 5 sessions
UPDATE `creature` SET `position_x` = -3686.34, `position_y` = -717.27, `position_z` = 16.08, `orientation` = 4.221 WHERE `guid` = 27084400 AND `id` = 270844 AND ABS(`position_x` - -3685.90) < 0.5 AND ABS(`position_y` - -720.42) < 0.5; -- Sylessa Duskwhisper: 3.2 yd, height -0.1, 2 sessions
UPDATE `creature` SET `position_x` = -9191.12, `position_y` = -5020.85, `position_z` = 39.80, `orientation` = 4.381 WHERE `guid` = 27100500 AND `id` = 271005 AND ABS(`position_x` - -9187.07) < 0.5 AND ABS(`position_y` - -5023.36) < 0.5; -- Burt Lazlo: 4.8 yd, height +0.1, 7 sessions
UPDATE `creature` SET `position_x` = -3623.98, `position_y` = -4415.73, `position_z` = 10.04, `orientation` = 3.979 WHERE `guid` = 27116700 AND `id` = 271167 AND ABS(`position_x` - -3622.33) < 0.5 AND ABS(`position_y` - -4419.00) < 0.5; -- Guard Jameson: 3.7 yd, height +0.4, 8 sessions
UPDATE `creature` SET `position_x` = -9316.83, `position_y` = -4801.42, `position_z` = 51.00, `orientation` = 2.391 WHERE `guid` = 27173600 AND `id` = 271736 AND ABS(`position_x` - -9305.53) < 0.5 AND ABS(`position_y` - -4801.67) < 0.5; -- Josh: 11.3 yd, height +1.4, 3 sessions
UPDATE `creature` SET `position_x` = -9228.85, `position_y` = -4848.52, `position_z` = 61.93, `orientation` = 5.637 WHERE `guid` = 27174200 AND `id` = 271742 AND ABS(`position_x` - -9227.93) < 0.5 AND ABS(`position_y` - -4840.47) < 0.5; -- Abbot Schuncke: 8.1 yd, height +0.1, 5 sessions
UPDATE `creature` SET `position_x` = -9104.23, `position_y` = -5139.70, `position_z` = 42.88, `orientation` = 2.321 WHERE `guid` = 27174600 AND `id` = 271746 AND ABS(`position_x` - -9105.07) < 0.5 AND ABS(`position_y` - -5131.47) < 0.5; -- Corporal Twohig: 8.3 yd, height -2.4, 6 sessions
UPDATE `creature` SET `position_x` = -8924.91, `position_y` = -3721.40, `position_z` = 50.49, `orientation` = 5.002 WHERE `guid` = 27243500 AND `id` = 272435 AND ABS(`position_x` - -8924.00) < 0.5 AND ABS(`position_y` - -3724.97) < 0.5; -- Goren Grayfellow: 3.7 yd, height +0.1, 8 sessions
UPDATE `creature` SET `position_x` = -10493.83, `position_y` = 998.10, `position_z` = 55.47, `orientation` = 0.192 WHERE `guid` = 27261400 AND `id` = 272614 AND ABS(`position_x` - -10492.00) < 0.5 AND ABS(`position_y` - 1000.67) < 0.5; -- Cappy: 3.2 yd, height +0.3, 2 sessions
UPDATE `creature` SET `position_x` = 1650.68, `position_y` = -723.99, `position_z` = 58.43, `orientation` = 0.489 WHERE `guid` = 27295700 AND `id` = 272957 AND ABS(`position_x` - 1656.45) < 0.5 AND ABS(`position_y` - -726.27) < 0.5; -- Adelbert Edmunds: 6.2 yd, height -0.4, 3 sessions
UPDATE `creature` SET `position_x` = 1654.73, `position_y` = -729.31, `position_z` = 59.03, `orientation` = 1.082 WHERE `guid` = 27295800 AND `id` = 272958 AND ABS(`position_x` - 1656.45) < 0.5 AND ABS(`position_y` - -726.27) < 0.5; -- Rickard Hardee: 3.5 yd, height +0.2, 3 sessions
UPDATE `creature` SET `position_x` = 141.30, `position_y` = 157.88, `position_z` = 89.65, `orientation` = 0.596 WHERE `guid` = 27467500 AND `id` = 274675 AND ABS(`position_x` - 141.07) < 0.5 AND ABS(`position_y` - 161.73) < 0.5; -- Nyx: 3.9 yd, height -0.7, 3 sessions
UPDATE `creature` SET `position_x` = -9643.70, `position_y` = 709.35, `position_z` = 37.71, `orientation` = 2.776 WHERE `guid` = 27483800 AND `id` = 274838 AND ABS(`position_x` - -9652.37) < 0.5 AND ABS(`position_y` - 709.36) < 0.5; -- Maximus Warwick: 8.7 yd, height +0.9, 2 sessions
UPDATE `creature` SET `position_x` = -924.20, `position_y` = -588.42, `position_z` = 4.98, `orientation` = 2.332 WHERE `guid` = 27487200 AND `id` = 274872 AND ABS(`position_x` - -926.93) < 0.5 AND ABS(`position_y` - -578.13) < 0.5; -- Rosie: 10.6 yd, height +2.1, 6 sessions
UPDATE `creature` SET `position_x` = -4805.96, `position_y` = -1115.91, `position_z` = 498.89, `orientation` = 0.731 WHERE `guid` = 27487300 AND `id` = 274873 AND ABS(`position_x` - -4805.61) < 0.5 AND ABS(`position_y` - -1108.90) < 0.5; -- Battlesmith Vaelgrim: 7.0 yd, height +0.0, 6 sessions
UPDATE `creature` SET `position_x` = -4855.20, `position_y` = -1263.18, `position_z` = 501.95, `orientation` = 5.530 WHERE `guid` = 27491700 AND `id` = 274917 AND ABS(`position_x` - -4853.09) < 0.5 AND ABS(`position_y` - -1268.61) < 0.5; -- Boborus Overvolt: 5.8 yd, height -0.2, 3 sessions
UPDATE `creature` SET `position_x` = -826.60, `position_y` = -561.61, `position_z` = 15.07, `orientation` = 3.562 WHERE `guid` = 27494200 AND `id` = 274942 AND ABS(`position_x` - -828.80) < 0.5 AND ABS(`position_y` - -558.93) < 0.5; -- Bob McNaught: 3.5 yd, height +0.2, 6 sessions
UPDATE `creature` SET `position_x` = 173.13, `position_y` = 338.92, `position_z` = 98.59, `orientation` = 0.325 WHERE `guid` = 27501700 AND `id` = 275017 AND ABS(`position_x` - 170.93) < 0.5 AND ABS(`position_y` - 335.33) < 0.5; -- Magus Fansy Goodbringer: 4.2 yd, height -0.3, 3 sessions
UPDATE `creature` SET `position_x` = 32.66, `position_y` = 79.96, `position_z` = 55.79, `orientation` = 3.592 WHERE `guid` = 9201311 AND `id` = 275164 AND ABS(`position_x` - 29.07) < 0.5 AND ABS(`position_y` - 88.93) < 0.5; -- Arcane Sentry: 9.7 yd, height +3.7, 3 sessions
UPDATE `creature` SET `position_x` = 270.85, `position_y` = 162.84, `position_z` = 99.33, `orientation` = 4.754 WHERE `guid` = 27521400 AND `id` = 275214 AND ABS(`position_x` - 275.47) < 0.5 AND ABS(`position_y` - 156.13) < 0.5; -- Teller Althiellis: 8.1 yd, height -0.1, 3 sessions
UPDATE `creature` SET `position_x` = 237.55, `position_y` = 305.94, `position_z` = 96.40, `orientation` = 0.000 WHERE `guid` = 27535101 AND `id` = 275351 AND ABS(`position_x` - 230.67) < 0.5 AND ABS(`position_y` - 307.33) < 0.5; -- Adorean Lew: 7.0 yd, height -1.4, 3 sessions
UPDATE `creature` SET `position_x` = 322.58, `position_y` = 264.44, `position_z` = 93.69, `orientation` = 2.690 WHERE `guid` = 27535500 AND `id` = 275355 AND ABS(`position_x` - 320.27) < 0.5 AND ABS(`position_y` - 268.13) < 0.5; -- Dorothy Egan: 4.4 yd, height -6.1, 3 sessions
UPDATE `creature` SET `position_x` = 173.81, `position_y` = 424.75, `position_z` = 96.89, `orientation` = 1.003 WHERE `guid` = 27559600 AND `id` = 275596 AND ABS(`position_x` - 174.67) < 0.5 AND ABS(`position_y` - 430.53) < 0.5; -- Rafael Langrom: 5.8 yd, height -10.8, 3 sessions
UPDATE `creature` SET `position_x` = 171.16, `position_y` = 437.10, `position_z` = 96.89, `orientation` = 5.280 WHERE `guid` = 27560300 AND `id` = 275603 AND ABS(`position_x` - 174.67) < 0.5 AND ABS(`position_y` - 436.13) < 0.5; -- Bragund Brightlink: 3.6 yd, height -10.8, 3 sessions
UPDATE `creature` SET `position_x` = -5323.84, `position_y` = -766.55, `position_z` = 388.43, `orientation` = 4.643 WHERE `guid` = 27608000 AND `id` = 276080 AND ABS(`position_x` - -5283.99) < 0.5 AND ABS(`position_y` - -741.19) < 0.5; -- Mountaineer Coalbeard: 47.2 yd, height -0.7, 12 sessions
UPDATE `creature` SET `position_x` = -5521.81, `position_y` = -1146.71, `position_z` = 398.01, `orientation` = 3.354 WHERE `guid` = 27608200 AND `id` = 276082 AND ABS(`position_x` - -5518.75) < 0.5 AND ABS(`position_y` - -1143.07) < 0.5; -- Mountaineer Sunhammer: 4.8 yd, height +0.6, 13 sessions
UPDATE `creature` SET `position_x` = -5808.62, `position_y` = -812.89, `position_z` = 398.09, `orientation` = 3.532 WHERE `guid` = 27608300 AND `id` = 276083 AND ABS(`position_x` - -5801.12) < 0.5 AND ABS(`position_y` - -818.02) < 0.5; -- Mountaineer Stoneanvil: 9.1 yd, height -0.1, 13 sessions
UPDATE `creature` SET `position_x` = -4835.37, `position_y` = -862.60, `position_z` = 502.00, `orientation` = 3.438 WHERE `guid` = 27674000 AND `id` = 276740 AND ABS(`position_x` - -4840.43) < 0.5 AND ABS(`position_y` - -863.81) < 0.5; -- Cedrik Stonequest: 5.2 yd, height +0.0, 6 sessions
