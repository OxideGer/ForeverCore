-- Quest rewards and objectives as live (12-25 sweep against EG Link live data, builds to 71619; CC BY 4.0, Efficient Games).
-- Money, reward spells, start items, objectives, quest items taken back, quest-only loot, quest-item lists.
-- Left out, with reasons, in the kit NOTES. Safe to run again.
-- 1. Quest money as live pays it. Each amount below is what live turn-ins paid (EG Link turn_ins, builds 71346-71619) and what the
--    live server's quest data says (EG Link quests). Ours held the VMaNGOS amount, or none.
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=4742; -- Seal of Ascension: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=18400 WHERE `ID`=5001; -- Bijou's Belongings: 0 -> 18400
UPDATE `quest_classic_money` SET `RewardMoney`=27025 WHERE `ID`=5002; -- Message to Maxwell: 18000 -> 27025
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5089; -- General Drakkisath's Command: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=5262; -- The Truth Comes Crashing Down: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=5263; -- Above and Beyond: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5264; -- Lord Maxwell Tyrosus: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5281; -- The Restless Souls: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=28800 WHERE `ID`=5343; -- Barov Family Fortune: 18000 -> 28800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5461; -- The Human, Ras Frostwhisper: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=5462; -- The Dying, Ras Frostwhisper: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5463; -- Menethil's Gift: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=5464; -- Menethil's Gift: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=5465; -- Soulbound Keepsake: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5513; -- Mantles of the Dawn: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=11813 WHERE `ID`=5537; -- Skeletal Fragments: 0 -> 11813
UPDATE `quest_classic_money` SET `RewardMoney`=11813 WHERE `ID`=5801; -- Fire Plume Forged: 0 -> 11813
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=5803; -- Araj's Scarab: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=6501; -- The Dragon's Eye: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=7102; -- Towers and Bunkers: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8922; -- A Supernatural Device: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=8924; -- Hunting for Ectoplasm: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=8925; -- A Portable Power Source: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8929; -- In Search of Anthion: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8946; -- Proof of Life: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8977; -- Return to Deliana: 0 -> 19800
-- Level 60 quests that live pays a fixed amount and ours paid nothing (RewardMoneyDifficulty 0, live quest data)
DELETE FROM `quest_classic_money` WHERE `ID`=97182;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97182,14850,0); -- An Offering of Vengeance
DELETE FROM `quest_classic_money` WHERE `ID`=97185;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97185,29850,0); -- Justice and Retribution

-- 2. Reward spells as live (live quest data). 8484: live rewards Alliance standing through spell 26126 (+400), as the Horde
--    copy 8485 does with 26125; ours gave a flat 500 to faction 469 instead. 98095: live spell 1310349 takes the Apothecary
--    Vials (279395) the quest hands out at accept; ours left them in the bags. 8869: live spell 364167 (teaches the same 17040).
UPDATE `quest_template` SET `RewardSpell`=26126,`RewardFactionID1`=0,`RewardFactionValue1`=0,`RewardFactionOverride1`=0 WHERE `ID`=8484;
UPDATE `quest_template` SET `RewardSpell`=1310349 WHERE `ID`=98095;
UPDATE `quest_template` SET `RewardSpell`=364167 WHERE `ID`=8869;
-- Reward display spells live shows (live quest data). Ours had none for these quests.
DELETE FROM `quest_reward_display_spell` WHERE `QuestID`=97185;
INSERT INTO `quest_reward_display_spell` (`QuestID`,`Idx`,`SpellID`,`PlayerConditionID`,`Type`,`VerifiedBuild`) VALUES (97185,0,1296534,0,0,71619); -- Justice and Retribution
DELETE FROM `quest_reward_display_spell` WHERE `QuestID`=8869;
INSERT INTO `quest_reward_display_spell` (`QuestID`,`Idx`,`SpellID`,`PlayerConditionID`,`Type`,`VerifiedBuild`) VALUES (8869,0,17040,0,3,71619); -- Sweet Serenity
DELETE FROM `quest_reward_display_spell` WHERE `QuestID`=4621;
INSERT INTO `quest_reward_display_spell` (`QuestID`,`Idx`,`SpellID`,`PlayerConditionID`,`Type`,`VerifiedBuild`) VALUES (4621,0,1308836,0,3,71619); -- Avast Ye, Admiral!
DELETE FROM `quest_reward_display_spell` WHERE `QuestID`=7493;
INSERT INTO `quest_reward_display_spell` (`QuestID`,`Idx`,`SpellID`,`PlayerConditionID`,`Type`,`VerifiedBuild`) VALUES (7493,0,19093,0,2,71619); -- The Journey Has Just Begun
DELETE FROM `quest_reward_display_spell` WHERE `QuestID`=7497;
INSERT INTO `quest_reward_display_spell` (`QuestID`,`Idx`,`SpellID`,`PlayerConditionID`,`Type`,`VerifiedBuild`) VALUES (7497,0,19093,0,2,71619); -- The Journey Has Just Begun

-- 3. Items live hands out at accept (live quest data StartItem). 95059 is the Alliance copy of 95062, which already has it.
--    The others are quests started by that very item: the server does not hand out a second one or take it on abandon.
UPDATE `quest_template` SET `StartItem`=276066 WHERE `ID`=95059; -- Frazzlespark's Crate
UPDATE `quest_template` SET `StartItem`=279589 WHERE `ID`=98189; -- Return the Statuette
UPDATE `quest_template` SET `StartItem`=279595 WHERE `ID`=98190; -- A Friend of the Family
UPDATE `quest_template` SET `StartItem`=279598 WHERE `ID`=98191; -- A Friend of the Family
UPDATE `quest_template` SET `StartItem`=247826 WHERE `ID`=91740; -- Croaky's Head
UPDATE `quest_template` SET `StartItem`=247862 WHERE `ID`=91746; -- Elmpaw's Head
UPDATE `quest_template` SET `StartItem`=281142 WHERE `ID`=96138; -- Merrick's Bow
UPDATE `quest_template` SET `StartItem`=275723 WHERE `ID`=96877; -- Halikor's Hoof
UPDATE `quest_template` SET `StartItem`=281143 WHERE `ID`=96137; -- Ira's Dagger
UPDATE `quest_template` SET `StartItem`=279275 WHERE `ID`=98028; -- Baron Marinous
UPDATE `quest_template` SET `StartItem`=227911 WHERE `ID`=84377; -- End of the Dark Horde

