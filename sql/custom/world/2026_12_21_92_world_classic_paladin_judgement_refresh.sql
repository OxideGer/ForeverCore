-- Classic 1.60: the judgement debuffs are kept up by the paladin's landed melee swings through the client's refresh proc spells
-- (ProcTypeMask 0x4 = PROC_FLAG_DEAL_MELEE_SWING): Crusader 25942 -> 25943, Light 25752 -> 25753, Wisdom 25757 -> 25758,
-- Justice 25945 -> 25944. Only Crusader was wired; the other three refresh spells get the same script and their proc auras get
-- spell_proc rows like 25942's. Thanks to shenkai4257 (shenkai4257/TC-Forever 7bc68c8, GPL-2.0).
-- Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (25943, 25753, 25758, 25944)
    AND `ScriptName` IN ('classic_spell_pal_judgement_of_the_crusader_refresh', 'classic_spell_pal_judgement_refresh');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(25943, 'classic_spell_pal_judgement_refresh'),
(25753, 'classic_spell_pal_judgement_refresh'),
(25758, 'classic_spell_pal_judgement_refresh'),
(25944, 'classic_spell_pal_judgement_refresh');

DELETE FROM `spell_proc` WHERE `SpellId` IN (25752, 25757, 25945);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
`ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(25752, 0, 0, 0, 0, 0, 0, 0x4, 0, 0, 0, 0x3, 0, 0, 0, 100, 0, 0),
(25757, 0, 0, 0, 0, 0, 0, 0x4, 0, 0, 0, 0x3, 0, 0, 0, 100, 0, 0),
(25945, 0, 0, 0, 0, 0, 0, 0x4, 0, 0, 0, 0x3, 0, 0, 0, 100, 0, 0);
