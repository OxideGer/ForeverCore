-- Left Tusk of Umbrinoth 278990 (Umbrinoth, world 2026_12_19_88): "harmful spell casts against Demons have a chance to deal
-- Shadowflame damage" (1309321, 368-416). Its equip aura is 1309320 (client ItemEffect, build 71346), which triggers 1309321. As with
-- the Right Tusk (world 2026_12_19_89), the client gives the aura a 100% chance and no rate on every harmful spell (proc type
-- 0x10000), and only the tooltip names Demons, so it would hit every target on nearly every cast.
-- No live rate is known for the Left Tusk: 1.75 procs a minute is the Right Tusk's live rate (wowsims/forever 81ff9b7 EV-0337, MIT,
-- credit in NOTICE.md) and is an ESTIMATE here. Spell type 1 | 4 on the hit phase, ProcFlags 0 and Cooldown 0 keep the client's
-- flags, as for the Right Tusk.
-- spell_versus_bonus kind 3 (ProcOnly): procs only against creature type Demon (3, mask 1 << 2 = 4). Safe to run again.
DELETE FROM `spell_proc` WHERE `SpellId` = 1309320;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
`ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(1309320, 0, 0, 0, 0, 0, 0, 0, 0, 5, 2, 0, 0, 0, 1.75, 0, 0, 0);
DELETE FROM `spell_versus_bonus` WHERE `spell_id` = 1309320;
INSERT INTO `spell_versus_bonus` (`spell_id`, `kind`, `source_spell`, `source_effect`, `factor`, `versus_groups`, `versus_types`, `comment`) VALUES
(1309320, 3, 1309320, 0, 0, 0, 4, 'Left Tusk of Umbrinoth 278990: harmful spell casts against Demons have a chance to deal Shadowflame damage (1309321); rate ESTIMATE');
