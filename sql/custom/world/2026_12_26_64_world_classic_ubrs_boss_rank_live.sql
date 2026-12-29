-- Classic 1.60: the Upper Blackrock Spire bosses are elites on live, not "boss" rank. EG Link creature_details (the players'
-- game caches, CC BY 4.0) give classification 1 for General Drakkisath, Pyroguard Emberseer, Warchief Rend Blackhand, The Beast
-- and Lord Victor Nefarius (the event's speaker); ours had the vanilla rank 3 from 2026_10_11_01. The client shows the rank
-- (skull vs elite dragon) and the corpse decay time follows it. Every other creature in BRD, LBRS, UBRS, Stratholme,
-- Scholomance, Dire Maul and the nine Forever dungeons already has its live rank and creature type.
UPDATE `creature_template` SET `Classification` = 1 WHERE `entry` IN (10363,9816,10429,10430,10162) AND `Classification` = 3;
