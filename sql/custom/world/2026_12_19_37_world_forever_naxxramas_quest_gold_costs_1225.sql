-- Pay-money objectives on the Naxxramas Argent Dawn crafting quests and the Bonescythe (rogue tier 3) quests.
-- VMaNGOS and cMaNGOS both have these gold costs (RewOrReqMoney < 0); the quest port dropped them, as with 2026_12_19_35.
-- Wowhead WoW Forever shows "Required money" 200 gold on 9234 Icebane Gauntlets and 100 gold on 9078 Bonescythe Legplates
-- (read 2026-12-25), the same as both. Live data has no turn-in of these yet, so the objective ids are ours
-- (90000000 + quest * 10 + 9, free, like the port's item objective ids). The money is taken on turn-in.
-- Safe to run again.
DELETE FROM `quest_objectives` WHERE `ID` IN (90090789,90090799,90090809,90090819,90090839,90090849,90092329,90092349,90092359,90092369,90092379,90092389,90092399,90092409,90092419,90092429,90092439,90092449,90092459,90092469);
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(90090789,9078,8,8,-1,0,1000000,0,0,0,0,0,1,'',0), -- Bonescythe Legplates: 100g
(90090799,9079,8,8,-1,0,750000,0,0,0,0,0,1,'',0), -- Bonescythe Helmet: 75g
(90090809,9080,8,8,-1,0,500000,0,0,0,0,0,1,'',0), -- Bonescythe Pauldrons: 50g
(90090819,9081,8,8,-1,0,250000,0,0,0,0,0,1,'',0), -- Bonescythe Sabatons: 25g
(90090839,9083,8,8,-1,0,150000,0,0,0,0,0,1,'',0), -- Bonescythe Waistguard: 15g
(90090849,9084,8,8,-1,0,100000,0,0,0,0,0,1,'',0), -- Bonescythe Bracers: 10g
(90092329,9232,8,7,-1,0,300000,0,0,0,0,0,1,'',0), -- The Only Song I Know...: 30g
(90092349,9234,8,8,-1,0,2000000,0,0,0,0,0,1,'',0), -- Icebane Gauntlets: 200g
(90092359,9235,8,8,-1,0,2000000,0,0,0,0,0,1,'',0), -- Icebane Bracers: 200g
(90092369,9236,8,8,-1,0,3000000,0,0,0,0,0,1,'',0), -- Icebane Breastplate: 300g
(90092379,9237,8,8,-1,0,2000000,0,0,0,0,0,1,'',0), -- Glacial Cloak: 200g
(90092389,9238,8,8,-1,0,2000000,0,0,0,0,0,1,'',0), -- Glacial Wrists: 200g
(90092399,9239,8,8,-1,0,2000000,0,0,0,0,0,1,'',0), -- Glacial Gloves: 200g
(90092409,9240,8,8,-1,0,3000000,0,0,0,0,0,1,'',0), -- Glacial Vest: 300g
(90092419,9241,8,8,-1,0,2000000,0,0,0,0,0,1,'',0), -- Polar Bracers: 200g
(90092429,9242,8,8,-1,0,2000000,0,0,0,0,0,1,'',0), -- Polar Gloves: 200g
(90092439,9243,8,8,-1,0,3000000,0,0,0,0,0,1,'',0), -- Polar Tunic: 300g
(90092449,9244,8,8,-1,0,2000000,0,0,0,0,0,1,'',0), -- Icy Scale Bracers: 200g
(90092459,9245,8,8,-1,0,2000000,0,0,0,0,0,1,'',0), -- Icy Scale Gauntlets: 200g
(90092469,9246,8,8,-1,0,3000000,0,0,0,0,0,1,'',0); -- Icy Scale Breastplate: 300g
