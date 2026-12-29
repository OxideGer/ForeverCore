-- Quest details to match live (EG Link quest data, builds 1.60.1.70938-71619): quest flags, zone headings in the quest log,
-- quest types (dungeon/raid/group tags), quest levels, raw <Class>/<Race> codes and quest texts that named the wrong NPC or item.
-- Every change only touches a row that still holds the old value, so the file is safe to run again.

-- Flags live sets and we lacked
UPDATE `quest_template` SET `Flags` = `Flags` | 0x1 WHERE `ID` IN (1324, 93585, 96204) AND (`Flags` & 0x1) = 0; -- quest fails if you die
UPDATE `quest_template` SET `Flags` = `Flags` | 0x20 WHERE `ID` IN (7632, 79975, 79976, 79980) AND (`Flags` & 0x20) = 0; -- no turn-in marker on the map
UPDATE `quest_template` SET `Flags` = `Flags` | 0x40 WHERE `ID` IN (1740) AND (`Flags` & 0x40) = 0; -- can be done in a raid group
UPDATE `quest_template` SET `Flags` = `Flags` | 0x100 WHERE `ID` IN (5227, 7429, 7907, 7927, 7928, 7929, 7937, 7944, 7945) AND (`Flags` & 0x100) = 0; -- no gold instead of XP at max level
UPDATE `quest_template` SET `Flags` = `Flags` | 0x200 WHERE `ID` IN (234, 458, 752, 6395, 76160, 79974, 79975, 79976, 79980, 80001, 95140, 95508) AND (`Flags` & 0x200) = 0; -- rewards shown only at hand-in
UPDATE `quest_template` SET `Flags` = `Flags` | 0x8000 WHERE `ID` IN (8193) AND (`Flags` & 0x8000) = 0; -- weekly
UPDATE `quest_template` SET `Flags` = `Flags` | 0x10000 WHERE `ID` IN (78699, 94493) AND (`Flags` & 0x10000) = 0; -- turn in from the quest log
UPDATE `quest_template` SET `Flags` = `Flags` | 0x20000 WHERE `ID` IN (272, 5321, 97485) AND (`Flags` & 0x20000) = 0; -- quest item button in the tracker
UPDATE `quest_template` SET `Flags` = `Flags` | 0x200000 WHERE `ID` IN (7497) AND (`Flags` & 0x200000) = 0; -- complete spell cast by the player
UPDATE `quest_template` SET `Flags` = `Flags` | 0x400000 WHERE `ID` IN (2994, 94493) AND (`Flags` & 0x400000) = 0; -- update phase on change
UPDATE `quest_template` SET `Flags` = `Flags` | 0x10000000 WHERE `ID` IN (944, 93227, 94872, 94873, 97914, 97926, 98189, 98190, 98191, 98459) AND (`Flags` & 0x10000000) = 0; -- show item when complete
UPDATE `quest_template` SET `Flags` = `Flags` | 0x20000000 WHERE `ID` IN (434, 4342) AND (`Flags` & 0x20000000) = 0; -- open talk window on accept
-- Rewards of 91743 are shown before accepting on live
UPDATE `quest_template` SET `Flags` = `Flags` & ~0x200 WHERE `ID` = 91743 AND (`Flags` & 0x200) <> 0;

-- FlagsEx as live (all of these are 0 in ours)
UPDATE `quest_template` SET `FlagsEx` = `FlagsEx` | 4 WHERE `ID` IN (950, 96896, 98042, 98545) AND `FlagsEx` = 0; -- no talk window on accept
UPDATE `quest_template` SET `FlagsEx` = `FlagsEx` | 2 WHERE `ID` IN (935) AND `FlagsEx` = 0; -- no talk window on hand-in
UPDATE `quest_template` SET `FlagsEx` = `FlagsEx` | 8192 WHERE `ID` IN (2994, 94493) AND `FlagsEx` = 0; -- update zone auras
UPDATE `quest_template` SET `FlagsEx` = `FlagsEx` | 1 WHERE `ID` IN (91899, 91900, 91901, 91902, 91904, 91905, 91906, 91907, 93862, 99050) AND `FlagsEx` = 0; -- keep extra quest items

