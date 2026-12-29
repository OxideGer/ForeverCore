-- Sonya Darkhallow: the third dark phase at 25%, and the Avatar of Vengeance after it instead of at once. Safe to run again.
-- EG Link 71619 (Efficient Games, CC BY 4.0): 3 pulls, 9 Enveloping Shadows 1292989 (3 a pull), 3 Avatars. Fight guides (method.gg,
-- neverff.com): the room goes dark at 75%, 50% and 25%, and phase 4 opens with Avatar of Vengeance (5 s stun, 99% less damage
-- while the add lives, more damage after). Timers inside the dark phase and after it are the DBM ones already used at 75%/50%.
-- Not built (no data): the Spirits of Vengeance 264530 the Avatar calls (spell 1292596; about 8 a pull, unkillable, Shadow Sphere
-- 1292604 as their attack, firing faster over time, gone when the Avatar dies) and the two Guardian Effigies 272552/272553 with
-- Mark of the Raven 1308915. Replaces world 2026_12_25_82 ids 61-66 (Avatar straight at 25%, BEST GUESS).
DELETE FROM `smart_scripts` WHERE `entryorguid` = 259912 AND `source_type` = 0 AND `id` BETWEEN 61 AND 79;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`comment`) VALUES
(259912,0,61,62,2,0,100,1,0,25,0,0,22,2,0,0,0,0,0,1,'Sonya Darkhallow - 25% health: third Enveloping Shadows (EG 71619: 3 casts a pull; guides: dark at 75/50/25%), phase 2'),
(259912,0,62,63,61,0,100,0,0,0,0,0,11,1292989,0,0,0,0,0,1,'Sonya Darkhallow - cast Enveloping Shadows'),
(259912,0,63,64,61,0,100,0,0,0,0,0,67,31,7250,7250,0,0,100,1,'Sonya Darkhallow - Shadow Barrage 1 at +7.25 s'),
(259912,0,64,65,61,0,100,0,0,0,0,0,67,32,13300,13300,0,0,100,1,'Sonya Darkhallow - Shadow Barrage 2 at +13.3 s'),
(259912,0,65,66,61,0,100,0,0,0,0,0,67,33,19350,19350,0,0,100,1,'Sonya Darkhallow - Shadow Barrage 3 at +19.35 s'),
(259912,0,66,0,61,0,100,0,0,0,0,0,67,34,25650,25650,0,0,100,1,'Sonya Darkhallow - Enveloping Shadows over at +25.65 s'),
(259912,0,67,0,59,0,100,0,31,0,0,0,11,1305053,0,0,0,0,0,1,'Sonya Darkhallow - Shadow Barrage (DBM)'),
(259912,0,68,0,59,0,100,0,32,0,0,0,11,1305053,0,0,0,0,0,1,'Sonya Darkhallow - Shadow Barrage (DBM)'),
(259912,0,69,0,59,0,100,0,33,0,0,0,11,1305053,0,0,0,0,0,1,'Sonya Darkhallow - Shadow Barrage (DBM)'),
(259912,0,70,71,59,0,100,0,34,0,0,0,22,6,0,0,0,0,0,1,'Sonya Darkhallow - after the third Enveloping Shadows: phase 6 (guides: Avatar near the start of phase 4)'),
(259912,0,71,72,61,0,100,0,0,0,0,0,11,1292836,2,0,0,0,0,1,'Sonya Darkhallow - Avatar of Vengeance: she takes 99% less damage while the Avatar lives (guides)'),
(259912,0,72,73,61,0,100,0,0,0,0,0,11,1285606,2,0,0,0,0,1,'Sonya Darkhallow - Avatar of Vengeance: she is stunned (5 s, guides)'),
(259912,0,73,0,61,0,100,0,0,0,0,0,12,261108,4,5000,0,0,1,1,'Sonya Darkhallow - Avatar of Vengeance: summon the Avatar (live spell 1295565 summons 261108)'),
(259912,0,74,75,82,0,100,0,261108,0,0,0,28,1292836,0,0,0,0,0,1,'Sonya Darkhallow - Avatar dies: damage taken back to normal (guides)'),
(259912,0,75,76,61,0,100,0,0,0,0,0,28,1285606,0,0,0,0,0,1,'Sonya Darkhallow - Avatar dies: stun ends'),
(259912,0,76,0,61,0,100,0,0,0,0,0,11,1285610,2,0,0,0,0,1,'Sonya Darkhallow - Avatar dies: she gains Avatar of Vengeance, +10% damage (live aura)'),
(259912,0,77,0,0,32,100,0,15000,15000,21200,21200,11,1292753,0,0,0,0,0,2,'Sonya Darkhallow - phase 6: Forceful Kick on victim (DBM timer after Enveloping Shadows)'),
(259912,0,78,0,0,32,100,0,15900,15900,21200,21200,11,1292387,0,0,0,0,0,2,'Sonya Darkhallow - phase 6: Shadow Strike right after the Kick (DBM)'),
(259912,0,79,0,0,32,100,0,20400,20400,30250,30250,11,1292396,0,0,0,0,0,1,'Sonya Darkhallow - phase 6: Fan of Knives (DBM timer)');
