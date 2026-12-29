-- WoW Forever: Ley of the Land (91685, Horde, Azshara) and the live progress and reward texts of five quests that had none.
-- 91685: Izvi Gildfizz (247473) gives it after 91569 and takes it back; the Mana-Siphoning Wand (247238) is handed over with it.
-- The wand's spell, Celegosa at Lake Mennar and the Tear of Mennar drop are ours already (2026_12_03_82/_84); only the quest was
-- missing. Quest record, objective, level, flags and rewards: Data from Efficient Games (https://efficient.games), licensed under
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/), quests.enUS build 1.60.1.71619; giver and earlier quest from
-- LibForeverQuests (MIT). Progress and reward texts as the live quest pages on Wowhead show them (<name> written as $n).
-- Safe to run again: every row is replaced by key.

-- 91685 Ley of the Land (level 54, min 45)
DELETE FROM `quest_template` WHERE `ID`=91685;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (91685,2,16,1,6,1.0,0,1.0,247238,36700160,0,12261800583900083122,260172,1,260178,1,260179,1,76,6,'Ley of the Land','Use the Mana-Siphoning Wand on the Leyline Rift in Lake Mennar and bring the Tear of Mennar to Izvi Gildfizz.','When we first got here, I did some surveying for any untapped resources. Y''know, typical prospector stuff.

I didn''t see nothin'' special ''til I searched Lake Mennar, to the south. There, I saw a huge rift floating above the water''s surface. I couldn''t get close, but I think it was an open leyline.

If I''m right, we can use this wand to siphon magic straight from the source! Bottle that up, sell it to the highest bidder, and bam! I''m rich!

If you go and siphon that rift for me, I''ll cut you in.','','',71619);
DELETE FROM `quest_objectives` WHERE `QuestID`=91685;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (463174,91685,1,0,1,246938,1,0,1,NULL,71619);
DELETE FROM `quest_template_addon` WHERE `ID`=91685;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (91685,0,0,91569,1);
DELETE FROM `quest_classic_money` WHERE `ID`=91685;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91685,16500,0);
DELETE FROM `quest_classic_level` WHERE `ID`=91685;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91685,54,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=91685;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91685,2,54);
DELETE FROM `creature_queststarter` WHERE `quest`=91685;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91685;
DELETE FROM `creature_questender` WHERE `quest`=91685;
DELETE FROM `gameobject_questender` WHERE `quest`=91685;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (247473,91685,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (247473,91685,0);
DELETE FROM `quest_request_items` WHERE `ID`=91685;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`CompletionText`,`VerifiedBuild`) VALUES (91685,0,0,'<Izvi is rubbing her hands in anticipation>$B$BWhaddya got for me, $n? Did the wand work?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=91685;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`RewardText`,`VerifiedBuild`) VALUES (91685,0,'So, no big score huh? Just a big angry dragon? Tough break.$B$BAh, what''s this?$B$B<Izvi takes the Tear of Mennar, inspecting it with an eyeglass.>$B$BHmm. I''ve never seen something like this before, but I know a guy who might. Good kid, works with the Bilgewater crew. He''ll know what it''s worth, if anything. Can''t reach him ''til we''re back in Orgrimmar, though.$B$BSorry to make you stick out your neck for nothin''. Why don''t you take something off the wagon? I''ll write it off in the books.',0);

-- Live progress / reward texts for quests that had none: 92189, 90854 (both), 95925 (reward), 96983 (progress).
DELETE FROM `quest_request_items` WHERE `ID`=92189;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`CompletionText`,`VerifiedBuild`) VALUES (92189,0,0,'Have you had time to make those tools?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=92189;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`RewardText`,`VerifiedBuild`) VALUES (92189,0,'Great job! These will help me with repairs a lot.$B$BNow, let me share with you something I''ve been working on!',0);
DELETE FROM `quest_request_items` WHERE `ID`=90854;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`CompletionText`,`VerifiedBuild`) VALUES (90854,0,0,'You got da supplies?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=90854;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`RewardText`,`VerifiedBuild`) VALUES (90854,0,'Yeah, dis work nicely.$B$BHere, lemme show you something special. We gonna put all of dis to good use.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=95925;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`RewardText`,`VerifiedBuild`) VALUES (95925,0,'Ye did it! Oh, this is going to be incredible. I need to talk to the other explorers immediately!$B$BThese drawings aren''t half bad either! Ha!$B$BMaybe I should hire ye as a cartographer for our next expedition. What do you say?',0);
DELETE FROM `quest_request_items` WHERE `ID`=96983;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`CompletionText`,`VerifiedBuild`) VALUES (96983,0,0,'Demons terrorize; we will terrorize demons.',0);
