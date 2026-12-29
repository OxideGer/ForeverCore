-- Request and reward texts from VMaNGOS (GPL-2, vmangos/core d3ce5da "Fix request items and offer reward texts for rogue T3 set
-- quests" and a69907e "Add missing request items and offer reward texts for quest 9120"; list from the cMaNGOS/VMaNGOS watch).
-- Bonescythe Breastplate 9077 and Bonescythe Helmet 9079 still had the placeholder texts of the old database ("You got some missing
-- parts for the quest please go and get them all!" / "Exellent $n !..."); The Fall of Kel'Thuzad 9120 had none.
-- The other T3 craft quests (Dreadnaught, Redemption, Cryptstalker, Earthshatter, Frostfire, Plagueheart, Faith) keep the
-- placeholder: no source has their real texts yet.
-- Safe to run again.
UPDATE `quest_request_items` SET `CompletionText` = '<Rohan shows you his moves.>$B$BWhat is it, $N? I''ve got to hit this mark perfectly for the competition later.' WHERE `ID` = 9077;
UPDATE `quest_offer_reward` SET `RewardText` = 'There you go, $r. As promised, the Bonescythe breastplate. I hope the fashion authorities aren''t around. You''d be thrown in the slammer for wearing that out!' WHERE `ID` = 9077;
UPDATE `quest_request_items` SET `CompletionText` = 'You''re giving me money.$B$B<Rohan laughs.>$B$BThat still cracks me up.' WHERE `ID` = 9079;
UPDATE `quest_offer_reward` SET `RewardText` = 'What separates my Bonescythe helmet model from Don Julio''s is style, $N. Style...' WHERE `ID` = 9079;

INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `EmoteOnCompleteDelay`, `EmoteOnIncompleteDelay`, `CompletionText`, `VerifiedBuild`)
VALUES (9120, 0, 0, 0, 0, 'BLESSED LIGHT! What foulness do you hold, $g boy:girl;?', 0)
ON DUPLICATE KEY UPDATE `CompletionText` = VALUES(`CompletionText`);
UPDATE `quest_offer_reward` SET `RewardText` = 'In all my days of living I would have never expected to see this...$B$B<Father Montoy appears to be salivating.>$B$BOh yes, you will be rewarded dear $g boy:girl;. You will be greatly rewarded. Give it here. Now!' WHERE `ID` = 9120;
