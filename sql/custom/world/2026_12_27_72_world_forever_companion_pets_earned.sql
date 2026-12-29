-- Companions that could not be earned as on live.
-- Sources: quests 96601/97583 and creature/object records: Data from Efficient Games (https://efficient.games), licensed under
-- CC BY 4.0. Spots of the Wild Chickens, their eggs and the berry bush: public Forever data. Drop
-- chances and the way each pet is won: Wowhead Forever item and quest pages with their comments.

-- 1. Wild Chicken Egg 274956, Mount Hyjal: /chicken at a Wild Chicken 265796 until it offers CLUCK! CLUCK! (96601), fetch the
--    Especially Delicious Berries 274958, /cheer, hand them over and look under the chicken.
--    INFERRED: the chickens stand on the nearest known piece of ground (0 to 33 yards from the mapped spot), the text (the
--    Westfall chicken's), the bush's respawn (players report 6.5 to 15 minutes), the egg's record beyond its name and id.
DELETE FROM `creature_template` WHERE `entry`=265796;
INSERT INTO `creature_template` (`entry`,`name`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`BaseAttackTime`,`RangeAttackTime`,`unit_class`,`unit_flags2`,`type`,`MovementType`,`movementId`,`RegenHealth`,`flags_extra`,`ScriptName`,`VerifiedBuild`) VALUES
(265796,'Wild Chicken',188,2,1,0.857143,2000,2000,1,2048,8,1,1699,1,66,'classic_npc_wild_chicken',71427);
DELETE FROM `creature_template_model` WHERE `CreatureID`=265796;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(265796,0,6193,1,9,71427),(265796,1,304,1,4,71427),(265796,2,5369,1,4,71427);
DELETE FROM `creature_template_difficulty` WHERE `Entry`=265796;
INSERT INTO `creature_template_difficulty` (`Entry`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`VerifiedBuild`) VALUES
(265796,1,1,1,1,349364,71427);
DELETE FROM `creature_classic_level` WHERE `entry`=265796;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (265796,5,5);
DELETE FROM `creature_text` WHERE `CreatureID` IN (265796,269452);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Probability`,`BroadcastTextId`,`comment`) VALUES
(265796,0,0,'%s looks up at you quizzically. Maybe you should inspect it?',16,100,4714,'Wild Chicken - befriended'),
(269452,0,0,'%s wriggles in place while facing you. Maybe you should inspect it?',16,100,0,'Excitable Slime - befriended');
DELETE FROM `creature` WHERE `guid` BETWEEN 48202800 AND 48202819;
INSERT INTO `creature` (`guid`,`id`,`map`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`curHealthPct`,`MovementType`,`VerifiedBuild`) VALUES
(48202800,265796,1,5226.9,-1422.4,1359.9,0.0,120,8,NULL,1,0),
(48202801,265796,1,5153.0,-1346.6,1355.94,0.9,120,8,NULL,1,0),
(48202802,265796,1,5114.5,-1369.0,1347.33,1.8,120,8,NULL,1,0),
(48202803,265796,1,5086.7,-1376.0,1343.19,2.7,120,8,NULL,1,0),
(48202804,265796,1,5240.0,-1428.3,1360.97,3.6,120,8,NULL,1,0),
(48202805,265796,1,5238.5,-1436.3,1360.97,4.5,120,8,NULL,1,0),
(48202806,265796,1,5105.2,-1410.6,1342.82,5.4,120,8,NULL,1,0);
DELETE FROM `gameobject_template` WHERE `entry` IN (654504,654509);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`Data3`,`Data20`,`ScriptName`,`VerifiedBuild`) VALUES
(654504,3,1867,'Wild Chicken Egg',0.1,57,654504,1,1,'',-1),
(654509,3,125673,'Especially Delicious Berry Bush',0.75,57,141333,0,4097,'classic_go_delicious_berry_bush',71427);
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (654504,654509);
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES (654504,0,64),(654509,0,4);
DELETE FROM `gameobject_loot_template` WHERE `Entry` IN (654504,141333);
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(654504,0,274956,100,0,1,0,1,1,'Wild Chicken Egg'),
(141333,0,274958,100,1,1,0,1,1,'Especially Delicious Berries, quest 96601');
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=654509;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (654509,0,274958,71427);
DELETE FROM `gameobject` WHERE `guid`=48202800;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`VerifiedBuild`) VALUES
(48202800,654509,1,5278.8,-1391.8,1363,0,0,0,0,1,400,255,1,0);

DELETE FROM `quest_template` WHERE `ID`=96601;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyMultiplier`,`RewardSpell`,`RewardArtifactXPMultiplier`,`Flags`,`FlagsEx2`,`RewardFactionCapIn1`,`RewardFactionCapIn2`,`RewardFactionCapIn3`,`RewardFactionCapIn4`,`RewardFactionCapIn5`,`AcceptedSoundKitID`,`CompleteSoundKitID`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`VerifiedBuild`) VALUES
(96601,2,-284,1,1,1,1295739,1,264,268435456,7,7,7,7,7,890,878,18446744073709551615,'CLUCK! CLUCK!','Find something special and return to your befriended chicken. When you find it, /cheer at it before trying to give it what you have found.','*Cluck... cluck... cluck... BACAW!*$B$B*Cluck... cluck... cluck.*$B$B<The chicken looks up at you with small unimpressed eyes. It would seem it wants something from you.$B$BIt plucks out one of its feathers and lets it fall to the ground, then looks up at you expectantly. Perhaps the feather is a clue to what it wants?>',71619);
DELETE FROM `quest_template_addon` WHERE `ID`=96601;
INSERT INTO `quest_template_addon` (`ID`,`SpecialFlags`) VALUES (96601,1); -- repeatable
DELETE FROM `quest_classic_level` WHERE `ID`=96601;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96601,54,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96601;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96601,2,54);
DELETE FROM `quest_objectives` WHERE `QuestID`=96601;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Description`,`VerifiedBuild`) VALUES (473681,96601,1,0,0,274958,1,'',71619);
DELETE FROM `quest_request_items` WHERE `ID`=96601;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96601,'The chicken stares at you with dark, cold eyes. It waits for you hungrily.',71619);
DELETE FROM `quest_offer_reward` WHERE `ID`=96601;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96601,'The chicken eagerly eats what you have brought it and seems pleased. It has left something underneath it as thanks.',0); -- INFERRED wording
DELETE FROM `creature_queststarter` WHERE `quest`=96601;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (265796,96601);
DELETE FROM `creature_questender` WHERE `quest`=96601;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (265796,96601);

-- 2. Excitable Slime 269452, Undercity: it offered WRIGGLE. (97583) to everyone; on live only after a /dance.
UPDATE `creature_template` SET `ScriptName`='classic_npc_excitable_slime', `AIName`='' WHERE `entry`=269452;

-- 3. Musical Gustjumper 268109, Zephras Isle: /sing at a frog of the choir and one waits on the log. The waiting frog stood
--    there all the time and gave nothing. The choir's Sing auras are in creature_template_addon already.
--    INFERRED: the places of the three frogs beside the one we have ("a group of frogs").
UPDATE `creature_template` SET `ScriptName`='classic_npc_gustjumper_singer', `AIName`='' WHERE `entry`=259006;
UPDATE `creature_template` SET `ScriptName`='classic_npc_gustjumper_companion', `AIName`='' WHERE `entry`=259843;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (259006,259843);
DELETE FROM `creature` WHERE `guid`=21101716 AND `id`=259843;
INSERT INTO `creature` (`guid`,`id`,`map`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`curHealthPct`,`MovementType`,`VerifiedBuild`) VALUES
(48202810,259006,2991,2276.0,1365.9,660.481,6.0,120,0,NULL,0,0),
(48202811,259006,2991,2275.5,1365.2,660.481,6.1,120,0,NULL,0,0),
(48202812,259006,2991,2276.0,1364.4,660.481,6.3,120,0,NULL,0,0);

-- 4. Regurgitated Seed Pod 249900 (Feeding Time!, Blackmaw Hold): 67 Wilted and 7 Frosty Lashling Buds in 1026 pods, herbs
--    otherwise. INFERRED: which herbs beside Icecap (the ones of its level). Viridian and Flowery buds: never reported from it.
DELETE FROM `item_loot_template` WHERE `Entry`=249900;
INSERT INTO `item_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(249900,0,249898,6.53,0,1,1,1,1,'Seed Pod: Wilted Lashling Bud (67/1026)'),
(249900,0,249895,0.68,0,1,1,1,1,'Seed Pod: Frosty Lashling Bud (7/1026)'),
(249900,0,13467,0,0,1,1,1,1,'Seed Pod: Icecap'),
(249900,0,13463,0,0,1,1,1,1,'Seed Pod: Dreamfoil (INFERRED)'),
(249900,0,13464,0,0,1,1,1,1,'Seed Pod: Golden Sansam (INFERRED)'),
(249900,0,13465,0,0,1,1,1,1,'Seed Pod: Mountain Silversage (INFERRED)'),
(249900,0,13466,0,0,1,1,1,1,'Seed Pod: Plaguebloom (INFERRED)');

-- 5. Cat Carrier (Corrupted Kitten) 11903 from Ashen Acolytes in Mount Hyjal (1.1 to 1.26 %), Spawn of Grubthor 286604 from
--    Grubthor in Silithus (18.18 %)
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND (`Entry`,`Item`) IN ((260422,11903),(14477,286604));
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(260422,0,11903,1.2,0,1,0,1,1,'Ashen Acolyte: Cat Carrier (Corrupted Kitten), live 1.1 to 1.26 %'),
(14477,0,286604,18.18,0,1,0,1,1,'Grubthor: Spawn of Grubthor, live 18.18 %');
