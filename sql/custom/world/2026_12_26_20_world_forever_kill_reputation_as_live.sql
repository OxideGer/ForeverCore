-- Kill reputation as on the main realm. Live kills (EG Link, every build up to 71619, Horde and Alliance characters) give
-- 5 reputation with the faction below, and the other Steamwheedle Cartel factions get half of it through the spillover
-- the realm already has (2 or 3 each). None of these creatures had a creature_onkill_reputation row, so killing them gave
-- nothing at all.
--   Ratchet (470): the Barrens Venture Co. at the Sludge Fen (Mercenary 3282, Enforcer 3283, Drudger 3284, Peon 3285,
--   Supervisor Lugwizzle 3445), 61 live kills, every one 5.
--   2827: the Eastsea pirates (Buccaneer 257901, Raider 257915, Bombardier 257916), 55 live kills, every one 5.
-- Cap Honored (MaxStanding 5), the cap of the realm's other Steamwheedle kill rows (the Barrens Southsea 3384, the Venture
-- Co. of Stranglethorn): the live data shows the amount, not the cap.
DELETE FROM `creature_onkill_reputation` WHERE `creature_id` IN (3282, 3283, 3284, 3285, 3445, 257901, 257915, 257916);
INSERT INTO `creature_onkill_reputation` (`creature_id`,`RewOnKillRepFaction1`,`RewOnKillRepFaction2`,`MaxStanding1`,`IsTeamAward1`,`RewOnKillRepValue1`,`MaxStanding2`,`IsTeamAward2`,`RewOnKillRepValue2`,`TeamDependent`) VALUES
(3282,470,0,5,0,5,0,0,0,0),
(3283,470,0,5,0,5,0,0,0,0),
(3284,470,0,5,0,5,0,0,0,0),
(3285,470,0,5,0,5,0,0,0,0),
(3445,470,0,5,0,5,0,0,0,0),
(257901,2827,0,5,0,5,0,0,0,0),
(257915,2827,0,5,0,5,0,0,0,0),
(257916,2827,0,5,0,5,0,0,0,0);
