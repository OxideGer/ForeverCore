-- Teldrassil points from Discord 12-21 (Scourn, post 1584447409461923891).
--
-- 1. Crown of the Earth: two parts were offered at once. 934 is the old fifth part; from patch 1.3 on 7383 replaced it (VMaNGOS
--    sets 934 Method 1 = not available from that patch), and live Forever leads 933 -> 7383. Ours had 934 with no previous quest
--    and no objective, so Corithras offered it straight away next to the real chain. It is disabled as a deprecated quest.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 934;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 934, 0, '', '', 'Deprecated quest: Crown of the Earth (old fifth part, replaced by 7383 in patch 1.3)');

-- 2. The named Bloodfeather harpies and the demon Xethorr the Wicked stood at every spot of their map pins at once (3 or 4 of each;
--    "triple spawned", "spawned twice walking around"). They are single rares: one spot at a time, as one-of-N pools.
--    Pools 48201000-48201003 (block 48201000-48201009 claimed).
DELETE FROM `pool_members` WHERE `type` = 0 AND `spawnId` IN (27203400,27203401,27203402,27204400,27204401,27204402,
    27204600,27204601,27204602,27204603,27211600,27211601,27211602);
DELETE FROM `pool_template` WHERE `entry` BETWEEN 48201000 AND 48201003;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(48201000, 1, 'Hatescreech 272034 (Teldrassil) - one of 3 spots'),
(48201001, 1, 'Windmistress Gaedress 272044 (Teldrassil) - one of 3 spots'),
(48201002, 1, 'Witchmother Arysa 272046 (Teldrassil) - one of 4 spots'),
(48201003, 1, 'Xethorr the Wicked 272116 (Teldrassil) - one of 3 spots');
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`) VALUES
(0, 27203400, 48201000, 0, 'Hatescreech'),
(0, 27203401, 48201000, 0, 'Hatescreech'),
(0, 27203402, 48201000, 0, 'Hatescreech'),
(0, 27204400, 48201001, 0, 'Windmistress Gaedress'),
(0, 27204401, 48201001, 0, 'Windmistress Gaedress'),
(0, 27204402, 48201001, 0, 'Windmistress Gaedress'),
(0, 27204600, 48201002, 0, 'Witchmother Arysa'),
(0, 27204601, 48201002, 0, 'Witchmother Arysa'),
(0, 27204602, 48201002, 0, 'Witchmother Arysa'),
(0, 27204603, 48201002, 0, 'Witchmother Arysa'),
(0, 27211600, 48201003, 0, 'Xethorr the Wicked'),
(0, 27211601, 48201003, 0, 'Xethorr the Wicked'),
(0, 27211602, 48201003, 0, 'Xethorr the Wicked');

-- 3. Befouled Webwood (272096) opened every fight with Corruption; live casts it later ("not at the beginning"). The in-range event
--    fired at once; now an in-combat timer, first cast 6-9 s in (INFERRED from the report), then every 14-21 s as before.
UPDATE `smart_scripts` SET `event_type` = 0, `event_param1` = 6000, `event_param2` = 9000, `event_param3` = 14000, `event_param4` = 21000
WHERE `entryorguid` = 272096 AND `source_type` = 0 AND `id` = 0 AND `event_type` = 9 AND `action_type` = 11 AND `action_param1` = 21068;
