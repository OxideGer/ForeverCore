-- Stratholme: Baron Rivendare raises his six skeletons again.
-- His SmartAI cast Raise Dead 17473 every 15 s, but in this client 17473 is only the periodic aura (it triggers 17471, the Death
-- Pact visual): the six summon spells 17475-17480 (Mindless Skeleton 11197 each) were never cast, so no skeleton came. Live kills
-- show about 23 dead Mindless Skeletons a Baron kill (EG Link, CC BY 4.0). Each Raise Dead now also casts the six summons, as
-- VMaNGOS 52896ed and TrinityCore's boss_baron_rivendare do, with his emote (text group 0).
UPDATE `smart_scripts` SET `link`=12 WHERE `source_type`=0 AND `entryorguid`=10440 AND `id`=9 AND `action_param1`=17473;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=10440 AND `id` BETWEEN 12 AND 18;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(10440,0,12,13,61,0,100,0,0,0,0,0,11,17475,2,1,'Baron Rivendare - Raise Dead: summon Mindless Skeleton 1'),
(10440,0,13,14,61,0,100,0,0,0,0,0,11,17476,2,1,'Baron Rivendare - Raise Dead: summon Mindless Skeleton 2'),
(10440,0,14,15,61,0,100,0,0,0,0,0,11,17477,2,1,'Baron Rivendare - Raise Dead: summon Mindless Skeleton 3'),
(10440,0,15,16,61,0,100,0,0,0,0,0,11,17478,2,1,'Baron Rivendare - Raise Dead: summon Mindless Skeleton 4'),
(10440,0,16,17,61,0,100,0,0,0,0,0,11,17479,2,1,'Baron Rivendare - Raise Dead: summon Mindless Skeleton 5'),
(10440,0,17,18,61,0,100,0,0,0,0,0,11,17480,2,1,'Baron Rivendare - Raise Dead: summon Mindless Skeleton 6'),
(10440,0,18,0,61,0,100,0,0,0,0,0,1,0,0,1,'Baron Rivendare - Raise Dead: emote');
