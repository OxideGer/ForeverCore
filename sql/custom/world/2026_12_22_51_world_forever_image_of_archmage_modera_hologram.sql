-- Discord report (aithien, 2026-12-23): the Image of Archmage Modera (269127, Dalaran crater, Alterac) shows her real, solid model
-- instead of an image.
--
-- Live data of 2026-12-01 (build 71139) holds her full aura update: one permanent aura, 155059 Hologram-ify (visual
-- 67109, no duration), beside four one-hour buffs players had cast on her. Her display is 130165 on live too, so the see-through
-- look comes from that aura. We had no addon row for her. Archmage Modera inside the City of Dalaran (246748) and the one at the
-- crater (276235) carry no aura in live data and stay as they are.
DELETE FROM `creature_template_addon` WHERE `entry` = 269127;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(269127,0,0,0,0,0,0,0,0,0,0,0,0,0,'155059');
-- Safe to run again.
