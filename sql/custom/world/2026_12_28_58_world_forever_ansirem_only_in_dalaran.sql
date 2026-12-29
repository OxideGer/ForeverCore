-- WoW Forever: Archmage Ansirem Runeweaver 2543 stood twice. Live has him only up in Dalaran at 385.1,386.8,110.9 (two sessions, the same spot
-- as our spawn 43000436). Our old 1.12 spawn down on the crater floor (34.9,255.9, guid 20016808) is never there on live, although several
-- sessions watched that spot. His quests (602 Magical Analysis, 603 Ansirem's Key, 94912 Child of Nature) go by his entry, so the spawn
-- in the city keeps them all. No pool, script, event or formation used the old guid. Undo: ow7-1225-UNDO-2026_12_28_58.sql. Safe to run again.
DELETE FROM `creature` WHERE `guid`=20016808 AND `id`=2543;
