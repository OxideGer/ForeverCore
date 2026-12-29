-- Holiday dates from the client (Holidays.db2, build 71346). These events kept old hand-set dates: Winter Veil started 31 hours
-- late and ran 42 hours long, Hallow's End, Midsummer and Love is in the Air started 16 hours late (Hallow's End also ended a day
-- early), and the US fireworks ran 24 hours from midnight instead of 18 from 06:00. With holidayStage 1 the server takes start and
-- length from the client each start (as it already does for the Lunar Festival, Harvest Festival, Noblegarden and the Darkmoon
-- Faire); the rows below hold the same values for anyone reading the table.
UPDATE `game_event` SET `holidayStage`=1, `start_time`='2026-12-15 06:00:00', `length`=25920 WHERE `eventEntry`=2  AND `holiday`=141; -- Feast of Winter Veil, 18 days
UPDATE `game_event` SET `holidayStage`=1, `start_time`='2026-10-18 04:00:00', `length`=21600 WHERE `eventEntry`=12 AND `holiday`=324; -- Hallow's End, 15 days
UPDATE `game_event` SET `holidayStage`=1, `start_time`='2026-06-21 04:00:00', `length`=20160 WHERE `eventEntry`=1  AND `holiday`=341; -- Midsummer Fire Festival, 14 days
UPDATE `game_event` SET `holidayStage`=1, `start_time`='2026-02-11 06:00:00', `length`=7200  WHERE `eventEntry`=8  AND `holiday`=335; -- Love is in the Air, 5 days
UPDATE `game_event` SET `holiday`=62, `holidayStage`=1, `start_time`='2026-07-04 06:00:00', `length`=1080 WHERE `eventEntry`=41 AND `holiday` IN (0,62); -- Fireworks Spectacular, 18 hours
