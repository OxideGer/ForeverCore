-- Tier 0.5 "An Earnest Proposition" turn-in scene, on the live Mokvar 230317 (Orgrimmar) and Deliana 230319 (Ironforge).
-- VMaNGOS 1.12 quest_end_scripts 8913 / 8905 + success scripts (generic_scripts 8913 / 8905) + Spectral Stalker 16093 scripts
-- 1609301-1609306. On the hand-in three Spectral Stalkers appear (unattackable for 5 s), one shouts at the NPC, they attack;
-- the NPC fights them, and once back at her/his spot tells the player the story (3 lines) and offers quests again.
-- Before: only the classic twins 16012/16013 (no spawns) had part of it; 230319 got a copy of the summons (dqdeliana-1225)
-- with stalkers that never moved, no success lines and the quest-giver flag never put back. 230317 had nothing.
-- Deliana's stalkers 1 and 3 go for the player in VMaNGOS: here they take the closest player (the one at the hand-in).
-- Hand-ins: every An Earnest Proposition copy each NPC takes (classic 8905-8920, live copies 84147-84162, 97411, 97447).
-- Spectral Stalker text groups as 2026_12_26_43 (0 = Deliana 11879, 1 = Mokvar 11893), so its lists on the classic twins stay right.
-- If the stalkers never fight, the flag comes back after 60 s anyway (VMaNGOS map event time limit). Re-runnable.
DELETE FROM `creature_text` WHERE `CreatureID` IN (230317,230319,16093);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(230317,0,0,'Begone foul creatures!  Go back to the void your master shaped you from!',12,0,100,0,0,0,0,11895,0,'Mokvar - An Earnest Proposition (VMaNGOS)'),
(230317,1,0,'It was not my intention to get you involved in this, $n.  I\'ve spent every waking hour looking over my shoulder ever since I helped an old friend in a daring raid on Blackrock Spire.',12,0,100,0,0,0,0,11896,0,'Mokvar - An Earnest Proposition (VMaNGOS)'),
(230317,2,0,'Trying to find out more about these creatures hasn\'t been easy.  My friend and the person who hired his mercenaries to steal Lord Valthalak\'s spellbook have both been feared dead for a while.',12,0,100,0,0,0,0,11897,0,'Mokvar - An Earnest Proposition (VMaNGOS)'),
(230317,3,0,'One by one, nearly everyone involved in this matter has fallen prey to these spectres.  I\'ll understand if you decide to walk away from this, $n.',12,0,100,0,0,0,0,11898,0,'Mokvar - An Earnest Proposition (VMaNGOS)'),
(230319,0,0,'You\'re never going to stop coming after me, are you?  Fine, but you won\'t take me down without a fight!',12,0,100,0,0,0,0,11881,0,'Deliana - An Earnest Proposition (VMaNGOS)'),
(230319,1,0,'I didn\'t mean to drag you into this, $n.  Ever since we took on a job to steal Lord Valthalak\'s spellbook, everyone involved has wound up dead or missing.',12,0,100,0,0,0,0,11883,0,'Deliana - An Earnest Proposition (VMaNGOS)'),
(230319,2,0,'Trying to find out more about my predicament has been nearly impossible.  The smuggler that hired us has vanished and Anthion Harmon, our mercenary company\'s leader, is dead.',12,0,100,0,0,0,0,11885,0,'Deliana - An Earnest Proposition (VMaNGOS)'),
(230319,3,0,'Come to think about it, most everyone involved is dead.  I\'ll understand if you don\'t want to be involved in any of this, $n.',12,0,100,0,0,0,0,11888,0,'Deliana - An Earnest Proposition (VMaNGOS)'),
(16093,0,0,'Your fate is sealed, Deliana!  You will pay for your trespasses against Lord Valthalak!',12,0,100,0,0,0,0,11879,0,'Spectral Stalker - An Earnest Proposition, Deliana'),
(16093,1,0,'Your fate is sealed, Mokvar!  You will pay for your trespasses against Lord Valthalak!',12,0,100,0,0,0,0,11893,0,'Spectral Stalker - An Earnest Proposition, Mokvar');

