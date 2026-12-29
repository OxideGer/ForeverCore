-- WoW Forever: mage and shaman spells as on live (wowsims/forever, MIT, docs/evidence, numbers below). Scripts in
-- src/server/scripts/Custom/Classic/world/classic_spell_scripts.cpp and world/talents/classic_talents_mage_shaman.cpp. Safe to run again.

-- Volley: each wave adds 3% of the ranged attack power. Fire Power also counts for the burning ground of Flamestrike.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_hun_volley_wave';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(1279721, 'classic_spell_hun_volley_wave'),
(1279719, 'classic_spell_hun_volley_wave'),
(1279715, 'classic_spell_hun_volley_wave');
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1279983, 1279985, 1279987, 1279988, 1279989, 1279990) AND `ScriptName` = 'classic_spell_mage_fire_power';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(1279983, 'classic_spell_mage_fire_power'),
(1279985, 'classic_spell_mage_fire_power'),
(1279987, 'classic_spell_mage_fire_power'),
(1279988, 'classic_spell_mage_fire_power'),
(1279989, 'classic_spell_mage_fire_power'),
(1279990, 'classic_spell_mage_fire_power');

-- Heating Up (the buff) stays when Presence of Mind makes the Pyroblast instant (EV-0005); Flurry's charges (EV-0010); Elemental Focus rolls
-- once per cast (EV-0137), its Clearcasting stays when Maelstrom Weapon pays (EV-0180)
DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('classic_spell_mage_heating_up_buff', 'classic_spell_sha_flurry_buff',
'classic_spell_sha_elemental_focus', 'classic_spell_sha_clearcasting');
DELETE FROM `spell_script_names` WHERE `spell_id` = 16164 AND `ScriptName` = 'classic_spell_proc_chance_from_effect';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(400625, 'classic_spell_mage_heating_up_buff'),
(16257, 'classic_spell_sha_flurry_buff'),
(16164, 'classic_spell_sha_elemental_focus'),
(16246, 'classic_spell_sha_clearcasting');

-- 400588 Missile Barrage: rolls as the cast completes, misses included (EV-0330); it rolled when the spell landed
-- 16164 Elemental Focus: rolls as the cast completes, Lightning Overload copies too; the script holds the chance and the spells
-- 16257 Flurry (the buff): one charge a white swing whatever its outcome, one per 0.5 s
-- 408501 Maelstrom Ready!: also comes off at Chain Lightning, Healing Wave and Lesser Healing Wave
DELETE FROM `spell_proc` WHERE `SpellId` IN (400588, 16164, 16257, 408501);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
`ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(400588, 0,  0,  0,    0, 0, 0, 0,       0, 0,   0x1, 0,      0x2, 0, 0, 100, 0,   0),
(16164,  28, 11, 0,    0, 0, 0, 0x10000, 0, 0,   0x1, 0,      0x2, 0, 0, 100, 0,   0),
(16257,  0,  0,  0,    0, 0, 0, 0x4,     0, 0,   0,   0x7FFF, 0,   0, 0, 100, 500, 3),
(408501, 0,  11, 0xC3, 0, 0, 0, 0x14000, 0, 0x7, 0x1, 0,      0,   0, 0, 0,   0,   1);
