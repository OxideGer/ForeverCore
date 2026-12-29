-- Alterac Valley: the twelve lieutenants (six Stormpike, six Frostwolf) cast what the official realm's do (live capture
-- 2026-12-11, a whole match from the Horde side). Aura of Battle 21129 once when the fight starts: seen on Spencer,
-- Stouthandle, Greywand, Lonadin (Stormpike) and Murp (Frostwolf); the other seven were not seen in a fight and get the same
-- so that neither side is easier (rows marked inferred). Mortal Strike 15708 every 10-14 s from 10-14 s in: Spencer and
-- Largent (live); on the Frostwolf side Grummus and Murp already have it from VMaNGOS. Safe to run again.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (13137,13138,13143,13144,13145,13146,13147,13296,13297,13298,13299,13300) AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (13137,13138,13143,13144,13145,13146,13147,13296,13297,13298,13299,13300) AND `id` IN (90,91);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13137,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Rugba - On Aggro - Cast Aura of Battle (inferred: same as the other lieutenants)'),
(13138,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Spencer - On Aggro - Cast Aura of Battle (live)'),
(13143,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Stronghoof - On Aggro - Cast Aura of Battle (inferred: same as the other lieutenants)'),
(13144,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Vol''talar - On Aggro - Cast Aura of Battle (inferred: same as the other lieutenants)'),
(13145,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Grummus - On Aggro - Cast Aura of Battle (inferred: same as the other lieutenants)'),
(13146,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Murp - On Aggro - Cast Aura of Battle (live)'),
(13147,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Lewis - On Aggro - Cast Aura of Battle (inferred: same as the other lieutenants)'),
(13296,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Largent - On Aggro - Cast Aura of Battle (inferred: same as the other lieutenants)'),
(13297,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Stouthandle - On Aggro - Cast Aura of Battle (live)'),
(13298,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Greywand - On Aggro - Cast Aura of Battle (live)'),
(13299,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Lonadin - On Aggro - Cast Aura of Battle (live)'),
(13300,0,90,0,4,0,100,0,0,0,0,0,0,11,21129,32,0,0,0,0,1,0,0,0,0,0,0,0,'Lieutenant Mancuso - On Aggro - Cast Aura of Battle (inferred: same as the other lieutenants)'),
(13138,0,91,0,0,0,100,0,10000,14000,10000,14000,0,11,15708,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lieutenant Spencer - In Combat - Cast Mortal Strike (live)'),
(13296,0,91,0,0,0,100,0,10000,14000,10000,14000,0,11,15708,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lieutenant Largent - In Combat - Cast Mortal Strike (live)');
