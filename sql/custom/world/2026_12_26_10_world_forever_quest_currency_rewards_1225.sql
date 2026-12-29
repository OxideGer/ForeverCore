-- Quest rewards that live pays in currencies and we did not (sweep of EG Link quest rewards up to build 71619).
--  1. Battleground quests (Warsong Gulch, Arathi Basin, Alterac Valley, Darkspear Islands) pay Honor (1792) on live.
--     Ours paid none: their RewardSpell (24960-24966, spell effect 325) does nothing in this core.
--  2. Darkmoon Faire turn-in quests pay Darkmoon Prize Tickets as the currency (515) on live, not the old ticket item 19182.
--     Gelvas Grimegate (14828) sells the prizes for that currency on live, so his shop moves to it too
--     (live list and prices: EG Link vendors 70888/70938; costs are client ItemExtendedCost 11744-11749).
--  3. Shipping Label (98247/98248) pays 50 Merchant's Favor (3402) on live.

-- 1. Honor
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=500 WHERE `ID`=8367 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=10 WHERE `ID`=8368 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=75 WHERE `ID`=8369 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=20 WHERE `ID`=8370 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=500 WHERE `ID`=8371 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=10 WHERE `ID`=8372 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=20 WHERE `ID`=8374 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=75 WHERE `ID`=8375 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=75 WHERE `ID`=8383 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=20 WHERE `ID`=8384 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=500 WHERE `ID`=8385 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=10 WHERE `ID`=8386 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=75 WHERE `ID`=8387 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=500 WHERE `ID`=8388 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=10 WHERE `ID`=8389 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=20 WHERE `ID`=8390 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=8391 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=40 WHERE `ID`=8392 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=8393 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=40 WHERE `ID`=8394 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=50 WHERE `ID`=8395 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=100 WHERE `ID`=8396 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=50 WHERE `ID`=8397 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=100 WHERE `ID`=8398 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=20 WHERE `ID`=8399 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=8400 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=40 WHERE `ID`=8401 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=50 WHERE `ID`=8402 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=100 WHERE `ID`=8403 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=20 WHERE `ID`=8404 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=8405 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=40 WHERE `ID`=8406 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=50 WHERE `ID`=8407 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=100 WHERE `ID`=8408 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=20 WHERE `ID`=8426 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=8427 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=40 WHERE `ID`=8428 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=50 WHERE `ID`=8429 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=100 WHERE `ID`=8430 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=20 WHERE `ID`=8431 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=8432 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=40 WHERE `ID`=8433 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=50 WHERE `ID`=8434 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=100 WHERE `ID`=8435 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=8436 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=40 WHERE `ID`=8437 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=50 WHERE `ID`=8438 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=100 WHERE `ID`=8439 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=8440 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=40 WHERE `ID`=8441 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=50 WHERE `ID`=8442 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=100 WHERE `ID`=8443 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=98887 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=98888 AND `RewardCurrencyID1` IN (0,1792);
UPDATE `quest_template` SET `RewardCurrencyID1`=1792, `RewardCurrencyQty1`=30 WHERE `ID`=98906 AND `RewardCurrencyID1` IN (0,1792);

-- 2. Darkmoon Prize Tickets as currency
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=1 WHERE `ID`=7881 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=4 WHERE `ID`=7882 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=8 WHERE `ID`=7883 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=12 WHERE `ID`=7884 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=7885 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=1 WHERE `ID`=7889 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=4 WHERE `ID`=7890 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=8 WHERE `ID`=7891 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=12 WHERE `ID`=7892 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=7893 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=1 WHERE `ID`=7894 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=4 WHERE `ID`=7895 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=8 WHERE `ID`=7896 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=12 WHERE `ID`=7897 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=7898 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=1 WHERE `ID`=7899 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=4 WHERE `ID`=7900 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=8 WHERE `ID`=7901 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=12 WHERE `ID`=7902 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=7903 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=5 WHERE `ID`=7905 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=5 WHERE `ID`=7926 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=7939 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=7941 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=7942 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=7943 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=8222 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0, `RewardCurrencyID1`=515, `RewardCurrencyQty1`=20 WHERE `ID`=8223 AND `RewardItem1` IN (0,19182) AND `RewardCurrencyID1` IN (0,515);

DELETE FROM `npc_vendor` WHERE `entry`=14828;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(14828,1,19295,0,0,11744,1,NULL,0,0,0),
(14828,2,19298,0,0,11744,1,NULL,0,0,0),
(14828,3,19292,0,0,11745,1,NULL,0,0,0),
(14828,4,19297,0,0,11746,1,NULL,0,0,0),
(14828,5,19296,0,0,11747,1,NULL,0,0,0),
(14828,6,22729,0,0,11747,1,NULL,0,0,0),
(14828,7,19291,0,0,11748,1,NULL,0,0,0),
(14828,8,19293,0,0,11748,1,NULL,0,0,0),
(14828,9,19426,0,0,11749,1,NULL,0,0,0),
(14828,10,19491,0,0,11749,1,NULL,0,0,0);

-- 3. Merchant's Favor
UPDATE `quest_template` SET `RewardCurrencyID1`=3402, `RewardCurrencyQty1`=50 WHERE `ID`=98247 AND `RewardCurrencyID1` IN (0,3402);
UPDATE `quest_template` SET `RewardCurrencyID1`=3402, `RewardCurrencyQty1`=50 WHERE `ID`=98248 AND `RewardCurrencyID1` IN (0,3402);