-- 4. Objectives live has and ours lacked, so these quests completed the moment they were taken (live quest data, objective ids
--    as live). 98189-98191: the Menethil Statuette deliveries. 99108 Sparring Match: criteria tree 234591 (3 duels won or Novice
--    Warriors 10721 killed). 9123: Exalted with the Argent Dawn, as live shows it (taking the quest already needs Exalted).
DELETE FROM `quest_objectives` WHERE `ID`=476964;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES (476964,98189,1,0,0,279589,1,0,0,0,0,0,1,NULL,71619); -- Return the Statuette
DELETE FROM `quest_objectives` WHERE `ID`=476966;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES (476966,98190,1,0,0,279595,1,0,0,0,0,0,1,NULL,71619); -- A Friend of the Family
DELETE FROM `quest_objectives` WHERE `ID`=476967;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES (476967,98191,1,0,0,279598,1,0,0,0,0,0,1,NULL,71619); -- A Friend of the Family
DELETE FROM `quest_objectives` WHERE `ID`=479385;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479385,99108,14,0,0,234591,1,0,0,0,0,0,1,'Player Duels won or Novice Warriors defeated',71619); -- Sparring Match
DELETE FROM `quest_objectives` WHERE `ID`=382415;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES (382415,9123,6,0,0,529,42000,0,0,0,0,0,1,NULL,71619); -- The Dread Citadel - Naxxramas

-- 5. Quest items live takes back at turn-in or abandon (live quest data ItemDrop): taming rods, treasure maps, crates, letters
--    the quest hands out. Ours kept them in the bags after the quest.
UPDATE `quest_template` SET `ItemDrop1`=1358,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=138; -- Captain Sander's Hidden Treasure
UPDATE `quest_template` SET `ItemDrop1`=1361,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=139; -- Captain Sander's Hidden Treasure
UPDATE `quest_template` SET `ItemDrop1`=1362,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=140; -- Captain Sander's Hidden Treasure
UPDATE `quest_template` SET `ItemDrop1`=3706,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=551; -- The Ensorcelled Parchment
UPDATE `quest_template` SET `ItemDrop1`=3706,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=554; -- Stormpike's Deciphering
UPDATE `quest_template` SET `ItemDrop1`=8524,`ItemDropQuantity1`=1,`ItemDrop2`=9437,`ItemDropQuantity2`=999,`ItemDrop3`=9439,`ItemDropQuantity3`=999,`ItemDrop4`=9442,`ItemDropQuantity4`=999 WHERE `ID`=654; -- Tanaris Field Sampling
UPDATE `quest_template` SET `ItemDrop1`=4834,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=751; -- The Ravaged Caravan
UPDATE `quest_template` SET `ItemDrop1`=4854,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=770; -- The Demon Scarred Cloak
UPDATE `quest_template` SET `ItemDrop1`=5059,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=868; -- Egg Hunt
UPDATE `quest_template` SET `ItemDrop1`=10327,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=881; -- Echeyakee
UPDATE `quest_template` SET `ItemDrop1`=5251,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=950; -- Return to Onu
UPDATE `quest_template` SET `ItemDrop1`=5388,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=1046; -- Raene's Cleansing
UPDATE `quest_template` SET `ItemDrop1`=5877,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=1148; -- Parts of the Swarm
UPDATE `quest_template` SET `ItemDrop1`=7586,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=2118; -- Plagued Lands
UPDATE `quest_template` SET `ItemDrop1`=8051,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=2458; -- Deep Cover
UPDATE `quest_template` SET `ItemDrop1`=10443,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=3368; -- Suntara Stones
UPDATE `quest_template` SET `ItemDrop1`=12300,`ItemDropQuantity1`=1,`ItemDrop2`=12323,`ItemDropQuantity2`=1,`ItemDrop3`=12339,`ItemDropQuantity3`=1,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=4743; -- Seal of Ascension
UPDATE `quest_template` SET `ItemDrop1`=14544,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=5727; -- Hidden Enemies
UPDATE `quest_template` SET `ItemDrop1`=15208,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6001; -- Body and Heart
UPDATE `quest_template` SET `ItemDrop1`=15914,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6061; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15917,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6062; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15921,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6063; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15911,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6064; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15920,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6082; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15919,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6083; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15913,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6084; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15908,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6085; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15915,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6087; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15916,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6088; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15922,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6101; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=15923,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6102; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=16972,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6621; -- King of the Foulweald
UPDATE `quest_template` SET `ItemDrop1`=16991,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6622; -- Triage
UPDATE `quest_template` SET `ItemDrop1`=16991,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=6624; -- Triage
UPDATE `quest_template` SET `ItemDrop1`=206170,`ItemDropQuantity1`=8,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=76160; -- Stalk With The Earthmother
UPDATE `quest_template` SET `ItemDrop1`=235518,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=86814; -- Blackmaw Counter-Offensive
UPDATE `quest_template` SET `ItemDrop1`=249390,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=91500; -- An Explosive Gambit
UPDATE `quest_template` SET `ItemDrop1`=246778,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=91548; -- Vek'zol
UPDATE `quest_template` SET `ItemDrop1`=246683,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=91568; -- Long Walks on the Beach
UPDATE `quest_template` SET `ItemDrop1`=274411,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=92591; -- Final Death
UPDATE `quest_template` SET `ItemDrop1`=274411,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=92592; -- Final Death
UPDATE `quest_template` SET `ItemDrop1`=269944,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=93747; -- Violence Into Verdure
UPDATE `quest_template` SET `ItemDrop1`=264163,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=94013; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=265065,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=94480; -- A Gift From Our Enemies
UPDATE `quest_template` SET `ItemDrop1`=265066,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=94481; -- A Serving of Strength
UPDATE `quest_template` SET `ItemDrop1`=276067,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=94841; -- Lost Shipping Crate
UPDATE `quest_template` SET `ItemDrop1`=266254,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=94864; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=267137,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=94973; -- Krol'dok Moulding
UPDATE `quest_template` SET `ItemDrop1`=267272,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=94978; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=267298,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=94979; -- Taming the Beast
UPDATE `quest_template` SET `ItemDrop1`=268298,`ItemDropQuantity1`=1,`ItemDrop2`=272925,`ItemDropQuantity2`=1,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95006; -- Stolen Power
UPDATE `quest_template` SET `ItemDrop1`=276066,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95059; -- Frazzlespark's Crate
UPDATE `quest_template` SET `ItemDrop1`=276066,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95062; -- Frazzlespark's Crate
UPDATE `quest_template` SET `ItemDrop1`=263931,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95147; -- The Lost Scout
UPDATE `quest_template` SET `ItemDrop1`=268421,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95148; -- Southern Watch Gnoll Report
UPDATE `quest_template` SET `ItemDrop1`=276068,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95219; -- From Port to Port
UPDATE `quest_template` SET `ItemDrop1`=270866,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95664; -- Elder Knowledge
UPDATE `quest_template` SET `ItemDrop1`=271350,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95883; -- The Tortured Soul
UPDATE `quest_template` SET `ItemDrop1`=271343,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95884; -- The Offering Stone
UPDATE `quest_template` SET `ItemDrop1`=210713,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95885; -- The Offering of Blood
UPDATE `quest_template` SET `ItemDrop1`=271770,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=95925; -- Mapping the Way Forward
UPDATE `quest_template` SET `ItemDrop1`=271879,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=96003; -- Drawing Down the Malevolent
UPDATE `quest_template` SET `ItemDrop1`=255662,`ItemDropQuantity1`=1,`ItemDrop2`=255667,`ItemDropQuantity2`=1,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=96018; -- Powering the Pylons
UPDATE `quest_template` SET `ItemDrop1`=279186,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=97985; -- Thundering Hearts
UPDATE `quest_template` SET `ItemDrop1`=279274,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=98027; -- Gleaming Crescent Necklace
UPDATE `quest_template` SET `ItemDrop1`=279378,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=98067; -- Eyes of the Sentinels
UPDATE `quest_template` SET `ItemDrop1`=279481,`ItemDropQuantity1`=1,`ItemDrop2`=0,`ItemDropQuantity2`=0,`ItemDrop3`=0,`ItemDropQuantity3`=0,`ItemDrop4`=0,`ItemDropQuantity4`=0 WHERE `ID`=98156; -- Packaged Pristine Pelts

