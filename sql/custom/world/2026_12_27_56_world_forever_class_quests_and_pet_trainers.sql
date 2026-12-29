-- Class quests that could not be finished, one that could be started too early, and what three beasts know when tamed.
-- Safe to run again.

-- 1. Call of Water, Alliance shamans (water totem). The chain stopped three times:
--    94497: the Empty Brown Waterskin 265732 (spell 1276954) needs spell focus 2274 "Brackish Waterfall Lake", which no object of ours gave.
--           Quest text: "at the base o' the falls, where the fresh meets the brackish", "below Hervdana's cave". The spot is read from the
--           terrain: the high lake (water level 123) runs down the notch west of the cave into the lake at the foot (water level 7).
--           The reach is INFERRED: it covers the water on both sides of the cave.
--    94502: the Corrupt Minor Manifestation of Water 5894 must live in Stendel's Pond (Westfall); ours stood only in Silverpine for the Horde.
--    94503: the shrine 619896 at the pond must call the Minor Manifestation of Water 5895, who takes 94503 and gives 94505. It called nobody.
--           Same steps and times as the Brazier of Everfount 113791 in Silverpine (list 11379100, VMaNGOS). Place in the pond INFERRED.
DELETE FROM `gameobject_template` WHERE `entry` = 8380320;
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `AIName`, `ScriptName`, `VerifiedBuild`) VALUES
(8380320, 8, 299, 'Brackish Waterfall Lake (spell focus)', '', '', '', 1, 2274, 60, '', '', 0);

DELETE FROM `gameobject` WHERE `guid` = 48212000;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(48212000, 8380320, 0, '0', -4200.0, -3112.0, 7.0, 0, 1, 120, 255, 1);

DELETE FROM `creature` WHERE `guid` = 48212000;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `curHealthPct`, `MovementType`) VALUES
(48212000, 5894, 0, '0', -10792.0, 1410.0, 29.05, 0, 285, 5, NULL, 1);

UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI' WHERE `entry` = 619896;
DELETE FROM `smart_scripts` WHERE (`entryorguid` = 619896 AND `source_type` = 1) OR (`entryorguid` = 61989600 AND `source_type` = 9);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `event_type`, `event_chance`, `event_param1`, `event_param2`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `target_type`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(619896, 1, 0, 19, 100, 94503, 0, 80, 61989600, 0, 0, 1, 0, 0, 0, 0, 'Forgotten Shrine - On Quest ''Call of Water'' (94503) Accepted - Run Script'),
(61989600, 9, 0, 0, 100, 0, 0, 50, 106528, 30, 0, 8, -10792.0, 1410.0, 29.05, 0, 'Forgotten Shrine - On Script - Summon Object ''Water Manifestation Effect'''),
(61989600, 9, 1, 0, 100, 15000, 15000, 50, 106529, 180, 0, 8, -10792.0, 1410.0, 29.05, 0, 'Forgotten Shrine - On Script - Summon Object ''Cleansing Water Aura'''),
(61989600, 9, 2, 0, 100, 0, 0, 12, 5895, 3, 180000, 8, -10792.0, 1410.0, 29.05, 0, 'Forgotten Shrine - On Script - Summon Creature ''Minor Manifestation of Water''');

-- 2. Ott's Finest Work 97180 (Undead paladin charger) could be taken without Collection of Goods 97179, which pays for the barding.
--    The Alliance quest is held back the same way (7648 after 7642).
UPDATE `quest_template_addon` SET `PrevQuestID` = 97179 WHERE `ID` = 97180 AND `PrevQuestID` = 0;

-- 3. Abilities a beast knows when tamed, read from live pets (EG Link, CC BY 4.0, https://efficient.games).
INSERT IGNORE INTO `classic_pet_tame_spell` (`CreatureEntry`, `SpellId`) VALUES
(199, 24423),     -- Young Fleshripper: Demoralizing Screech (Rank 1)
(251245, 1742),   -- Prideclaw: Cower (Rank 1)
(254589, 17255);  -- Vulgara the Insatiable: Bite (Rank 2)

-- 4. Pet trainers: ten lists held some of the pet's own spells (Great Stamina 4188, Natural Armor 24549, ...) next to the spells that teach
--    them (4196 teaches 4188). A hunter who bought such a line paid and got the bonus on himself; the pet learned nothing. Live sells one
--    line per rank (45 lines at five trainers, EG Link). Every one of these ranks keeps its teaching spell in the same list.
DELETE FROM `trainer_spell` WHERE `TrainerId` IN (273,1000543,1002879,1003545,1003622,1003624,1003698,1004320,1010086,1010090) AND `SpellId` IN
(4188,4189,4190,4191,4192,4193,4194,14917,14918,14919,14920,24439,24444,24445,24447,24448,24449,24497,24500,24501,24502,24503,24504,24505,
24506,24507,24549,24550,24551,24552,24553,24554,24555);
