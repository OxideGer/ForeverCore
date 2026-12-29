-- Scarab Lord: the Scarab Gong (180717) stands at the Gate of Ahn'Qiraj and offers Bang a Gong! (8743)
-- The gong spawn 30049451 was only linked to game event 85 (AQ War Effort, never started), and nothing offered quest 8743,
-- so the Black Qiraji Resonating Crystal (21176) could not be earned. The gate spawns (176146-176148) stand open, so the
-- gong now stays in the world; quest 8743 needs 8742 rewarded and is not repeatable, so each champion rings it once.
-- (VMaNGOS: gameobject_questrelation 180717/8743, go_scarab_gong.)
DELETE FROM `game_event_gameobject` WHERE `eventEntry`=85 AND `guid`=30049451;

DELETE FROM `gameobject_queststarter` WHERE `id`=180717 AND `quest`=8743;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES
(180717,8743,0);
