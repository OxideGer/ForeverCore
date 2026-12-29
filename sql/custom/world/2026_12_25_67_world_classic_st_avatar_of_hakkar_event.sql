-- Sunken Temple: the Avatar of Hakkar event as live and VMaNGOS run it. The Egg of Hakkar used to summon the Avatar at once
-- (event_scripts 8502); now it brings out the Shade of Hakkar, the Bloodkeepers' blood puts out the four Eternal Flames,
-- Nightmare Suppressors try to end it, and the fourth flame turns the Shade into the Avatar. Needs the build with
-- classic_npc_st_shade_of_hakkar, classic_npc_st_nightmare_suppressor and classic_go_st_eternal_flame. Safe to run again.
DELETE FROM `event_scripts` WHERE `id`=8502;

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (8440,8497) AND `source_type`=0;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_st_shade_of_hakkar' WHERE `entry`=8440;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_st_nightmare_suppressor' WHERE `entry`=8497;
UPDATE `gameobject_template` SET `AIName`='', `ScriptName`='classic_go_st_eternal_flame' WHERE `entry` IN (148418,148419,148420,148421);

-- Suppression is channelled on the Shade of Hakkar, before he becomes the Avatar (VMaNGOS spell_script_target 12623 -> 8440)
UPDATE `conditions` SET `ConditionValue2`=8440 WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=12623 AND `ConditionTypeOrReference`=31 AND `ConditionValue2`=8443;