-- the NPCs: hand-in -> scene list; back home during the scene -> success list; ids 100+ (below 100 = their own rows)
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (230317,230319) AND `source_type` = 0 AND `id` BETWEEN 100 AND 199;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (23031700,23031701,23031900,23031901,1609300) AND `source_type` = 9;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 16093 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(230317,0,100,0,20,0,100,0,8913,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 8913 rewarded - An Earnest Proposition scene'),
(230317,0,101,0,20,0,100,0,8914,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 8914 rewarded - An Earnest Proposition scene'),
(230317,0,102,0,20,0,100,0,8915,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 8915 rewarded - An Earnest Proposition scene'),
(230317,0,103,0,20,0,100,0,8916,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 8916 rewarded - An Earnest Proposition scene'),
(230317,0,104,0,20,0,100,0,8917,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 8917 rewarded - An Earnest Proposition scene'),
(230317,0,105,0,20,0,100,0,8918,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 8918 rewarded - An Earnest Proposition scene'),
(230317,0,106,0,20,0,100,0,8919,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 8919 rewarded - An Earnest Proposition scene'),
(230317,0,107,0,20,0,100,0,8920,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 8920 rewarded - An Earnest Proposition scene'),
(230317,0,108,0,20,0,100,0,84155,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 84155 rewarded - An Earnest Proposition scene'),
(230317,0,109,0,20,0,100,0,84156,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 84156 rewarded - An Earnest Proposition scene'),
(230317,0,110,0,20,0,100,0,84157,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 84157 rewarded - An Earnest Proposition scene'),
(230317,0,111,0,20,0,100,0,84158,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 84158 rewarded - An Earnest Proposition scene'),
(230317,0,112,0,20,0,100,0,84159,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 84159 rewarded - An Earnest Proposition scene'),
(230317,0,113,0,20,0,100,0,84160,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 84160 rewarded - An Earnest Proposition scene'),
(230317,0,114,0,20,0,100,0,84161,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 84161 rewarded - An Earnest Proposition scene'),
(230317,0,115,0,20,0,100,0,84162,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 84162 rewarded - An Earnest Proposition scene'),
(230317,0,116,0,20,0,100,0,97411,0,0,0,80,23031700,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - On quest 97411 rewarded - An Earnest Proposition scene'),
(230317,0,120,0,21,2,100,0,0,0,0,0,80,23031701,0,2,0,0,1,0,0,0,0,0,0,0,'Mokvar - Back home during the scene (phase 2) - Success lines'),
(23031700,9,0,0,0,0,100,0,0,0,0,0,64,1,0,0,0,0,7,0,0,0,0,0,0,0,'Mokvar - An Earnest Proposition: remember the player'),
(23031700,9,1,0,0,0,100,0,0,0,0,0,83,3,0,0,0,0,1,0,0,0,0,0,0,0,'Mokvar - An Earnest Proposition: no gossip/quests during the scene'),
(23031700,9,2,0,0,0,100,0,0,0,0,0,22,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mokvar - An Earnest Proposition: phase 2'),
(23031700,9,3,0,0,0,100,0,1000,1000,0,0,12,16093,1,30000,2,0,8,0,0,0,1922.11,-4171.18,40.906,3,'Mokvar - An Earnest Proposition: Spectral Stalker 1'),
(23031700,9,4,0,0,0,100,0,0,0,0,0,12,16093,1,30000,3,0,8,0,0,0,1920.51,-4166.52,40.908,4,'Mokvar - An Earnest Proposition: Spectral Stalker 2'),
(23031700,9,5,0,0,0,100,0,0,0,0,0,12,16093,1,30000,4,0,8,0,0,0,1914.23,-4165.22,40.929,5,'Mokvar - An Earnest Proposition: Spectral Stalker 3'),
(23031700,9,6,0,0,0,100,0,1000,1000,0,0,1,1,0,0,0,0,12,3,0,0,0,0,0,0,'Mokvar - An Earnest Proposition: Spectral Stalker 2 shouts at him'),
(23031700,9,7,0,0,0,100,0,3000,3000,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mokvar - An Earnest Proposition: his answer'),
(23031700,9,8,0,0,0,100,0,0,0,0,0,5,5,0,0,0,0,1,0,0,0,0,0,0,0,'Mokvar - An Earnest Proposition: emote exclamation'),
(23031700,9,9,0,0,0,100,0,55000,55000,0,0,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mokvar - An Earnest Proposition: 60 s: scene over without a fight'),
(23031700,9,10,0,0,0,100,0,0,0,0,0,82,3,0,0,0,0,1,0,0,0,0,0,0,0,'Mokvar - An Earnest Proposition: gossip/quests back'),
(23031701,9,0,0,0,0,100,0,0,0,0,0,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mokvar - An Earnest Proposition success: phase 0'),
(23031701,9,1,0,0,0,100,0,3000,3000,0,0,1,1,0,0,0,0,12,1,0,0,0,0,0,0,'Mokvar - An Earnest Proposition success: line 1 to the player'),
(23031701,9,2,0,0,0,100,0,5000,5000,0,0,1,2,0,0,0,0,12,1,0,0,0,0,0,0,'Mokvar - An Earnest Proposition success: line 2'),
(23031701,9,3,0,0,0,100,0,5000,5000,0,0,1,3,0,0,0,0,12,1,0,0,0,0,0,0,'Mokvar - An Earnest Proposition success: line 3'),
(23031701,9,4,0,0,0,100,0,2000,2000,0,0,82,3,0,0,0,0,1,0,0,0,0,0,0,0,'Mokvar - An Earnest Proposition success: gossip/quests back'),
(230319,0,100,0,20,0,100,0,8905,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 8905 rewarded - An Earnest Proposition scene'),
(230319,0,101,0,20,0,100,0,8906,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 8906 rewarded - An Earnest Proposition scene'),
(230319,0,102,0,20,0,100,0,8907,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 8907 rewarded - An Earnest Proposition scene'),
(230319,0,103,0,20,0,100,0,8908,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 8908 rewarded - An Earnest Proposition scene'),
(230319,0,104,0,20,0,100,0,8909,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 8909 rewarded - An Earnest Proposition scene'),
(230319,0,105,0,20,0,100,0,8910,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 8910 rewarded - An Earnest Proposition scene'),
(230319,0,106,0,20,0,100,0,8911,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 8911 rewarded - An Earnest Proposition scene'),
(230319,0,107,0,20,0,100,0,8912,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 8912 rewarded - An Earnest Proposition scene'),
(230319,0,108,0,20,0,100,0,84147,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 84147 rewarded - An Earnest Proposition scene'),
(230319,0,109,0,20,0,100,0,84148,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 84148 rewarded - An Earnest Proposition scene'),
(230319,0,110,0,20,0,100,0,84149,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 84149 rewarded - An Earnest Proposition scene'),
(230319,0,111,0,20,0,100,0,84150,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 84150 rewarded - An Earnest Proposition scene'),
(230319,0,112,0,20,0,100,0,84151,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 84151 rewarded - An Earnest Proposition scene'),
(230319,0,113,0,20,0,100,0,84152,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 84152 rewarded - An Earnest Proposition scene'),
(230319,0,114,0,20,0,100,0,84153,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 84153 rewarded - An Earnest Proposition scene'),
(230319,0,115,0,20,0,100,0,84154,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 84154 rewarded - An Earnest Proposition scene'),
(230319,0,116,0,20,0,100,0,97447,0,0,0,80,23031900,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - On quest 97447 rewarded - An Earnest Proposition scene'),
(230319,0,120,0,21,2,100,0,0,0,0,0,80,23031901,0,2,0,0,1,0,0,0,0,0,0,0,'Deliana - Back home during the scene (phase 2) - Success lines'),
(23031900,9,0,0,0,0,100,0,0,0,0,0,64,1,0,0,0,0,7,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition: remember the player'),
(23031900,9,1,0,0,0,100,0,0,0,0,0,83,3,0,0,0,0,1,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition: no gossip/quests during the scene'),
(23031900,9,2,0,0,0,100,0,0,0,0,0,22,2,0,0,0,0,1,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition: phase 2'),
(23031900,9,3,0,0,0,100,0,1000,1000,0,0,12,16093,1,30000,2,0,8,0,0,0,-4841.36,-1058.11,502.188,3,'Deliana - An Earnest Proposition: Spectral Stalker 1'),
(23031900,9,4,0,0,0,100,0,0,0,0,0,12,16093,1,30000,3,0,8,0,0,0,-4842.94,-1050.33,502.187,4,'Deliana - An Earnest Proposition: Spectral Stalker 2'),
(23031900,9,5,0,0,0,100,0,0,0,0,0,12,16093,1,30000,4,0,8,0,0,0,-4849.59,-1050.99,502.19,5,'Deliana - An Earnest Proposition: Spectral Stalker 3'),
(23031900,9,6,0,0,0,100,0,1000,1000,0,0,5,27,0,0,0,0,1,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition: emote unarmed combat'),
(23031900,9,7,0,0,0,100,0,0,0,0,0,1,0,0,0,0,0,12,3,0,0,0,0,0,0,'Deliana - An Earnest Proposition: Spectral Stalker 2 shouts at her'),
(23031900,9,8,0,0,0,100,0,3000,3000,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition: her answer'),
(23031900,9,9,0,0,0,100,0,2000,2000,0,0,5,30,0,0,0,0,1,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition: emote'),
(23031900,9,10,0,0,0,100,0,1000,1000,0,0,45,1,1,0,0,0,12,2,0,0,0,0,0,0,'Deliana - An Earnest Proposition: Spectral Stalker 1 goes for the player'),
(23031900,9,11,0,0,0,100,0,0,0,0,0,45,1,1,0,0,0,12,4,0,0,0,0,0,0,'Deliana - An Earnest Proposition: Spectral Stalker 3 goes for the player'),
(23031900,9,12,0,0,0,100,0,52000,52000,0,0,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition: 60 s: scene over without a fight'),
(23031900,9,13,0,0,0,100,0,0,0,0,0,82,3,0,0,0,0,1,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition: gossip/quests back'),
(23031901,9,0,0,0,0,100,0,0,0,0,0,22,0,0,0,0,0,1,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition success: phase 0'),
(23031901,9,1,0,0,0,100,0,3000,3000,0,0,1,1,0,0,0,0,12,1,0,0,0,0,0,0,'Deliana - An Earnest Proposition success: line 1 to the player'),
(23031901,9,2,0,0,0,100,0,5000,5000,0,0,1,2,0,0,0,0,12,1,0,0,0,0,0,0,'Deliana - An Earnest Proposition success: line 2'),
(23031901,9,3,0,0,0,100,0,5000,5000,0,0,1,3,0,0,0,0,12,1,0,0,0,0,0,0,'Deliana - An Earnest Proposition success: line 3'),
(23031901,9,4,0,0,0,100,0,2000,2000,0,0,82,3,0,0,0,0,1,0,0,0,0,0,0,0,'Deliana - An Earnest Proposition success: gossip/quests back'),
(16093,0,0,1,54,0,100,0,0,0,0,0,144,1,0,0,0,0,1,0,0,0,0,0,0,0,'Spectral Stalker - Just summoned - Immune to players'),
(16093,0,1,2,61,0,100,0,0,0,0,0,145,1,0,0,0,0,1,0,0,0,0,0,0,0,'Spectral Stalker - Linked - Immune to creatures'),
(16093,0,2,0,61,0,100,0,0,0,0,0,80,1609300,0,2,0,0,1,0,0,0,0,0,0,0,'Spectral Stalker - Linked - Attack after 5 s'),
(16093,0,3,0,38,0,100,0,1,1,0,0,123,1000,0,0,0,0,21,30,0,0,0,0,0,0,'Spectral Stalker - Data 1 1 (Deliana scene) - Go for the closest player'),
(1609300,9,0,0,0,0,100,0,5000,5000,0,0,144,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spectral Stalker - 5 s - Attackable by players'),
(1609300,9,1,0,0,0,100,0,0,0,0,0,145,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spectral Stalker - Attackable by creatures'),
(1609300,9,2,0,0,0,100,0,1000,1000,0,0,49,0,0,0,0,0,7,0,0,0,0,0,0,0,'Spectral Stalker - 6 s - Attack the NPC that called it');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (230317,230319,16093);
