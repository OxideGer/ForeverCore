-- Open-world fixes 12-25 (b): the camp Repair Bot from live, and creature fixes from VMaNGOS and cMaNGOS that our data lacked. Safe to run again.

-- 1) Repair Bot 254695: the camp feature summoned by 1307385 ("Requires a Campfire nearby", may replace a Reagent Bot). Our camp
--    placement script refuses the spell while the creature has no template (BUGS row 670: "waits for data"). EG Link 71427 now has
--    it: Repair Bot, level 25, mechanical, friendly, display 138344 at scale 0.5, merchant that repairs, 65 items.
--    Template copied from the Reagent Bot 242498 (same faction, flags, level 25 row, movement) with the live npcflag vendor+repair,
--    difficulty 335601 and display. Model 16735 is used by no other display, so its bounds are INFERRED (the Reagent Bot's at the
--    0.5 display scale). Restock times of the two limited items follow the vanilla engineering vendors (2 h / 3 h).
--    Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0, EG Link (github.com/JIVESCORP/eg-link-output-wowf).
DELETE FROM `creature_template` WHERE `entry`=254695;
CREATE TEMPORARY TABLE `tmp_owc1225d` AS SELECT * FROM `creature_template` WHERE `entry`=242498;
UPDATE `tmp_owc1225d` SET `entry`=254695, `name`='Repair Bot', `npcflag`=4224, `VerifiedBuild`=71427;
INSERT INTO `creature_template` SELECT * FROM `tmp_owc1225d`;
DROP TEMPORARY TABLE `tmp_owc1225d`;
DELETE FROM `creature_template_difficulty` WHERE `Entry`=254695;
CREATE TEMPORARY TABLE `tmp_owc1225d` AS SELECT * FROM `creature_template_difficulty` WHERE `Entry`=242498;
UPDATE `tmp_owc1225d` SET `Entry`=254695, `CreatureDifficultyID`=335601, `VerifiedBuild`=71427;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_owc1225d`;
DROP TEMPORARY TABLE `tmp_owc1225d`;
DELETE FROM `creature_template_model` WHERE `CreatureID`=254695;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (254695,0,138344,1,1,71427);
DELETE FROM `creature_model_info` WHERE `DisplayID`=138344;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES (138344,0.3001,0.375,0,0);
DELETE FROM `creature_classic_level` WHERE `entry`=254695;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (254695,25,25);
DELETE FROM `npc_vendor` WHERE `entry`=254695;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(254695,1,10284,0,0,0,1,NULL,0,0,71427),
(254695,2,10290,0,0,0,1,NULL,0,0,71427),
(254695,3,10647,0,0,0,1,NULL,0,0,71427),
(254695,4,10648,0,0,0,1,NULL,0,0,71427),
(254695,5,11291,0,0,0,1,NULL,0,0,71427),
(254695,6,14341,0,0,0,1,NULL,0,0,71427),
(254695,7,159,0,0,0,1,NULL,0,0,71427),
(254695,8,16583,0,0,0,1,NULL,0,0,71427),
(254695,9,17020,0,0,0,1,NULL,0,0,71427),
(254695,10,17021,0,0,0,1,NULL,0,0,71427),
(254695,11,17026,0,0,0,1,NULL,0,0,71427),
(254695,12,17028,0,0,0,1,NULL,0,0,71427),
(254695,13,17029,0,0,0,1,NULL,0,0,71427),
(254695,14,17030,0,0,0,1,NULL,0,0,71427),
(254695,15,17031,0,0,0,1,NULL,0,0,71427),
(254695,16,17032,0,0,0,1,NULL,0,0,71427),
(254695,17,17033,0,0,0,1,NULL,0,0,71427),
(254695,18,17034,0,0,0,1,NULL,0,0,71427),
(254695,19,17035,0,0,0,1,NULL,0,0,71427),
(254695,20,17036,0,0,0,1,NULL,0,0,71427),
(254695,21,17037,0,0,0,1,NULL,0,0,71427),
(254695,22,17038,0,0,0,1,NULL,0,0,71427),
(254695,23,18567,0,0,0,1,NULL,0,0,71427),
(254695,24,21099,0,0,0,1,NULL,0,0,71427),
(254695,25,21177,0,0,0,1,NULL,0,0,71427),
(254695,26,21219,0,0,0,1,NULL,0,0,71427),
(254695,27,2320,0,0,0,1,NULL,0,0,71427),
(254695,28,2321,0,0,0,1,NULL,0,0,71427),
(254695,29,2324,0,0,0,1,NULL,0,0,71427),
(254695,30,2325,0,0,0,1,NULL,0,0,71427),
(254695,31,253665,0,0,0,1,NULL,0,0,71427),
(254695,32,253668,0,0,0,1,NULL,0,0,71427),
(254695,33,2604,0,0,0,1,NULL,0,0,71427),
(254695,34,2605,0,0,0,1,NULL,0,0,71427),
(254695,35,2678,0,0,0,1,NULL,0,0,71427),
(254695,36,2692,0,0,0,1,NULL,0,0,71427),
(254695,37,272941,0,0,0,1,NULL,0,0,71427),
(254695,38,273636,0,0,0,1,NULL,0,0,71427),
(254695,39,2880,0,0,0,1,NULL,0,0,71427),
(254695,40,2901,0,0,0,1,NULL,0,0,71427),
(254695,41,3466,0,0,0,1,NULL,0,0,71427),
(254695,42,3713,0,0,0,1,NULL,0,0,71427),
(254695,43,3857,0,0,0,1,NULL,0,0,71427),
(254695,44,4289,0,0,0,1,NULL,0,0,71427),
(254695,45,4291,0,0,0,1,NULL,0,0,71427),
(254695,46,4340,0,0,0,1,NULL,0,0,71427),
(254695,47,4341,0,0,0,1,NULL,0,0,71427),
(254695,48,4342,0,0,0,1,NULL,0,0,71427),
(254695,49,4357,3,7200,0,1,NULL,0,0,71427),
(254695,50,4364,3,10800,0,1,NULL,0,0,71427),
(254695,51,4399,0,0,0,1,NULL,0,0,71427),
(254695,52,4400,0,0,0,1,NULL,0,0,71427),
(254695,53,4470,0,0,0,1,NULL,0,0,71427),
(254695,54,4471,0,0,0,1,NULL,0,0,71427),
(254695,55,4536,0,0,0,1,NULL,0,0,71427),
(254695,56,5565,0,0,0,1,NULL,0,0,71427),
(254695,57,5956,0,0,0,1,NULL,0,0,71427),
(254695,58,6256,0,0,0,1,NULL,0,0,71427),
(254695,59,6260,0,0,0,1,NULL,0,0,71427),
(254695,60,6261,0,0,0,1,NULL,0,0,71427),
(254695,61,6529,0,0,0,1,NULL,0,0,71427),
(254695,62,6530,0,0,0,1,NULL,0,0,71427),
(254695,63,6532,0,0,0,1,NULL,0,0,71427),
(254695,64,7005,0,0,0,1,NULL,0,0,71427),
(254695,65,8343,0,0,0,1,NULL,0,0,71427);

-- 2) Creature resistances as VMaNGOS corrected them on 14 Dec 2026 (core 0b25313, values from 2.5 for mobs
--    that were not mind controlled in 1.13 or 1.14): 265 school values on 111 creatures (Stormwind guards and Watchers,
--    Defias, Scarlet, ...). Ours still had VMaNGOS's older values (e.g. Watcher fire/arcane 100, Mathias Shaw 10 in five schools).
--    A value 0 removes our row. Facts from VMaNGOS (github.com/vmangos/core, GPL-2.0).
DELETE FROM `creature_template_resistance` WHERE
 (`CreatureID`=264 AND `School`=2)
 OR (`CreatureID`=264 AND `School`=6)
 OR (`CreatureID`=327 AND `School`=2)
 OR (`CreatureID`=332 AND `School`=2)
 OR (`CreatureID`=332 AND `School`=3)
 OR (`CreatureID`=332 AND `School`=4)
 OR (`CreatureID`=332 AND `School`=5)
 OR (`CreatureID`=332 AND `School`=6)
 OR (`CreatureID`=487 AND `School`=6)
 OR (`CreatureID`=488 AND `School`=6)
 OR (`CreatureID`=489 AND `School`=6)
 OR (`CreatureID`=490 AND `School`=6)
 OR (`CreatureID`=494 AND `School`=2)
 OR (`CreatureID`=494 AND `School`=6)
 OR (`CreatureID`=495 AND `School`=2)
 OR (`CreatureID`=495 AND `School`=6)
 OR (`CreatureID`=499 AND `School`=2)
 OR (`CreatureID`=499 AND `School`=6)
 OR (`CreatureID`=634 AND `School`=2)
 OR (`CreatureID`=634 AND `School`=3)
 OR (`CreatureID`=634 AND `School`=4)
 OR (`CreatureID`=634 AND `School`=5)
 OR (`CreatureID`=634 AND `School`=6)
 OR (`CreatureID`=636 AND `School`=2)
 OR (`CreatureID`=636 AND `School`=3)
 OR (`CreatureID`=636 AND `School`=4)
 OR (`CreatureID`=636 AND `School`=5)
 OR (`CreatureID`=636 AND `School`=6)
 OR (`CreatureID`=657 AND `School`=2)
 OR (`CreatureID`=657 AND `School`=3)
 OR (`CreatureID`=657 AND `School`=4)
 OR (`CreatureID`=657 AND `School`=5)
 OR (`CreatureID`=657 AND `School`=6)
 OR (`CreatureID`=820 AND `School`=6)
 OR (`CreatureID`=821 AND `School`=6)
 OR (`CreatureID`=826 AND `School`=2)
 OR (`CreatureID`=826 AND `School`=6)
 OR (`CreatureID`=827 AND `School`=2)
 OR (`CreatureID`=827 AND `School`=6)
 OR (`CreatureID`=828 AND `School`=2)
 OR (`CreatureID`=828 AND `School`=6)
 OR (`CreatureID`=840 AND `School`=2)
 OR (`CreatureID`=840 AND `School`=6)
 OR (`CreatureID`=869 AND `School`=6)
 OR (`CreatureID`=870 AND `School`=6)
 OR (`CreatureID`=874 AND `School`=6)
 OR (`CreatureID`=876 AND `School`=6)
 OR (`CreatureID`=878 AND `School`=6)
 OR (`CreatureID`=885 AND `School`=2)
 OR (`CreatureID`=885 AND `School`=6)
 OR (`CreatureID`=886 AND `School`=2)
 OR (`CreatureID`=886 AND `School`=6)
 OR (`CreatureID`=887 AND `School`=2)
 OR (`CreatureID`=887 AND `School`=6)
 OR (`CreatureID`=888 AND `School`=2)
 OR (`CreatureID`=888 AND `School`=6)
 OR (`CreatureID`=999 AND `School`=2)
 OR (`CreatureID`=999 AND `School`=6)
 OR (`CreatureID`=1652 AND `School`=6)
 OR (`CreatureID`=1729 AND `School`=2)
 OR (`CreatureID`=1729 AND `School`=3)
 OR (`CreatureID`=1729 AND `School`=4)
 OR (`CreatureID`=1729 AND `School`=5)
 OR (`CreatureID`=1729 AND `School`=6)
 OR (`CreatureID`=1738 AND `School`=6)
 OR (`CreatureID`=1744 AND `School`=6)
 OR (`CreatureID`=1750 AND `School`=2)
 OR (`CreatureID`=1750 AND `School`=3)
 OR (`CreatureID`=1750 AND `School`=4)
 OR (`CreatureID`=1750 AND `School`=5)
 OR (`CreatureID`=1750 AND `School`=6)
 OR (`CreatureID`=1751 AND `School`=2)
 OR (`CreatureID`=1751 AND `School`=3)
 OR (`CreatureID`=1751 AND `School`=4)
 OR (`CreatureID`=1751 AND `School`=5)
 OR (`CreatureID`=1751 AND `School`=6)
 OR (`CreatureID`=1756 AND `School`=2)
 OR (`CreatureID`=1756 AND `School`=3)
 OR (`CreatureID`=1756 AND `School`=4)
 OR (`CreatureID`=1756 AND `School`=5)
 OR (`CreatureID`=1756 AND `School`=6)
 OR (`CreatureID`=1867 AND `School`=4)
 OR (`CreatureID`=1888 AND `School`=4)
 OR (`CreatureID`=1889 AND `School`=4)
 OR (`CreatureID`=1912 AND `School`=4)
 OR (`CreatureID`=1913 AND `School`=4)
 OR (`CreatureID`=1914 AND `School`=4)
 OR (`CreatureID`=1915 AND `School`=4)
 OR (`CreatureID`=1920 AND `School`=4)
 OR (`CreatureID`=2142 AND `School`=2)
 OR (`CreatureID`=2142 AND `School`=6)
 OR (`CreatureID`=2271 AND `School`=4)
 OR (`CreatureID`=2272 AND `School`=4)
 OR (`CreatureID`=2358 AND `School`=4)
 OR (`CreatureID`=2470 AND `School`=2)
 OR (`CreatureID`=2470 AND `School`=6)
 OR (`CreatureID`=2628 AND `School`=4)
 OR (`CreatureID`=2691 AND `School`=6)
 OR (`CreatureID`=2692 AND `School`=6)
 OR (`CreatureID`=2693 AND `School`=6)
 OR (`CreatureID`=2694 AND `School`=6)
 OR (`CreatureID`=3441 AND `School`=2)
 OR (`CreatureID`=3441 AND `School`=3)
 OR (`CreatureID`=3441 AND `School`=4)
 OR (`CreatureID`=3441 AND `School`=5)
 OR (`CreatureID`=3441 AND `School`=6)
 OR (`CreatureID`=3468 AND `School`=2)
 OR (`CreatureID`=3468 AND `School`=3)
 OR (`CreatureID`=3468 AND `School`=4)
 OR (`CreatureID`=3468 AND `School`=5)
 OR (`CreatureID`=3468 AND `School`=6)
 OR (`CreatureID`=3469 AND `School`=2)
 OR (`CreatureID`=3469 AND `School`=3)
 OR (`CreatureID`=3469 AND `School`=4)
 OR (`CreatureID`=3469 AND `School`=5)
 OR (`CreatureID`=3469 AND `School`=6)
 OR (`CreatureID`=3577 AND `School`=4)
 OR (`CreatureID`=3578 AND `School`=4)
 OR (`CreatureID`=3797 AND `School`=3)
 OR (`CreatureID`=3833 AND `School`=3)
 OR (`CreatureID`=4046 AND `School`=2)
 OR (`CreatureID`=4046 AND `School`=3)
 OR (`CreatureID`=4046 AND `School`=4)
 OR (`CreatureID`=4046 AND `School`=5)
 OR (`CreatureID`=4046 AND `School`=6)
 OR (`CreatureID`=4047 AND `School`=2)
 OR (`CreatureID`=4047 AND `School`=3)
 OR (`CreatureID`=4047 AND `School`=4)
 OR (`CreatureID`=4047 AND `School`=5)
 OR (`CreatureID`=4047 AND `School`=6)
 OR (`CreatureID`=4054 AND `School`=2)
 OR (`CreatureID`=4054 AND `School`=3)
 OR (`CreatureID`=4054 AND `School`=4)
 OR (`CreatureID`=4054 AND `School`=5)
 OR (`CreatureID`=4088 AND `School`=2)
 OR (`CreatureID`=4088 AND `School`=3)
 OR (`CreatureID`=4088 AND `School`=4)
 OR (`CreatureID`=4088 AND `School`=5)
 OR (`CreatureID`=4088 AND `School`=6)
 OR (`CreatureID`=4113 AND `School`=2)
 OR (`CreatureID`=4309 AND `School`=2)
 OR (`CreatureID`=4309 AND `School`=3)
 OR (`CreatureID`=4309 AND `School`=4)
 OR (`CreatureID`=4309 AND `School`=5)
 OR (`CreatureID`=4309 AND `School`=6)
 OR (`CreatureID`=4310 AND `School`=2)
 OR (`CreatureID`=4310 AND `School`=3)
 OR (`CreatureID`=4310 AND `School`=4)
 OR (`CreatureID`=4310 AND `School`=5)
 OR (`CreatureID`=4310 AND `School`=6)
 OR (`CreatureID`=4417 AND `School`=2)
 OR (`CreatureID`=4417 AND `School`=3)
 OR (`CreatureID`=4417 AND `School`=4)
 OR (`CreatureID`=4417 AND `School`=5)
 OR (`CreatureID`=4417 AND `School`=6)
 OR (`CreatureID`=4418 AND `School`=2)
 OR (`CreatureID`=4418 AND `School`=3)
 OR (`CreatureID`=4418 AND `School`=4)
 OR (`CreatureID`=4418 AND `School`=5)
 OR (`CreatureID`=4418 AND `School`=6)
 OR (`CreatureID`=4525 AND `School`=2)
 OR (`CreatureID`=4525 AND `School`=5)
 OR (`CreatureID`=4531 AND `School`=2)
 OR (`CreatureID`=4531 AND `School`=5)
 OR (`CreatureID`=4783 AND `School`=2)
 OR (`CreatureID`=4783 AND `School`=6)
 OR (`CreatureID`=4784 AND `School`=2)
 OR (`CreatureID`=4784 AND `School`=6)
 OR (`CreatureID`=4786 AND `School`=2)
 OR (`CreatureID`=4786 AND `School`=6)
 OR (`CreatureID`=5256 AND `School`=3)
 OR (`CreatureID`=5256 AND `School`=6)
 OR (`CreatureID`=5259 AND `School`=3)
 OR (`CreatureID`=5259 AND `School`=6)
 OR (`CreatureID`=5273 AND `School`=3)
 OR (`CreatureID`=5273 AND `School`=6)
 OR (`CreatureID`=5295 AND `School`=4)
 OR (`CreatureID`=6212 AND `School`=6)
 OR (`CreatureID`=6393 AND `School`=2)
 OR (`CreatureID`=6393 AND `School`=3)
 OR (`CreatureID`=6393 AND `School`=4)
 OR (`CreatureID`=6393 AND `School`=5)
 OR (`CreatureID`=6393 AND `School`=6)
 OR (`CreatureID`=6395 AND `School`=2)
 OR (`CreatureID`=6395 AND `School`=3)
 OR (`CreatureID`=6395 AND `School`=4)
 OR (`CreatureID`=6395 AND `School`=5)
 OR (`CreatureID`=6395 AND `School`=6)
 OR (`CreatureID`=7137 AND `School`=2)
 OR (`CreatureID`=7809 AND `School`=2)
 OR (`CreatureID`=8096 AND `School`=6)
 OR (`CreatureID`=8310 AND `School`=2)
 OR (`CreatureID`=8310 AND `School`=6)
 OR (`CreatureID`=8563 AND `School`=6)
 OR (`CreatureID`=8564 AND `School`=6)
 OR (`CreatureID`=8565 AND `School`=6)
 OR (`CreatureID`=8891 AND `School`=2)
 OR (`CreatureID`=8891 AND `School`=5)
 OR (`CreatureID`=8892 AND `School`=2)
 OR (`CreatureID`=8892 AND `School`=5)
 OR (`CreatureID`=8893 AND `School`=2)
 OR (`CreatureID`=8893 AND `School`=5)
 OR (`CreatureID`=8894 AND `School`=2)
 OR (`CreatureID`=8894 AND `School`=5)
 OR (`CreatureID`=10157 AND `School`=6)
 OR (`CreatureID`=10398 AND `School`=5)
 OR (`CreatureID`=10431 AND `School`=2)
 OR (`CreatureID`=10431 AND `School`=6)
 OR (`CreatureID`=10618 AND `School`=2)
 OR (`CreatureID`=10618 AND `School`=3)
 OR (`CreatureID`=10618 AND `School`=4)
 OR (`CreatureID`=10618 AND `School`=5)
 OR (`CreatureID`=10618 AND `School`=6)
 OR (`CreatureID`=10838 AND `School`=2)
 OR (`CreatureID`=10838 AND `School`=3)
 OR (`CreatureID`=10838 AND `School`=4)
 OR (`CreatureID`=10838 AND `School`=5)
 OR (`CreatureID`=10838 AND `School`=6)
 OR (`CreatureID`=11102 AND `School`=2)
 OR (`CreatureID`=11102 AND `School`=6)
 OR (`CreatureID`=11441 AND `School`=2)
 OR (`CreatureID`=11441 AND `School`=3)
 OR (`CreatureID`=11441 AND `School`=4)
 OR (`CreatureID`=11441 AND `School`=5)
 OR (`CreatureID`=11441 AND `School`=6)
 OR (`CreatureID`=11444 AND `School`=2)
 OR (`CreatureID`=11444 AND `School`=3)
 OR (`CreatureID`=11444 AND `School`=4)
 OR (`CreatureID`=11444 AND `School`=5)
 OR (`CreatureID`=11444 AND `School`=6)
 OR (`CreatureID`=11863 AND `School`=2)
 OR (`CreatureID`=11863 AND `School`=6)
 OR (`CreatureID`=11864 AND `School`=2)
 OR (`CreatureID`=11864 AND `School`=6)
 OR (`CreatureID`=13737 AND `School`=2)
 OR (`CreatureID`=13737 AND `School`=3)
 OR (`CreatureID`=13737 AND `School`=4)
 OR (`CreatureID`=13737 AND `School`=5)
 OR (`CreatureID`=13839 AND `School`=6)
 OR (`CreatureID`=14471 AND `School`=2)
 OR (`CreatureID`=14471 AND `School`=3)
 OR (`CreatureID`=14471 AND `School`=4)
 OR (`CreatureID`=14471 AND `School`=5)
 OR (`CreatureID`=14471 AND `School`=6)
 OR (`CreatureID`=14748 AND `School`=2)
 OR (`CreatureID`=14861 AND `School`=2)
 OR (`CreatureID`=14861 AND `School`=3)
 OR (`CreatureID`=14861 AND `School`=4)
 OR (`CreatureID`=14861 AND `School`=5)
 OR (`CreatureID`=14861 AND `School`=6)
 OR (`CreatureID`=14983 AND `School`=2)
 OR (`CreatureID`=14983 AND `School`=3)
 OR (`CreatureID`=14983 AND `School`=4)
 OR (`CreatureID`=14983 AND `School`=5)
 OR (`CreatureID`=14983 AND `School`=6)
 OR (`CreatureID`=15162 AND `School`=2)
 OR (`CreatureID`=15162 AND `School`=3)
 OR (`CreatureID`=15162 AND `School`=4)
 OR (`CreatureID`=15162 AND `School`=5)
 OR (`CreatureID`=15162 AND `School`=6)
 OR (`CreatureID`=15202 AND `School`=2)
 OR (`CreatureID`=15202 AND `School`=3)
 OR (`CreatureID`=15202 AND `School`=4)
 OR (`CreatureID`=15202 AND `School`=5)
 OR (`CreatureID`=15202 AND `School`=6);
INSERT INTO `creature_template_resistance` (`CreatureID`,`School`,`Resistance`,`VerifiedBuild`) VALUES
(2691,6,66,0),
(2692,6,67,0),
(2693,6,68,0),
(2694,6,70,0),
(3797,3,75,0),
(3833,3,80,0),
(4054,2,50,0),
(4054,3,50,0),
(4054,4,50,0),
(4054,5,50,0),
(8563,6,88,0),
(8564,6,90,0),
(8565,6,87,0),
(10157,6,40,0),
(10398,5,177,0),
(13737,2,25,0),
(13737,3,25,0),
(13737,4,25,0),
(13737,5,25,0);

-- 3) Three fixes cMaNGOS classic-db made from video and on-site checks (github.com/cmangos/classic-db, facts only; credit cMaNGOS).
--    Anvilrage Reservist 8901 (Blackrock Depths, 244 spawns on a 30 s respawn) gives no experience (classic-db 77b848e, video).
UPDATE `creature_template` SET `flags_extra` = `flags_extra` | 0x40 WHERE `entry` = 8901;
--    Dark Strand Assassin 3879 (Darkshore) holds one dagger, not two (classic-db bc76156, video).
UPDATE `creature_equip_template` SET `ItemID2` = 0, `AppearanceModID2` = 0, `ItemVisual2` = 0 WHERE `CreatureID` = 3879 AND `ID` = 1;
--    The Slag Pit (Searing Gorge): the Heavy War Golems and Fire Beetles walk the upper walkway, none in the lava at the bottom
--    (classic-db 10ddef4): golem 5608 (z 146, in the lava) goes, Fire Beetle 20005638 (z 145) and golem 20005687 move to its spots.
DELETE FROM `creature` WHERE `guid` = 5608 AND `id` = 5854;
UPDATE `creature` SET `position_x` = -6688.857, `position_y` = -1315.966, `position_z` = 242.2013, `orientation` = 3.9408, `wander_distance` = 10, `MovementType` = 1
 WHERE `guid` = 20005687 AND `id` = 5854;
UPDATE `creature` SET `position_x` = -6710.4165, `position_y` = -1304.2191, `position_z` = 241.8473, `orientation` = 5.6881 WHERE `guid` = 20005638 AND `id` = 9699;
