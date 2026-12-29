-- Classic dungeons: NPC lines that never showed.
-- 1) Shadowfang Keep (Deathstalker Adamant 3849, Sorcerer Ashcrombe 3850) and Blackrock Depths (Grim, Guzzling and Hammered
--    Patron 9545/9547/9554): talk steps in waypoint and movement action lists named the invoker as talk target. Those lists
--    have no invoker, so nobody spoke. They now speak themselves. The gossip lists (with a player invoker) are unchanged.
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001323 AND `source_type`=9 AND `id` IN (1,2,3,5) AND `action_type`=1 AND `target_type`=7;
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=950001325 AND `source_type`=9 AND `id` IN (0,2,5) AND `action_type`=1 AND `target_type`=7;
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid` IN (950001261,950001262,950001263) AND `source_type`=9 AND `id`=1 AND `action_type`=1 AND `target_type`=7;

-- 2) Maraudon, Noxxious Scion 13696 (summoned by the Vylestem Vine trap 178905, spell 21883): emote on arrival, then
--    "attacks!" a second later and pulls everyone in the instance into the fight (cMaNGOS creature_ai_scripts 1369601/02,
--    facts only, credit cMaNGOS).
DELETE FROM `creature_text` WHERE `CreatureID`=13696 AND `GroupID` IN (0,1);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(13696,0,0,'%s emerges from the plant, allowing it to heal.',16,0,100,0,0,0,0,8915,0,'Noxxious Scion - on spawn'),
(13696,1,0,'%s attacks!',16,0,100,0,0,0,0,8916,0,'Noxxious Scion - 1 s after spawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13696 AND `source_type`=0 AND `id` IN (1,2,3,4);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13696,0,1,0,54,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Noxxious Scion - On Just Summoned - Say Line 0 (emote)'),
(13696,0,2,0,54,0,100,0,0,0,0,0,0,67,1,1000,1000,0,0,0,1,0,0,0,0,0,0,0,'Noxxious Scion - On Just Summoned - Create Timed Event 1 (1 s)'),
(13696,0,3,4,59,0,100,0,1,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Noxxious Scion - On Timed Event 1 - Say Line 1 (emote)'),
(13696,0,4,0,61,0,100,0,0,0,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Noxxious Scion - Linked - Set In Combat With Zone');

-- 3) Uldaman, Lore Keeper of Norgannon 7172: "Your discs are now ready!" (BroadcastText 3743, yell). r2: the yell comes on the
--    hand-in of The Platinum Discs (2278) as VMaNGOS has it (quest_end_scripts, world 2026_12_28_31 of the quest thread), not
--    on a gossip choice (cMaNGOS dbscripts_on_gossip 575), so it is said once. This file only takes out the gossip trigger.
DELETE FROM `smart_scripts` WHERE `entryorguid`=7172 AND `source_type`=0 AND `id`=2 AND `event_type`=62;
