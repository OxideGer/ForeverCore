-- Classic 1.60 (Forever): things live players own that nobody could get here, because no monster, trainer, vendor or water gave them.
-- Compared: 13,471 items seen on live (worn, looted, sold, auctioned) against every source we have.
-- Safe to run again.

-- 1) The Discolored Healing Potions. The Odd Child (Westfall, after "My First Real Potion") and Apothecary Renferrel (Silverpine, after "Wild
--    Eyes") teach them on live. Ours had both quests, but neither of the two taught anything.
--    Sources: warcraft.wiki.gg "Odd Child" (CC BY-SA), alchemy guides of Wowhead and Icy Veins (skill levels and costs).
DELETE FROM `trainer` WHERE `Id`=1249713;
INSERT INTO `trainer` (`Id`,`Type`,`Greeting`,`VerifiedBuild`) VALUES (1249713,2,'',0);
DELETE FROM `trainer_spell` WHERE `TrainerId`=1249713;
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(1249713,4508,10,171,1,0,0,0,0,0),        -- Discolored Healing Potion (minor)
(1249713,1244645,100,171,55,0,0,0,0,0),   -- Discolored Lesser Healing Potion
(1249713,1244646,500,171,110,0,0,0,0,0),  -- Discolored Healing Potion
(1249713,1244647,1500,171,155,0,0,0,0,0), -- Discolored Greater Healing Potion
(1249713,1244648,5000,171,215,0,0,0,0,0), -- Discolored Superior Healing Potion
(1249713,1231583,10000,171,270,0,0,0,0,0);-- Discolored Major Healing Potion

DELETE FROM `gossip_menu` WHERE `MenuID`=90249713;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90249713,68,0);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=249713;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (249713,90249713,0);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (90249713,90001937) AND `OptionID`=0;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`VerifiedBuild`) VALUES
(90249713,0,0,3,'Train me.',0,0),
(90001937,0,0,3,'Train me.',0,0);
DELETE FROM `creature_trainer` WHERE `CreatureID` IN (249713,1937);
INSERT INTO `creature_trainer` (`CreatureID`,`TrainerID`,`MenuID`,`OptionID`) VALUES (249713,1249713,90249713,0),(1937,1249713,90001937,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|16 WHERE `entry` IN (249713,1937);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` IN (90249713,90001937) AND `SourceEntry`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,90249713,0,0,0,8,0,92110,0,0,'',0,0,0,'','Odd Child teaches after My First Real Potion'),
(15,90001937,0,0,0,8,0,91920,0,0,'',0,0,0,'','Apothecary Renferrel teaches after Wild Eyes');

-- 2) Seasonal Fish Steaks: the Chef's Knife fillets Raw Winter Squid and Raw Summer Bass. Neither fish had anything inside, so the knife did
--    nothing. One steak per fish is inferred: on the live auction house a squid costs a little more than a steak.
DELETE FROM `item_loot_template` WHERE `Entry` IN (13755,13756) AND `Item`=273295;
INSERT INTO `item_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(13755,0,273295,100,0,1,0,1,1,'Raw Winter Squid - Seasonal Fish Steak (Chef''s Knife)'),
(13756,0,273295,100,0,1,0,1,1,'Raw Summer Bass - Seasonal Fish Steak (Chef''s Knife)');

-- 3) Recipe: Draught of Water Walking is fished up in the high-level zones on live (Wowhead's catch log). The chance is inferred, 0.15 %: players
--    report one in 530 casts, one in several hours and none in 3,000.
DELETE FROM `fishing_loot_template` WHERE `Item`=288206;
INSERT INTO `fishing_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(440,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(41,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(357,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(33,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(16,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(493,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(618,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(139,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(361,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(16591,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking'),
(16593,0,288206,0.15,0,1,0,1,1,'Recipe: Draught of Water Walking');

-- 4) Trophy fish (the 9 to 22 Pound Lobsters, 85 Pound Mightfish, 32 Pound Catfish, 59 and 68 Pound Groupers and the like): most waters lacked them.
--    Chances and waters: cMaNGOS classic-db (GPL).
DELETE FROM `fishing_loot_template` WHERE (`Entry`,`Item`) IN ((40,6309),(40,6310),(40,6311),(40,6363),(40,6364),(1519,6311),(1519,6363),(1519,6364),(1537,6311),(1537,6363),(1537,6364),(1637,6311),
(1637,6363),(1637,6364),(1638,6311),(1638,6363),(1638,6364),(1657,6311),(1657,6363),(1657,6364),(11,6310),(11,6311),(11,6363),(11,6364),
(44,6311),(44,6363),(44,6364),(267,6363),(267,6364),(331,6311),(331,6363),(331,6364),(406,6311),(406,6363),(406,6364),(10,6311),
(10,6363),(10,6364),(8,6310),(8,6311),(8,6363),(8,6364),(15,6310),(15,6311),(15,6363),(15,6364),(33,6310),(33,6311),
(33,6363),(33,6364),(45,6311),(45,6363),(45,6364),(405,6311),(405,6363),(405,6364),(36,6311),(36,6363),(36,6364),(16,13882),
(16,13883),(16,13884),(16,13885),(16,13886),(16,13887),(28,13882),(28,13883),(28,13884),(28,13887),(47,13882),(47,13883),(47,13884),
(47,13885),(47,13886),(47,13887),(361,13882),(361,13883),(361,13884),(361,13887),(490,13882),(490,13883),(490,13884),(490,13887),(493,13882),
(493,13883),(493,13884),(493,13887),(440,13878),(440,13879),(440,13880),(139,13901),(139,13902),(139,13903),(139,13904),(139,13905),(618,13903),
(618,13904),(618,13905),(1977,13901),(1977,13902),(1977,13903),(1977,13904),(1977,13905),(46,13902),(46,13903),(46,13904),(46,13905),(1377,13902),
(1377,13904),(1377,13905),(2017,13901),(2017,13902),(2017,13903),(2017,13904),(2017,13905),(1222,13908),(1222,13909),(1222,13910),(1222,13911),(1222,13912),
(1222,13913),(1222,13914),(1222,13915),(1222,13916),(1222,13917),(1227,13908),(1227,13909),(1227,13910),(1227,13911),(1227,13912),(1227,13913),(1227,13915),
(1227,13916),(1227,13917),(3140,13908),(3140,13909),(3140,13910),(3140,13911),(3140,13912),(3140,13913),(3140,13914),(3140,13915),(3140,13916),(3140,13917));
INSERT INTO `fishing_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(40,0,6309,0.4,0,1,0,1,1,'17 Pound Catfish'),
(40,0,6310,0.2,0,1,0,1,1,'19 Pound Catfish'),
(40,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(40,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(40,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(1519,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(1519,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(1519,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(1537,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(1537,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(1537,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(1637,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(1637,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(1637,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(1638,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(1638,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(1638,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(1657,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(1657,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(1657,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(11,0,6310,0.2,0,1,0,1,1,'19 Pound Catfish'),
(11,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(11,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(11,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(44,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(44,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(44,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(267,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(267,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(331,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(331,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(331,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(406,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(406,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(406,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(10,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(10,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(10,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(8,0,6310,0.2,0,1,0,1,1,'19 Pound Catfish'),
(8,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(8,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(8,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(15,0,6310,0.2,0,1,0,1,1,'19 Pound Catfish'),
(15,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(15,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(15,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(33,0,6310,0.2,0,1,0,1,1,'19 Pound Catfish'),
(33,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(33,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(33,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(45,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(45,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(45,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(405,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(405,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(405,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(36,0,6311,0.06,0,1,0,1,1,'22 Pound Catfish'),
(36,0,6363,0.03,0,1,0,1,1,'26 Pound Catfish'),
(36,0,6364,0.01,0,1,0,1,1,'32 Pound Catfish'),
(16,0,13882,0.1,0,1,0,1,1,'42 Pound Redgill'),
(16,0,13883,0.06,0,1,0,1,1,'45 Pound Redgill'),
(16,0,13884,0.03,0,1,0,1,1,'49 Pound Redgill'),
(16,0,13885,0.3,0,1,0,1,1,'34 Pound Redgill'),
(16,0,13886,0.2,0,1,0,1,1,'37 Pound Redgill'),
(16,0,13887,0.01,0,1,0,1,1,'52 Pound Redgill'),
(28,0,13882,0.1,0,1,0,1,1,'42 Pound Redgill'),
(28,0,13883,0.06,0,1,0,1,1,'45 Pound Redgill'),
(28,0,13884,0.03,0,1,0,1,1,'49 Pound Redgill'),
(28,0,13887,0.01,0,1,0,1,1,'52 Pound Redgill'),
(47,0,13882,0.1,0,1,0,1,1,'42 Pound Redgill'),
(47,0,13883,0.06,0,1,0,1,1,'45 Pound Redgill'),
(47,0,13884,0.03,0,1,0,1,1,'49 Pound Redgill'),
(47,0,13885,0.3,0,1,0,1,1,'34 Pound Redgill'),
(47,0,13886,0.2,0,1,0,1,1,'37 Pound Redgill'),
(47,0,13887,0.01,0,1,0,1,1,'52 Pound Redgill'),
(361,0,13882,0.1,0,1,0,1,1,'42 Pound Redgill'),
(361,0,13883,0.06,0,1,0,1,1,'45 Pound Redgill'),
(361,0,13884,0.03,0,1,0,1,1,'49 Pound Redgill'),
(361,0,13887,0.01,0,1,0,1,1,'52 Pound Redgill'),
(490,0,13882,0.1,0,1,0,1,1,'42 Pound Redgill'),
(490,0,13883,0.06,0,1,0,1,1,'45 Pound Redgill'),
(490,0,13884,0.03,0,1,0,1,1,'49 Pound Redgill'),
(490,0,13887,0.01,0,1,0,1,1,'52 Pound Redgill'),
(493,0,13882,0.1,0,1,0,1,1,'42 Pound Redgill'),
(493,0,13883,0.06,0,1,0,1,1,'45 Pound Redgill'),
(493,0,13884,0.03,0,1,0,1,1,'49 Pound Redgill'),
(493,0,13887,0.01,0,1,0,1,1,'52 Pound Redgill'),
(440,0,13878,0.06,0,1,0,1,1,'53 Pound Yellowtail'),
(440,0,13879,0.03,0,1,0,1,1,'59 Pound Yellowtail'),
(440,0,13880,0.01,0,1,0,1,1,'68 Pound Yellowtail'),
(139,0,13901,0.2,0,1,0,1,1,'15 Pound Salmon'),
(139,0,13902,0.1,0,1,0,1,1,'18 Pound Salmon'),
(139,0,13903,0.06,0,1,0,1,1,'22 Pound Salmon'),
(139,0,13904,0.03,0,1,0,1,1,'25 Pound Salmon'),
(139,0,13905,0.01,0,1,0,1,1,'29 Pound Salmon'),
(618,0,13903,0.06,0,1,0,1,1,'22 Pound Salmon'),
(618,0,13904,0.03,0,1,0,1,1,'25 Pound Salmon'),
(618,0,13905,0.01,0,1,0,1,1,'29 Pound Salmon'),
(1977,0,13901,0.2,0,1,0,1,1,'15 Pound Salmon'),
(1977,0,13902,0.1,0,1,0,1,1,'18 Pound Salmon'),
(1977,0,13903,0.06,0,1,0,1,1,'22 Pound Salmon'),
(1977,0,13904,0.03,0,1,0,1,1,'25 Pound Salmon'),
(1977,0,13905,0.01,0,1,0,1,1,'29 Pound Salmon'),
(46,0,13902,0.1,0,1,0,1,1,'18 Pound Salmon'),
(46,0,13903,0.06,0,1,0,1,1,'22 Pound Salmon'),
(46,0,13904,0.03,0,1,0,1,1,'25 Pound Salmon'),
(46,0,13905,0.01,0,1,0,1,1,'29 Pound Salmon'),
(1377,0,13902,0.1,0,1,0,1,1,'18 Pound Salmon'),
(1377,0,13904,0.03,0,1,0,1,1,'25 Pound Salmon'),
(1377,0,13905,0.01,0,1,0,1,1,'29 Pound Salmon'),
(2017,0,13901,0.2,0,1,0,1,1,'15 Pound Salmon'),
(2017,0,13902,0.1,0,1,0,1,1,'18 Pound Salmon'),
(2017,0,13903,0.06,0,1,0,1,1,'22 Pound Salmon'),
(2017,0,13904,0.03,0,1,0,1,1,'25 Pound Salmon'),
(2017,0,13905,0.01,0,1,0,1,1,'29 Pound Salmon'),
(1222,0,13908,0.2,0,1,0,1,1,'9 Pound Lobster'),
(1222,0,13909,0.15,0,1,0,1,1,'12 Pound Lobster'),
(1222,0,13910,0.08,0,1,0,1,1,'15 Pound Lobster'),
(1222,0,13911,0.06,0,1,0,1,1,'19 Pound Lobster'),
(1222,0,13912,0.03,0,1,0,1,1,'21 Pound Lobster'),
(1222,0,13913,0.01,0,1,0,1,1,'22 Pound Lobster'),
(1222,0,13914,0.2,0,1,0,1,1,'70 Pound Mightfish'),
(1222,0,13915,0.06,0,1,0,1,1,'85 Pound Mightfish'),
(1222,0,13916,0.03,0,1,0,1,1,'92 Pound Mightfish'),
(1222,0,13917,0.01,0,1,0,1,1,'103 Pound Mightfish'),
(1227,0,13908,0.2,0,1,0,1,1,'9 Pound Lobster'),
(1227,0,13909,0.15,0,1,0,1,1,'12 Pound Lobster'),
(1227,0,13910,0.08,0,1,0,1,1,'15 Pound Lobster'),
(1227,0,13911,0.06,0,1,0,1,1,'19 Pound Lobster'),
(1227,0,13912,0.03,0,1,0,1,1,'21 Pound Lobster'),
(1227,0,13913,0.01,0,1,0,1,1,'22 Pound Lobster'),
(1227,0,13915,0.06,0,1,0,1,1,'85 Pound Mightfish'),
(1227,0,13916,0.03,0,1,0,1,1,'92 Pound Mightfish'),
(1227,0,13917,0.01,0,1,0,1,1,'103 Pound Mightfish'),
(3140,0,13908,0.2,0,1,0,1,1,'9 Pound Lobster'),
(3140,0,13909,0.15,0,1,0,1,1,'12 Pound Lobster'),
(3140,0,13910,0.08,0,1,0,1,1,'15 Pound Lobster'),
(3140,0,13911,0.06,0,1,0,1,1,'19 Pound Lobster'),
(3140,0,13912,0.03,0,1,0,1,1,'21 Pound Lobster'),
(3140,0,13913,0.01,0,1,0,1,1,'22 Pound Lobster'),
(3140,0,13914,0.2,0,1,0,1,1,'70 Pound Mightfish'),
(3140,0,13915,0.06,0,1,0,1,1,'85 Pound Mightfish'),
(3140,0,13916,0.03,0,1,0,1,1,'92 Pound Mightfish'),
(3140,0,13917,0.01,0,1,0,1,1,'103 Pound Mightfish');

-- 5) Eight recipes that drop from ordinary monsters on live and dropped nowhere here. They join the recipe drops of the monster levels they were
--    looted at (public Forever data: Manual: Surgical Tourniquet from Scarlet Trainee, Pattern: Invoker's Cord from Skeletal Fiend, Pattern: Invoker's Mantle from Shadowhide Darkweaver, Pattern: Phoenix Bindings from Burning Blade Augur, Pattern: Ghostweave Mantle from Dreadmaul Warlock, Pattern: Ghostweave Boots from Plague Ravager, Pattern: Ghostweave Hood from Withered Protector, Schematic: EZ-Thro Dark Bomb from Abomination).
--    Their share among the other recipes is inferred (2 in 100, like the rest).
DELETE FROM `reference_loot_template` WHERE `Entry` BETWEEN 48203300 AND 48203399 AND `Item` IN (255730,215369,215370,211247,254128,254130,254136,264227);
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48203323,0,215369,2,0,1,1,1,1,'Pattern: Invoker''s Cord'),
(48203324,0,215369,2,0,1,1,1,1,'Pattern: Invoker''s Cord'),
(48203324,0,215370,2,0,1,1,1,1,'Pattern: Invoker''s Mantle'),
(48203325,0,215369,2,0,1,1,1,1,'Pattern: Invoker''s Cord'),
(48203325,0,215370,2,0,1,1,1,1,'Pattern: Invoker''s Mantle'),
(48203328,0,215370,2,0,1,1,1,1,'Pattern: Invoker''s Mantle'),
(48203328,0,255730,2,0,1,1,1,1,'Manual: Surgical Tourniquet'),
(48203329,0,211247,2,0,1,1,1,1,'Pattern: Phoenix Bindings'),
(48203329,0,255730,2,0,1,1,1,1,'Manual: Surgical Tourniquet'),
(48203330,0,211247,2,0,1,1,1,1,'Pattern: Phoenix Bindings'),
(48203330,0,255730,2,0,1,1,1,1,'Manual: Surgical Tourniquet'),
(48203353,0,254128,2,0,1,1,1,1,'Pattern: Ghostweave Mantle'),
(48203354,0,254128,2,0,1,1,1,1,'Pattern: Ghostweave Mantle'),
(48203354,0,254130,2,0,1,1,1,1,'Pattern: Ghostweave Boots'),
(48203354,0,254136,2,0,1,1,1,1,'Pattern: Ghostweave Hood'),
(48203355,0,254128,2,0,1,1,1,1,'Pattern: Ghostweave Mantle'),
(48203355,0,254130,2,0,1,1,1,1,'Pattern: Ghostweave Boots'),
(48203355,0,254136,2,0,1,1,1,1,'Pattern: Ghostweave Hood'),
(48203357,0,254130,2,0,1,1,1,1,'Pattern: Ghostweave Boots'),
(48203357,0,254136,2,0,1,1,1,1,'Pattern: Ghostweave Hood'),
(48203358,0,264227,2,0,1,1,1,1,'Schematic: EZ-Thro Dark Bomb'),
(48203359,0,264227,2,0,1,1,1,1,'Schematic: EZ-Thro Dark Bomb'),
(48203360,0,264227,2,0,1,1,1,1,'Schematic: EZ-Thro Dark Bomb'),
(48203361,0,264227,2,0,1,1,1,1,'Schematic: EZ-Thro Dark Bomb'),
(48203362,0,264227,2,0,1,1,1,1,'Schematic: EZ-Thro Dark Bomb');
UPDATE `reference_loot_template` r
JOIN (SELECT `Entry`, SUM(IF(`Item` IN (255730,215369,215370,211247,254128,254130,254136,264227),`Chance`,0)) AS `new`, SUM(IF(`Item` IN (255730,215369,215370,211247,254128,254130,254136,264227),0,`Chance`)) AS `old`
      FROM `reference_loot_template` WHERE `Entry` IN (48203323,48203324,48203325,48203328,48203329,48203330,48203353,48203354,48203355,48203357,48203358,48203359,48203360,48203361,48203362) GROUP BY `Entry`) s ON s.`Entry`=r.`Entry`
SET r.`Chance`=r.`Chance`*(100-s.`new`)/s.`old` WHERE r.`Item` NOT IN (255730,215369,215370,211247,254128,254130,254136,264227);

-- 6) Items of single monsters. Who drops them: public Forever data. How often is not known; inferred from other rares of the same kind
--    (13 to 45 % for a rare's own item, 1 to 4 % for the low-level ones), 3 % for the cook's recipe, 0.5 % for the epic pattern.
DELETE FROM `creature_loot_template` WHERE (`Entry`,`Item`) IN ((14236,285094),(14231,285089),(14269,281926),(5848,286541),(1837,284072),(2931,282559),(1106,250186),(261770,252938),(262164,252938),(261774,252938),(261780,252938)) AND `ItemType`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(14236,0,285094,15,0,1,0,1,1,'Lord Angler - Ravaged Fishing Pole'),
(14231,0,285089,15,0,1,0,1,1,'Drogoth the Roamer - Swamp Roamer''s Band'),
(14269,0,281926,20,0,1,0,1,1,'Seeker Aqualon - Bound Bracers'),
(5848,0,286541,2,0,1,0,1,1,'Malgin Barleybrew - Bael''dun Tankard'),
(1837,0,284072,15,0,1,0,1,1,'Scarlet Judge - Scarlet Judge''s Mace'),
(2931,0,282559,15,0,1,0,1,1,'Zaricotl - Fallen Adventurer''s Femur'),
(1106,0,250186,3,0,1,0,1,1,'Lost One Cook - Recipe: Giant Scrambled Eggs'),
(261770,0,252938,0.5,0,1,0,1,1,'Azurepetal Trapper - Pattern: Blue Dragonscale Helm'),
(262164,0,252938,0.5,0,1,0,1,1,'Emerald Flayer - Pattern: Blue Dragonscale Helm'),
(261774,0,252938,0.5,0,1,0,1,1,'Azurepetal Flayer - Pattern: Blue Dragonscale Helm'),
(261780,0,252938,0.5,0,1,0,1,1,'Quickpetal Lasher - Pattern: Blue Dragonscale Helm');

-- 7) Warug (Desolace) sells the Imbued Tears that the quest Corrupting Tears asks for, for five of item 254432. He had no wares at all.
--    Sources: a public Forever vendor list and Everlake's price (GPL-3.0); the price row 10807 is the client's own.
DELETE FROM `npc_vendor` WHERE `entry`=5398 AND `item`=254840;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`VerifiedBuild`) VALUES (5398,1,254840,0,0,10807,1,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|128|1 WHERE `entry`=5398;

-- 8) Shadow-Seer Orb (the elites of Krol'dok Stronghold), Pylon Poker (those of The Shaper's Terrace), Pumice Chunk (Legashi satyrs) and Reginald
--    Holmsby's Well-Worn Pitchfork. Who: public Forever data and live loot windows (LibForeverLoot, MIT). Chances inferred: 0.15 % like the other blue items
--    of the same monsters (0.1 to 0.8 %), 2 % for the grey stone, 15 % for the rare's own item.
DELETE FROM `creature_loot_template` WHERE (`Entry`,`Item`) IN ((257885,287016),(257888,287016),(258038,287016),(258040,287016),(258042,287016),(258100,287016),(258102,287016),(258104,287016),
(258687,287016),(253214,287046),(253215,287046),(261771,287046),(261779,287046),(261783,287046),(261785,287046),(261786,287046),
(261934,287046),(262197,287046),(262684,287046),(271405,229056),(271411,229056),(271412,229056),(256410,281661)) AND `ItemType`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(257885,0,287016,0.15,0,1,0,1,1,'Krol''dok Centurion - Shadow-Seer Orb'),
(257888,0,287016,0.15,0,1,0,1,1,'Krol''dok Shaman - Shadow-Seer Orb'),
(258038,0,287016,0.15,0,1,0,1,1,'Shadowhide Bully - Shadow-Seer Orb'),
(258040,0,287016,0.15,0,1,0,1,1,'Shadowhide Curseweaver - Shadow-Seer Orb'),
(258042,0,287016,0.15,0,1,0,1,1,'Twilight Grunt - Shadow-Seer Orb'),
(258100,0,287016,0.15,0,1,0,1,1,'Twilight Warlock - Shadow-Seer Orb'),
(258102,0,287016,0.15,0,1,0,1,1,'Twilight Outrider - Shadow-Seer Orb'),
(258104,0,287016,0.15,0,1,0,1,1,'Twilight Lieutenant - Shadow-Seer Orb'),
(258687,0,287016,0.15,0,1,0,1,1,'Krol''dok Brute - Shadow-Seer Orb'),
(253214,0,287046,0.15,0,1,0,1,1,'Ravasaur Hunter - Pylon Poker'),
(253215,0,287046,0.15,0,1,0,1,1,'Ravasaur Matriarch - Pylon Poker'),
(261771,0,287046,0.15,0,1,0,1,1,'Diemetradon - Pylon Poker'),
(261779,0,287046,0.15,0,1,0,1,1,'Tar Walker - Pylon Poker'),
(261783,0,287046,0.15,0,1,0,1,1,'Thunderstomp Stegodon - Pylon Poker'),
(261785,0,287046,0.15,0,1,0,1,1,'Plated Stegodon - Pylon Poker'),
(261786,0,287046,0.15,0,1,0,1,1,'Ironhide Ravasaur - Pylon Poker'),
(261934,0,287046,0.15,0,1,0,1,1,'Ravasaur Stalker - Pylon Poker'),
(262197,0,287046,0.15,0,1,0,1,1,'Quickpetal Flayer - Pylon Poker'),
(262684,0,287046,0.15,0,1,0,1,1,'Seeping Slime - Pylon Poker'),
(271405,0,229056,2,0,1,0,1,1,'Legashi Spiritcaller - Pumice Chunk'),
(271411,0,229056,2,0,1,0,1,1,'Legashi Warlock - Pumice Chunk'),
(271412,0,229056,2,0,1,0,1,1,'Legashi Slayer - Pumice Chunk'),
(256410,0,281661,15,0,1,0,1,1,'Reginald Holmsby - Well-Worn Pitchfork');
UPDATE `creature_template_difficulty` SET `LootID`=256410 WHERE `Entry`=256410 AND `LootID`=0;

-- 9) Dustwraith, the rare of Zul'Farrak with the Mutilator and the Desertwalker Cane, had his loot but was never spawned. One of four spots, as in
--    vanilla (cMaNGOS classic-db, GPL).
DELETE FROM `creature` WHERE `guid` BETWEEN 48202813 AND 48202816;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`MovementType`,`curHealthPct`)
SELECT n.`guid`,10081,209,z.`spawnDifficulties`,n.`x`,n.`y`,n.`z`,n.`o`,z.`spawntimesecs`,n.`w`,n.`m`,NULL FROM
(SELECT 48202813 AS `guid`,1627.47 AS `x`,1186.85 AS `y`,8.87693 AS `z`,0.647954 AS `o`,15 AS `w`,1 AS `m` UNION ALL
 SELECT 48202814,1812.75,943.06,8.96523,3.52556,0,0 UNION ALL
 SELECT 48202815,1912.2,1195.87,8.99582,3.10669,0,0 UNION ALL
 SELECT 48202816,1912.26,1013.28,11.51,3.0222,0,0) n
JOIN `creature` z ON z.`guid`=(SELECT MIN(c.`guid`) FROM `creature` c WHERE c.`id`=10082 AND c.`map`=209);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 48202813 AND 48202816;
DELETE FROM `pool_template` WHERE `entry`=48202813;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (48202813,1,'Zul''Farrak - Dustwraith (rare), one of four spots');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES
(0,48202813,48202813,0,'Dustwraith 1'),(0,48202814,48202813,0,'Dustwraith 2'),(0,48202815,48202813,0,'Dustwraith 3'),(0,48202816,48202813,0,'Dustwraith 4');
