-- Quest 1288 Vimes's Report could be turned in again and again, with experience each time (player report on the Sakhwoow/WoWForever
-- server, fix by PlayDargoon e10d5e5, GPL-2.0; TrinityCore cleared the same bit in 2017_10_15_09). Only the repeatable bit goes; a
-- second run changes nothing. Undo: UPDATE `quest_template_addon` SET `SpecialFlags` = `SpecialFlags` | 1 WHERE `ID` = 1288;
UPDATE `quest_template_addon` SET `SpecialFlags` = `SpecialFlags` & ~1 WHERE `ID` = 1288 AND (`SpecialFlags` & 1) = 1;
