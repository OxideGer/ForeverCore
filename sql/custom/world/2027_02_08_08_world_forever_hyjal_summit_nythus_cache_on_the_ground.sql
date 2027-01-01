-- Hyjal Summit (raid 2981): the Dreambound Cache (651024) of Nythus the Dreambound (250078) appeared where he stood. That is inside the dragon until
-- he leaves, and he stands over the edge of the platform, so the chest hung in the air (player report, 31 Dec 2026).
-- It now stands on the ground between him and the Portal to the Dream. The place is INFERRED; the ground height was measured with players there.
-- Safe to run again.
UPDATE `smart_scripts` SET `target_type` = 8, `target_x` = -5048, `target_y` = 5045, `target_z` = 1041.7, `target_o` = 4.71
WHERE `entryorguid` = 250078 AND `source_type` = 0 AND `id` IN (30, 31) AND `action_type` = 50 AND `action_param1` = 651024;
