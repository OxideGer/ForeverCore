-- WoW Forever: Craftsman's Writs pay what live pays.
-- Blizzard's hotfix of 8 December raised writ pay to "up to" 1 gold (Journeyman), 2 gold 50 silver (Expert) and 6 gold (Artisan). We had the
-- new reputation but still the old Coin Pouch money. Lower ends are inferred from amounts players report on Wowhead's WoW Forever item pages
-- since then: 83 to 97 silver, 1 gold 87 to 2 gold 26, 5 gold 8 to 6 gold. Safe to run again.
INSERT INTO `item_template_addon` (`Id`,`MinMoneyLoot`,`MaxMoneyLoot`) VALUES
(284584,8000,10000),
(284585,18500,25000),
(284586,50000,60000)
ON DUPLICATE KEY UPDATE `MinMoneyLoot`=VALUES(`MinMoneyLoot`),`MaxMoneyLoot`=VALUES(`MaxMoneyLoot`);