-- 6. Loot that live drops only for players on the quest that needs it (live creature and object data: questItems). Ours dropped
--    it for everyone.
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=345 AND `ItemType`=0 AND `Item`=2296;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=547 AND `ItemType`=0 AND `Item`=2296;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=580 AND `ItemType`=0 AND `Item`=2798;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=588 AND `ItemType`=0 AND `Item`=277957;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=595 AND `ItemType`=0 AND `Item`=277957;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=597 AND `ItemType`=0 AND `Item`=277957;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=660 AND `ItemType`=0 AND `Item`=277957;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=671 AND `ItemType`=0 AND `Item`=277957;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=699 AND `ItemType`=0 AND `Item`=277957;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=701 AND `ItemType`=0 AND `Item`=277957;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=757 AND `ItemType`=0 AND `Item`=258530;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=813 AND `ItemType`=0 AND `Item`=216616;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=939 AND `ItemType`=0 AND `Item`=216616;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=978 AND `ItemType`=0 AND `Item`=216616;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1034 AND `ItemType`=0 AND `Item`=7131;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1035 AND `ItemType`=0 AND `Item`=7131;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1036 AND `ItemType`=0 AND `Item`=7131;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1037 AND `ItemType`=0 AND `Item`=7131;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1038 AND `ItemType`=0 AND `Item`=7131;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1057 AND `ItemType`=0 AND `Item`=7131;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1765 AND `ItemType`=0 AND `Item`=3164;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1766 AND `ItemType`=0 AND `Item`=3164;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1923 AND `ItemType`=0 AND `Item`=3164;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2108 AND `ItemType`=0 AND `Item`=7131;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2347 AND `ItemType`=0 AND `Item`=213526;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2701 AND `ItemType`=0 AND `Item`=278515;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2715 AND `ItemType`=0 AND `Item`=278515;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2739 AND `ItemType`=0 AND `Item`=278402;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2740 AND `ItemType`=0 AND `Item`=278402;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2893 AND `ItemType`=0 AND `Item`=278402;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2894 AND `ItemType`=0 AND `Item`=278402;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2927 AND `ItemType`=0 AND `Item`=221359;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2928 AND `ItemType`=0 AND `Item`=221359;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=2929 AND `ItemType`=0 AND `Item`=221359;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=3834 AND `ItemType`=0 AND `Item`=5475;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=3919 AND `ItemType`=0 AND `Item`=5475;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4357 AND `ItemType`=0 AND `Item`=279601;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4392 AND `ItemType`=0 AND `Item`=280203;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4396 AND `ItemType`=0 AND `Item`=5883;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4397 AND `ItemType`=0 AND `Item`=5883;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4398 AND `ItemType`=0 AND `Item`=5883;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4399 AND `ItemType`=0 AND `Item`=5883;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4400 AND `ItemType`=0 AND `Item`=5883;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4411 AND `ItemType`=0 AND `Item`=5959;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4412 AND `ItemType`=0 AND `Item`=5959;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4413 AND `ItemType`=0 AND `Item`=5959;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4414 AND `ItemType`=0 AND `Item`=5959;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4415 AND `ItemType`=0 AND `Item`=5959;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=4467 AND `ItemType`=0 AND `Item`=279225;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=5245 AND `ItemType`=0 AND `Item`=221361;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=5246 AND `ItemType`=0 AND `Item`=221361;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=5247 AND `ItemType`=0 AND `Item`=221361;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=6073 AND `ItemType`=0 AND `Item`=209779;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=6115 AND `ItemType`=0 AND `Item`=209779;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=6199 AND `ItemType`=0 AND `Item`=274966;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=7271 AND `ItemType`=0 AND `Item`=277112;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=7430 AND `ItemType`=0 AND `Item`=12733;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=7431 AND `ItemType`=0 AND `Item`=12733;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=7432 AND `ItemType`=0 AND `Item`=12733;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=7433 AND `ItemType`=0 AND `Item`=12733;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=7434 AND `ItemType`=0 AND `Item`=12733;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=7523 AND `ItemType`=0 AND `Item`=21936;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=7524 AND `ItemType`=0 AND `Item`=21936;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=8538 AND `ItemType`=0 AND `Item`=21935;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=8539 AND `ItemType`=0 AND `Item`=21935;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=8540 AND `ItemType`=0 AND `Item`=21935;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=8541 AND `ItemType`=0 AND `Item`=21935;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=8542 AND `ItemType`=0 AND `Item`=21935;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=8543 AND `ItemType`=0 AND `Item`=227689;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=9318 AND `ItemType`=0 AND `Item`=18944;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=10363 AND `ItemType`=0 AND `Item`=272017;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=11561 AND `ItemType`=0 AND `Item`=254663;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=11697 AND `ItemType`=0 AND `Item`=209779;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=12178 AND `ItemType`=0 AND `Item`=21937;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=12179 AND `ItemType`=0 AND `Item`=21937;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=12347 AND `ItemType`=0 AND `Item`=15874;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=12431 AND `ItemType`=0 AND `Item`=3164;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=14479 AND `ItemType`=0 AND `Item`=20404;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=246991 AND `ItemType`=0 AND `Item`=274966;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=249237 AND `ItemType`=0 AND `Item`=273322;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=253214 AND `ItemType`=0 AND `Item`=271972;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=253215 AND `ItemType`=0 AND `Item`=271972;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=255851 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=255901 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=256807 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=258331 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=259046 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=259267 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=259269 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=260202 AND `ItemType`=0 AND `Item`=276894;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=260211 AND `ItemType`=0 AND `Item`=268581;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=260235 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=261786 AND `ItemType`=0 AND `Item`=271972;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=262037 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=262397 AND `ItemType`=0 AND `Item`=270305;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=262685 AND `ItemType`=0 AND `Item`=271972;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=262696 AND `ItemType`=0 AND `Item`=271972;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=262697 AND `ItemType`=0 AND `Item`=271972;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=263343 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=263348 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=263380 AND `ItemType`=0 AND `Item`=268632;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=264081 AND `ItemType`=0 AND `Item`=273181;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=264096 AND `ItemType`=0 AND `Item`=273001;
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE `Entry`=268831 AND `ItemType`=0 AND `Item`=268632;
UPDATE `gameobject_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1735 AND `ItemType`=0 AND `Item`=2798;
UPDATE `gameobject_loot_template` SET `QuestRequired`=1 WHERE `Entry`=1736 AND `ItemType`=0 AND `Item`=2798;
UPDATE `gameobject_loot_template` SET `QuestRequired`=1 WHERE `Entry`=15760 AND `ItemType`=0 AND `Item`=17522;
UPDATE `gameobject_loot_template` SET `QuestRequired`=1 WHERE `Entry`=15804 AND `ItemType`=0 AND `Item`=17542;
UPDATE `gameobject_loot_template` SET `QuestRequired`=1 WHERE `Entry`=16592 AND `ItemType`=0 AND `Item`=18488;
UPDATE `gameobject_loot_template` SET `QuestRequired`=1 WHERE `Entry`=142742 AND `ItemType`=0 AND `Item`=279469;
UPDATE `gameobject_loot_template` SET `QuestRequired`=1 WHERE `Entry`=670962 AND `ItemType`=0 AND `Item`=279915;

-- 7. The quest-item list the server sends with each creature and object (what the game marks as quest loot), as live sends it.
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=36 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (36,0,0,255010,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=92 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (92,0,0,4627,71619),(92,0,1,7848,71619),(92,0,2,212723,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=114 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (114,0,0,255010,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=115 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (115,0,0,255010,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=118 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (118,0,0,247877,71619),(118,0,1,247877,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=334 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (334,0,0,3633,71619),(334,0,1,7906,71619),(334,0,2,209778,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=345 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (345,0,0,3631,71619),(345,0,1,2296,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=435 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (435,0,0,3014,71619),(435,0,1,209778,71619),(435,0,2,7906,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=436 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (436,0,0,1261,71619),(436,0,1,3014,71619),(436,0,2,7906,71619),(436,0,3,209778,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=476 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (476,0,0,773,71619),(476,0,1,772,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=547 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (547,0,0,2296,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=580 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (580,0,0,2798,71619),(580,0,1,1013,71619),(580,0,2,2856,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=588 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (588,0,0,1519,71619),(588,0,1,3901,71619),(588,0,2,3915,71619),(588,0,3,277957,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=595 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (595,0,0,1519,71619),(595,0,1,3901,71619),(595,0,2,3915,71619),(595,0,3,277957,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=597 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (597,0,0,1519,71619),(597,0,1,3901,71619),(597,0,2,3915,71619),(597,0,3,277957,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=615 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (615,0,0,3014,71619),(615,0,1,7906,71619),(615,0,2,209778,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=628 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (628,0,0,210053,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=660 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (660,0,0,1519,71619),(660,0,1,3901,71619),(660,0,2,3915,71619),(660,0,3,277957,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=671 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (671,0,0,3901,71619),(671,0,1,3915,71619),(671,0,2,1532,71619),(671,0,3,1519,71619),(671,0,4,277957,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=699 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (699,0,0,1519,71619),(699,0,1,3901,71619),(699,0,2,3915,71619),(699,0,3,277957,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=701 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (701,0,0,1519,71619),(701,0,1,3901,71619),(701,0,2,3915,71619),(701,0,3,277957,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=757 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (757,0,0,258530,71619),(757,0,1,274045,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=813 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (813,0,0,3615,71619),(813,0,1,216616,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=923 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (923,0,0,210053,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=939 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (939,0,0,216616,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=978 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (978,0,0,216616,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1034 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1034,0,0,3337,71619),(1034,0,1,7131,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1035 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1035,0,0,7131,71619),(1035,0,1,3337,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1036 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1036,0,0,3337,71619),(1036,0,1,7131,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1037 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1037,0,0,3337,71619),(1037,0,1,7131,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1038 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1038,0,0,3337,71619),(1038,0,1,6930,71619),(1038,0,2,7131,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1045 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1045,0,0,235789,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1047 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1047,0,0,235789,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1048 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1048,0,0,235789,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1049 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1049,0,0,235789,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1050 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1050,0,0,235789,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1057 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1057,0,0,3337,71619),(1057,0,1,6930,71619),(1057,0,2,7131,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1393 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1393,0,0,2636,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1417 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1417,0,0,3397,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1666 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1666,0,0,3640,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1696 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1696,0,0,3630,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1767 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1767,0,0,3258,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1768 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1768,0,0,3258,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1853 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1853,0,0,285962,71619),(1853,0,1,272023,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1908 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1908,0,0,3258,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1909 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1909,0,0,3258,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1922 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1922,0,0,247877,71619),(1922,0,1,247877,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1957 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1957,0,0,3258,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=1958 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1958,0,0,3258,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2089 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2089,0,0,3348,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2108 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2108,0,0,7131,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2265 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2265,0,0,3692,71619),(2265,0,1,210055,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2266 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2266,0,0,3692,71619),(2266,0,1,210055,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2267 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2267,0,0,3692,71619),(2267,0,1,210055,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2268 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2268,0,0,3692,71619),(2268,0,1,210055,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2269 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2269,0,0,3692,71619),(2269,0,1,7127,71619),(2269,0,2,210055,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2270 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2270,0,0,3692,71619),(2270,0,1,210055,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2347 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2347,0,0,213526,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2360 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2360,0,0,3692,71619),(2360,0,1,210055,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2375 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2375,0,0,3510,71619),(2375,0,1,3716,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2376 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2376,0,0,3510,71619),(2376,0,1,3716,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2377 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2377,0,0,3716,71619),(2377,0,1,3510,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2387 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2387,0,0,3692,71619),(2387,0,1,210055,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2473 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2473,0,0,213526,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2474 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2474,0,0,213526,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2503 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2503,0,0,3692,71619),(2503,0,1,210055,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2635 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2635,0,0,4105,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2655 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2655,0,0,220351,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2656 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2656,0,0,220351,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2659 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2659,0,0,19025,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2701 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2701,0,0,4630,71619),(2701,0,1,278515,71619),(2701,0,2,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2715 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2715,0,0,4630,71619),(2715,0,1,278515,71619),(2715,0,2,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2716 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2716,0,0,4630,71619),(2716,0,1,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2717 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2717,0,0,4630,71619),(2717,0,1,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2718 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2718,0,0,4630,71619),(2718,0,1,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2719 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2719,0,0,4630,71619),(2719,0,1,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2720 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2720,0,0,4630,71619),(2720,0,1,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2726 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2726,0,0,4612,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2735 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2735,0,0,4626,71619),(2735,0,1,7848,71619),(2735,0,2,212723,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2736 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2736,0,0,4628,71619),(2736,0,1,7848,71619),(2736,0,2,212723,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2739 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2739,0,0,4616,71619),(2739,0,1,278402,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2740 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2740,0,0,4616,71619),(2740,0,1,278402,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2752 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2752,0,0,7848,71619),(2752,0,1,212723,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2791 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2791,0,0,4519,71619),(2791,0,1,4518,71619),(2791,0,2,7848,71619),(2791,0,3,4520,71619),(2791,0,4,212723,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2892 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2892,0,0,5797,71619),(2892,0,1,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2893 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2893,0,0,5797,71619),(2893,0,1,278402,71619),(2893,0,2,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2894 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2894,0,0,5797,71619),(2894,0,1,278402,71619),(2894,0,2,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2927 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2927,0,0,9592,71619),(2927,0,1,9591,71619),(2927,0,2,221359,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2928 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2928,0,0,9592,71619),(2928,0,1,9591,71619),(2928,0,2,221359,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2929 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2929,0,0,9592,71619),(2929,0,1,9591,71619),(2929,0,2,221359,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2944 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2944,0,0,4640,71619),(2944,0,1,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2945 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2945,0,0,274044,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=2955 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2955,0,0,4740,71619),(2955,0,1,4739,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3068 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3068,0,0,4759,71619),(3068,0,1,4806,71619),(3068,0,2,287505,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3110 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3110,0,0,4891,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3231 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3231,0,0,4891,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3244 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3244,0,0,5087,71619),(3244,0,1,4894,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3245 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3245,0,0,4894,71619),(3245,0,1,5087,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3246 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3246,0,0,5087,71619),(3246,0,1,4894,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3267 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3267,0,0,5026,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3268 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3268,0,0,5026,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3269 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3269,0,0,5026,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3669 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3669,0,0,9738,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3671 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3671,0,0,9739,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3780 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3780,0,0,210045,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3781 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3781,0,0,210045,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3782 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3782,0,0,190232,71619),(3782,0,1,210045,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3784 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3784,0,0,190232,71619),(3784,0,1,210045,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3834 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3834,0,0,5475,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=3919 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (3919,0,0,5475,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4011 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4011,0,0,5808,71619),(4011,0,1,277917,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4065 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4065,0,0,3014,71619),(4065,0,1,7906,71619),(4065,0,2,209778,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4323 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4323,0,0,5841,71619),(4323,0,1,5840,71619),(4323,0,2,279934,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4324 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4324,0,0,5840,71619),(4324,0,1,5841,71619),(4324,0,2,279934,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4329 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4329,0,0,279934,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4331 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4331,0,0,279934,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4356 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4356,0,0,279601,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4357 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4357,0,0,279601,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4382 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4382,0,0,212726,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4385 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4385,0,0,212726,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4386 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4386,0,0,212726,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4387 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4387,0,0,212726,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4392 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4392,0,0,280203,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4396 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4396,0,0,5883,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4397 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4397,0,0,5883,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4398 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4398,0,0,5883,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4399 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4399,0,0,5883,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4400 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4400,0,0,5883,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4411 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4411,0,0,5959,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4412 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4412,0,0,5959,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4413 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4413,0,0,5959,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4414 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4414,0,0,5959,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4415 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4415,0,0,5959,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4462 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4462,0,0,3014,71619),(4462,0,1,7906,71619),(4462,0,2,209778,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4463 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4463,0,0,3014,71619),(4463,0,1,7906,71619),(4463,0,2,209778,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4464 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4464,0,0,3014,71619),(4464,0,1,209778,71619),(4464,0,2,7906,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4467 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4467,0,0,279225,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4632 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4632,0,0,6079,71619),(4632,0,1,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4633 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4633,0,0,6079,71619),(4633,0,1,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4634 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4634,0,0,6079,71619),(4634,0,1,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4635 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4635,0,0,6079,71619),(4635,0,1,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4636 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4636,0,0,6079,71619),(4636,0,1,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4637 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4637,0,0,6079,71619),(4637,0,1,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4638 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4638,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4639 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4639,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4640 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4640,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4641 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4641,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4642 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4642,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4643 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4643,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4644 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4644,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4645 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4645,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4646 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4646,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4647 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4647,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4648 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4648,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4649 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4649,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4651 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4651,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4652 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4652,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4653 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4653,0,0,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4654 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4654,0,0,6067,71619),(4654,0,1,6074,71619),(4654,0,2,274047,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4655 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4655,0,0,6067,71619),(4655,0,1,6074,71619),(4655,0,2,274047,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4656 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4656,0,0,6067,71619),(4656,0,1,6074,71619),(4656,0,2,274047,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4657 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4657,0,0,6067,71619),(4657,0,1,6074,71619),(4657,0,2,274047,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4658 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4658,0,0,6067,71619),(4658,0,1,6074,71619),(4658,0,2,274047,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=4659 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (4659,0,0,6067,71619),(4659,0,1,6074,71619),(4659,0,2,274047,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5053 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5053,0,0,6443,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5243 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5243,0,0,6181,71619),(5243,0,1,234728,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5244 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5244,0,0,18961,71619),(5244,0,1,221361,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5245 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5245,0,0,18961,71619),(5245,0,1,221361,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5246 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5246,0,0,18961,71619),(5246,0,1,221361,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5247 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5247,0,0,18961,71619),(5247,0,1,221361,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5261 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5261,0,0,6181,71619),(5261,0,1,234728,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5292 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5292,0,0,8973,71619),(5292,0,1,8973,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5293 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5293,0,0,8973,71619),(5293,0,1,8973,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5295 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5295,0,0,8973,71619),(5295,0,1,8973,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5296 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5296,0,0,18947,71619),(5296,0,1,18947,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5297 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5297,0,0,18947,71619),(5297,0,1,18947,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5299 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5299,0,0,18947,71619),(5299,0,1,18947,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5420 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5420,0,0,9437,71619),(5420,0,1,221349,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5426 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5426,0,0,9439,71619),(5426,0,1,221349,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5461 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5461,0,0,18958,71619),(5461,0,1,220510,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5462 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5462,0,0,18958,71619),(5462,0,1,220510,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5465 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5465,0,0,221349,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5616 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5616,0,0,221549,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5617 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5617,0,0,221547,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5622 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5622,0,0,6190,71619),(5622,0,1,274045,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5843 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5843,0,0,10551,71619),(5843,0,1,227767,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5844 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5844,0,0,10551,71619),(5844,0,1,227767,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5846 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5846,0,0,10551,71619),(5846,0,1,227767,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5852 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5852,0,0,10509,71619),(5852,0,1,221347,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5855 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5855,0,0,10509,71619),(5855,0,1,10511,71619),(5855,0,2,221347,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5858 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5858,0,0,278160,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=5930 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (5930,0,0,277936,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6004 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6004,0,0,227658,71619),(6004,0,1,220214,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6005 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6005,0,0,227658,71619),(6005,0,1,220214,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6006 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6006,0,0,227658,71619),(6006,0,1,220214,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6008 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6008,0,0,227658,71619),(6008,0,1,220214,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6009 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6009,0,0,227658,71619),(6009,0,1,220214,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6069 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6069,0,0,6067,71619),(6069,0,1,6074,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6073 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6073,0,0,209779,71619),(6073,0,1,210966,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6115 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6115,0,0,209779,71619),(6115,0,1,210966,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6125 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6125,0,0,221348,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6126 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6126,0,0,221348,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6127 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6127,0,0,221348,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6168 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6168,0,0,6841,71619),(6168,0,1,5825,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6198 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6198,0,0,20028,71619),(6198,0,1,274966,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6199 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6199,0,0,20028,71619),(6199,0,1,274966,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6224 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6224,0,0,9309,71619),(6224,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6225 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6225,0,0,9309,71619),(6225,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6226 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6226,0,0,9309,71619),(6226,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6227 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6227,0,0,9309,71619),(6227,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6229 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6229,0,0,9309,71619),(6229,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6230 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6230,0,0,9309,71619),(6230,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6232 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6232,0,0,9309,71619),(6232,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6233 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6233,0,0,9309,71619),(6233,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6234 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6234,0,0,9309,71619),(6234,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6235 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6235,0,0,9309,71619),(6235,0,1,216634,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6504 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6504,0,0,11114,71619),(6504,0,1,220916,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6505 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6505,0,0,11477,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6506 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6506,0,0,11477,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6507 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6507,0,0,11477,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6517 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6517,0,0,11834,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6520 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6520,0,0,11829,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6521 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6521,0,0,11829,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6552 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6552,0,0,11837,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6553 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6553,0,0,11837,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6555 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6555,0,0,11837,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6556 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6556,0,0,12235,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=6557 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (6557,0,0,12235,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7132 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7132,0,0,12822,71619),(7132,0,1,238798,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7135 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7135,0,0,220166,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7136 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7136,0,0,220166,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7271 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7271,0,0,277112,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7288 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7288,0,0,8074,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7369 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7369,0,0,235785,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7371 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7371,0,0,235785,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7372 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7372,0,0,235785,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7379 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7379,0,0,235785,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7430 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7430,0,0,21928,71619),(7430,0,1,12733,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7431 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7431,0,0,12733,71619),(7431,0,1,21928,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7432 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7432,0,0,21928,71619),(7432,0,1,12733,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7433 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7433,0,0,21928,71619),(7433,0,1,12733,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7434 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7434,0,0,21928,71619),(7434,0,1,12733,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7435 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7435,0,0,240832,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7436 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7436,0,0,240832,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7437 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7437,0,0,240832,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7438 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7438,0,0,240835,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7439 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7439,0,0,240835,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7440 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7440,0,0,240835,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7441 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7441,0,0,240835,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7442 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7442,0,0,240835,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7445 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7445,0,0,21928,71619),(7445,0,1,12622,71619),(7445,0,2,229416,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7449 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7449,0,0,12623,71619),(7449,0,1,12444,71619),(7449,0,2,229416,71619),(7449,0,3,281241,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7450 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7450,0,0,18590,71619),(7450,0,1,227914,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7451 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7451,0,0,18590,71619),(7451,0,1,227914,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7452 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7452,0,0,18590,71619),(7452,0,1,12524,71619),(7452,0,2,227914,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7453 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7453,0,0,18590,71619),(7453,0,1,12524,71619),(7453,0,2,227914,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7454 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7454,0,0,18590,71619),(7454,0,1,12524,71619),(7454,0,2,227914,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7459 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7459,0,0,12367,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7460 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7460,0,0,12367,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7523 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7523,0,0,21936,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=7524 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (7524,0,0,21936,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8440 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8440,0,0,10663,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8528 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8528,0,0,227041,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8538 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8538,0,0,15447,71619),(8538,0,1,21935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8539 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8539,0,0,21935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8540 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8540,0,0,21935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8541 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8541,0,0,21935,71619),(8541,0,1,15447,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8542 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8542,0,0,21935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8543 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8543,0,0,15447,71619),(8543,0,1,227689,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8545 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8545,0,0,227689,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8550 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8550,0,0,227041,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8581 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8581,0,0,20028,71619),(8581,0,1,274966,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8596 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8596,0,0,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8597 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8597,0,0,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8598 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8598,0,0,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8600 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8600,0,0,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8601 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8601,0,0,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8602 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8602,0,0,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8603 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8603,0,0,13853,71619),(8603,0,1,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8605 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8605,0,0,13853,71619),(8605,0,1,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8961 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8961,0,0,11172,71619),(8961,0,1,277959,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=8983 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (8983,0,0,11268,71619),(8983,0,1,11465,71619),(8983,0,2,11468,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=9163 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (9163,0,0,11830,71619),(9163,0,1,11114,71619),(9163,0,2,264360,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=9164 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (9164,0,0,11830,71619),(9164,0,1,11114,71619),(9164,0,2,264360,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=9167 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (9167,0,0,11831,71619),(9167,0,1,264361,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=9318 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (9318,0,0,18944,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=9449 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (9449,0,0,228912,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=9450 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (9450,0,0,228912,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=9451 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (9451,0,0,228912,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=9452 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (9452,0,0,228912,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=9456 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (9456,0,0,11222,71619),(9456,0,1,5030,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10040 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10040,0,0,11837,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10196 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10196,0,0,240832,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10202 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10202,0,0,240832,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10203 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10203,0,0,240832,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10363 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10363,0,0,16663,71619),(10363,0,1,285868,71619),(10363,0,2,272017,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10429 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10429,0,0,12630,71619),(10429,0,1,22138,71619),(10429,0,2,285808,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10438 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10438,0,0,227690,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10440 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10440,0,0,13174,71619),(10440,0,1,13251,71619),(10440,0,2,272024,71619),(10440,0,3,285873,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10508 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10508,0,0,285960,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10663 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10663,0,0,240832,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10664 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10664,0,0,16869,71619),(10664,0,1,240832,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10699 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10699,0,0,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10738 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10738,0,0,240835,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10812 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10812,0,0,272025,71619),(10812,0,1,285872,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10813 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10813,0,0,272025,71619),(10813,0,1,285872,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=10916 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (10916,0,0,12829,71619),(10916,0,1,240835,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11487 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11487,0,0,227912,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11496 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11496,0,0,285949,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11559 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11559,0,0,255875,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11561 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11561,0,0,2477,71619),(11561,0,1,254663,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11576 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11576,0,0,212724,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11577 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11577,0,0,212724,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11578 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11578,0,0,212724,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11697 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11697,0,0,209779,71619),(11697,0,1,210966,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11885 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11885,0,0,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11896 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11896,0,0,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=11897 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (11897,0,0,15850,71619),(11897,0,1,238935,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=12178 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (12178,0,0,21937,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=12179 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (12179,0,0,21937,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=12262 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (12262,0,0,15447,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=12337 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (12337,0,0,15868,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=12347 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (12347,0,0,15874,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=12431 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (12431,0,0,3164,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=12977 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (12977,0,0,6079,71619),(12977,0,1,6067,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=13896 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (13896,0,0,23250,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=14479 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (14479,0,0,20404,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=14516 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (14516,0,0,18880,71619),(14516,0,1,18749,71619),(14516,0,2,276784,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=14527 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (14527,0,0,18952,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=15162 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (15162,0,0,228912,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=15196 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (15196,0,0,20385,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=16101 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (16101,0,0,22046,71619),(16101,0,1,21984,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=16102 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (16102,0,0,22046,71619),(16102,0,1,21984,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=208842 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (208842,0,0,22224,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=208843 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (208843,0,0,5805,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=211967 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (211967,0,0,6838,71619),(211967,0,1,280319,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=214519 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (214519,0,0,1261,71619),(214519,0,1,3014,71619),(214519,0,2,7906,71619),(214519,0,3,209778,71619),(214519,0,4,271872,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=218029 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (218029,0,0,4503,71619),(218029,0,1,7273,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=222525 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (222525,0,0,11468,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=222530 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (222530,0,0,11468,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=222531 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (222531,0,0,11468,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=228609 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (228609,0,0,226699,71619),(228609,0,1,226698,71619),(228609,0,2,269757,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=228610 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (228610,0,0,226699,71619),(228610,0,1,226698,71619),(228610,0,2,269757,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=236867 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (236867,0,0,18624,71619),(236867,0,1,235645,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=236874 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (236874,0,0,18624,71619),(236874,0,1,235645,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=236876 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (236876,0,0,18624,71619),(236876,0,1,235645,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=237736 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (237736,0,0,19775,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=244129 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (244129,0,0,18624,71619),(244129,0,1,235645,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=244188 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (244188,0,0,23250,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=244525 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (244525,0,0,257228,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=246017 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (246017,0,0,275997,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=246991 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (246991,0,0,246721,71619),(246991,0,1,274966,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=247195 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (247195,0,0,249697,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=247198 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (247198,0,0,249696,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=247209 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (247209,0,0,276893,71619),(247209,0,1,286415,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=247234 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (247234,0,0,249692,71619),(247234,0,1,272027,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=248041 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (248041,0,0,251641,71619),(248041,0,1,257228,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=248042 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (248042,0,0,243266,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=248278 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (248278,0,0,780,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=248395 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (248395,0,0,247892,71619),(248395,0,1,250744,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249220 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249220,0,0,263028,71619),(249220,0,1,268997,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249221 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249221,0,0,263028,71619),(249221,0,1,268997,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249222 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249222,0,0,263028,71619),(249222,0,1,268997,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249226 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249226,0,0,272973,71619),(249226,0,1,272973,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249228 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249228,0,0,273642,71619),(249228,0,1,272973,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249237 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249237,0,0,273322,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249473 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249473,0,0,254859,71619),(249473,0,1,268997,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249474 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249474,0,0,274586,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249491 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249491,0,0,274287,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=249551 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (249551,0,0,268967,71619),(249551,0,1,273832,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=250660 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (250660,0,0,268518,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=251494 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (251494,0,0,273008,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=252664 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (252664,0,0,255658,71619),(252664,0,1,265141,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=252665 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (252665,0,0,255658,71619),(252665,0,1,265141,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=252762 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (252762,0,0,255658,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=252763 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (252763,0,0,255658,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=252764 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (252764,0,0,255658,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=252765 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (252765,0,0,255658,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=252767 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (252767,0,0,255658,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=253195 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (253195,0,0,255658,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=253214 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (253214,0,0,271972,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=253215 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (253215,0,0,271972,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=253511 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (253511,0,0,255658,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=253622 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (253622,0,0,265475,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=255183 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (255183,0,0,274949,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=255851 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (255851,0,0,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=255899 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (255899,0,0,268344,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=255901 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (255901,0,0,268345,71619),(255901,0,1,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=256284 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (256284,0,0,274028,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=256799 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (256799,0,0,265821,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=256807 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (256807,0,0,268345,71619),(256807,0,1,268632,71619),(256807,0,2,271650,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=256809 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (256809,0,0,251641,71619),(256809,0,1,257228,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=256966 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (256966,0,0,255658,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=257017 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (257017,0,0,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=257196 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (257196,0,0,263993,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=258331 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (258331,0,0,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=258522 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (258522,0,0,265738,71619),(258522,0,1,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=258617 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (258617,0,0,2296,71619),(258617,0,1,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=259046 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (259046,0,0,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=259267 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (259267,0,0,268632,71619),(259267,0,1,271432,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=259269 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (259269,0,0,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=259875 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (259875,0,0,268507,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=260202 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (260202,0,0,276894,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=260211 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (260211,0,0,268581,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=260235 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (260235,0,0,268586,71619),(260235,0,1,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=260432 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (260432,0,0,286259,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=260466 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (260466,0,0,268828,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=260674 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (260674,0,0,270301,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=260822 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (260822,0,0,269011,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=260826 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (260826,0,0,263028,71619),(260826,0,1,268997,71619),(260826,0,2,268998,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=260969 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (260969,0,0,267073,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=261786 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (261786,0,0,271972,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=261809 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (261809,0,0,272028,71619),(261809,0,1,285952,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=262037 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (262037,0,0,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=262127 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (262127,0,0,285951,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=262397 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (262397,0,0,270305,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=262685 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (262685,0,0,271972,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=262696 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (262696,0,0,271972,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=262697 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (262697,0,0,271972,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=263343 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (263343,0,0,271793,71619),(263343,0,1,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=263348 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (263348,0,0,271778,71619),(263348,0,1,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=263380 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (263380,0,0,268632,71619),(263380,0,1,271828,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=263394 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (263394,0,0,252678,71619),(263394,0,1,274949,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=263427 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (263427,0,0,252678,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=264508 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (264508,0,0,268967,71619),(264508,0,1,273772,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=264570 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (264570,0,0,268967,71619),(264570,0,1,273830,71619),(264570,0,2,273828,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=266852 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (266852,0,0,277665,71619),(266852,0,1,275719,71619),(266852,0,2,275720,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=266862 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (266862,0,0,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=267125 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (267125,0,0,273642,71619),(267125,0,1,272973,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=267182 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (267182,0,0,270301,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=267439 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (267439,0,0,252678,71619),(267439,0,1,274949,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=268558 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (268558,0,0,4804,71619),(268558,0,1,4758,71619),(268558,0,2,270302,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=268624 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (268624,0,0,277277,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=268831 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (268831,0,0,268632,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=269254 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (269254,0,0,278159,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=270201 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (270201,0,0,255658,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=270693 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (270693,0,0,2925,71619),(270693,0,1,2939,71619),(270693,0,2,279591,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=271334 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (271334,0,0,280331,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=271338 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (271338,0,0,280395,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=271346 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (271346,0,0,3337,71619),(271346,0,1,7131,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=271348 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (271348,0,0,3337,71619),(271348,0,1,7131,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=271351 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (271351,0,0,3337,71619),(271351,0,1,7131,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=271460 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (271460,0,0,280396,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=271462 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (271462,0,0,280397,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=271587 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (271587,0,0,2671,71619),(271587,0,1,280426,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=275174 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (275174,0,0,273830,71619),(275174,0,1,273828,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=278644 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (278644,0,0,11269,71619),(278644,0,1,11129,71619);
DELETE FROM `creature_questitem` WHERE `CreatureEntry`=279811 AND `DifficultyID`=0;
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (279811,0,0,11830,71619),(279811,0,1,11114,71619),(279811,0,2,264360,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=57;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (57,0,2005,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=1594;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (1594,0,3255,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=2054;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2054,0,2798,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=2055;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2055,0,2798,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=2087;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (2087,0,3921,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=19021;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (19021,0,5519,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=103662;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (103662,0,7272,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=105171;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (105171,0,7569,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=113757;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (113757,0,7669,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=126049;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (126049,0,8047,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=128293;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (128293,0,8047,71619),(128293,1,8047,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=128308;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (128308,0,221360,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=153123;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (153123,0,10717,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=161521;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (161521,0,11112,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=161526;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (161526,0,11113,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=175322;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (175322,0,12324,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=177260;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (177260,0,14625,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=177747;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (177747,0,15847,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=178104;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (178104,0,16581,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=178105;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (178105,0,16581,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=178106;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (178106,0,16581,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=179562;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (179562,0,18488,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=179564;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (179564,0,285953,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=180216;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (180216,0,19911,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=422911;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (422911,0,213527,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=456814;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (456814,0,226698,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=456815;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (456815,0,226699,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=507731;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (507731,0,235471,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=507746;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (507746,0,235470,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=524759;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (524759,0,238347,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=553757;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (553757,0,251983,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=561159;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (561159,0,247805,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=562103;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (562103,0,247813,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=562105;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (562105,0,247817,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=562106;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (562106,0,247818,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=562114;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (562114,0,247816,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=562377;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (562377,0,247889,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=570888;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (570888,0,249693,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=570890;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (570890,0,249694,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=571511;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (571511,0,250773,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=571603;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (571603,0,250775,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=572022;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (572022,0,269246,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=572028;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (572028,0,269244,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=577731;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (577731,0,253249,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=580100;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (580100,0,254392,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=581777;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (581777,0,254676,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=584729;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (584729,0,255662,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=612179;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (612179,0,258296,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=616468;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (616468,0,260881,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=616860;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (616860,0,262668,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=617262;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (617262,0,262802,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=617265;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (617265,0,262818,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=617435;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (617435,0,263227,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=618329;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (618329,0,260883,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=620424;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (620424,0,265808,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=623246;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (623246,0,266424,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=624202;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (624202,0,266884,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=624265;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (624265,0,266897,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=626594;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (626594,0,266156,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=626685;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (626685,0,267289,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=628863;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (628863,0,267247,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=629451;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (629451,0,268346,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=629472;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (629472,0,268506,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=629484;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (629484,0,268536,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=637622;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (637622,0,274412,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=638767;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (638767,0,269246,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=642129;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (642129,0,260176,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=642130;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (642130,0,260176,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=642131;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (642131,0,260176,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=644820;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (644820,0,269920,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=645233;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (645233,0,271431,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=645449;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (645449,0,271620,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=645516;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (645516,0,271877,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=648579;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (648579,0,271771,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=648590;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (648590,0,271611,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=649097;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (649097,0,271898,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=649099;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (649099,0,271894,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=649100;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (649100,0,271902,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=649103;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (649103,0,271912,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=649232;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (649232,0,272004,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=650219;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (650219,0,272974,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=650227;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (650227,0,253239,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=651048;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (651048,0,273304,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=652442;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (652442,0,268990,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=656398;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (656398,0,275882,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=656405;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (656405,0,275709,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=656604;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (656604,0,275958,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=656681;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (656681,0,275996,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=660647;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (660647,0,277135,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=665282;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (665282,0,278398,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=667674;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (667674,0,278403,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=668515;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (668515,0,279171,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=669115;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (669115,0,279229,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=670427;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (670427,0,279469,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=670771;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (670771,0,279821,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=670773;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (670773,0,279821,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=670774;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (670774,0,279822,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=670962;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (670962,0,279915,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=671148;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (671148,0,279934,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=671644;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (671644,0,280092,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=672518;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (672518,0,280417,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=672821;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (672821,0,280502,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=673093;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (673093,0,280679,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=673094;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (673094,0,280680,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=673385;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (673385,0,280839,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=673390;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (673390,0,280841,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=673399;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (673399,0,280841,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=673494;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (673494,0,281035,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=673496;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (673496,0,281036,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=673497;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (673497,0,281037,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=673515;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (673515,0,281046,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=693669;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (693669,0,286010,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=693670;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (693670,0,286011,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=693674;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (693674,0,286012,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=694785;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (694785,0,286209,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=694855;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (694855,0,286214,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=695222;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (695222,0,286358,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=695223;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (695223,0,286359,71619);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=695277;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (695277,0,286360,71619);
