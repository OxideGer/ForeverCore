-- Right Tusk of Umbrinoth 280573 (Umbrinoth, world 2026_12_19_88): "chance on landed melee and ranged attacks against Demons to deal
-- Shadowflame damage" (368-416, spell 1309323). The client gives its equip aura 1309322 a 100% chance, a 100 ms cooldown and no rate,
-- and nothing in the spell limits it to Demons (only the tooltip does), so it hit every target on nearly every swing.
-- Live: about 1.75 procs a minute (87 procs on 1,221 landings, 1.42-2.18; one rogue's logs on 71619) from wowsims/forever 43f4270d4
-- (MIT, credit in NOTICE.md) tools/database/overrides/spell_overrides.go, marked there "a log fit not yet validated": the rate is an
-- ESTIMATE. Landings that do no damage (Rupture, Garrote) proc too, so spell type 1 | 4 on the hit phase, as the Scented Runewood
-- Brooch (2026_12_04_20); ProcFlags 0 and Cooldown 0 keep the client's flags (swings, melee and ranged abilities) and its 100 ms.
-- spell_versus_bonus kind 3 (ProcOnly): procs only against creature type Demon (3, mask 1 << 2 = 4). Safe to run again.
DELETE FROM `spell_proc` WHERE `SpellId` = 1309322;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
`ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(1309322, 0, 0, 0, 0, 0, 0, 0, 0, 5, 2, 0, 0, 0, 1.75, 0, 0, 0);
DELETE FROM `spell_versus_bonus` WHERE `spell_id` = 1309322;
INSERT INTO `spell_versus_bonus` (`spell_id`, `kind`, `source_spell`, `source_effect`, `factor`, `versus_groups`, `versus_types`, `comment`) VALUES
(1309322, 3, 1309322, 0, 0, 0, 4, 'Right Tusk of Umbrinoth 280573: landed melee and ranged attacks against Demons have a chance to deal Shadowflame damage (1309323)');
