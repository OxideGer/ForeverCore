-- New Year's Eve fireworks and Toasting Goblets never appeared. The VMaNGOS events 6 "Fireworks" and 39 "Post Firework Toasting
-- Goblets" are world events (world_event 1) that the VMaNGOS core starts itself (HardcodedEvents.cpp FireworksShow /
-- ToastingGoblets: on New Year's Eve, between 18:00 and 06:59, fireworks for the first 10 minutes of each hour, goblets after).
-- Our core starts a world event only from game_event_prerequisite (none here) or a GM command, so neither ever ran. The 26 Cheer
-- Speakers (180749, go_cheer_speaker) in the capitals and Booty Bay belong to event 6, and their script already fires the show
-- in the first 10 minutes of every hour (plus the big one at 00:10:30) while event 6 runs.
-- Here event 6 becomes a normal yearly event over the New Year's Eve night, 12-31 18:00 to 01-01 07:00 (VMaNGOS's hours), so the
-- speakers come and fire on their own. The 428 Toasting Goblets (180754) move from event 39 to event 6: they stand out for the
-- whole night instead of 10 minutes after each show (a timed event cannot repeat hourly only on that one night). Lunar New Year,
-- 4 July and 30 September fireworks (VMaNGOS also ran them then) stay off: the speaker script only reads event 6.
-- Safe to run again.
UPDATE `game_event` SET `start_time`='2026-12-31 18:00:00', `end_time`='2037-01-01 07:00:00', `occurence`=525600, `length`=780,
    `world_event`=0, `description`='Fireworks (New Year''s Eve night)' WHERE `eventEntry`=6;
INSERT IGNORE INTO `game_event_gameobject` (`eventEntry`,`guid`) SELECT 6, `guid` FROM `gameobject` WHERE `id`=180754;
DELETE FROM `game_event_gameobject` WHERE `eventEntry`=39 AND `guid` IN (SELECT `guid` FROM `gameobject` WHERE `id`=180754);
