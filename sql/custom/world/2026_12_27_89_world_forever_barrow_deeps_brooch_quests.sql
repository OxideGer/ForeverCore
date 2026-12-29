-- WoW Forever: Secret of the Barrow Deeps, the key chain for the Vord'anaar Prison in the Barrow Deeps (Brooch of the Wardens 277136).
-- None of the three quests was in our world, so the chain stopped at the Corrupted Gemstone: the gem starts 96265
-- (ItemSparse StartQuestID) and nobody took it.
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf builds 1.60.1.71542 and
-- 71619 (quests, texts, npcs, turn_ins, vendors, loot). Changed: converted to our tables.
-- The chain on live: the five opening bosses each drop a Corrupted Shard (already in our loot); the shards combine (item spell
-- 1301752, creates 277154) into the Corrupted Gemstone, which starts 96265; Thera Duskwhisper 268606 in Winterspring takes it
-- and gives 96266 (2 Arcanite Bars, a Greater Eternal Essence, and the Intricate Filigree that Nelanna Keeneye sells at
-- Honored with the Watchers); after that she gives 97252, which completes at once (quest type 0, no objectives) and rewards
-- the Brooch. Ids, objective ids, flags, money, levels and every text are live.
-- INFERRED: 97252 follows 96266 through PrevQuestID (live shows Thera handing out the brooch quest, not how it is unlocked).
-- Safe to run again.
-- 96265 Secret of the Barrow Deeps
DELETE FROM `quest_template` WHERE `ID`=96265;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96265,2,618,0,0,5,1.0,0,1.0,0,277154,0,0,0,0,18446744073709551615,0,0,'Secret of the Barrow Deeps','Take the Corrupted Gemstone to Thera Duskwhisper in Winterspring.','<The corrupted shards combine into a gem seething with tainted power. The Watchers will want to see this.>','','Take the Corrupted Gemstone to Thera Duskwhisper in Winterspring.',71542);
DELETE FROM `quest_objectives` WHERE `QuestID`=96265;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475476,96265,1,0,0,277154,1,0,1,NULL,71542);
DELETE FROM `quest_template_addon` WHERE `ID`=96265;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ProvidedItemCount`) VALUES (96265,0,0,0,96266,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96265;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96265,24300,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96265;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96265,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96265;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96265,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=96265;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96265,0,0,0,0,'What have you found, skyborne?',71542);
DELETE FROM `quest_offer_reward` WHERE `ID`=96265;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96265,0,0,0,0,0,0,0,0,'<Thera recoils in disgust at the sight of the gem.>

Bathel''daelune. This abomination shows just how far our sisters have fallen. But it may also be the key to routing them out. You were right to bring this to me.',71542);
DELETE FROM `creature_queststarter` WHERE `quest`=96265;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96265;
DELETE FROM `creature_questender` WHERE `quest`=96265;
DELETE FROM `gameobject_questender` WHERE `quest`=96265;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268606,96265,71542);
-- 96266 Secret of the Barrow Deeps
DELETE FROM `quest_template` WHERE `ID`=96266;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96266,2,618,0,0,5,1.0,0,1.0,0,0,8,0,0,0,18446744073709551615,0,0,'Secret of the Barrow Deeps','Bring $1oa Arcanite Bars, a Greater Eternal Essence, and an Intricate Filigree for Thera Duskwhisper in Winterspring.','If we could enter the prisons directly, I would be down there this very moment. But the corruption has twisted our ancient wards, barring our way.

If you are truly dedicated to our cause, assist me in wielding this gem against our foe. With its tainted magics attuned to our fallen sisters, we can use it to forge a key that will grant us access to the depths below.

I will need a few reagents first. Nelanna may spare a filigree to one who has proven themselves an ally, but the rest is up to you.','','',71542);
DELETE FROM `quest_objectives` WHERE `QuestID`=96266;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475484,96266,1,0,0,12360,2,0,1,NULL,71542),
(475485,96266,1,1,1,16203,1,0,1,NULL,71542),
(475486,96266,1,2,2,277153,1,0,1,NULL,71542);
DELETE FROM `quest_template_addon` WHERE `ID`=96266;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ProvidedItemCount`) VALUES (96266,0,0,96265,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96266;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96266,24300,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96266;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96266,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96266;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96266,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=96266;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96266,0,0,0,0,'Nelanna is charged with protecting our secrets. You would do well to impress her before demanding anything of her.',71542);
DELETE FROM `quest_offer_reward` WHERE `ID`=96266;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96266,0,0,0,0,0,0,0,0,'Seems you are not just a t''lara after all.

With these reagents, we now have a chance to regain control over the Barrow Deeps.',71542);
DELETE FROM `creature_queststarter` WHERE `quest`=96266;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96266;
DELETE FROM `creature_questender` WHERE `quest`=96266;
DELETE FROM `gameobject_questender` WHERE `quest`=96266;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268606,96266,71542);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268606,96266,71542);
-- 97252 Secret of the Barrow Deeps
DELETE FROM `quest_template` WHERE `ID`=97252;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(97252,0,618,0,0,5,1.0,0,1.0,0,0,0,0,0,0,18446744073709551615,277136,1,'Secret of the Barrow Deeps','','','','',71542);
DELETE FROM `quest_objectives` WHERE `QuestID`=97252;
DELETE FROM `quest_template_addon` WHERE `ID`=97252;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ProvidedItemCount`) VALUES (97252,0,0,96266,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97252;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97252,9000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97252;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97252,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97252;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97252,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=97252;
DELETE FROM `quest_offer_reward` WHERE `ID`=97252;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97252,0,0,0,0,0,0,0,0,'It is finished. With this we can enter the Vord''anaar prisons and put an end to our fallen sisters.

Take no pity on them, $N. They were dead the moment the corruption took hold of their hearts.

Ashal thera''das!',71542);
DELETE FROM `creature_queststarter` WHERE `quest`=97252;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97252;
DELETE FROM `creature_questender` WHERE `quest`=97252;
DELETE FROM `gameobject_questender` WHERE `quest`=97252;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268606,97252,71542);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268606,97252,71542);
