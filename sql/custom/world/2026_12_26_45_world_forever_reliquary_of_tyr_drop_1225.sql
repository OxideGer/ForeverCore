-- The Reliquary of Tyr (286415) for the paladin quest The Reliquary of Tyr 99187: Elder Shaman Bloodmane (247209), the one
-- boss of Blackmaw Hold that holds it, dropped it at 1.82%. That figure was Wowhead's 3 drops in 165 kills, but only
-- paladins on the quest can loot a quest item, so it counts every other kill too. Bloodmane's other quest item (276893)
-- drops at 100%, as boss quest items do; the Reliquary does too now (quest holders only). Fork lead: everlake/forkwatch,
-- value inferred there too. Safe to run again.
UPDATE `creature_loot_template` SET `Chance` = 100, `Comment` = 'Quest item: always for quest holders (was Wowhead 3/165 over all kills)'
WHERE `Item` = 286415 AND `QuestRequired` = 1 AND `Entry` = (SELECT `LootID` FROM `creature_template_difficulty` WHERE `Entry` = 247209 AND `DifficultyID` = 0);
