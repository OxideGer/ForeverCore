-- Corrupting Tears 92847 asks for 3 Imbued Tears 254840, "see if Warug will part with some of his crystals". Public Forever
-- data has Warug 5398 selling them for 5 Carved Centaur Totems (ItemExtendedCost 10807 = 5 x 254432, in the client data); our
-- Warug sells nothing, so nobody could finish the quest. He becomes a vendor too (the core adds "Let me browse your goods."
-- next to his quests) with that one item. The totems drop from the Kolkar while Carved Centaur Totems 93224/93225 is taken.
-- Safe to run again.
UPDATE `creature_template` SET `npcflag`=`npcflag`|128 WHERE `entry`=5398;
DELETE FROM `npc_vendor` WHERE `entry`=5398 AND `item`=254840;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(5398,0,254840,0,0,10807,1,NULL,0,0,0);
