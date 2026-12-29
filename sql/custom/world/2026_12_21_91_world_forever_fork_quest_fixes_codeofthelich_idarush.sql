-- Fixes found in the forks codeofthelich/ForeverCore (Codeofthelich) and iDarush/ForeverCore (iDarush), GPL-2.0, checked against
-- our world database on 21 Dec 2026. Safe to run again.

-- Protect Kaya (6523): Kaya Flathoof (11856) had UNIT_FLAG_IMMUNE_TO_NPC (512), so the Grimtotem ambush at the end of the escort
-- could not attack her. Escorts here use 256 (Captured Sprite Darter 7997, Homing Robot OOX-17/TN 7784). Codeofthelich d3cbc61.
UPDATE `creature_template` SET `unit_flags` = 256 WHERE `entry` = 11856 AND `unit_flags` = 512;

-- The Great Cat Spirit trial (Moonglade, Stormrage Barrow Den): 17 Restless Spirit 271698 spawns for the 16 Wowhead Forever pins;
-- 27169801 is the one 11.1 yd from any pin, in a pack of three around one Relic of the Claw. Codeofthelich 9443b75.
DELETE FROM `creature` WHERE `guid` = 27169801 AND `id` = 271698;

-- Ruins of Lordaeron, Rath'mael (250657): raised ghouls out of combat without end, on top of 7 static Ghoul (250627) spawns standing
-- on the summon points at the graves. The out-of-combat raising and its timed lists go, and so do the 7 doubles. iDarush 329e19b.
DELETE FROM `creature` WHERE `guid` IN (21300142, 21300143, 21300144, 21300152, 21300153, 21300154, 21300155) AND `id` = 250627;
DELETE FROM `creature_addon` WHERE `guid` IN (21300142, 21300143, 21300144, 21300152, 21300153, 21300154, 21300155);
DELETE FROM `smart_scripts` WHERE `entryorguid` = 250657 AND `source_type` = 0 AND `id` = 2 AND `event_type` = 1;
DELETE FROM `smart_scripts` WHERE `entryorguid` BETWEEN 25065700 AND 25065706 AND `source_type` = 9;

-- Inner Focus (14751): its cooldown starts when the buff is spent (script classic_spell_pri_inner_focus). Codeofthelich 7a2702a.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_pri_inner_focus';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (14751, 'classic_spell_pri_inner_focus');
