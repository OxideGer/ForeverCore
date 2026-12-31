-- Removes the Tank Dummy. Delete tank_dummy.sql from sql/custom/world first, or the next start installs it again.
SET @ENTRY := 8387300;
DELETE FROM `creature` WHERE `id` = @ENTRY;
DELETE FROM `creature_classic_melee` WHERE `entry` = @ENTRY;
DELETE FROM `creature_classic_stats` WHERE `entry` = @ENTRY;
DELETE FROM `creature_classic_level` WHERE `entry` = @ENTRY;
DELETE FROM `creature_template_model` WHERE `CreatureID` = @ENTRY;
DELETE FROM `creature_template_difficulty` WHERE `Entry` = @ENTRY;
DELETE FROM `creature_template` WHERE `entry` = @ENTRY;
DELETE FROM `updates` WHERE `name` LIKE '%tank\_dummy.sql';
