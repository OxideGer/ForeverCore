-- Kill reputation measured in the live sessions of 1-16 December (35 sessions, 5,528 kills; each reputation change the server sent
-- within 1.5 s of a kill it reported). Where live and ours already agree (Scholomance, Timbermaw Hold, Desolace centaurs) nothing
-- changes. The new rows have no cap (7): no live session shows where these stop.
--   Darkmaster Gandling 1853: Argent Dawn 25 on live (ours 50; Ras Frostwhisper gave 50 in the same run).
--   Eastsea Buccaneer 257901, Musketeer 257910, Raider 257915, Bombardier 257916: Steamwheedle Cartel's 2827 +5 (27 kills);
--   Admiral Lamora 257861: 2827 +25. Live passes half to Booty Bay, Gadgetzan, Ratchet, Everlook and the Cartel (2 and 12),
--   which reputation_spillover_template already does for 2827. Ours gave nothing.
--   Blackmaw Shaman 237736 and Ursa 237738 (Azshara, Timbermaw faction 414): Timbermaw Hold -25 (5 kills), as the Timbermaw
--   furbolgs 6184-6189. Their camp mates Blackmaw Warrior 237732, Den Watcher 237733 and Pathfinder 237735 (same faction, not
--   killed in a live session) take the same row. Ours gave nothing.
-- A row changes only while it still holds the old value or is missing, so running it again changes nothing.
UPDATE `creature_onkill_reputation` SET `RewOnKillRepValue1` = 25
WHERE `creature_id` = 1853 AND `RewOnKillRepFaction1` = 529 AND `RewOnKillRepValue1` = 50;

INSERT IGNORE INTO `creature_onkill_reputation` (`creature_id`, `RewOnKillRepFaction1`, `RewOnKillRepFaction2`, `MaxStanding1`, `IsTeamAward1`,
    `RewOnKillRepValue1`, `MaxStanding2`, `IsTeamAward2`, `RewOnKillRepValue2`, `TeamDependent`) VALUES
(257901, 2827, 0, 7, 0, 5, 0, 0, 0, 0),
(257910, 2827, 0, 7, 0, 5, 0, 0, 0, 0),
(257915, 2827, 0, 7, 0, 5, 0, 0, 0, 0),
(257916, 2827, 0, 7, 0, 5, 0, 0, 0, 0),
(257861, 2827, 0, 7, 0, 25, 0, 0, 0, 0),
(237732, 576, 0, 7, 0, -25, 0, 0, 0, 0),
(237733, 576, 0, 7, 0, -25, 0, 0, 0, 0),
(237735, 576, 0, 7, 0, -25, 0, 0, 0, 0),
(237736, 576, 0, 7, 0, -25, 0, 0, 0, 0),
(237738, 576, 0, 7, 0, -25, 0, 0, 0, 0);
