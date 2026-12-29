-- Classic 1.60 (Forever): Mister Graphed (263384, Agent of the Black Market) sells Black Lotus, Arcane Crystals and twelve other rare materials
-- without a limit. Ours asked the item's ordinary price (Black Lotus 40 silver, Arcane Crystal 80 silver), so anybody could buy them there and
-- resell them. On live they cost 50, 20 or 5 gold each: the client's money-only extended costs 11531, 11530 and 11529.
-- Prices: the live realm's vendor prices, two separate checks with the same list. Safe to run again.

UPDATE `npc_vendor` SET `ExtendedCost`=11531 WHERE `entry`=263384 AND `type`=1 AND `ExtendedCost`=0 AND `item` IN (12363,13468,248819,248820,248822,249274,249426,249429);
UPDATE `npc_vendor` SET `ExtendedCost`=11530 WHERE `entry`=263384 AND `type`=1 AND `ExtendedCost`=0 AND `item` IN (249424,249425,249428);
UPDATE `npc_vendor` SET `ExtendedCost`=11529 WHERE `entry`=263384 AND `type`=1 AND `ExtendedCost`=0 AND `item` IN (249391,249399,249427);
