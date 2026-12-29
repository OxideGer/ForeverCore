-- WoW Forever: greeting and direction texts for the talking NPCs of world 2026_12_26_32. Texts as live players' games showed
-- them (live sends them as hotfixes): Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf broadcast_text.enUS (builds
-- 1.60.1.70862-71427). Where live has the text only in the second field it goes in both, so every player sees it.
-- Changed: converted to our table. hotfix_data ids 2146000-2146008 are ours (block 2146000-2146099). Safe to run again.
--   325513 Undercity paladin directions, 315614 Chagrak Hammerstrike, 310734 Vrang Wildgore, 305841 Clobrok, 296152 Morqhan
--   Arkanev, 306499 Mor'vek, 241810 Ada Gelhardt, 327141 Raul Sweete, 327779 Swift Frostsaber.
DELETE FROM `broadcast_text` WHERE `ID` IN (325513,315614,310734,305841,296152,306499,241810,327141,327779);
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('Paladins in War Quarter on outer ring. You find them at main building.', 'Paladins in War Quarter on outer ring. You find them at main building.', 325513, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71427),
('Every day it''s the same thing: Pound this bar, grind this metal. One of these days I''d like a chance to use these axes and hammers in combat! Blacksmithing may be an honorable profession, but there''s nothing to get the blood pumping like a real fight.', 'Every day it''s the same thing: Pound this bar, grind this metal. One of these days I''d like a chance to use these axes and hammers in combat! Blacksmithing may be an honorable profession, but there''s nothing to get the blood pumping like a real fight.', 315614, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71427),
('Those humans got what they deserved. \r\n\r\n<Vrang spits on the ground.>', 'Those humans got what they deserved. \r\n\r\n<Vrang spits on the ground.>', 310734, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71427),
('Clobrok clobber and smash gudder dan da rest of dem!', 'Clobrok clobber and smash gudder dan da rest of dem!', 305841, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71427),
('It was a lot of work to get here. Sometimes you need to take some time out to appreciate how far you''ve come.', 'It was a lot of work to get here. Sometimes you need to take some time out to appreciate how far you''ve come.', 296152, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71427),
('Hey, mon. You be speaking with Mor''vek, the first to tame a Venomhide Ravasaur. I''ve been keeping my methods a secret for quite some time, but now I be getting old. It''s time to train others in the ways of the ravasaur, so that my legacy can continue to live on.\r\n\r\nIf you be wanting to learn the technique for yourself, I gotta warn ya'', it is not easy. You must earn not just my respect, but the loyalty of the ravasaurs themselves.', 'Hey, mon. You be speaking with Mor''vek, the first to tame a Venomhide Ravasaur. I''ve been keeping my methods a secret for quite some time, but now I be getting old. It''s time to train others in the ways of the ravasaur, so that my legacy can continue to live on.\r\n\r\nIf you be wanting to learn the technique for yourself, I gotta warn ya'', it is not easy. You must earn not just my respect, but the loyalty of the ravasaurs themselves.', 306499, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71427),
('Quickly, $c, I''m expecting someone.', 'Quickly, $c, I''m expecting someone.', 241810, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71427),
('If ye want to see the elven port of Auberdine and all its mysterious mist, you''ve come to the right dock. If ye also want to see the beauty and glory of Menethil Harbor, even better--same ship''ll take ye there, too!\r\n\r\nIt ain''t a journey for the weak, but if you''ve got the spirit of adventure in yer gullet then yer in luck!', 'If ye want to see the elven port of Auberdine and all its mysterious mist, you''ve come to the right dock. If ye also want to see the beauty and glory of Menethil Harbor, even better--same ship''ll take ye there, too!\r\n\r\nIt ain''t a journey for the weak, but if you''ve got the spirit of adventure in yer gullet then yer in luck!', 327141, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71427),
('<The great cat lets out a small huff as you near it.>', '<The great cat lets out a small huff as you near it.>', 327779, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71427);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2146000 AND 2146008;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId` IN (325513,315614,310734,305841,296152,306499,241810,327141,327779);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2146000,1397866000,35137211,325513,1,71427),
(2146001,1397866001,35137211,315614,1,71427),
(2146002,1397866002,35137211,310734,1,71427),
(2146003,1397866003,35137211,305841,1,71427),
(2146004,1397866004,35137211,296152,1,71427),
(2146005,1397866005,35137211,306499,1,71427),
(2146006,1397866006,35137211,241810,1,71427),
(2146007,1397866007,35137211,327141,1,71427),
(2146008,1397866008,35137211,327779,1,71427);
