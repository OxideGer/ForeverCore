-- Sharpening Wheel: the client text of its placement spell 1307392 says its Extra Strength buff 1230172 is "mutually exclusive with
-- Strength of Earth Totem", the one camp pair 2026_12_25_34 left out. Same rule as the others (Blizzard hotfix 2026-12-18): the camp
-- buff stays, is worth 0 while Strength of Earth is on and comes back after (classic_spell_camp_buff / _similar). No stack rule.
-- Strength of Earth = the totem's buff ranks 8076, 8162, 8163, 10441, 25362. Safe to run again.
DELETE FROM `spell_group_stack_rules` WHERE `group_id` = 1400908;
DELETE FROM `spell_group` WHERE `id` = 1400908;
INSERT INTO `spell_group` (`id`,`spell_id`) VALUES
(1400908,1230172),(1400908,8076),(1400908,8162),(1400908,8163),(1400908,10441),(1400908,25362);

DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_camp_buff' AND `spell_id` = 1230172;
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_camp_buff_similar' AND `spell_id` IN (8076,8162,8163,10441,25362);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1230172,'classic_spell_camp_buff'),
(8076,'classic_spell_camp_buff_similar'),(8162,'classic_spell_camp_buff_similar'),(8163,'classic_spell_camp_buff_similar'),
(10441,'classic_spell_camp_buff_similar'),(25362,'classic_spell_camp_buff_similar');
