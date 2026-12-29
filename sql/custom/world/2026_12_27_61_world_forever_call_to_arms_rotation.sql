-- Call to Arms on the client's Classic rotation (Holidays.db2 71346): Arathi Basin 1841 from 2026-04-28 08:00 and Warsong Gulch
-- 1842 from 2026-05-05 08:00, each one week on and two weeks off (the third week is Darkspear Islands 1840, which we don't have).
-- The old rows used holidays 284/285, which the battleground code never matched, so Call to Arms never ran. Alterac Valley (18,
-- holiday 283) has no Classic Call to Arms; its row stays but no longer links to the battleground.
UPDATE `game_event` SET `holiday`=1842, `holidayStage`=1, `start_time`='2026-05-05 08:00:00', `occurence`=30240, `length`=10080,
  `description`='Call to Arms: Warsong Gulch' WHERE `eventEntry`=19;
UPDATE `game_event` SET `holiday`=1841, `holidayStage`=1, `start_time`='2026-04-28 08:00:00', `occurence`=30240, `length`=10080,
  `description`='Call to Arms: Arathi Basin' WHERE `eventEntry`=20;
