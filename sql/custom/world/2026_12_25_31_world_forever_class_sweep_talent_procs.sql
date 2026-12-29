-- WoW Forever: talents and buffs whose client spell states a 100% proc chance and a wide set of hits, so they went off on every hit; the
-- tooltip's chance and conditions are now kept (wowsims/forever, MIT, docs/evidence, numbers below). Scripts in
-- src/server/scripts/Custom/Classic/world/talents. Safe to run again.

DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('classic_spell_warr_whirlwind_off_hand', 'classic_spell_warr_reckless_swings',
'classic_spell_warr_bloodthrill', 'classic_spell_warr_master_of_defense', 'classic_spell_pal_iron_creed', 'classic_spell_sha_water_shield');
DELETE FROM `spell_script_names` WHERE `spell_id` = 440529 AND `ScriptName` = 'classic_spell_proc_chance_from_effect';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(462891,  'classic_spell_warr_whirlwind_off_hand'),
(1329555, 'classic_spell_warr_reckless_swings'),
(1289682, 'classic_spell_warr_bloodthrill'),
(1310316, 'classic_spell_warr_master_of_defense'),
(1311034, 'classic_spell_pal_iron_creed'),
(408510,  'classic_spell_sha_water_shield'),
(440529,  'classic_spell_proc_chance_from_effect');

-- 12966 Flurry (the buff): a swing or Heroic Strike that is dodged, parried or misses uses a charge too (EV-0138, EV-0140)
-- 440529 Resourcefulness: "melee and ranged ability Critical Strikes"
-- 1289682 Bloodthrill: the script holds the hits and the chance (EV-0056)
-- 1310316 Master of Defense: "when you Dodge or Parry"
-- 1311034 Iron Creed: Holy Strike only, avoided strikes included (EV-0057)
-- 1329555 Reckless Swings: a Heroic Strike or Cleave uses a charge landed or not (EV-0138)
DELETE FROM `spell_proc` WHERE `SpellId` IN (12966, 440529, 1289682, 1310316, 1311034, 1329555);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
`ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(12966,   0, 0,  0, 0, 0, 0,      0x14,  0, 0x7, 0x2, 0x7FFF, 0, 0, 0, 100, 0, 3),
(440529,  0, 0,  0, 0, 0, 0,      0x110, 0, 0x7, 0x2, 0x2,    0, 0, 0, 100, 0, 0),
(1289682, 0, 0,  0, 0, 0, 0,      0x14,  0, 0x7, 0x2, 0,      0, 0, 0, 100, 0, 0),
(1310316, 0, 0,  0, 0, 0, 0,      0x2A8, 0, 0x7, 0x2, 0x30,   0, 0, 0, 100, 0, 0),
(1311034, 0, 10, 0, 0, 0, 0x8000, 0x10,  0, 0x7, 0x2, 0x7FFF, 0, 0, 0, 100, 0, 0),
(1329555, 0, 0,  0, 0, 0, 0,      0x14,  0, 0x7, 0x2, 0x7FFF, 0, 0, 0, 100, 0, 4);
