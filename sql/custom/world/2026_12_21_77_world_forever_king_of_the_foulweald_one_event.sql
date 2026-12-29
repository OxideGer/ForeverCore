-- Ashenvale, King of the Foulweald (6621): Chief Murgut came twice, more furbolgs than the event has stayed around, and the chief still
-- came after the banner had fallen (dreamcye, vempire, aithien; Discord 2026-12-22). Two event scripts ran at once: the Foulweald
-- Totem Mound script (classic_go_foulweald_totem_mound, the VMaNGOS 1.12 event: two Enraged Foulwealds at a time, Chief Murgut after
-- three minutes) and the SmartAI of Karang's Banner from the older TrinityCore data (178205: action list 17820500 summoning 17
-- Enraged Foulwealds and a second Chief Murgut). The banner keeps only its own aura (Summon Karang's Banner Aura on creation); the
-- mound runs the event.
-- 20783 Destroy Karang's Banner (the furbolgs' and the chief's channel on the banner triggers it onto themselves) also gets
-- classic_spell_destroy_karangs_banner, which ends the mound's event as VMaNGOS does; the TrinityCore spell script that removes the
-- banner stays. Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid`=178205 AND `source_type`=1 AND `id`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=17820500 AND `source_type`=9;
DELETE FROM `spell_script_names` WHERE `spell_id`=20783 AND `ScriptName`='classic_spell_destroy_karangs_banner';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (20783,'classic_spell_destroy_karangs_banner');
