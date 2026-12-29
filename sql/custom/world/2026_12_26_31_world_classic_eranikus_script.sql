-- 8736 The Nightmare Manifests: Eranikus, Tyrant of the Dream 15491 gets the classic_boss_eranikus script (port of VMaNGOS
-- boss_eranikus). Keeper Remulos 11832 (classic_npc_keeper_remulos) summons him, moves him and starts the fight; the old SmartAI on
-- Eranikus (an older TrinityCore take on the whole event) talked and moved him a second time, called two action lists that are not
-- in the database (1549100, 1549101), and nothing ever told Remulos that Eranikus was redeemed, so the quest could never be completed.
-- Its rows go.
--
-- Shay Leafrunner 7774 runs classic_npc_shay_leafrunner (no AIName), so her smart_scripts rows (with the missing list 777400) are never
-- loaded; they go as well. Safe to run again.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_eranikus' WHERE `entry` = 15491;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 15491 AND `source_type` = 0;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 7774 AND `source_type` = 0;