-- Zone heading in the quest log (QuestSortID) as live
UPDATE `quest_template` SET `QuestSortID` = -284 WHERE `ID` = 79096 AND `QuestSortID` = 0;
UPDATE `quest_template` SET `QuestSortID` = 220 WHERE `ID` = 95805 AND `QuestSortID` = 215;
UPDATE `quest_template` SET `QuestSortID` = 38 WHERE `ID` = 414 AND `QuestSortID` = 1;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 2768 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 2770 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 2846 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 2865 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 3042 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 3527 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = -284 WHERE `ID` = 78143 AND `QuestSortID` = 0;
UPDATE `quest_template` SET `QuestSortID` = 17 WHERE `ID` = 79007 AND `QuestSortID` = 390;
UPDATE `quest_template` SET `QuestSortID` = -161 WHERE `ID` = 92481 AND `QuestSortID` = 16593;
UPDATE `quest_template` SET `QuestSortID` = 11 WHERE `ID` = 943 AND `QuestSortID` = 148;
UPDATE `quest_template` SET `QuestSortID` = 331 WHERE `ID` = 1140 AND `QuestSortID` = 148;
UPDATE `quest_template` SET `QuestSortID` = 405 WHERE `ID` = 1435 AND `QuestSortID` = 1637;
UPDATE `quest_template` SET `QuestSortID` = 38 WHERE `ID` = 2039 AND `QuestSortID` = 1537;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 2864 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = -284 WHERE `ID` = 82208 AND `QuestSortID` = 0;
UPDATE `quest_template` SET `QuestSortID` = 279 WHERE `ID` = 92432 AND `QuestSortID` = 36;
UPDATE `quest_template` SET `QuestSortID` = 279 WHERE `ID` = 92434 AND `QuestSortID` = 36;
UPDATE `quest_template` SET `QuestSortID` = 1581 WHERE `ID` = 92753 AND `QuestSortID` = 40;
UPDATE `quest_template` SET `QuestSortID` = 279 WHERE `ID` = 93680 AND `QuestSortID` = 36;
UPDATE `quest_template` SET `QuestSortID` = -141 WHERE `ID` = 97022 AND `QuestSortID` = 0;
UPDATE `quest_template` SET `QuestSortID` = 279 WHERE `ID` = 97287 AND `QuestSortID` = 36;
UPDATE `quest_template` SET `QuestSortID` = 267 WHERE `ID` = 540 AND `QuestSortID` = 1519;
UPDATE `quest_template` SET `QuestSortID` = 36 WHERE `ID` = 545 AND `QuestSortID` = 267;
UPDATE `quest_template` SET `QuestSortID` = 148 WHERE `ID` = 952 AND `QuestSortID` = 1657;
UPDATE `quest_template` SET `QuestSortID` = 405 WHERE `ID` = 1433 AND `QuestSortID` = 1637;
UPDATE `quest_template` SET `QuestSortID` = 405 WHERE `ID` = 1434 AND `QuestSortID` = 1637;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 2861 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 2936 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = 1176 WHERE `ID` = 2991 AND `QuestSortID` = 978;
UPDATE `quest_template` SET `QuestSortID` = 357 WHERE `ID` = 3909 AND `QuestSortID` = 490;
UPDATE `quest_template` SET `QuestSortID` = 35 WHERE `ID` = 83934 AND `QuestSortID` = 33;
UPDATE `quest_template` SET `QuestSortID` = 279 WHERE `ID` = 92459 AND `QuestSortID` = 36;
UPDATE `quest_template` SET `QuestSortID` = -141 WHERE `ID` = 94971 AND `QuestSortID` = 0;
UPDATE `quest_template` SET `QuestSortID` = 10 WHERE `ID` = 95161 AND `QuestSortID` = 16611;
UPDATE `quest_template` SET `QuestSortID` = -162 WHERE `ID` = 96781 AND `QuestSortID` = 0;
UPDATE `quest_template` SET `QuestSortID` = -162 WHERE `ID` = 96782 AND `QuestSortID` = 0;
UPDATE `quest_template` SET `QuestSortID` = -162 WHERE `ID` = 96783 AND `QuestSortID` = 0;
UPDATE `quest_template` SET `QuestSortID` = -162 WHERE `ID` = 96786 AND `QuestSortID` = 0;
UPDATE `quest_template` SET `QuestSortID` = 16 WHERE `ID` = 3505 AND `QuestSortID` = 1637;
UPDATE `quest_template` SET `QuestSortID` = -141 WHERE `ID` = 84319 AND `QuestSortID` = 139;
UPDATE `quest_template` SET `QuestSortID` = -162 WHERE `ID` = 98529 AND `QuestSortID` = 36;

-- Quest type tag (QuestInfoID: 0 none, 1 group, 41 PvP, 62 raid, 81 dungeon) as live
UPDATE `quest_template` SET `QuestInfoID` = 1 WHERE `ID` = 96876 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 0 WHERE `ID` = 2842 AND `QuestInfoID` = 81;
UPDATE `quest_template` SET `QuestInfoID` = 0 WHERE `ID` = 2843 AND `QuestInfoID` = 81;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 6981 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 92457 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 96987 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 1 WHERE `ID` = 1090 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 92456 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 92489 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 95647 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 95809 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 95810 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 1 WHERE `ID` = 98216 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 1 WHERE `ID` = 98291 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 1 WHERE `ID` = 98297 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 98824 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 41 WHERE `ID` = 98887 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 41 WHERE `ID` = 98906 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 373 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 4146 AND `QuestInfoID` = 1;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 4768 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 4974 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 0 WHERE `ID` = 8260 AND `QuestInfoID` = 41;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 92458 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 96264 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 98815 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 41 WHERE `ID` = 98888 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 41 WHERE `ID` = 98895 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 4734 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 4764 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 4766 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 4769 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 4907 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 5102 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 6502 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 6569 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 6602 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 0 WHERE `ID` = 7863 AND `QuestInfoID` = 41;
UPDATE `quest_template` SET `QuestInfoID` = 0 WHERE `ID` = 8261 AND `QuestInfoID` = 41;
UPDATE `quest_template` SET `QuestInfoID` = 1 WHERE `ID` = 92446 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 96246 AND `QuestInfoID` = 0;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 4735 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 8961 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 8994 AND `QuestInfoID` = 62;
UPDATE `quest_template` SET `QuestInfoID` = 81 WHERE `ID` = 8995 AND `QuestInfoID` = 62;

