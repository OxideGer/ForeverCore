-- Two escort quests could not be completed. Safe to run again.
-- 2026_12_31_90 added a "stand still" step at the last stop before the end of two paths. From then on those paths never ended, and the end
-- of the path is what completes the quest. The last point is the same spot, so nothing looks different without that step.
-- The Defias Brotherhood (155): The Defias Traitor.
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid`=950001111 AND `id`=0 AND `action_type`=89;
-- In Dreams (5944): Highlord Taelan Fordring. His walk also has to be started for the player who took the quest (target 7), not for
-- himself (target 1), or nobody gets the credit when it ends.
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid`=950001319 AND `id`=1 AND `action_type`=89;
UPDATE `smart_scripts` SET `target_type`=7 WHERE `source_type`=9 AND `entryorguid`=950000253 AND `id`=0 AND `action_type`=53 AND `action_param4`=5944;
