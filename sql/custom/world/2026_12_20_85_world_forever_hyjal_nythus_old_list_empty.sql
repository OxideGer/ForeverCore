-- Hyjal Summit, Nythus the Dreambound: his loot is the Dreambound Cache 651024 (2026_12_19_88), and his old list 48181815 is
-- empty there. 2026_12_20_84 runs later in name order and put Warplate of Burden 278452 back on 48181815; the chest already has
-- it. This empties the old list again. Safe to run again.
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181815;
