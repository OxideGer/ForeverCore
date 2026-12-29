-- WoW Forever raid weapons: newer counts of three chance-on-hit rates, replacing those of 2026_12_12_80. Measured from live raid logs of
-- 9 to 16 December (builds 71346 and 71427) by wowsims/forever (MIT, https://github.com/wowsims/forever), docs/evidence EV-0293 at 81ff9b7:
--  Yjn'raathma, Sword of the Still Wind 278224: 5,940 procs on 68,868 hits, 1.99 [1.93, 2.05] a minute (was 2.05)
--  Secare'alas, Edge of Shattering Skies 278461: 3,331 procs on 42,863 hits, 2.91 [2.82, 3.01] (was 3.1)
--  Hexcalibur 278661: 6,890 procs on 60,074 hits, 2.09 [2.02, 2.17] (was 1.95)
-- Safe to run again.
INSERT INTO `item_template_addon` (`Id`,`SpellPPMChance`) VALUES
(278224,2),
(278461,2.9),
(278661,2.1)
ON DUPLICATE KEY UPDATE `SpellPPMChance` = VALUES(`SpellPPMChance`);
