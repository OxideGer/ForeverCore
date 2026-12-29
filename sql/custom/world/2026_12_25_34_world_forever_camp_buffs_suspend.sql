-- Camping buffs next to a similar class buff (Blizzard hotfix notes 2026-12-17 and 2026-12-18): the camping buff stays, is worth 0 while
-- the class buff is active (also a weaker one) and comes back when that ends. The groups of 2026_11_02_02 used "highest wins", which
-- removed the camping buff or refused the class buff; now they only say which buffs are similar and classic_spell_camp_buff /
-- classic_spell_camp_buff_similar do the rest. New: Mana Well 1230587 / Blessing of Wisdom, Camp Chair / Leader of the Pack 24932.
-- Safe to run again.
DELETE FROM `spell_group_stack_rules` WHERE `group_id` BETWEEN 1400900 AND 1400907;

DELETE FROM `spell_group` WHERE `id`=1400907 OR (`id`=1400906 AND `spell_id`=24932);
INSERT INTO `spell_group` (`id`,`spell_id`) VALUES
(1400906,24932),
(1400907,1230587),(1400907,19742),(1400907,19850),(1400907,19852),(1400907,19853),(1400907,19854),(1400907,25290),
(1400907,25894),(1400907,25918);

DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('classic_spell_camp_buff','classic_spell_camp_buff_similar');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1230164,'classic_spell_camp_buff'),(1230098,'classic_spell_camp_buff'),(1230124,'classic_spell_camp_buff'),
(1229718,'classic_spell_camp_buff'),(1229513,'classic_spell_camp_buff'),(1230653,'classic_spell_camp_buff'),
(1229519,'classic_spell_camp_buff'),(1230587,'classic_spell_camp_buff');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`)
SELECT `spell_id`,'classic_spell_camp_buff_similar' FROM `spell_group`
WHERE `id` BETWEEN 1400900 AND 1400907 AND `spell_id` NOT IN (1230164,1230098,1230124,1229718,1229513,1230653,1229519,1230587);
