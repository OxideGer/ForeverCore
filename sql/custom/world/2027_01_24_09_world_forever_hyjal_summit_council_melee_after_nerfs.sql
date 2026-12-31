-- Council of Thorns (Hyjal Summit): melee at the live strength after Blizzard's December 2026 hotfixes.
-- World 2026_12_26_73 brought the other Hyjal bosses' melee down and the council's health, but left the council's and its Treants' melee
-- on the stand-in values of 2026_12_17_81 (38.12 / 35.39 and 14.87), as if no hotfix had touched them.
-- 1. The four druids: 25% less melee damage. Source: https://www.neverff.com/wow-forever/raids/hyjal-summit/council-of-thorns ("Made easier by
--    Blizzard", hotfixes since 10 December), read 31 Dec 2026. The percentage goes on our own stand-in figure (INFERRED, no live swings), the
--    rule 2026_12_26_73 used for Stillwind, Nythus and Valdrus.
-- 2. The Treants: the per-hit range measured on the raid's other Treant (249823, Bandalar's Force of Nature, creature_classic_melee
--    1169-1255 after the nerf). Same model, same stand-in modifier 14.87 (INFERRED for 275929). Our swings landed for about 1550 on cloth.
-- Safe to run again (absolute values).
UPDATE `creature_template_difficulty` SET `DamageModifier` = 28.59 WHERE `Entry` IN (250082,250084,250085) AND `DifficultyID` = 0; -- 38.12 x 0.75
UPDATE `creature_template_difficulty` SET `DamageModifier` = 26.54 WHERE `Entry` = 250083 AND `DifficultyID` = 0; -- Lady Starsong: 35.39 x 0.75
DELETE FROM `creature_classic_melee` WHERE `entry` = 275929;
INSERT INTO `creature_classic_melee` (`entry`,`dmg_min`,`dmg_max`,`attack_ms`,`ranged_attack_ms`) VALUES
(275929,1169,1255,0,0) /* Council Treant: as Treant 249823 (INFERRED) */;
