-- Town guards that VMaNGOS marks as guards (flags_extra GUARD) but ours did not: without the flag they never get the guard
-- behaviour (see stealthed players who attack them, "zone under attack" warning when killed, the Scourge Invasion guard checks)
-- and a guard with no script runs as a plain creature. Safe to run again.
UPDATE `creature_template` SET `flags_extra` = `flags_extra` | 0x8000 WHERE `entry` IN
(853,866,1064,1434,1642,2386,3501,4979,6086,6087,6766,7489,7730,7865,7939,7975,8055,8096,8147,8155,9525,10036,10037,10038,
10696,11822,12160,14730,15961,16378);
