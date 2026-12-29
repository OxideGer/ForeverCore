-- An Earnest Proposition: the success lines after the fight never came. The scene list (23031700 / 23031900) ends with a 55 s
-- (Mokvar) or 52 s (Deliana) wait and is still running when the NPC is back home, so event 120 ("back home during the scene",
-- phase 2) asked for its success list (23031701 / 23031901) while the first one ran, and SmartScript::SetTimedActionList
-- refuses a new list then unless allowOverride (action_param3) is 1. With 1 the success list replaces the scene list: what the
-- scene list still had to do (phase 0, gossip and quest flags back) the success list does itself, and the remembered player
-- (stored target 1) is kept, as stored targets are not part of the list. Only rows still in the old form change. Safe to run again.
UPDATE `smart_scripts` SET `action_param3`=1
WHERE `entryorguid` IN (230317,230319) AND `source_type`=0 AND `id`=120 AND `event_type`=21
  AND `action_type`=80 AND `action_param1` IN (23031701,23031901) AND `action_param2`=2 AND `action_param3`=0;
