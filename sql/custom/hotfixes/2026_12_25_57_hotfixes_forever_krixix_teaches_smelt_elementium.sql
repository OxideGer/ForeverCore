-- Smelt Elementium (22967) could not be learned, so no Elementium Bar and no Thunderfury.
-- Vanilla: a priest takes Master Elemental Shaper Krixix (14401, Blackwing Lair) over with Mind Control and uses the ability on his
-- action bar on the miner (wiki, patch 1.6 to 3.0.8; Forever guides describe the same). The Forever client has the recipe but no teaching
-- spell, so this adds one under the free id 22968: learn 22967, on any unit within 20 yards, instant. The world file puts it on his bar.
DELETE FROM `spell_name` WHERE `ID`=22968;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES (22968,'Smelt Elementium',0);
DELETE FROM `spell_misc` WHERE `ID`=22968001;
INSERT INTO `spell_misc` (`ID`,`CastingTimeIndex`,`RangeIndex`,`SchoolMask`,`SpellIconFileDataID`,`SpellID`,`VerifiedBuild`) VALUES (22968001,1,3,1,136235,22968,0);
DELETE FROM `spell_effect` WHERE `ID`=22968001;
INSERT INTO `spell_effect` (`ID`,`EffectIndex`,`Effect`,`EffectChainAmplitude`,`EffectTriggerSpell`,`PvpMultiplier`,`GroupSizeBasePointsCoefficient`,`ImplicitTarget1`,`SpellID`,`VerifiedBuild`) VALUES
(22968001,0,36,1,22967,1,1,25,22968,0);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2147570 AND 2147572;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2147570,2147570,1187407512,22968,1,0),
(2147571,2147571,3322146344,22968001,1,0),
(2147572,2147572,4030871717,22968001,1,0);
