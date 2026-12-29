-- Darkmaster Gandling, Ras Frostwhisper and Immol'thar carry live quest items for the new level 60 quests "The Path of Frost"
-- (99036/99039/99042: Everfrost Sample 285960 + Gandling's Signet Ring 285962) and "Blood Pact" (99008/99015: Blood of
-- Immol'thar 285949). Source: the live creature cache (EG Link creature_details, CC BY 4.0, builds 70959-71542) lists each item
-- under that boss's quest items. Quest-only drops: nothing drops until a player has one of those quests, which we do not have
-- yet. Chance 100 is INFERRED (one item per quest, from the boss itself, as for the other boss quest items). Safe to run again.
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND (`Entry`,`Item`) IN ((1853,285962),(10508,285960),(11496,285949));
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(1853,0,285962,100,1,1,0,1,1,'The Path of Frost: Gandling''s Signet Ring (live quest item of Gandling; chance INFERRED)'),
(10508,0,285960,100,1,1,0,1,1,'The Path of Frost: Everfrost Sample (live quest item of Ras Frostwhisper; chance INFERRED)'),
(11496,0,285949,100,1,1,0,1,1,'Blood Pact: Blood of Immol''thar (live quest item of Immol''thar; chance INFERRED)');
