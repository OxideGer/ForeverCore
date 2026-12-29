-- The Timbermaw camp in Azshara (Elder Bramblesnap 235906, Furze 235909, Gatekeeper Rageroar 236573, Lorekeeper Nok 249853)
-- came with faction 35, friendly to everyone whatever their Timbermaw Hold standing. On live they follow Timbermaw Hold
-- standing like Gorn One Eye, Kernda and Meilosh (faction 414): EG Link sees the first three Unfriendly to a Horde player who
-- had not earned Timbermaw standing yet (builds 71346 and 71542), and live data of 16 December shows a player at
-- Unfriendly killing Lorekeeper Nok for -125 Timbermaw Hold, which faction 35 does not allow. Their quests reward Timbermaw
-- Hold reputation. Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0.
-- A creature changes only while it still has faction 35, so running it again changes nothing.
UPDATE `creature_template` SET `faction` = 414 WHERE `entry` IN (235906, 235909, 236573, 249853) AND `faction` = 35;

INSERT IGNORE INTO `creature_onkill_reputation` (`creature_id`, `RewOnKillRepFaction1`, `RewOnKillRepFaction2`, `MaxStanding1`, `IsTeamAward1`,
    `RewOnKillRepValue1`, `MaxStanding2`, `IsTeamAward2`, `RewOnKillRepValue2`, `TeamDependent`) VALUES
(249853, 576, 0, 7, 0, -125, 0, 0, 0, 0);
