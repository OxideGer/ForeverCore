-- Joseph Redpath's Monument (176145, Western Plaguelands) summons the ghost of Joseph Redpath (10936), who whispers "Save me...".
-- The summon was a timed despawn with a 0 ms timer, so the ghost was removed on its first update and the line never had a speaker.
-- 12 s as in cMaNGOS classic-db dbscripts_on_go_template_use 176145 (GPL-3, facts only, with credit).
UPDATE `smart_scripts` SET `action_param3` = 12000 WHERE `entryorguid` = 176145 AND `source_type` = 1 AND `id` = 0 AND `action_type` = 12 AND `action_param1` = 10936;
