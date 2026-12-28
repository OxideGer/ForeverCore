-- Hyjal Summit (raid 2981): Nythus the Dreambound and Tracker Stillwind fight as in the world first kill, and the Wild King's
-- Silken Tomb and Assimilation scripts are bound.
-- Order and times: measured in https://www.youtube.com/watch?v=x1_Rr0X6v10 (Stillwind &t=7873, Nythus &t=12977); Stillwind's
-- 92.3 s cycle also in DBM (DeadlyBossMods/DBM-Vanilla, TrackerStillwind.lua). Which spells they use: Wowhead's WoW Forever NPC
-- pages. What the spells do: client data 1.60.1. Scripts: classic_instance_forever_raids.cpp. INFERRED values say so in place.
-- Safe to run again.

-- 1. Nythus. Emerald Lightning, Unstable Dream and the brambles that can be killed are new; Crushing Brambles hit the tank only
--    before, now up to five players. Dreamless Waking (row 22, a fixed 82 s) now follows from the end of Unstable Dream.
--    Not included, no time or trigger known: Rootbound Agony 1270257, Anguished Outburst 1271091.
-- 2. Stillwind. Multi-Shot twice and Howling Wind twice in each 92.3 s. Freezing Arrow 1288850 and Enrage 1288972 are not
--    included: neither was seen in the kill.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 250078 AND `id` BETWEEN 20 AND 24) OR (`entryorguid` = 250074 AND (`id` = 21 OR `id` BETWEEN 23 AND 27)));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(250078,0,20,0,'',0,0,100,0,13000,13000,17000,18000,0,'',11,1315237,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Breath of Decay (90 degree cone) at victim (video)'),
(250078,0,21,0,'',0,0,100,0,31000,31000,52000,52000,0,'',11,1270998,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Crushing Brambles on up to five players (video)'),
(250078,0,22,0,'',0,0,100,0,9000,9000,14500,16000,0,'',11,1296416,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Emerald Lightning (video)'),
(250078,0,23,0,'',0,0,100,1,51600,51600,0,0,0,'',11,1270643,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Unstable Dream, once (video)'),
(250078,0,24,0,'',5,0,100,0,10000,10000,1,0,0,'',1,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Killed a player - Say (trigger INFERRED: heard after deaths)'),
(250074,0,21,0,'',0,0,100,0,9000,9000,92300,92300,0,'',11,1288961,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - First Multi-Shot of the cycle, channelled cone (video, DBM)'),
(250074,0,23,0,'',0,0,100,0,29600,29600,92300,92300,0,'',11,1288961,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Second Multi-Shot of the cycle, channelled cone (video, DBM)'),
(250074,0,24,25,'',0,0,100,0,54000,54000,92300,92300,0,'',11,1285990,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - First Howling Wind of the cycle (video)'),
(250074,0,25,0,'',61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Howling Wind - Say'),
(250074,0,26,27,'',0,0,100,0,84000,84000,92300,92300,0,'',11,1285990,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Second Howling Wind of the cycle (video)'),
(250074,0,27,0,'',61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Howling Wind - Say');

DELETE FROM `creature_text` WHERE `CreatureID` IN (250074,250078);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(250074,0,0,'The winds call to me!',14,0,100,0,0,0,0,0,0,'Tracker Stillwind - Howling Wind'),
(250078,0,0,'I am unbound!',14,0,100,0,0,0,0,0,0,'Nythus the Dreambound - Unstable Dream'),
(250078,1,0,'Your dreams will be endless!',14,0,100,0,0,0,0,0,0,'Nythus the Dreambound - Killed a player');

-- Crushing Bramble 257210: name, type and spells from Wowhead; level 60 elite and 18.3K health read in the video (before the 10 Dec health cut;
-- whether that cut touched the brambles is unknown).
-- INFERRED: its look (no source has its display; the thorn plant of the Thornling, 14362, stands in).
-- 270696 is only the form Nythus takes in Unstable Dream (display from Wowhead).
DELETE FROM `creature_template` WHERE `entry` IN (257210,270696);
INSERT INTO `creature_template` (`entry`,`name`,`faction`,`speed_walk`,`speed_run`,`scale`,`Classification`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags2`,`type`,`AIName`,`ExperienceModifier`,`RegenHealth`,`ScriptName`,`VerifiedBuild`) VALUES
(257210,'Crushing Bramble',16,1.0,1.142857,1.0,1,2000,2000,1.0,1.0,1,2048,10,'',1.0,1,'classic_npc_hyjal_crushing_bramble',71619),
(270696,'Nythus the Dreambound',16,1.0,1.142857,1.0,1,2000,2000,1.0,1.0,1,2048,2,'',1.0,1,'',71619);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (257210,270696);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`ContentTuningID`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`VerifiedBuild`) VALUES
(257210,0,6773,4.2,1,1,1,71619),
(270696,0,6773,1,1,1,1,71619);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (257210,270696);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(257210,0,14392,1.0,1,71619),
(270696,0,146433,1.0,1,71619);
-- The dragon form's display had no model data; values of 137726, the same client model (16608) at the same scale.
DELETE FROM `creature_model_info` WHERE `DisplayID` = 146433;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(146433,2,20,0,0);
DELETE FROM `creature_classic_level` WHERE `entry` IN (257210,270696);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(257210,60,60),
(270696,60,60);

-- Area triggers: the field of Unstable Dream (40741, aura 1270810 on players inside; 60 yd INFERRED, in the video every raider
-- has it) and Stillwind's whirlwinds (41972, 4 yd INFERRED).
DELETE FROM `areatrigger_template` WHERE `Id` IN (48181915,48181916) AND `IsCustom` = 1;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `ActionSetId`, `ActionSetFlags`, `VerifiedBuild`) VALUES
(48181915, 1, 0, 0, 0, 0),
(48181916, 1, 0, 0, 0, 0);
DELETE FROM `areatrigger_create_properties` WHERE `Id` IN (40741,41972) AND `IsCustom` = 0;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `AnimId`, `AnimKitId`, `Speed`, `Shape`, `ShapeData0`, `ShapeData1`, `ScriptName`, `VerifiedBuild`) VALUES
(40741, 0, 48181915, 1, -1, -1, 0, 0, 60, 60, 'classic_at_hyjal_fight_ground', 0) /* Unstable Dream 1270643 */,
(41972, 0, 48181916, 1, -1, -1, 0, 0, 4, 4, 'classic_at_hyjal_howling_wind', 0) /* Howling Wind 1286358 */;

-- Spell scripts. 1269767 and 1269532 (the Wild King, script since 17 Dec 2026) had no row, so the Silken Tomb brought no web to
-- kill and Assimilation did not heal him.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1296416,1270998,1271000,1331365,1270643,1285990,1310514,1269767,1269532);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1296416,'classic_spell_hyjal_nythus_emerald_lightning'),
(1270998,'classic_spell_hyjal_nythus_brambles'),
(1271000,'classic_aura_hyjal_nythus_brambles'),
(1331365,'classic_spell_hyjal_nythus_embrace'),
(1270643,'classic_aura_hyjal_nythus_unstable_dream'),
(1285990,'classic_spell_hyjal_stillwind_howling_wind'),
(1310514,'classic_spell_hyjal_stillwind_gust'),
(1269767,'classic_aura_hyjal_silken_tomb'),
(1269532,'classic_aura_hyjal_assimilation');
