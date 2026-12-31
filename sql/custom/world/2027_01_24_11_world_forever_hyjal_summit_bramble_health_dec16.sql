-- Hyjal Summit (raid 2981): the Crushing Bramble (257210) of Nythus the Dreambound had 18333 health, read in the world first video from before
-- Blizzard's cuts. The hotfix of 16 Dec 2026 took 30 percent off (https://warcraft.wiki.gg/wiki/Nythus_the_Dreambound): 4.2 x 0.7 = 2.94,
-- about 12800. His own health and blows are on the level after that hotfix since 2026_12_26_73. Safe to run again.
UPDATE `creature_template_difficulty` SET `HealthModifier` = 2.94 WHERE `Entry` = 257210;
