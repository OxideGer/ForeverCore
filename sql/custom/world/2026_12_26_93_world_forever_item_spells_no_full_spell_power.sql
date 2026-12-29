-- Live push 115203 (21 Dec 2026, hotfixes 2026_12_25_53) take the "all of the caster's spell power" factor off these item and creature
-- spells. The vanilla rows win over the client and hotfix values below spell id 1000000, so they kept the factor 1. Frostbolt 11538 (proc),
-- Chain Lightning 15117, Fireball 15536, Dragonbreath Chili 15851, Blessing of Shahram 16599, Bloodfang 23580, Arcane Detonation 23722,
-- Zulian Slice 24251, Serpent's Hiss 24254. Amounts and their spread stay. Safe to run again.
UPDATE `classic_spell_value` SET `bonus_coeff`=0 WHERE (`spell_id`,`effect_index`) IN (
(11538,0),(15117,0),(15536,0),(15851,0),(16599,0),(16599,1),(23580,0),(23580,1),(23722,0),(24251,0),(24254,0));
