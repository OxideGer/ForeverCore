-- Zul'Gurub: one High Priestess Arlokk a ring of the Gong of Bethekk.
-- The gong's goober event 9066 summons her from event_scripts (the forever TDB of 2026-10-14 carries the VMaNGOS row), and the
-- gong's script classic_go_gong_of_bethekk summons her too, at the same spot ten seconds later (added 2026-10-17, when this
-- tree did not carry the row). Every ring brought two. The script is kept: it owns the encounter state and the wipe reset.
DELETE FROM `event_scripts` WHERE `id` = 9066 AND `command` = 10 AND `datalong` = 14515;
