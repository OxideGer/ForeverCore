-- One-side race limits put back on 48 quests that 2026_12_26_40 opened to every race.
-- EG Link's live record gives these quests the all-races mask, but each one starts only at an object that belongs to one side
-- (a wanted poster, a crate, the Venom Bottles), or, for Return to Ironforge 2977 / Return to Thunder Bluff 2967, at the neutral
-- Uldum Pedestal with the hand-in in one side's capital. The other side cannot use those objects or hand the quest in. Our core
-- does not hide a quest by its object's faction, so the all-races mask showed the other side a "!" it could not use, and let it take the
-- wrong Uldum quest, which it can never hand in. The masks are the ones 2026_12_07_20 (apennismightier V8, parts 10 and 11) set.
-- Call of Water 100 is left alone (_40 did not touch it). Only rows that still have the all-races mask are changed. Safe to run again.
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `AllowableRaces`=18446744073709551615 AND `ID` IN (45,71,74,169,180,225,230,256,283,284,286,311,324,328,329,417,510,511,632,684,685,720,739,949,1055,1455,2940,4740,4863,2977);
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `AllowableRaces`=18446744073709551615 AND `ID` IN (398,410,431,439,461,478,585,586,588,751,1261,2782,2933,4081,4082,7861,7862,2967);
