-- Class talents and class set bonuses whose effect did nothing on our server, or only part of what the tooltip says.
-- Scripts: classic_talents_warlock_druid.cpp, classic_talents_warrior_rogue_hunter.cpp, classic_rogue_abilities.cpp
DELETE FROM `spell_script_names` WHERE `ScriptName` IN (
'classic_spell_dru_wild_growth_forever',
'classic_spell_dru_natures_bounty',
'classic_spell_dru_dreamwalker_rejuvenation',
'classic_spell_rog_premeditation',
'classic_spell_hun_stalkers_ally');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(408120,'classic_spell_dru_wild_growth_forever'),       -- Wild Growth rank 1 (talent): ticks start high and step down
(1238214,'classic_spell_dru_wild_growth_forever'),      -- rank 2
(1238215,'classic_spell_dru_wild_growth_forever'),      -- rank 3
(27798,'classic_spell_dru_natures_bounty'),             -- Feralheart Raiment 4 pieces: mana, rage or energy when struck
(28716,'classic_spell_dru_dreamwalker_rejuvenation'),   -- Dreamwalker Raiment 2 pieces: mana, rage or energy from Rejuvenation ticks
(14183,'classic_spell_rog_premeditation'),              -- Premeditation: unused points are lost after 20 s
(28757,'classic_spell_hun_stalkers_ally');              -- Cryptstalker Armor 4 pieces: attack power for hunter and pet

-- Dreamwalker Raiment 8 pieces 28719: "On Healing Touch critical hits, you regain 30% of the mana cost of the spell." The client row has 0
-- where the script reads the percentage, so nothing came back.
DELETE FROM `classic_spell_value` WHERE `spell_id`=28719 AND `effect_index`=0;
INSERT INTO `classic_spell_value` (`spell_id`,`effect_index`,`effect`,`apply_aura`,`base_points`,`die_sides`,`points_per_level`,`misc_value`,`points_per_combo`,`bonus_coeff`,`spell_name`) VALUES
(28719,0,6,4,29,1,0,0,0,0,'Healing Touch');
