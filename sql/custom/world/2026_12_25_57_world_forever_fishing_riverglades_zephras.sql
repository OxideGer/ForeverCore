-- WoW Forever: fishing in the Riverglades (16591) and on Zephras Isle (16593) catches what live catches there.
-- Riverglades had no fishing loot at all, so every cast fell back to the default low-level table. Zephras Isle was a copy of Durotar, three
-- quarters Raw Slitherskin Mackerel, a sea fish live never gave there in 164 catches. Shares are live catches (160 in the Riverglades, schools
-- included since we have no school spawns there; 164 on Zephras Isle): Data from Efficient Games (https://efficient.games), licensed under
-- CC BY 4.0, builds 70959 to 71542. Safe to run again.
DELETE FROM `fishing_loot_template` WHERE `Entry` IN (16591,16593);
INSERT INTO `fishing_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(16591,0,21153,31,0,1,1,1,1,'Riverglades: Raw Greater Sagefish, live 50 of 160'),
(16591,0,6362,27.5,0,1,1,1,1,'Riverglades: Raw Rockscale Cod, live 44 of 160'),
(16591,0,6358,12.5,0,1,1,1,1,'Riverglades: Oily Blackmouth, live 20 of 160'),
(16591,0,6359,11.5,0,1,1,1,1,'Riverglades: Firefin Snapper, live 18 of 160'),
(16591,0,4603,8,0,1,1,1,1,'Riverglades: Raw Spotted Yellowtail, live 13 of 160'),
(16591,0,13422,3.75,0,1,1,1,3,'Riverglades: Stonescale Eel, live 6 of 160'),
(16591,0,21150,2,0,1,1,1,1,'Riverglades: Iron Bound Trunk, live 3 of 160'),
(16591,0,21151,1.25,0,1,1,1,2,'Riverglades: Rumsey Rum Black Label, live 2 of 160'),
(16591,0,21228,1.25,0,1,1,1,1,'Riverglades: Mithril Bound Trunk, live 2 of 160'),
(16591,0,3820,0.625,0,1,1,1,1,'Riverglades: Stranglekelp, live 1 of 160'),
(16591,0,8365,0.625,0,1,1,1,1,'Riverglades: Raw Mithril Head Trout, live 1 of 160'),
(16593,0,6291,56,0,1,1,1,1,'Zephras Isle: Raw Brilliant Smallfish, live 92 of 164'),
(16593,0,6289,40.5,0,1,1,1,1,'Zephras Isle: Raw Longjaw Mud Snapper, live 66 of 164'),
(16593,0,2455,1.2,0,1,1,1,1,'Zephras Isle: Minor Mana Potion, live 2 of 164'),
(16593,0,118,0.5,0,1,1,1,1,'Zephras Isle: Minor Healing Potion, as Mulgore and Elwynn Forest'),
(16593,0,6292,0.9,0,1,1,1,1,'Zephras Isle: 10 Pound Mud Snapper, live 1 of 164'),
(16593,0,6294,0.9,0,1,1,1,1,'Zephras Isle: 12 Pound Mud Snapper, live 1 of 164');
