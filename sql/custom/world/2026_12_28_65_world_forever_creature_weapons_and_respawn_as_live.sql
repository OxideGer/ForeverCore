-- WoW Forever: creature weapons as live shows them (34 live capture sessions, every unit of the entry in sight agrees), and one
-- respawn time. Read from the virtual item slots of the live create blocks; a line whose old value another file changed does nothing.
-- Theramore Guard 4979 (163 live units, 8 sessions) and Refuge Pointe Defender 10696 (46 units, 2 sessions) carry ranged item 12523,
-- not 2551. Nijel's Point Guard 8151 (44 units, 4 sessions) and Splintertree Guard 12903 (18 units, 2 sessions) carry no ranged item.
UPDATE `creature_equip_template` SET `ItemID3`=12523 WHERE `CreatureID` IN (4979,10696) AND `ID`=1 AND `ItemID3`=2551;
UPDATE `creature_equip_template` SET `ItemID3`=0 WHERE `CreatureID`=8151 AND `ID`=1 AND `ItemID3`=2551;
UPDATE `creature_equip_template` SET `ItemID3`=0 WHERE `CreatureID`=12903 AND `ID`=1 AND `ItemID3`=5260;
-- Redridge Prisoner 257900 holds item 1910 (247 units, 4 sessions), Twilight Grunt 258042 item 6224 (150 units, 4 sessions),
-- Krol'dok Brute 258687 item 10568 (181 units, 4 sessions); ours had no weapon for them.
INSERT IGNORE INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES
(257900,1,1910,0,0,0,0,0,0,0,0,0),
(258042,1,6224,0,0,0,0,0,0,0,0,0),
(258687,1,10568,0,0,0,0,0,0,0,0,0);
UPDATE `creature` SET `equipment_id`=1 WHERE `id` IN (257900,258042,258687) AND `equipment_id`=0;
-- Chogg'Zac 256899 came back 181-183 s after each kill on live (4 kills, 2 sessions), ours waited 720 s.
UPDATE `creature` SET `spawntimesecs`=180 WHERE `guid`=987600001 AND `id`=256899 AND `spawntimesecs`=720;
