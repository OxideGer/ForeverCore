-- WoW Forever creatures that were friendly to everyone here (faction 35, no source for their faction) but that live shows
-- hostile (EG Link reactions, CC BY 4.0; NorgannonDB npcs.lua reaction, GPL-3.0). Each takes the faction of the creatures it
-- stands with on live and here. None of them is a quest target, escort or summon, and no script or phase changes its faction.
--   Prowler 255207 (Horde: hostile on live; casts Tendon Rip) -> 16, as the Bears beside it.
--   Blackthorne Priest 275174 (Horde: hostile; casts Wrath; carries Blackthorne's Ward like the rest of the Blackthorne
--     Pact, whose Adepts beside it are 16) -> 16. As faction 35 nobody could fight it.
--   Red Drake 271446 (Horde: hostile; stands alone) -> 14.
--   Furious Auberdine Sentinel 275023 (Horde: hated; NorgannonDB friendly to Alliance) -> 79, as the Auberdine Sentinels.
--   Na'zok 256728 (Alliance: hated, Horde: honored; gives two Horde quests at Bolder'ok) -> 3609, the Bolder'ok faction of the
--     ogre quest givers there (Gobam).
-- Each row changes only while it still has faction 35, so running it again changes nothing.
UPDATE `creature_template` SET `faction` = 16 WHERE `entry` IN (255207, 275174) AND `faction` = 35;
UPDATE `creature_template` SET `faction` = 14 WHERE `entry` = 271446 AND `faction` = 35;
UPDATE `creature_template` SET `faction` = 79 WHERE `entry` = 275023 AND `faction` = 35;
UPDATE `creature_template` SET `faction` = 3609 WHERE `entry` = 256728 AND `faction` = 35;
