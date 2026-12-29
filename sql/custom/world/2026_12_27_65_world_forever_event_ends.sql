-- World events from 26 December to the end of March: three ends that did not fit.
--
-- 1. Darkmoon Faire building (23 Elwynn, 24 Mulgore). Since 2026_11_12_02 these ran on the faire's own client dates, so the
--    "DARKMOON FAIRE - Coming Soon!" signs, loaded wagons, crates and the eight building carnies stood among the open faire
--    for its whole week. The server now runs them right before the faire opens and ends them when it opens
--    (GameEventMgr leadIn). Their length is that setup time: 3 days, Friday 04:00 to the faire's Monday 04:00, as the rows'
--    own start dates had it (building 3 days before the faire). Next runs: Elwynn 2027-01-01 to 01-04, Mulgore
--    2027-02-05 to 02-08, Elwynn 2027-03-05 to 03-08 (realm time).
UPDATE `game_event` SET `length` = 4320 WHERE `eventEntry` IN (23, 24) AND `holiday` IN (263, 264) AND `holidayStage` = 1;

-- 2. Feast of Winter Veil: Gifts (21: the presents under the trees, the two Greatfather Winter's Helpers and quests 8827/8828)
--    ran to 3 January 00:00, but Winter Veil itself (event 2, client holiday 141: 15 December 06:00 + 432 hours) ends on
--    2 January 06:00. For 18 hours the presents and helpers stood with no tree, decorations or Greatfather Winter.
--    Now the gifts end together with Winter Veil: 25 December 00:00 + 8 days 6 hours.
UPDATE `game_event` SET `length` = 11880 WHERE `eventEntry` = 21 AND `start_time` = '2026-12-25 00:00:00';

-- 3. Fishing seasons (45 Raw Summer Bass from 20 March 10:00, 46 Winter Squid from 23 September 09:00) were each 182.5 days
--    long, so both fish were caught from 20 to 24 March and neither from 19 to 23 September. Each season now ends when the
--    other one starts.
UPDATE `game_event` SET `length` = 256380 WHERE `eventEntry` = 46 AND `start_time` = '2026-09-23 09:00:00';
UPDATE `game_event` SET `length` = 269220 WHERE `eventEntry` = 45 AND `start_time` = '2026-03-20 10:00:00';
