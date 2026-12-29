-- Raid loot from two sources (23 Dec): wowsims/forever 55cd93890 tools/database/overrides/raid_boss_drops.go (MIT, credit in
-- NOTICE.md) and LibForeverLoot aa8d7b8 by Danpiel (MIT, credit in NOTICE.md). Only what the two agree on, or what one adds
-- where the other has nothing for that boss, is used. Drop chances: no source has usable rates (LibForeverLoot has 2-4 kills
-- a boss), so the lists keep our rule: equal chance inside a list, Umbrinoth 2 different items a kill (two groups), Nythus
-- and the chests 1 item a kill (ESTIMATES, as on the other raid lists).
--  * Umbrinoth (list 48181822): + 278608 278685 278915 278917 278922 278923 278990 280573 (wowsims) and 278924 Mooncrusher
--    Handguards (both sources; off the Council list 48181816, where it was our best guess). 278944 moves to the Cache of the
--    Warden (wowsims). 278655 and 278956 stay as best guesses (neither source lists them anywhere).
--  * Cache of the Warden (chest 651023, Sonya): + 278944 278978 279503 (wowsims).
--  * Nythus the Dreambound: his loot is the Dreambound Cache his death leaves (wowsims). New chest 651024 (our own id: the live
--    id is unknown; same model as the Cache of the Warden, BEST GUESS), summoned where he dies (smart id 30, 1 hour). His list
--    48181815 moves onto it, + 266151 278408 278444 278448 278476 278507 (both sources), - 278474 (both sources: Kathris only).
--    278441 stays on Gharalis: wowsims now names Nythus, LibForeverLoot names Gharalis.
--  * Valdrus Blackthorne: + 280603 (mount, LibForeverLoot only; wowsims lists no mounts), its own roll at 1% (ESTIMATE).
-- Item rows in hotfixes 2026_12_17_94. Safe to run again.

-- Umbrinoth
DELETE FROM `reference_loot_template` WHERE `ItemType`=0 AND ((`Entry`=48181822 AND `Item` IN (278944,278608,278685,278915,278917,278922,278923,278924,278990,280573)) OR (`Entry`=48181816 AND `Item`=278924));
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181822,0,278608,0,0,1,1,1,1,'Umbrinoth: Demonhide Harness (wowsims)'),
(48181822,0,278685,0,0,1,1,1,1,'Umbrinoth: Armplates of Dominion (wowsims)'),
(48181822,0,278915,0,0,1,1,1,1,'Umbrinoth: Pauldrons of Shattered Summits (wowsims)'),
(48181822,0,278917,0,0,1,1,1,1,'Umbrinoth: Drape of the Black March (wowsims)'),
(48181822,0,278922,0,0,1,1,1,1,'Umbrinoth: Legion Commander Mantle (wowsims)'),
(48181822,0,278923,0,0,1,1,1,1,'Umbrinoth: Grips of Tortured Worlds (wowsims)'),
(48181822,0,278924,0,0,1,1,1,1,'Umbrinoth: Mooncrusher Handguards (wowsims, LibForeverLoot)'),
(48181822,0,278990,0,0,1,1,1,1,'Umbrinoth: Left Tusk of Umbrinoth (wowsims)'),
(48181822,0,280573,0,0,1,1,1,1,'Umbrinoth: Right Tusk of Umbrinoth (wowsims)');
UPDATE `reference_loot_template` SET `Comment`=REPLACE(`Comment`,'(BEST GUESS)','(wowsims)')
 WHERE `Entry`=48181822 AND `ItemType`=0 AND `Item` IN (278613,278678,278913,278925,278946,278948,278985);
-- Two groups, items taken in turn by id (the list as this file leaves it). Written out item by item, so a later file that adds or
-- removes an Umbrinoth item does not move the others when this file runs again.
UPDATE `reference_loot_template` SET `GroupId`=1 WHERE `Entry`=48181822 AND `ItemType`=0 AND `Item` IN (278608,278655,278685,278915,278922,278924,278926,278948,278956,278973,278986,278990);
UPDATE `reference_loot_template` SET `GroupId`=2 WHERE `Entry`=48181822 AND `ItemType`=0 AND `Item` IN (278613,278678,278913,278917,278923,278925,278946,278951,278970,278985,278988,280573);

