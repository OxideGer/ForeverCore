-- Kill reputation the live servers sent that ours never gives (data: Efficient Games live captures, CC BY 4.0; builds 70450-71542,
-- each reputation change the server sent right after a kill). Nothing here changes a row that already exists.
--   Fleshflay Ravener 249228 and Eternal Sentry 249237: Argent Dawn 529 +5 (21 kills).
--   Deadwood Den Guardian 252063, Fel-Tender 252096 and Totemic 252116: Barkskin Burrow 2747 +5 (6 kills).
--   Magram Outrunner 255238 and Magram Guardian 255560: Gelkis Clan 92 +20, Magram Clan 93 -100, capped at Friendly (4) as the
--   classic Magram 4638-4645.
-- Rows without a known cap take 7 (no cap), as 2026_12_27_32 did. The Barrens Venture Co. (Ratchet +5) are in 2026_12_26_20.
INSERT IGNORE INTO `creature_onkill_reputation` (`creature_id`, `RewOnKillRepFaction1`, `RewOnKillRepFaction2`, `MaxStanding1`, `IsTeamAward1`,
    `RewOnKillRepValue1`, `MaxStanding2`, `IsTeamAward2`, `RewOnKillRepValue2`, `TeamDependent`) VALUES
(249228, 529, 0, 7, 0, 5, 0, 0, 0, 0),
(249237, 529, 0, 7, 0, 5, 0, 0, 0, 0),
(252063, 2747, 0, 7, 0, 5, 0, 0, 0, 0),
(252096, 2747, 0, 7, 0, 5, 0, 0, 0, 0),
(252116, 2747, 0, 7, 0, 5, 0, 0, 0, 0),
(255238, 92, 93, 4, 0, 20, 4, 0, -100, 0),
(255560, 92, 93, 4, 0, 20, 4, 0, -100, 0);
