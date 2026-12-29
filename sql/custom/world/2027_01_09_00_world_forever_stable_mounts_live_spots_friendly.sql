-- Display mounts at the horse, kodo and raptor vendors (Discord 12-25: horses standing inside each other at Menethil and
-- Southshore, horses that players can kill at Goldshire). Safe to run again.
-- Spots and facings are the creature positions in our live packet captures (Menethil 2 visits, Southshore 10, Ironforge 6).
--
-- 1) Menethil Harbor, Unger Statforth: the Black Stallion 268313 and the Brown Horse 268314 (2026_11_20_93) were put on the
--    Chestnut Mare 268316's spot. Live has the three apart, and the Pinto 268318 4 yd west of ours. The classic Black Stallion
--    5404 and Brown Horse 12376 stood exactly on the live spots of 268313 and 268314 and are not in any capture: they go.
UPDATE `creature` SET `position_x`=-3635.9, `position_y`=-724.1, `position_z`=10.0, `orientation`=4.33 WHERE `guid`=47600405 AND `id`=268313;
UPDATE `creature` SET `position_x`=-3638.7, `position_y`=-714.8, `position_z`=9.9, `orientation`=4.29 WHERE `guid`=47600406 AND `id`=268314;
UPDATE `creature` SET `position_x`=-3644.7, `position_y`=-720.1, `position_z`=10.0, `orientation`=4.15 WHERE `guid`=26831600 AND `id`=268316;
UPDATE `creature` SET `position_x`=-3650.1, `position_y`=-728.0, `position_z`=10.8, `orientation`=1.57 WHERE `guid`=9953212 AND `id`=268318;
DELETE FROM `creature_addon` WHERE `guid` IN (20009536,20009564);
-- The classic Palomino 5406 stood still on the live spot of 268316; live has it walking about in front of the stable
-- (9 sightings between -3657/-3639 x and -755/-735 y), so it gets that area as its home with a 10 yd wander.
UPDATE `creature` SET `position_x`=-3647.9, `position_y`=-744.6, `position_z`=9.85, `wander_distance`=10, `MovementType`=1 WHERE `guid`=20009471 AND `id`=5406;
DELETE FROM `creature` WHERE (`guid`,`id`) IN ((20009536,5404),(20009564,12376));

-- 2) Southshore, Merideth Carlson: the Brown Horse 276788 and the Pinto 276789 (2026_11_20_93) shared one spot.
UPDATE `creature` SET `position_x`=-786.3, `position_y`=-607.0, `position_z`=15.2, `orientation`=5.46 WHERE `guid`=47600409 AND `id`=276788;
UPDATE `creature` SET `position_x`=-779.3, `position_y`=-610.0, `position_z`=15.2, `orientation`=2.34 WHERE `guid`=47600410 AND `id`=276789;

-- 3) Ironforge, Milli Featherwhistle: the classic Swift Green Mechanostrider 14553 stood on the live spot of the Forever one
--    276736 (ours 4.6 yd off) and is not in any capture.
UPDATE `creature` SET `position_x`=-5449.3, `position_y`=-614.8, `position_z`=394.5, `orientation`=3.68 WHERE `guid`=48199500 AND `id`=276736;
DELETE FROM `creature_addon` WHERE `guid`=20095114;
DELETE FROM `creature` WHERE `guid`=20095114 AND `id`=14553;

-- 4) Orgrimmar: classic display mounts on the very spot of a Forever one (0.2-0.5 yd): Violet/Emerald/Turquoise Raptor
--    12350/12346/12349 under the Riding Raptors 267298/267291/267297 at Zjolnir (public Forever data places the Forever
--    ones there), and the classic Swift Timber Wolf 14539 under the Timber Riding Wolf 267301 at Ogunaro (the Forever Swift
--    Timber Wolf 276832 stands 11 yd away).
DELETE FROM `creature_addon` WHERE `guid` IN (20006406,20006407,20006408,20095100);
DELETE FROM `creature` WHERE (`guid`,`id`) IN ((20006406,12349),(20006407,12346),(20006408,12350),(20095100,14539));

-- 5) Display mounts players could attack: Goldshire (Katie Hunter) had Stormwind 12 / Alliance 189 factions, Thunder Bluff
--    (Harb Clawhoof) 104 and Tylana Clawhoof's kodos Orgrimmar 29, so the other side could kill them. Every other display
--    mount at our vendors is 35 (friendly to all), and live shows the Southshore ones friendly to Horde players too.
--    Goldshire: the faction the teran report shows; kodos: INFERRED from the same rule (live only seen by Horde players).
UPDATE `creature_template` SET `faction`=35 WHERE `entry` IN (267674,267677,267678,276785,276786,276787) AND `faction` IN (12,189);
UPDATE `creature_template` SET `faction`=35 WHERE `entry` IN (267216,267226,267227) AND `faction`=104;
UPDATE `creature_template` SET `faction`=35 WHERE `entry` IN (269138,269139,269140,269141) AND `faction`=29;
