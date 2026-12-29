-- Naxxramas (classic): start-to-finish check against VMaNGOS, 2026-12-25.
--
-- 1) Tesla Coils. Thaddius's script summons both coils itself, next to Stalagg and Feugen (classic_boss_thaddius.cpp
--    HandleCheckSpawnAdd), as VMaNGOS does, and VMaNGOS has no coil spawn rows. 2026_11_05_99 brought back two placed coils
--    (guids 1621800 and 1621801, with Stalagg/Feugen Tesla Passive auras) on the same spots, so each platform held two coils,
--    and the placed pair belonged to no add. Same cause as the Stalagg/Feugen doubles fixed in the instance script (1114c).
-- 2) Eye Stalks. Loatheb's script raises and sinks the Eye Stalks in the tunnel after Heigan, at most 6 up at a time, on the
--    20 spots in classic_naxxramas.h (VMaNGOS boss_loatheb WhackAStalk; VMaNGOS has no stalk spawn rows). 2026_11_05_99 also
--    placed a stalk on every one of those 20 spots (guids 1623600-1623619, respawn 46 s), so all 20 stood there for good and
--    the script's stalks came up on top of them.
-- 3) Widow's Embrace 28732: the worshipper that casts it dies (VMaNGOS SpellEffects.cpp case 28732). Script in
--    classic_boss_faerlina.cpp.
-- Safe to run more than once.

DELETE FROM `creature_addon` WHERE `guid` IN (1621800,1621801) OR `guid` BETWEEN 1623600 AND 1623619;
DELETE FROM `creature` WHERE `map` = 533 AND ((`guid` IN (1621800,1621801) AND `id` = 16218) OR (`guid` BETWEEN 1623600 AND 1623619 AND `id` = 16236));

DELETE FROM `spell_script_names` WHERE `spell_id` = 28732 AND `ScriptName` = 'classic_spell_naxx_widows_embrace';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(28732,'classic_spell_naxx_widows_embrace');