-- Cache of the Warden
DELETE FROM `gameobject_loot_template` WHERE `Entry`=651023 AND `ItemType`=0 AND `Item` IN (278944,278978,279503);
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(651023,0,278944,0,0,1,2,1,1,'Cache of the Warden: Waistguard of the Inexorable (wowsims)'),
(651023,0,278978,0,0,1,2,1,1,'Cache of the Warden: Bracers of Unending Watch (wowsims)'),
(651023,0,279503,0,0,1,2,1,1,'Cache of the Warden: Talons of the Iron Raven (wowsims)');

-- Dreambound Cache (Nythus the Dreambound 250078)
DELETE FROM `gameobject_template` WHERE `entry`=651024;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT 651024,`type`,`displayId`,'Dreambound Cache',`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,651024,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`
FROM `gameobject_template` WHERE `entry`=651023;
DELETE FROM `gameobject_loot_template` WHERE `Entry`=651024;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(651024,0,266151,0,0,1,1,1,1,'Dreambound Cache: Twisted Bough of the World Tree (wowsims, LibForeverLoot)'),
(651024,0,278394,0,0,1,1,1,1,'Dreambound Cache: Drake Root Pauldrons (wowsims, LibForeverLoot)'),
(651024,0,278395,0,0,1,1,1,1,'Dreambound Cache: Band of the Bound Wyrm (wowsims, LibForeverLoot)'),
(651024,0,278405,0,0,1,1,1,1,'Dreambound Cache: Despair''s End (wowsims, LibForeverLoot)'),
(651024,0,278408,0,0,1,1,1,1,'Dreambound Cache: Chaps of Faded Reverie (wowsims, LibForeverLoot)'),
(651024,0,278429,0,0,1,1,1,1,'Dreambound Cache: Dreambound Husk (wowsims, LibForeverLoot)'),
(651024,0,278444,0,0,1,1,1,1,'Dreambound Cache: Boots of Emerald Lightning (wowsims, LibForeverLoot)'),
(651024,0,278448,0,0,1,1,1,1,'Dreambound Cache: Lucid Slumber Leggings (wowsims, LibForeverLoot)'),
(651024,0,278452,0,0,1,1,1,1,'Dreambound Cache: Warplate of Burden (wowsims)'),
(651024,0,278461,0,0,1,1,1,1,'Dreambound Cache: Secare''alas, Edge of Shattering Skies (wowsims, LibForeverLoot)'),
(651024,0,278464,0,0,1,1,1,1,'Dreambound Cache: Gloves of Bitter Service (wowsims, LibForeverLoot)'),
(651024,0,278473,0,0,1,1,1,1,'Dreambound Cache: Sky-Shorn Bracers (wowsims, LibForeverLoot)'),
(651024,0,278475,0,0,1,1,1,1,'Dreambound Cache: Gorget of Remorse (wowsims, LibForeverLoot)'),
(651024,0,278476,0,0,1,1,1,1,'Dreambound Cache: Bark of the Scale (wowsims, LibForeverLoot)'),
(651024,0,278507,0,0,1,1,1,1,'Dreambound Cache: Dream Prison Shackles (wowsims, LibForeverLoot)');
UPDATE `creature_template_difficulty` SET `LootID`=0 WHERE `Entry`=250078 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=250078;
DELETE FROM `reference_loot_template` WHERE `Entry`=48181815;
DELETE FROM `smart_scripts` WHERE `entryorguid`=250078 AND `source_type`=0 AND `id`=30;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(250078,0,30,0,6,0,100,0,0,0,0,0,0,50,651024,3600,1,0,0,0,1,0,0,0,0,0,0,0,'Nythus the Dreambound - on death: Dreambound Cache where he falls (1 hour)');

-- Valdrus Blackthorne (loot id 8387015)
DELETE FROM `creature_loot_template` WHERE `Entry`=8387015 AND `ItemType`=0 AND `Item`=280603;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8387015,0,280603,1,0,1,0,1,1,'Valdrus Blackthorne: mount 280603 (LibForeverLoot; 1% ESTIMATE)');
