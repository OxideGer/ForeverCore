-- Hyjal Summit (raid 2981): the first 15 trash kinds get their current live health, and Jereman stands at the foot of the
-- stairs in The Rootspire.
-- Source: Efficient Games (https://efficient.games, https://github.com/JIVESCORP/eg-link-output-wowf, CC BY 4.0), build
-- 1.60.1.71619. Our values were from build 71427; live is 15% lower since. The bosses keep their own tuning (2026_12_17_82).
-- Safe to run again (absolute values).
UPDATE `creature_template_difficulty` SET `HealthModifier` = CASE `Entry`
    WHEN 253745 THEN 18.0625  -- Steelbark Ancient
    WHEN 256478 THEN 20.23    -- Druid of the Claw
    WHEN 263338 THEN 16.6     -- Rotting Keeper
    WHEN 263407 THEN 12.2     -- Spectral Mauler
    WHEN 263450 THEN 17.34    -- Mistborn Ravager
    WHEN 264192 THEN 7.2      -- Ghoul
    WHEN 264193 THEN 10.8     -- Banshee
    WHEN 265016 THEN 14.45    -- Seeping Wretch
    WHEN 265018 THEN 14.45    -- Sunless Atrocity
    WHEN 265265 THEN 18.06    -- Howling Matriarch
    WHEN 265271 THEN 18.78    -- Blackthorne Sentinel
    WHEN 265272 THEN 17.34    -- Blackthorne Ranger
    WHEN 276773 THEN 7.2      -- Crypt Fiend
    WHEN 276781 THEN 18.06    -- Abomination
    WHEN 276806 THEN 13.0     -- Giant Infernal
    ELSE `HealthModifier` END
WHERE `DifficultyID` = 0 AND `Entry` IN (253745,256478,263338,263407,263450,264192,264193,265016,265018,265265,265271,265272,276773,276781,276806);

-- Jereman 278025 <Wild God>. Spot: Wowhead map 37.7 44.2, floor at the foot of the stairs (client map data). He is friendly in
-- the world first video. INFERRED: his turn, and faction 35 (no source has the number). His words are not known.
DELETE FROM `creature_template` WHERE `entry` = 278025;
INSERT INTO `creature_template` (`entry`,`name`,`subname`,`faction`,`speed_walk`,`speed_run`,`scale`,`Classification`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags2`,`family`,`type`,`AIName`,`ExperienceModifier`,`RegenHealth`,`VerifiedBuild`) VALUES
(278025,'Jereman','Wild God',35,1.0,1.142857,1.0,1,2000,2000,1.0,1.0,2,2048,7,1,'',1.0,1,71619);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 278025;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`ContentTuningID`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`VerifiedBuild`) VALUES
(278025,0,6773,5,1,1,1,362104,71619);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 278025;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(278025,0,142089,0.7,1,71619);
DELETE FROM `creature_classic_level` WHERE `entry` = 278025;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (278025,60,60);
DELETE FROM `creature` WHERE `guid` = 48182702;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`VerifiedBuild`) VALUES
(48182702,278025,2981,'242,255',0,0,0,-1,0,0,-5056.6,4885.0,1086.45,4.71239,7200,0,0,NULL,0,0);
