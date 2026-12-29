-- Classic dungeon trash: how often six melee abilities come, as on live.
-- Source: EG Link live combat logs (CC BY 4.0, Efficient Games, https://efficient.games), every wowf build to 1.60.1.71619.
-- The repeat timer is INFERRED from live casts per melee hit (melee swings at the creature's attack time), the method that
-- reads 1.04x of our timers on average over 454 classic dungeon casts; only casts more than 3x off, with 20+ live casts,
-- 11+ live kills and 8+ melee hits a kill, are changed. First-cast timers are left alone.
UPDATE `smart_scripts` SET `event_param3`=21000, `event_param4`=35000 WHERE `source_type`=0 AND `entryorguid`=1707 AND `id`=2 AND `action_param1`=3427; -- Defias Captive: Infected Wound (live ~28 s, was 1-9 s)
UPDATE `smart_scripts` SET `event_param3`=20000, `event_param4`=34000 WHERE `source_type`=0 AND `entryorguid`=10317 AND `id`=1 AND `action_param1`=16172; -- Blackhand Elite: Head Crack (live ~27 s, was 4-7 s)
UPDATE `smart_scripts` SET `event_param3`=15000, `event_param4`=25000 WHERE `source_type`=0 AND `entryorguid`=9200 AND `id`=1 AND `action_param1`=15754; -- Spirestone Reaver: Cleave (live ~20 s, was 3-10 s)
UPDATE `smart_scripts` SET `event_param3`=16000, `event_param4`=26000 WHERE `source_type`=0 AND `entryorguid`=9268 AND `id`=2 AND `action_param1`=13446; -- Smolderthorn Berserker: Strike (live ~21 s, was 4-6 s)
UPDATE `smart_scripts` SET `event_param3`=26000, `event_param4`=42000 WHERE `source_type`=0 AND `entryorguid`=10391 AND `id`=2 AND `action_param1`=11976; -- Skeletal Berserker: Strike (live ~34 s, was 6-16.5 s)
UPDATE `smart_scripts` SET `event_param3`=67000, `event_param4`=111000 WHERE `source_type`=0 AND `entryorguid`=10391 AND `id`=4 AND `action_param1`=15496; -- Skeletal Berserker: Cleave (live ~89 s, was 12-16 s)
