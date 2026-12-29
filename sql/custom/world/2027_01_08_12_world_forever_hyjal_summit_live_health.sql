-- Hyjal Summit: players can heal Ala'ro 250073, and Debilitate gets its script. The health of the bosses and of Elder Minderel's
-- adds is in 2026_12_26_73. Safe to run again.

-- 1. No player could heal her (SPELL_FAILED_BAD_TARGETS): a creature needs CREATURE_TYPE_FLAG_CAN_ASSIST 0x1000 for it. With
-- CREATURE_TYPE_FLAG_TREAT_AS_RAID_UNIT 0x4000000 raid heals reach her too, as Valithria Dreamwalker 36789 has both.
UPDATE `creature_template_difficulty` SET `TypeFlags` = `TypeFlags` | 0x4001000 WHERE `Entry` = 250073;

-- 2. Debilitate of the Druids of the Talon on Ala'ro: script with the damage DBM's numbers point to (see the script).
DELETE FROM `spell_script_names` WHERE `spell_id` = 1307882;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1307882,'classic_spell_hyjal_debilitate_alaro');

-- 3. Level 61, the level the health and melee of 2026_12_26_73 are worked out for.
UPDATE `creature_classic_level` SET `level_min` = 61, `level_max` = 61 WHERE `entry` IN (270731,270764,270765);
