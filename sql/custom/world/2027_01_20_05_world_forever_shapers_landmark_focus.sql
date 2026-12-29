-- 95925 Mapping the Way Forward: the Drawing Kit (1289422) needs spell focus 2291 within 30 yards, and the quest script
-- gives a landmark's credit from its kill credit marker within 30 yards. 2026_12_28_32 put three of the five foci far from
-- their markers (the Achromatic Crystal focus 439 yards away, the Western Gates focus 560, the Stone Watcher focus 306), so
-- the kit failed there with "requires spell focus", and the focus named "Unearthed Stone Watcher" stands at the Regrowth
-- Vestibule marker. Each focus now stands on its own landmark's marker (2026_11_25_82 spawns).
UPDATE `gameobject` SET `position_x`=-5800.53, `position_y`=-1285.61, `position_z`=11.525 WHERE `guid`=838031101 AND `id`=8380311; -- The Achromatic Crystal (marker 263277)
UPDATE `gameobject` SET `position_x`=-5681.4, `position_y`=-722.472, `position_z`=26.976 WHERE `guid`=838031102 AND `id`=8380311; -- The Western Gates (marker 263461)
UPDATE `gameobject` SET `position_x`=-5723.02, `position_y`=-899.578, `position_z`=19.906 WHERE `guid`=838031103 AND `id`=8380311; -- The Unearthed Stone Watcher (marker 263462)
-- 838031104 stays at the Regrowth Vestibule marker (263460), where it already is.
