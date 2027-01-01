-- Hyjal Summit (raid 2981): Bandalar channels Force of Nature for 10 s and his Treants come one after the other.
-- World first video (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=354): "Force of Nature" is on his cast bar for 10 s, 80 s and again 141 s
-- after the pull; DBM has the first one at 20.3 s and one every 60.7 s. Until now all seven Treants stood there at once, without a cast.
-- Spell 1250316: client 1.60.1 (instant cast, 10 s). Script: classic_instance_forever_raids.cpp. Safe to run again.
UPDATE `smart_scripts` SET `action_type` = 11, `action_param1` = 1250316, `action_param2` = 0, `action_param3` = 0, `action_param4` = 0, `action_param5` = 0,
    `action_param6` = 0, `action_param7` = 0, `target_type` = 1, `target_param1` = 0, `target_param2` = 0, `target_param3` = 0, `target_param4` = 0,
    `comment` = 'Bandalar - Force of Nature, 10 s channel, Treants by script (DBM timers, video)'
WHERE `entryorguid` = 249790 AND `source_type` = 0 AND `id` = 30;
DELETE FROM `spell_script_names` WHERE `spell_id` = 1250316;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1250316,'classic_aura_hyjal_bandalar_force_of_nature');
