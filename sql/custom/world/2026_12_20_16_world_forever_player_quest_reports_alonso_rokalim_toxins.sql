-- Player quest reports 12-21..12-24 (Discord; BUGS-ALL rows 955, 964, 965).

-- 955 (VempirE): Alonso <Knight Errant> 210995 stood in Ashenvale offering Dragonslayer's Helm 78132 and Dragonslayer's Shield
-- 78133, Season of Discovery content. He came in with the AnoCore quest data (2026_11_05_99). No Forever live data of any
-- build has ever seen him (EG Link creatures, all builds), and the two quests have no live offer or hand-in. Spawn and quest
-- links go; the quest records stay.
DELETE FROM `creature` WHERE `guid`=21099500;
DELETE FROM `creature_addon` WHERE `guid`=21099500;
DELETE FROM `creature_queststarter` WHERE `id`=210995;
DELETE FROM `creature_questender` WHERE `id`=210995;

-- 964 (DreamCye): Test of Strength 1151 marked one spot at the north end of Rok'Alim the Pounder's walk (old 12340 point).
-- Rok'Alim 4499 walks path 810044990 (178 nodes, about 1,200 yards). The objective area is now the outline of that walk,
-- which holds his spawn (map 24.3, 42.6, where the player looked for him) and every live loot spot of the Fragments.
DELETE FROM `quest_poi_points` WHERE `QuestID`=1151 AND `Idx1`=0;
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(1151,0,0,-5534,-1918,0,0),
(1151,0,1,-5525,-1938,0,0),
(1151,0,2,-5428,-2039,0,0),
(1151,0,3,-5404,-2044,0,0),
(1151,0,4,-5298,-2055,0,0),
(1151,0,5,-5268,-2048,0,0),
(1151,0,6,-5225,-2026,0,0),
(1151,0,7,-4811,-1665,0,0),
(1151,0,8,-4555,-1051,0,0),
(1151,0,9,-4542,-1003,0,0),
(1151,0,10,-4580,-856,0,0),
(1151,0,11,-4597,-850,0,0),
(1151,0,12,-4947,-1093,0,0),
(1151,0,13,-4961,-1103,0,0),
(1151,0,14,-4992,-1126,0,0),
(1151,0,15,-5063,-1185,0,0),
(1151,0,16,-5359,-1582,0,0),
(1151,0,17,-5466,-1729,0,0),
(1151,0,18,-5517,-1849,0,0),
(1151,0,19,-5531,-1891,0,0);

-- 965 (DreamCye): Talkin' bout Toxins, Mon 96241. Live: "Use the Toxin Extractor to gather 5 Gloomrise Toxin Samples from
-- the Gnawed Corpses". Ours had the corpses as live hostile mobs (faction 111) that dropped the sample on a kill, and the
-- Toxin Extractor 273015 (spell 1291549, dummy on a nearby unit, target 38) had no target. Now the corpses lie dead and
-- friendly, the extractor targets a corpse within its range, and each corpse hit gives one sample and comes back after 30 s.
-- INFERRED: the respawn time and the sample count per corpse (live loot showed 1-2 per corpse window).
UPDATE `creature_template` SET `faction`=35, `npcflag`=0, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=264096;
DELETE FROM `creature_template_addon` WHERE `entry`=264096;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(264096,0,0,0,7,0,0,0,0,0,0,0,0,0,'');
DELETE FROM `creature_loot_template` WHERE `Entry`=264096 AND `Item`=273001;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=1291549;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1291549,0,0,31,0,3,264096,0,'',0,0,0,'','Toxin Extractor - target Gnawed Corpse');
DELETE FROM `smart_scripts` WHERE `entryorguid`=264096 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(264096,0,0,1,8,0,100,0,1291549,0,0,0,0,'',56,273001,1,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Gnawed Corpse - On Toxin Extractor - Give Gloomrise Toxin Sample'),
(264096,0,1,0,61,0,100,0,0,0,0,0,0,'',41,500,30,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Gnawed Corpse - Linked - Despawn, back in 30 s');