-- Treaty Obligations and Fledgling Rescue are level 41 quests on live
UPDATE `quest_classic_level` SET `QuestLevel` = 41 WHERE `ID` IN (86615, 86620) AND `QuestLevel` = 51;

-- Raw <Class>/<Race> showed in these texts instead of the player's class or race
UPDATE `quest_offer_reward` SET `RewardText` = REPLACE(`RewardText`, '<Class>', '$c') WHERE `ID` IN (86616, 88807, 91883, 95926, 96131, 96616, 97170) AND `RewardText` LIKE BINARY '%<Class>%';
UPDATE `quest_request_items` SET `CompletionText` = REPLACE(`CompletionText`, '<Race>', '$r') WHERE `ID` = 92847 AND `CompletionText` LIKE BINARY '%<Race>%';

-- Desperate Prayer (dwarf priests, from Darnassus): live sends you to High Priest Rohan in the Hall of Mysteries, and all of the
-- Desperate Prayer quests are handed in to Rohan on live
UPDATE `quest_template` SET `QuestDescription` = REPLACE(`QuestDescription`, 'towards the Cathedral of Light.', 'towards the Hall of Mysteries.'), `LogDescription` = 'Speak to High Priest Rohan in Ironforge.' WHERE `ID` = 5638 AND `LogDescription` = 'Speak to High Priestess Laurena in Stormwind.';
INSERT IGNORE INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES (11406, 5635, 0), (11406, 5636, 0), (11406, 5638, 0), (11406, 5640, 0);

-- Arathi Basin: live title and texts ask for an Arathi Resource Crate
UPDATE `quest_template` SET `LogTitle` = 'Arathi Basin Resources!', `QuestDescription` = REPLACE(`QuestDescription`, 'return to me with a Mark of Honor.', 'return to me with a crate of resources.'), `LogDescription` = 'Win the battle for Arathi Basin, get an Arathi Resource Crate, and return it to Sergeant Maclear at Refuge Pointe.' WHERE `ID` = 8154 AND `LogTitle` = 'Arathi Basin Mark of Honor!';
-- Quell the Silverwing Usurpers: live wording of the mark
UPDATE `quest_template` SET `QuestDescription` = REPLACE(`QuestDescription`, 'and earn a Mark of Honor.  Return to me with such a Mark,', 'and earn a Warsong mark of honor.  Return to me with such a mark,') WHERE `ID` = 7875 AND `QuestDescription` LIKE BINARY '%and earn a Mark of Honor.  Return to me with such a Mark,%';
-- Libram of Rapidity: live names Master Dreamseeker
UPDATE `quest_template` SET `QuestDescription` = REPLACE(`QuestDescription`, 'Master Winthalus lost', 'Master Dreamseeker lost') WHERE `ID` = 7483 AND `QuestDescription` LIKE BINARY 'Master Winthalus lost%';
-- Forced Disarmament: the quest log showed a line of the story instead of the objective
UPDATE `quest_template` SET `LogDescription` = 'Collect 30 Dragonmaw Armaments in Dragonmaw Retreat, then bring them to Captain Stoutfist in Menethil Keep.' WHERE `ID` = 98293 AND `LogDescription` = 'Captain Stoutfist in Menethil Keep would surely be interested in these.';
-- Fiery Menace!: the quest kills Searing Lava Spiders (5858)
UPDATE `quest_template` SET `LogDescription` = REPLACE(`LogDescription`, 'Greater Lava Spiders', 'Searing Lava Spiders') WHERE `ID` = 7724 AND `LogDescription` LIKE BINARY '%Greater Lava Spiders%';
-- A Short Incubation: the quest asks for Elixirs of Lesser Fortitude (3825)
UPDATE `quest_template` SET `LogDescription` = 'Bring 2 Elixirs of Lesser Fortitude to Quentin in Thousand Needles.' WHERE `ID` = 3842 AND `LogDescription` = 'Bring 2 Elixir of Fortitudes to Quentin in Thousand Needles.';
-- Three Kings of Flame: the third piece is the Ash of Asharell (279415)
UPDATE `quest_template` SET `LogDescription` = REPLACE(`LogDescription`, 'the Cinder of Cynders', 'the Ash of Asharell') WHERE `ID` = 8961 AND `LogDescription` LIKE BINARY '%the Cinder of Cynders%';
