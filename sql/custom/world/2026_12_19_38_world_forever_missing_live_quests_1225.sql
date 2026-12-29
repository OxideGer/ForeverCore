-- Missing live quests: Feeding Time! (92067) and Digestible Research (95790).
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf, quests.enUS (build 1.60.1.71619:
-- title, level, zone, flags, race mask, XP, objectives with their ids, rewards), texts.enUS (71139/71542: request and reward texts,
-- speaker), npcs.json (who takes them: 92067 inside Blackmaw Hold map 2974, 95790 offered inside the Shaper's Terrace map 3001 and
-- taken by Curator Thorius 8256), loot.json (the quest items drop from kills where the
-- character had no quest tied to the creature). Changed: converted to our tables.
-- 92067: a turn-in quest (live quest type 0): the Flesh-Eating Lasher 249717 in Blackmaw Hold takes a Fel-Tainted Flesh 249695 and
--   gives a Regurgitated Seed Pod 249900. Live's texts call it "the lasher" and "the writhing mass of vines": 249717 is the only
--   lasher in Blackmaw Hold. It gets the quest giver flag. Fel-Tainted Flesh dropped on live without the quest (a turn-in quest
--   is never in the log), so its loot rows no longer need the quest; 250187's duplicate row goes.
-- 95790: the Partially Digested Journal 649128 (2026_11_27_20 Everlake import, already at the Shaper's Terrace entrance) gives it;
--   that file's starter row waited for the quest template. The journal pages 271972 dropped on live without the quest too.
--   INFERRED: the reward text (live's is not known; Thorius's line for 95924).
-- Safe to run again.

-- 92067 Feeding Time!
DELETE FROM `quest_template` WHERE `ID`=92067;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardBonusMoney`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`VerifiedBuild`,`RewardItem1`,`RewardAmount1`) VALUES
(92067,0,16554,81,0,2.0,0,1,0,0,3145984,18446744073709551615,'Feeding Time!','<NO LOG DESCRIPTION>','You have certainly proven yourself to me, $n, but the others of my tribe are less easily persuaded. For that, you will need to continue your efforts against the Legashi.$B$BBring to me the horns of slain Legashi satyr. Every bundle you bring me will serve as a symbol of your service to the Blackmaw.',71619,249900,1);
DELETE FROM `quest_classic_level` WHERE `ID`=92067;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92067,55,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92067;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92067,2,55);
DELETE FROM `quest_objectives` WHERE `QuestID`=92067;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(464118,92067,1,0,0,249695,1,0,0,0,0,0,1,'',71619);
DELETE FROM `quest_request_items` WHERE `ID`=92067;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (92067,0,0,0,0,'The writhing mass of vines leans towards you; slime dripping from its mouth. It clearly wants something. Maybe a snack?',0); -- live progress text (71542)
DELETE FROM `quest_offer_reward` WHERE `ID`=92067;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92067,'The lasher gulps down the hunk of flesh. A moment later, it makes a gurgling sound and expels a seed pod coated in goo. The pod falls into your hands with a plop, and the lasher appears satisfied.',0); -- live complete text (71542)
DELETE FROM `quest_template_addon` WHERE `ID`=92067;
DELETE FROM `creature_queststarter` WHERE `quest`=92067;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (249717,92067);
DELETE FROM `creature_questender` WHERE `quest`=92067;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (249717,92067);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=249717;
DELETE FROM `creature_loot_template` WHERE `Entry`=250187 AND `Item`=249695 AND `QuestRequired`=1 AND `ItemType`=0;
UPDATE `creature_loot_template` SET `QuestRequired`=0 WHERE `Item`=249695 AND `ItemType`=0;

-- 95790 Digestible Research
DELETE FROM `quest_template` WHERE `ID`=95790;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardBonusMoney`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`VerifiedBuild`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionID2`,`RewardFactionValue2`,`ItemDrop1`,`ItemDropQuantity1`) VALUES
(95790,2,16985,81,5,2.675,0,1,0,0,33554688,6130900294268439629,'Digestible Research','Collect $1oa Partially Digested Journal Pages from the Shaper''s Terrace.','<This journal seems to have been torn to shreds. From what little you can make out, it looks as if this was a field journal of one of the unfortunate Explorers'' League adventurers.$B$BChew marks on the outside of the journal suggest it was likely raptors.$B$BPerhaps its pages can be found and reassembled.>',71619,279931,1,279901,1,47,5,72,5,271972,15);
DELETE FROM `quest_classic_level` WHERE `ID`=95790;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95790,60,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95790;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95790,2,60);
DELETE FROM `quest_objectives` WHERE `QuestID`=95790;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(471874,95790,1,0,4,271972,15,0,0,0,0,0,1,'',71619);
DELETE FROM `quest_request_items` WHERE `ID`=95790;
DELETE FROM `quest_offer_reward` WHERE `ID`=95790;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (95790,'Well done, $n. Thank you.',0); -- INFERRED (Thorius, as 95924)
DELETE FROM `quest_template_addon` WHERE `ID`=95790;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95790;
INSERT INTO `gameobject_queststarter` (`id`,`quest`) VALUES (649128,95790);
DELETE FROM `creature_questender` WHERE `quest`=95790;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (8256,95790);
UPDATE `creature_loot_template` SET `QuestRequired`=0 WHERE `Item`=271972 AND `ItemType`=0;
