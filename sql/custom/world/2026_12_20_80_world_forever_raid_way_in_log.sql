-- Raid ways in: a Server.log line for each player entering the Hyjal Summit (48181904) and Barrow Deeps (48181900 Mount Hyjal,
-- 48181905 Winterspring) triggers, with the map entry check result ("[raids] way in ..."). Players on 0.1.43 reported walking
-- into the Hyjal Summit portal with nothing happening; this shows whether the trigger fired and why a transfer was refused.
-- The teleport itself stays the trigger's own action. Safe to run again.
UPDATE `areatrigger` SET `ScriptName` = 'classic_at_raid_way_in' WHERE `SpawnId` IN (48181900, 48181904, 48181905) AND `IsCustom` = 1;
