-- WoW Forever: the Watchers (faction 2819) reputation for the five opening bosses of the Barrow Deeps. Ours gave the Watchers
-- nothing for any kill, so Honored (9,000), which the Intricate Filigree for Secret of the Barrow Deeps (96266) needs, could
-- only come from the one Unsullied Owl Statuette hand-in (1,500).
-- INFERRED from one guide: 770 per kill for Chillhowl, Elder Tangleclaw, Amethrax, Khalith the Dreadspinner and Well of Sorrow
-- (https://www.method.gg/wow-forever/the-watchers-reputation-guide-and-all-reputation-rewards-in-wow-forever, read 12-25).
-- No live capture has a Watchers kill yet; correct the value here when one does. No cap given for bosses (7 = Exalted).
-- Not done: trash. Guides say trash reputation stops at Friendly but give no amount.
-- A row is only added where the boss has none, so running it again changes nothing.
INSERT IGNORE INTO `creature_onkill_reputation` (`creature_id`, `RewOnKillRepFaction1`, `RewOnKillRepFaction2`, `MaxStanding1`, `IsTeamAward1`,
    `RewOnKillRepValue1`, `MaxStanding2`, `IsTeamAward2`, `RewOnKillRepValue2`, `TeamDependent`) VALUES
(259867, 2819, 0, 7, 0, 770, 0, 0, 0, 0),
(259904, 2819, 0, 7, 0, 770, 0, 0, 0, 0),
(259907, 2819, 0, 7, 0, 770, 0, 0, 0, 0),
(259902, 2819, 0, 7, 0, 770, 0, 0, 0, 0),
(259866, 2819, 0, 7, 0, 770, 0, 0, 0, 0);
