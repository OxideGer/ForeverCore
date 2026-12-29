-- Dragon head hand-ins in Stormwind and Orgrimmar, as VMaNGOS 1.12 (generic_scripts 7496/7491/7782/7784 and creature_movement
-- scripts 1439202/1472002): the herald shouts, the head goes up on the gate for 2 hours, Rallying Cry of the Dragonslayer, and the
-- quest giver offers again. Before:
--  - Celebrating Good Times 7496 (Major Mattingly): the Severed Head of Onyxia never showed at the Stormwind gate.
--  - For All To See 7491 (Overlord Runthak): he only lost his quest flag. He never walked to the gate, never shouted, the head never
--    went up, no Rallying Cry, and he never offered quests again.
--  - The Lord of Blackrock 7784 (High Overlord Saurfang): the head never dropped into place (VMaNGOS sets its state at 11 s).
--  The Lord of Blackrock 7782 (Field Marshal Afrasiabi) already matched and is left alone.
-- The Rallying Call objects VMaNGOS also sets off only cast 22888 again; our 22888 already reaches every capital (9 Dec hotfix,
-- classic_spell_capital_world_buff), so they add nothing. VMaNGOS's extra zone aura 21002 is left out for the same reason.
-- The heads are the classic spawns (guid = VMaNGOS guid + 30000000, spawned off until used). Re-runnable.
DELETE FROM `smart_scripts` WHERE `source_type` = 9 AND `entryorguid` IN (950000266, 950000263, 950000991, 950000992, 481980109);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(950000266,9,0,0,0,0,100,0,0,0,0,0,83,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Major Mattingly - Celebrating Good Times 7496 (VMaNGOS generic_scripts 7496): no gossip/quests (0 s)'),
(950000266,9,1,0,0,0,100,0,3000,3000,0,0,5,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'Major Mattingly - Celebrating Good Times 7496 (VMaNGOS generic_scripts 7496): emote shout (3 s)'),
(950000266,9,2,0,0,0,100,0,0,0,0,0,1,0,0,1,0,0,0,7,0,0,0,0,0,0,0,'Major Mattingly - Celebrating Good Times 7496 (VMaNGOS generic_scripts 7496): say 9495 to the player (3 s)'),
(950000266,9,3,0,0,0,100,0,9000,9000,0,0,1,1,0,1,0,0,0,7,0,0,0,0,0,0,0,'Major Mattingly - Celebrating Good Times 7496 (VMaNGOS generic_scripts 7496): say 9496 (12 s)'),
(950000266,9,4,0,0,0,100,0,0,0,0,0,5,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'Major Mattingly - Celebrating Good Times 7496 (VMaNGOS generic_scripts 7496): emote shout (12 s)'),
(950000266,9,5,0,0,0,100,0,0,0,0,0,70,7200,0,0,0,0,0,14,30040135,179558,0,0,0,0,0,'Major Mattingly - Celebrating Good Times 7496 (VMaNGOS generic_scripts 7496): The Severed Head of Onyxia up for 2 hours (12 s)'),
(950000266,9,6,0,0,0,100,0,8000,8000,0,0,11,22888,2,0,0,0,0,1,0,0,0,0,0,0,0,'Major Mattingly - Celebrating Good Times 7496 (VMaNGOS generic_scripts 7496): Rallying Cry of the Dragonslayer (20 s)'),
(950000266,9,7,0,0,0,100,0,5000,5000,0,0,82,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Major Mattingly - Celebrating Good Times 7496 (VMaNGOS generic_scripts 7496): gossip/quests back (25 s)'),
(950000263,9,0,0,0,0,100,0,0,0,0,0,83,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Overlord Runthak - For All To See 7491 (VMaNGOS generic_scripts 7491): no gossip/quests (0 s)'),
(950000263,9,1,0,0,0,100,0,2000,2000,0,0,53,0,810143920,0,0,0,0,1,0,0,0,0,0,0,0,'Overlord Runthak - For All To See 7491 (VMaNGOS generic_scripts 7491): walk to the gate (VMaNGOS path 2) (2 s)'),
(950000991,9,0,0,0,0,100,0,1000,1000,0,0,70,7200,0,0,0,0,0,14,30040134,179556,0,0,0,0,0,'Overlord Runthak - For All To See 7491 at the gate (VMaNGOS creature_movement_scripts 1439202): The Severed Head of Onyxia up for 2 hours (1 s)'),
(950000991,9,1,0,0,0,100,0,0,0,0,0,5,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'Overlord Runthak - For All To See 7491 at the gate (VMaNGOS creature_movement_scripts 1439202): emote shout (1 s)'),
(950000991,9,2,0,0,0,100,0,0,0,0,0,1,0,0,1,0,0,0,7,0,0,0,0,0,0,0,'Overlord Runthak - For All To See 7491 at the gate (VMaNGOS creature_movement_scripts 1439202): say 9491 to the player (1 s)'),
(950000991,9,3,0,0,0,100,0,8000,8000,0,0,1,1,0,1,0,0,0,7,0,0,0,0,0,0,0,'Overlord Runthak - For All To See 7491 at the gate (VMaNGOS creature_movement_scripts 1439202): say 9492 (9 s)'),
(950000991,9,4,0,0,0,100,0,0,0,0,0,118,0,0,0,0,0,0,14,30040134,179556,0,0,0,0,0,'Overlord Runthak - For All To See 7491 at the gate (VMaNGOS creature_movement_scripts 1439202): head drops into place (9 s)'),
(950000991,9,5,0,0,0,100,0,0,0,0,0,5,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'Overlord Runthak - For All To See 7491 at the gate (VMaNGOS creature_movement_scripts 1439202): emote shout (9 s)'),
(950000991,9,6,0,0,0,100,0,7000,7000,0,0,11,22888,2,0,0,0,0,1,0,0,0,0,0,0,0,'Overlord Runthak - For All To See 7491 at the gate (VMaNGOS creature_movement_scripts 1439202): Rallying Cry of the Dragonslayer (16 s)'),
(950000992,9,0,0,0,0,100,0,2000,2000,0,0,82,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Overlord Runthak - For All To See 7491 back (VMaNGOS creature_movement_scripts 1439203): gossip/quests back (2 s)'),
(481980109,9,0,0,0,0,100,0,1000,1000,0,0,5,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002): emote shout (1 s)'),
(481980109,9,1,0,0,0,100,0,0,0,0,0,1,4,0,0,0,0,0,7,0,0,0,0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002): say 9867 (1 s)'),
(481980109,9,2,0,0,0,100,0,0,0,0,0,70,7200,0,0,0,0,0,14,30040150,179881,0,0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002): The Severed Head of Nefarian up for 2 hours (1 s)'),
(481980109,9,3,0,0,0,100,0,10000,10000,0,0,5,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002): emote shout (11 s)'),
(481980109,9,4,0,0,0,100,0,0,0,0,0,1,5,0,0,0,0,0,7,0,0,0,0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002): say 9868 (11 s)'),
(481980109,9,5,0,0,0,100,0,0,0,0,0,118,0,0,0,0,0,0,14,30040150,179881,0,0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002): head drops into place (11 s)'),
(481980109,9,6,0,0,0,100,0,5000,5000,0,0,11,22888,2,0,0,0,0,1,0,0,0,0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002): Rallying Cry of the Dragonslayer (16 s)');
