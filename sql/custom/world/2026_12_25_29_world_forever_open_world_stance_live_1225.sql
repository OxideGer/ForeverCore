-- Open-world creatures as live, part 3 (12-25): how NPCs stand and what they do. Safe to run again.

-- Stance and activity as live (captures 1-16 Dec 2026): StandState, EmoteState and mount read from the live create
-- packets of these spawns, the same value in at least 80 % of the captures that show them (at least 2 captures; at least 3
-- to take a state away). Spawns with a script that sets these themselves are left alone. A spawn without its own addon row
-- gets a copy of its template addon first, so nothing else changes.
-- Lumberjack 842: emote 0->234 (3/3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20045524);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20045477);
UPDATE `creature_addon` SET `emote`=234 WHERE `guid` IN (20045524, 20045477);
-- Lisan Pierce 1414: stand 0->1 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20086597);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (20086597);
-- Suzanne 1415: stand 0->1 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20089294);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (20089294);
-- Bronk Guzzlegear 1702: emote 0->1157 (5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20004091);
UPDATE `creature_addon` SET `emote`=1157 WHERE `guid` IN (20004091);
-- Defias Worker 1727: emote 0->233 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20089979);
UPDATE `creature_addon` SET `emote`=233 WHERE `guid` IN (20089979);
-- Peria Lamenur 2878: emote 21->0 (10 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20190228);
UPDATE `creature_addon` SET `emote`=0 WHERE `guid` IN (20190228);
-- Shadowforge Digger 4846: emote 0->233 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20008026);
UPDATE `creature_addon` SET `emote`=233 WHERE `guid` IN (20008026);
-- Shadowforge Digger 4846: emote 173->233 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20007068);
UPDATE `creature_addon` SET `emote`=233 WHERE `guid` IN (20007068);
-- Thrall 4949: emote 13->0 (8 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20004770);
UPDATE `creature_addon` SET `emote`=0 WHERE `guid` IN (20004770);
-- Holdout Warrior 6391: emote 4->0 (10 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20190229);
UPDATE `creature_addon` SET `emote`=0 WHERE `guid` IN (20190229);
-- Gamon 6466: stand 8->0 (8 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20012325);
UPDATE `creature_addon` SET `StandState`=0 WHERE `guid` IN (20012325);
-- Gnome Engineer 13000: emote 1->0 (10 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20190241);
UPDATE `creature_addon` SET `emote`=0 WHERE `guid` IN (20190241);
-- Gnome Engineer 13000: emote 133->0 (10 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20190236);
UPDATE `creature_addon` SET `emote`=0 WHERE `guid` IN (20190236);
-- Alard Schmied 28694: emote 0->233 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 2869400, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=28694;
UPDATE `creature_addon` SET `emote`=233 WHERE `guid` IN (2869400);
-- "Baroness" Llana 29534: stand 0->1 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 2953400, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=29534;
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (2953400);
-- Dalaran Citizen 32454: stand 0->5 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 3245407, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=32454;
UPDATE `creature_addon` SET `StandState`=5 WHERE `guid` IN (3245407);
-- Seiren 32604: stand 0->1 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 3260400, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=32604;
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (3260400);
-- Alchemist Burroughs 32735: stand 0->5 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 3273500, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=32735;
UPDATE `creature_addon` SET `StandState`=5 WHERE `guid` IN (3273500);
-- Archmage Rheaume  32740: stand 0->5 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 3274000, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=32740;
UPDATE `creature_addon` SET `StandState`=5 WHERE `guid` IN (3274000);
-- Furze 235909: stand 0->7 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (47600058);
UPDATE `creature_addon` SET `StandState`=7 WHERE `guid` IN (47600058);
-- Legashi Rogue 244129: stand 0->7 (2/2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48171352, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=244129;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48171353, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=244129;
UPDATE `creature_addon` SET `StandState`=7 WHERE `guid` IN (48171352, 48171353);
-- Legashi Satyr 244130: stand 0->7 (2/2/2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48171354, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=244130;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48171355, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=244130;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48171356, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=244130;
UPDATE `creature_addon` SET `StandState`=7 WHERE `guid` IN (48171354, 48171355, 48171356);
-- Derek Odds 252083: emote 0->234 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (25208300);
UPDATE `creature_addon` SET `emote`=234 WHERE `guid` IN (25208300);
-- Frankie 252168: stand 0->1 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200148);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (21200148);
-- Lily 252355: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200149);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (21200149);
-- Toby 252362: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200150);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (21200150);
-- Tara 252424: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200151);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (21200151);
-- Buddy 252425: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200152);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (21200152);
-- Nori 252435: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200156);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (21200156);
-- Aleister 252464: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (25246400);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (25246400);
-- Twiggy 252469: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200158);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (21200158);
-- Zara 252535: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48176011);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (48176011);
-- Grungle 255891: emote 0->69 (4 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (25589100);
UPDATE `creature_addon` SET `emote`=69 WHERE `guid` IN (25589100);
-- Dalaran Wizard 256359: stand 0->5 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 10760138, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=256359;
UPDATE `creature_addon` SET `StandState`=5 WHERE `guid` IN (10760138);
-- Turner's Mill Lumberjack 256434: emote 0->173 (2/2/2/2/2/2/2/2/2/2/2/2/2/2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169573);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169574);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169575);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169583);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169582);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169587);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169590);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169592);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169593);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169594);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169579);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169577);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169580);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169578);
UPDATE `creature_addon` SET `emote`=173 WHERE `guid` IN (48169573, 48169574, 48169575, 48169583, 48169582, 48169587, 48169590, 48169592, 48169593, 48169594, 48169579, 48169577, 48169580, 48169578);
-- Turner's Mill Lumberjack 256434: emote 0->69 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169588);
UPDATE `creature_addon` SET `emote`=69 WHERE `guid` IN (48169588);
-- Turner's Mill Lumberjack 256434: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169599);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (48169599);
-- Gur'dok 256658: emote 0->173 (4 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151072);
UPDATE `creature_addon` SET `emote`=173 WHERE `guid` IN (48151072);
-- Rog'mar Trainee 256749: emote 0->69 (2/2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151086);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151095);
UPDATE `creature_addon` SET `emote`=69 WHERE `guid` IN (48151086, 48151095);
-- Rog'mar Trainee 256749: stand 0->1 (3/3/3/3/2/2/2/2/2/2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151099);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151098);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151102);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151105);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151080);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151082);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151087);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151085);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151093);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151094);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (48151099, 48151098, 48151102, 48151105, 48151080, 48151082, 48151087, 48151085, 48151093, 48151094);
-- Rog'mar Trainee 256749: stand 0->8 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151097);
UPDATE `creature_addon` SET `StandState`=8 WHERE `guid` IN (48151097);
-- Twilight Neophyte 256798: emote 0->173 (7/6 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151108);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151109);
UPDATE `creature_addon` SET `emote`=173 WHERE `guid` IN (48151108, 48151109);
-- Twilight Neophyte 256798: stand 0->8 (4 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151114);
UPDATE `creature_addon` SET `StandState`=8 WHERE `guid` IN (48151114);
-- Apprentice Claire 256831: stand 0->8 (7 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (47222002);
UPDATE `creature_addon` SET `StandState`=8 WHERE `guid` IN (47222002);
-- Lieutenant Prenish 256840: mount 0->8469 (10 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (25684000);
UPDATE `creature_addon` SET `mount`=8469 WHERE `guid` IN (25684000);
-- Twilight Raider 256952: emote 0->69 (7/3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169109);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169099);
UPDATE `creature_addon` SET `emote`=69 WHERE `guid` IN (48169109, 48169099);
-- Muggol Breezebeard 257296: stand 0->8 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (25729600);
UPDATE `creature_addon` SET `StandState`=8 WHERE `guid` IN (25729600);
-- Redridge Prisoner 257900: emote 0->173 (4/4/4/4/4/4/4/4 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110021);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110032);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110008);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110035);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110015);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110023);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110034);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110037);
UPDATE `creature_addon` SET `emote`=173 WHERE `guid` IN (48110021, 48110032, 48110008, 48110035, 48110015, 48110023, 48110034, 48110037);
-- Shadowhide Bully 258038: emote 0->375 (3/3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110086);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110095);
UPDATE `creature_addon` SET `emote`=375 WHERE `guid` IN (48110086, 48110095);
-- Krol'dok Brute 258687: stand 0->1 (3/2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110071);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110098);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (48110071, 48110098);
-- Curly 258935: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (25893500);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (25893500);
-- Hurley 258963: stand 0->1 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (25896300);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (25896300);
-- Rog'mar Poacher 259052: stand 0->8 (5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151191);
UPDATE `creature_addon` SET `StandState`=8 WHERE `guid` IN (48151191);
-- Wildplains Huntress 259055: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151192);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (48151192);
-- Tunk 259256: emote 0->173 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110124);
UPDATE `creature_addon` SET `emote`=173 WHERE `guid` IN (48110124);
-- Farholde Laborer 259390: emote 0->173 (10/10/9/10/8/8 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48204115);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (25939000);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48204114);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48204113);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169144);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169145);
UPDATE `creature_addon` SET `emote`=173 WHERE `guid` IN (48204115, 25939000, 48204114, 48204113, 48169144, 48169145);
-- Gorgegut 259988: stand 0->1 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (25998800);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (25998800);
-- Scout Bolain 260026: stand 0->8 (11 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26002600);
UPDATE `creature_addon` SET `StandState`=8 WHERE `guid` IN (26002600);
-- Lieutenant Shelby 260062: mount 0->8469 (10 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26006200);
UPDATE `creature_addon` SET `mount`=8469 WHERE `guid` IN (26006200);
-- Argo Brinewhistle 260231: emote 0->93 (5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26023100);
UPDATE `creature_addon` SET `emote`=93 WHERE `guid` IN (26023100);
-- Clubtoe 260931: emote 0->233 (7 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151208);
UPDATE `creature_addon` SET `emote`=233 WHERE `guid` IN (48151208);
-- Twilight Brute 261710: emote 0->233 (6/5/6/5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151225);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151226);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151224);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151222);
UPDATE `creature_addon` SET `emote`=233 WHERE `guid` IN (48151225, 48151226, 48151224, 48151222);
-- Twilight Brute 261710: stand 0->8 (6/6/5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151223);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151221);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151220);
UPDATE `creature_addon` SET `StandState`=8 WHERE `guid` IN (48151223, 48151221, 48151220);
-- Empowered Brute 261711: stand 0->1 (6/3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48151234);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48169156);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (48151234, 48169156);
-- Sister Rowland 262031: stand 0->8 (10 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26203100);
UPDATE `creature_addon` SET `StandState`=8 WHERE `guid` IN (26203100);
-- Twilight Peon 262067: emote 0->173 (3/2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110010);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48110103);
UPDATE `creature_addon` SET `emote`=173 WHERE `guid` IN (48110010, 48110103);
-- Tessa Dawnbright 263089: emote 0->1037 (9 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26308900);
UPDATE `creature_addon` SET `emote`=1037 WHERE `guid` IN (26308900);
-- Picked Carcass 263316: stand 0->7 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (920010023);
UPDATE `creature_addon` SET `StandState`=7 WHERE `guid` IN (920010023);
-- Diseased Soldier 263611: stand 0->3 (10/10/10 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48204112);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (48204111);
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26361100);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (48204112, 48204111, 26361100);
-- Wounded Soldier 263614: stand 0->3 (8/4/4/3/4/8/3/3/3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48163000, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=263614;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48204105, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=263614;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48204109, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=263614;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48163001, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=263614;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48204107, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=263614;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 26361400, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=263614;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48204106, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=263614;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48204108, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=263614;
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48204110, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=263614;
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (48163000, 48204105, 48204109, 48163001, 48204107, 26361400, 48204106, 48204108, 48204110);
-- Sister 264632: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26463200);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26463200);
-- Leo 264634: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26463400);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26463400);
-- Buster 264636: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26463600);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26463600);
-- Callie 264638: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26463800);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26463800);
-- Bebe 264639: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26463900);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26463900);
-- High Order Mage 265675: emote 0->1096 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200316);
UPDATE `creature_addon` SET `emote`=1096 WHERE `guid` IN (21200316);
-- Seasoned Adventurer 265727: emote 0->1037 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200327);
UPDATE `creature_addon` SET `emote`=1037 WHERE `guid` IN (21200327);
-- Stormwind Harbor Guard 267007: mount 0->2410 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26700721);
UPDATE `creature_addon` SET `mount`=2410 WHERE `guid` IN (26700721);
-- Hadric Harlson 267009: stand 0->2 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200335);
UPDATE `creature_addon` SET `StandState`=2 WHERE `guid` IN (21200335);
-- Dakotah 269682: stand 0->3 (7 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26968200);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26968200);
-- Selene 269684: stand 0->3 (5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26968400);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26968400);
-- Katrixa 269687: stand 0->1 (5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26968700);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (26968700);
-- Sentry Dallon 269692: emote 0->1037 (5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26969200);
UPDATE `creature_addon` SET `emote`=1037 WHERE `guid` IN (26969200);
-- Sentry Munch 269693: stand 0->3 (5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26969300);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26969300);
-- Luna 269697: stand 0->3 (6 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26969700);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26969700);
-- Aedamas 269698: stand 0->3 (6 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26969800);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (26969800);
-- Thaddeus Brillyard 269699: emote 0->1096 (7 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (26969900);
UPDATE `creature_addon` SET `emote`=1096 WHERE `guid` IN (26969900);
-- Stormwind Crier 269863: mount 2404->0 (15 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48204000, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=269863;
UPDATE `creature_addon` SET `mount`=0 WHERE `guid` IN (48204000);
-- Rorschak 271036: stand 0->3 (2 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (21200643);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (21200643);
-- Abbot Schuncke 271742: stand 0->8 (5 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (27174200);
UPDATE `creature_addon` SET `StandState`=8 WHERE `guid` IN (27174200);
-- Tux 272309: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (27230900);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (27230900);
-- Mocha 272310: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (27231000);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (27231000);
-- Cappy 272614: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (27261400);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (27261400);
-- Princess 274081: stand 0->3 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (27408100);
UPDATE `creature_addon` SET `StandState`=3 WHERE `guid` IN (27408100);
-- Rosie 274872: stand 0->1 (6 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (27487200);
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (27487200);
-- Teller Althiellis 275214: stand 0->6 (3 captures)
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (27521400);
UPDATE `creature_addon` SET `StandState`=6 WHERE `guid` IN (27521400);
-- Haggard-Looking Man 277311: stand 0->1 (7 captures)
INSERT IGNORE INTO `creature_addon` (`guid`, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) SELECT 48166037, `PathId`, `mount`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras` FROM `creature_template_addon` WHERE `entry`=277311;
UPDATE `creature_addon` SET `StandState`=1 WHERE `guid` IN (48166037);
