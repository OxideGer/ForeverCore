-- Pay-money quest objectives as on WoW Forever live.
-- The VMaNGOS quest port kept each quest's item and kill objectives but dropped the money one (VMaNGOS RewOrReqMoney < 0),
-- so these quests could be handed in without paying. EG Link (CC BY 4.0) live quest data has a money objective for each,
-- with these objective ids and amounts. The money is taken on turn-in (Player::RewardQuest, QUEST_OBJECTIVE_MONEY).
-- 5530/5532 are live "<NYI>" quests with no giver; their rows are added only so the data matches live.
DELETE FROM `quest_objectives` WHERE `ID` IN (390870,390880,390883,390877,390916,390913,390899,390892,390898,390903,390905,390907,390874,390919);
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(390870,2945,8,5,-1,0,300,0,0,0,0,0,1,'',0), -- Grime-Encrusted Ring: 3s (storage 1)
(390880,2948,8,7,-1,0,3000,0,0,0,0,0,1,'',0), -- Gnome Improvement: 30s (storage 3)
(390883,2950,8,7,-1,0,3000,0,0,0,0,0,1,'',0), -- Nogg's Ring Redo: 30s (storage 3)
(390877,2951,8,5,-1,0,300,0,0,0,0,0,1,'',0), -- The Sparklematic 5200!: 3s (storage 1)
(390916,4601,8,5,-1,0,300,0,0,0,0,0,1,'',0), -- The Sparklematic 5200!: 3s (storage 1)
(390913,4602,8,5,-1,0,300,0,0,0,0,0,1,'',0), -- The Sparklematic 5200!: 3s (storage 1)
(390899,5063,8,8,-1,0,500000,0,0,0,0,0,1,'',0), -- Cap of the Scarlet Savant: 50g (storage 4)
(390892,5067,8,8,-1,0,500000,0,0,0,0,0,1,'',0), -- Leggings of Arcana: 50g (storage 4)
(390898,5068,8,8,-1,0,500000,0,0,0,0,0,1,'',0), -- Breastplate of Bloodthirst: 50g (storage 4)
(390903,5530,8,5,-1,0,450000,0,0,0,0,0,1,'',0), -- <NYI> <TXT> Necklace of the Dawn: 45g (storage 2)
(390905,5532,8,5,-1,0,200000,0,0,0,0,0,1,'',0), -- <NYI> <TXT> Ring of the Dawn: 20g (storage 2)
(390907,5538,8,5,-1,0,150000,0,0,0,0,0,1,'',0), -- Mold Rhymes With...: 15g (storage 1)
(390874,8763,8,5,-1,0,50000,0,0,0,0,0,1,'',0), -- The Hero of the Day: 5g (storage 1)
(390919,8799,8,5,-1,0,50000,0,0,0,0,0,1,'',0); -- The Hero of the Day: 5g (storage 1)
