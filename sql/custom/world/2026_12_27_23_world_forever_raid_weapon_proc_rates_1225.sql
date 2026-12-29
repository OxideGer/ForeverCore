-- Two raid weapons' chance-on-hit rates from the newer live count (wowsims/forever, MIT, docs/evidence EV-0293, builds 71346 and
-- 71427): Secare'alas, Edge of Shattering Skies 278461 2.9 a minute (3,331 procs on 42,863 hits, 20 wearers; was 3.1 from the
-- earlier count in 2026_12_12_80), Hexcalibur 278661 2.1 a minute (6,890 procs on 60,074 hits, 38 wearers; was 1.95).
-- Safe to run again. Undo: the same rows with 3.1 and 1.95.
INSERT INTO `item_template_addon` (`Id`,`SpellPPMChance`) VALUES
(278461,2.9),
(278661,2.1)
ON DUPLICATE KEY UPDATE `SpellPPMChance` = VALUES(`SpellPPMChance`);
