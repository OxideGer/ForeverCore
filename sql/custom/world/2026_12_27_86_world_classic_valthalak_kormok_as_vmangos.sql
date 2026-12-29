-- Dungeon Set 2: Lord Valthalak 16042 (Upper Blackrock Spire) and Kormok 16118 (Scholomance), the bosses the Brazier of Beckoning
-- and the Brazier of Invocation call, as VMaNGOS 1.12 EventAI 1604201-1604211 / 1611801-1611808 and spell list 161180.
-- Before, both had the stock TrinityCore scripts boss_lord_valthalak / boss_kormok. Those load only on maps that run TrinityCore's
-- instance_blackrock_spire / instance_scholomance; ours run the classic instance scripts, so both bosses came with no fight script at all
-- (plain melee, no spells, no adds). Worst of it: Lord Valthalak never left the Spirit of Lord Valthalak 16073 behind, and the
-- spirit takes Mea Culpa, Lord Valthalak 8995 and gives Return to Bodley 8996, so nobody could finish the chain.
-- Kormok keeps the lines the TrinityCore script used (his own client texts): the yell when he appears, one of two lines on aggro,
-- the frenzy emote and his last words. Re-runnable.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (16042, 16118);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16042,0,0,1,54,0,100,0,0,0,0,0,11,27614,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Just summoned - Dungeon Set 2.0 Ghosts (seen only with the Ghost Revealer)'),
(16042,0,1,0,61,0,100,0,0,0,0,0,11,29230,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Linked - Immune All until he fights'),
(16042,0,2,3,4,0,100,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Aggro - Phase 1'),
(16042,0,3,4,61,0,100,0,0,0,0,0,28,29230,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Linked - Remove Immune All'),
(16042,0,4,0,61,0,100,0,0,0,0,0,28,27614,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Linked - Remove Dungeon Set 2.0 Ghosts'),
(16042,0,5,0,0,1,100,0,10000,10000,10000,10000,11,27249,1,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Every 10 s (phase 1) - Summon Spectral Assassin'),
(16042,0,6,7,2,1,100,1,0,40,0,0,11,8269,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - 40 % health (phase 1) - Enrage'),
(16042,0,7,0,61,0,100,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Linked - Phase 2'),
(16042,0,8,0,0,0,100,0,8000,12000,8000,12000,11,27286,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lord Valthalak - Every 8-12 s - Shadow Wrath on his target'),
(16042,0,9,0,2,2,100,1,0,15,0,0,22,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - 15 % health (phase 2) - Phase 3'),
(16042,0,10,0,23,4,100,0,27382,0,100,100,11,27382,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Phase 3, no Shadow Bolt Volley aura - Shadow Bolt Volley'),
(16042,0,11,0,23,4,100,0,8269,0,200,200,11,8269,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Phase 3, no Enrage aura - Enrage'),
(16042,0,12,0,6,0,100,0,0,0,0,0,12,16073,3,9999999,0,0,0,8,0,0,0,44.71,-536,110,0,'Lord Valthalak - Death - Spirit of Lord Valthalak (Mea Culpa 8995 / Return to Bodley 8996)'),
(16042,0,13,0,7,0,100,0,0,0,0,0,22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Valthalak - Evade - Phase 0'),
(16118,0,0,1,54,0,100,0,0,0,0,0,11,27614,2,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - Just summoned - Dungeon Set 2.0 Ghosts'),
(16118,0,1,2,61,0,100,0,0,0,0,0,11,29230,2,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - Linked - Immune All until he fights'),
(16118,0,2,0,61,0,100,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - Linked - Yell 11968'),
(16118,0,3,4,4,0,100,0,0,0,0,0,28,29230,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - Aggro - Remove Immune All'),
(16118,0,4,5,61,0,100,0,0,0,0,0,28,27614,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - Linked - Remove Dungeon Set 2.0 Ghosts'),
(16118,0,5,0,61,0,100,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - Linked - Say 11958 or 11959'),
(16118,0,6,0,23,0,100,0,27688,0,20000,25000,11,27688,3,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - No Bone Shield - Bone Shield'),
(16118,0,7,0,2,0,100,1,49,51,0,0,11,27696,3,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - 51 % health - Summon Bone Mage'),
(16118,0,8,0,2,0,100,1,24,26,0,0,11,27696,3,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - 26 % health - Summon Bone Mage'),
(16118,0,9,10,2,0,100,1,0,20,0,0,11,8269,3,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - 20 % health - Enrage'),
(16118,0,10,0,61,0,100,0,0,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - Linked - Frenzy emote'),
(16118,0,11,0,0,0,100,0,10000,15000,10000,15000,11,27690,2,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - Every 10-15 s - Summon Bone Minion (spell list 161180)'),
(16118,0,12,0,0,0,100,0,8000,10000,8000,12000,11,17228,2,0,0,0,0,2,0,0,0,0,0,0,0,'Kormok - Every 8-12 s - Shadow Bolt Volley (spell list 161180)'),
(16118,0,13,0,6,0,100,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kormok - Death - Say 11873');
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` IN (16042, 16118);
