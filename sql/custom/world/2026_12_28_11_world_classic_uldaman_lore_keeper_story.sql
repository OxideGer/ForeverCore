-- Uldaman, Lore Keeper of Norgannon 7172 (The Platinum Discs, 2278): opens the Earthen story (menu 562) as in vanilla,
-- instead of going straight to "I will access the discs now." (menu 576). The menus 562 -> 561 -> 563 ... 575 -> 576 were all
-- in the database already; only the first menu was wrong (cMaNGOS creature_template GossipMenuId 562; facts only, credit cMaNGOS).
-- The story shows the trogg hologram at "What happens when the Earthen destabilize?" (menu 569) and the dwarf hologram at
-- "You mentioned two results..." (menu 571) (cMaNGOS dbscripts_on_gossip 569/571: reset one, activate the other).
-- The "discs are ready" yell is on the quest hand-in (see 2026_12_28_10, r2), not on a menu.
UPDATE `creature_template_gossip` SET `MenuID`=562 WHERE `CreatureID`=7172 AND `MenuID`=576;

DELETE FROM `smart_scripts` WHERE `entryorguid`=7172 AND `source_type`=0 AND `id` IN (3,4,5,6);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7172,0,3,0,62,0,100,0,569,0,0,0,0,32,0,0,0,0,0,0,14,30033240,170353,0,0,0,0,0,'Lore Keeper of Norgannon - On Gossip Option 0 Selected (menu 569) - Reset Dwarf Hologram'),
(7172,0,4,0,62,0,100,0,569,0,0,0,0,9,0,0,0,0,0,0,14,30033253,142488,0,0,0,0,0,'Lore Keeper of Norgannon - On Gossip Option 0 Selected (menu 569) - Activate Trogg Hologram'),
(7172,0,5,0,62,0,100,0,571,0,0,0,0,32,0,0,0,0,0,0,14,30033253,142488,0,0,0,0,0,'Lore Keeper of Norgannon - On Gossip Option 0 Selected (menu 571) - Reset Trogg Hologram'),
(7172,0,6,0,62,0,100,0,571,0,0,0,0,9,0,0,0,0,0,0,14,30033240,170353,0,0,0,0,0,'Lore Keeper of Norgannon - On Gossip Option 0 Selected (menu 571) - Activate Dwarf Hologram');
