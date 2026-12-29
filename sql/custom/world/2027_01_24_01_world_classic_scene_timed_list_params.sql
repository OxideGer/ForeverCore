-- The timed action lists of 2026_12_27_83 (An Earnest Proposition scene: Mokvar 230317 and Deliana 230319 hand-in events
-- 100-116 and 120, Spectral Stalker 16093 event 2) and 2026_12_27_85 (Servant of the Hand 15080 event 100, the Heart of Hakkar
-- ritual) were written with action_param2 0 and action_param3 2. For action 80 param2 is the timer type (0 out of combat,
-- 1 in combat, 2 always) and param3 is allowOverride (0 or 1), so the core skipped all 38 events at start-up ("valid values are
-- 0 or 1, skipped") and the scenes never played. Here the 2 goes to the timer type (always, as the scenes have fights in them)
-- and allowOverride is 0. Only rows still in the old form change. Safe to run again.
UPDATE `smart_scripts` SET `action_param2`=2, `action_param3`=0
WHERE `source_type`=0 AND `action_type`=80 AND `action_param2`=0 AND `action_param3`=2
  AND ((`entryorguid` IN (230317,230319) AND `id` IN (100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,120))
    OR (`entryorguid`=16093 AND `id`=2)
    OR (`entryorguid`=15080 AND `id`=100));
