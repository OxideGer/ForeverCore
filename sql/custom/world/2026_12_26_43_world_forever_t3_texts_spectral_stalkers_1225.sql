-- Endgame quest texts and the An Earnest Proposition turn-in scene (upstream VMaNGOS a69907e and d3ce5da, GPL-2; cMaNGOS
-- classic-db b7fbea0 for the scene, facts only, credit cMaNGOS). Safe to run again.

-- 1. Bonescythe Breastplate 9077 and Bonescythe Helmet 9079 (Rohan the Assassin): our texts were a placeholder
--    ("You got some missing parts..." / "Exellent $n !"). VMaNGOS d3ce5da gives Rohan's own lines, matching the six other
--    rogue T3 quests we already have.
UPDATE `quest_request_items` SET `CompletionText` = '<Rohan shows you his moves.>$B$BWhat is it, $N? I''ve got to hit this mark perfectly for the competition later.'
WHERE `ID` = 9077 AND `CompletionText` LIKE 'You got some missing parts%';
UPDATE `quest_request_items` SET `CompletionText` = 'You''re giving me money.$B$B<Rohan laughs.>$B$BThat still cracks me up.'
WHERE `ID` = 9079 AND `CompletionText` LIKE 'You got some missing parts%';
UPDATE `quest_offer_reward` SET `RewardText` = 'There you go, $r. As promised, the Bonescythe breastplate. I hope the fashion authorities aren''t around. You''d be thrown in the slammer for wearing that out!'
WHERE `ID` = 9077 AND `RewardText` LIKE 'Exellent $n%';
UPDATE `quest_offer_reward` SET `RewardText` = 'What separates my Bonescythe helmet model from Don Julio''s is style, $N. Style...'
WHERE `ID` = 9079 AND `RewardText` LIKE 'Exellent $n%';

-- 2. The Fall of Kel'Thuzad 9120 (Father Inigo Montoy 16113): no progress or reward text at all. VMaNGOS a69907e.
INSERT IGNORE INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `EmoteOnCompleteDelay`, `EmoteOnIncompleteDelay`, `CompletionText`, `VerifiedBuild`) VALUES
(9120, 1, 0, 0, 0, 'BLESSED LIGHT! What foulness do you hold, $gboy:girl;?', 0);
UPDATE `quest_request_items` SET `CompletionText` = 'BLESSED LIGHT! What foulness do you hold, $gboy:girl;?' WHERE `ID` = 9120 AND (`CompletionText` IS NULL OR `CompletionText` = '');
INSERT IGNORE INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(9120, 0, 0, 0, 0, 0, 0, 0, 0, 'In all my days of living I would have never expected to see this...$B$B<Father Montoy appears to be salivating.>$B$BOh yes, you will be rewarded dear $gboy:girl;. You will be greatly rewarded. Give it here. Now!', 0);
UPDATE `quest_offer_reward` SET `RewardText` = 'In all my days of living I would have never expected to see this...$B$B<Father Montoy appears to be salivating.>$B$BOh yes, you will be rewarded dear $gboy:girl;. You will be greatly rewarded. Give it here. Now!'
WHERE `ID` = 9120 AND (`RewardText` IS NULL OR `RewardText` = '');

-- 3. An Earnest Proposition (8905-8912 Deliana 16013, Ironforge; 8913-8920 Mokvar 16012, Orgrimmar): on turn-in three
--    Spectral Stalkers 16093 appear. Live shows them there (EG Link, CC BY: 16093 seen at Mokvar, hostile, they die), and
--    they fight in ours already. Our import lost the line one of them says as they appear ("Your fate is sealed, Deliana!",
--    Blizzard text 11879; 11893 for Mokvar; VMaNGOS generic script 1609302, cMaNGOS b7fbea0). The closest stalker says it.
DELETE FROM `creature_text` WHERE `CreatureID` = 16093 AND `GroupID` IN (0, 1);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(16093, 0, 0, 'Your fate is sealed, Deliana!  You will pay for your trespasses against Lord Valthalak!', 12, 0, 100, 0, 0, 0, 0, 11879, 0, 'Spectral Stalker - An Earnest Proposition, Deliana'),
(16093, 1, 0, 'Your fate is sealed, Mokvar!  You will pay for your trespasses against Lord Valthalak!', 12, 0, 100, 0, 0, 0, 0, 11893, 0, 'Spectral Stalker - An Earnest Proposition, Mokvar');

-- The line goes in after the three summons (the lists run in id order, so the later rows move down one). Guarded: only
-- when the list still has its imported shape.
SET @D := 950000283, @M := 950000284;
SET @dok := (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = @D AND `source_type` = 9 AND `id` = 5 AND `action_type` = 5 AND `action_param1` = 27);
SET @mok := (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = @M AND `source_type` = 9 AND `id` = 5 AND `action_type` = 1 AND `action_param1` = 0);
UPDATE `smart_scripts` SET `id` = `id` + 1 WHERE @dok = 1 AND `entryorguid` = @D AND `source_type` = 9 AND `id` >= 5 ORDER BY `id` DESC;
UPDATE `smart_scripts` SET `event_param1` = 0, `event_param2` = 0 WHERE @dok = 1 AND `entryorguid` = @D AND `source_type` = 9 AND `id` = 6;
UPDATE `smart_scripts` SET `id` = `id` + 1 WHERE @mok = 1 AND `entryorguid` = @M AND `source_type` = 9 AND `id` >= 5 ORDER BY `id` DESC;
UPDATE `smart_scripts` SET `event_param1` = 3000, `event_param2` = 3000 WHERE @mok = 1 AND `entryorguid` = @M AND `source_type` = 9 AND `id` = 6;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`,
  `action_type`, `action_param1`, `target_type`, `target_param1`, `target_param2`, `comment`)
SELECT @D, 9, 5, 0, 0, 0, 100, 0, 1000, 1000, 84, 0, 19, 16093, 30, 'An Earnest Proposition: closest Spectral Stalker - Say Text 11879' FROM DUAL WHERE @dok = 1
UNION ALL
SELECT @M, 9, 5, 0, 0, 0, 100, 0, 1000, 1000, 84, 1, 19, 16093, 30, 'An Earnest Proposition: closest Spectral Stalker - Say Text 11893' FROM DUAL WHERE @mok = 1;
