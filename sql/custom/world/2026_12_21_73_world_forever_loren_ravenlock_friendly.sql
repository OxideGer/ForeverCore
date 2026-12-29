-- Loren Ravenlock (268044, Nordrassil summit, Mount Hyjal) was hostile to everyone (faction 14, from the early Forever spawn
-- import), so players who brought her their raid tier tokens were attacked (Discord 12-21). On live she gives the token quests
-- to both sides (EG Link quest records: The Eyes of the Spire 98969/98970/98974, The Weight of the World 99004, raceMask all), so
-- she gets faction 35 like the other Mount Hyjal quest givers (2026_12_11_45). Her quests are not in our world yet: their rewards
-- are not in any data we hold. Quest records: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf. Safe to run again.
UPDATE `creature_template` SET `faction` = 35 WHERE `entry` = 268044;
