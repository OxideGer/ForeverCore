-- Hyjal Summit (raid 2981): Old Gloomlurker casts Beseech the Mists instead of having a Horror appear out of nothing.
-- World first video (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=2955): the cast is on his bar at 0:28, 1:11 and 1:55 of the fight, which
-- are the DBM times our row has. Client: 1315307 (the cast) sends 1271853 to a spot within 50 yd, which summons the Horror 257495; the
-- summon is scripted (SummonProperties 64 has no row). Safe to run again.
UPDATE `smart_scripts` SET `action_type` = 11, `action_param1` = 1315307, `action_param2` = 0, `action_param3` = 0, `action_param4` = 0, `action_param5` = 0,
    `action_param6` = 0, `action_param7` = 0, `target_type` = 1, `target_param1` = 0, `target_param2` = 0, `target_param3` = 0, `target_param4` = 0,
    `comment` = 'Old Gloomlurker - Beseech the Mists (DBM timers, video)'
WHERE `entryorguid` = 250070 AND `source_type` = 0 AND `id` = 30;
DELETE FROM `spell_script_names` WHERE `spell_id` = 1271853;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1271853,'classic_spell_hyjal_gloomlurker_beseech_the_mists');
