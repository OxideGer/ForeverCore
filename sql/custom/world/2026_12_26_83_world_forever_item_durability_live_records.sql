-- Durability of five items whose quality or item level hotfixes 2026_12_25_52 corrects or adds (18610 Keen Machete and four raid items).
-- Same rule as 2026_12_26_61: the value depends on item type, slot, quality and item level only. Safe to run again.
REPLACE INTO `classic_item_durability` (`entry`,`max_durability`) VALUES
(18610,40),
(276786,105),
(278972,70),
(278974,75),
(278987,70);
