-- Arcanic Enigma (246016, City of Dalaran) could leave no item at all (Discord bug report 2026-12-23).
-- Its three items had GroupId 0, so each one was rolled alone: no item in about 30% of the kills, sometimes two or three.
-- Source: Wowhead Forever, build 1291, 106 kills: 31 + 37 + 38 = 106, so one of the three on every kill. The other bosses of
-- the dungeon already have their items in group 1.
UPDATE `creature_loot_template` SET `GroupId` = 1
WHERE `Entry` = 246016 AND `ItemType` = 0 AND `Item` IN (273043, 273044, 273045);
