-- Nightmare Phantasm (15629), the adds Keeper Remulos's Eranikus event summons in Moonglade (The Nightmare Manifests).
-- Ours had no script, so it could only melee. VMaNGOS spell list 156290 and EventAI 1562901:
-- Shadow Bolt Volley 27646 on its victim every 6-18 s, Aura of Fear 26641 on a random target other than the top of the
-- threat list every 5-7 s, and Swell of Souls 21307 on itself when it kills a player. Safe to run again.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=15629 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=15629 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(15629,0,0,0,0,0,100,0,6000,18000,6000,18000,11,27646,0,2,'Nightmare Phantasm - In Combat - Cast Shadow Bolt Volley (VMaNGOS spell list 156290)'),
(15629,0,1,0,0,0,100,0,5000,7000,5000,7000,11,26641,0,6,'Nightmare Phantasm - In Combat - Cast Aura of Fear on random non-top target (VMaNGOS spell list 156290)'),
(15629,0,2,0,5,0,100,0,0,0,1,0,11,21307,3,1,'Nightmare Phantasm - On Killing a Player - Cast Swell of Souls on self (VMaNGOS EventAI 1562901)');
