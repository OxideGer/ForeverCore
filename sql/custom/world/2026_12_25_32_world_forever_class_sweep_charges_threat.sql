-- WoW Forever: charges and threat as on live (wowsims/forever, MIT, docs/evidence, numbers below).

-- 1310687, 1310785, 1310786 Sniper Shot: one charge for each cast of a Shot its range bonus names, a miss included and one for a whole
-- Multi-Shot; a hit was needed and Multi-Shot took one for every enemy (EV-0198)
DELETE FROM `spell_proc` WHERE `SpellId` IN (1310687, 1310785, 1310786);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
`ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(1310687, 0, 0, 0, 0, 0, 0, 0, 0, 0x7, 0x1, 0, 0xA, 0, 0, 100, 0, 3),
(1310785, 0, 0, 0, 0, 0, 0, 0, 0, 0x7, 0x1, 0, 0xA, 0, 0, 100, 0, 3),
(1310786, 0, 0, 0, 0, 0, 0, 0, 0, 0x7, 0x1, 0, 0xA, 0, 0, 100, 0, 3);

-- Threat beyond the damage, times the stance: Slam 1.5 a spell level (rank 1 measured: damage + 30), Cleave rank 3 62 and rank 5 100, split
-- over the targets it lands on (wowsims/forever, MIT, tools/database/overrides). 1310196 to 1310200 are the ranks under Improved Slam
DELETE FROM `spell_threat` WHERE `entry` IN (1240193, 1464, 8820, 11604, 11605, 1310196, 1310197, 1310198, 1310199, 1310200, 11608, 20569);
INSERT INTO `spell_threat` (`entry`, `flatMod`, `pctMod`, `apPctMod`) VALUES
(1240193, 30, 1, 0),
(1464,    45, 1, 0),
(8820,    57, 1, 0),
(11604,   69, 1, 0),
(11605,   81, 1, 0),
(1310196, 30, 1, 0),
(1310197, 45, 1, 0),
(1310198, 57, 1, 0),
(1310199, 69, 1, 0),
(1310200, 81, 1, 0),
(11608,   62, 1, 0),
(20569,  100, 1, 0);

-- 18288 Amplify Curse: used up when the curse lands; a curse that misses or is resisted keeps it (EV-0200)
UPDATE `spell_proc` SET `SpellPhaseMask` = 0x2 WHERE `SpellId` = 18288;
