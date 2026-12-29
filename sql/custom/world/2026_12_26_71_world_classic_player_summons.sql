-- Classic 1.60: scripts for the guardians players summon (classic_player_summons.cpp): Explosive Sheep, Battle Chicken, Arcanite
-- Dragonling, Guardian Felhunter (Spiked Collar), Timbermaw Ancestor, Alarm-o-Bot; Eye of Kilrogg aura script (126 and its rune copy
-- 445870). The Eye gets its vanilla passive stealth back (Eye of Kilrogg Passive (DND) 2585, VMaNGOS creature_template.auras).
-- Safe to run again.
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_explosive_sheep' WHERE `entry`=2675;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_battle_chicken' WHERE `entry`=8836;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_arcanite_dragonling' WHERE `entry`=12473;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_guardian_felhunter' WHERE `entry`=10656;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_timbermaw_ancestor' WHERE `entry`=15720;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_alarm_o_bot' WHERE `entry`=14434;

DELETE FROM `spell_script_names` WHERE `ScriptName`='classic_spell_eye_of_kilrogg';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(126,'classic_spell_eye_of_kilrogg'),
(445870,'classic_spell_eye_of_kilrogg');

INSERT IGNORE INTO `creature_template_addon` (`entry`) VALUES (4277);
UPDATE `creature_template_addon` SET `auras`='2585' WHERE `entry`=4277;
