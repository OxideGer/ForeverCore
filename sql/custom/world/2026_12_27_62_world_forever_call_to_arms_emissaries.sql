-- Call to Arms follow-up to world 2026_12_27_61 (Classic rotation: Arathi Basin week from 2026-04-28 08:00, Warsong Gulch week from
-- 2026-05-05 08:00, Darkspear Islands week from 2026-04-21 08:00, each every 21 days).
-- 1. Alterac Valley has no Call to Arms in the client's rotation, so its event (Stormpike/Frostwolf emissaries and banners) ends
--    where the rotation began; the row stays for reference.
-- 2. Event 121 (the Theramore Emissary steps aside while a Call to Arms emissary stands on its spot) followed the old three-event
--    schedule. It now covers the Arathi and Warsong weeks together: 14 days on from 2026-04-28 08:00, then the Darkspear week off.
UPDATE `game_event` SET `end_time`='2026-04-21 08:00:00' WHERE `eventEntry`=18;
UPDATE `game_event` SET `start_time`='2026-04-28 08:00:00', `occurence`=30240, `length`=20160 WHERE `eventEntry`=121;
