-- Pix Xizzix (227853, Booty Bay): sells the Damaged Undermine Supply Crate (293714) for 5 Tarnished Undermine Reals (client
-- ItemExtendedCost 9083 = currency 3469 x 5), as Efficient Games' EG Link vendor scans of live builds 71427 and 71542 show
-- (https://efficient.games, CC BY 4.0: price 5 Reals, stack 1). Blizzard's hotfix of 11 December 2026 changed the crate's contents
-- (ours: world 2026_12_25_55); our vendor list never had the crate itself. Safe to run again.
DELETE FROM `npc_vendor` WHERE `entry` = 227853 AND `item` = 293714 AND `type` = 1;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(227853,0,293714,0,0,9083,1,NULL,0,0,0);
