-- Stormwind: Miss Danna's school trip. Miss Danna (3513, spawn 20084028) walks her path through the city, but her seven pupils
-- (Pat, Andi, Mikey, Geoff, Twain, Steven, Jimmy) stood on her starting spot (aithien, Discord 2026-12-21): they were spawned on
-- her point with no movement and no formation. They now follow her in a half circle 2 yards behind and beside her, and join a
-- fight together with her (groupAI 515 = assist each other + follow the leader on her path).
-- Layout from VMaNGOS 1.12 (world migration 20210810191400 "Convert Stormwind School Trip to Creature Groups": leader 84028,
-- distance 2, angles in radians), converted to our spawn ids (VMaNGOS guid + 20,000,000) and to degrees (our angle column).
-- Safe to run again.
DELETE FROM `creature_formations` WHERE `leaderGUID`=20084028 OR `memberGUID` IN (20084028,20087023,20087082,20087088,20087089,20087090,20087091,20087092);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(20084028,20084028,0,0,515,0,0),
(20084028,20087089,2,269.86,515,0,0),  -- Steven
(20084028,20087091,2,229.18,515,0,0),  -- Andi
(20084028,20087092,2,200.54,515,0,0),  -- Pat
(20084028,20087088,2,179.91,515,0,0),  -- Mikey
(20084028,20087023,2,143.24,515,0,0),  -- Geoff
(20084028,20087090,2,114.59,515,0,0),  -- Twain
(20084028,20087082,2,89.95,515,0,0);   -- Jimmy
