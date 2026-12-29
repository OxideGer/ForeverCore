-- WoW Forever: weapons for the Blackmaw Shamans 237736 and Ursas 237738 that ow-1225/ow2-1225 (2026_12_26_38, 2026_12_28_50) spawned in Azshara.
-- 2026_12_28_21 gives every spawn of these two kinds live's weapons (equipment_id 1), but it runs before those files by name, so the 23 new
-- spawns came in unarmed. Guarded on the guid block, the entry and the old value. Undo: set equipment_id back to 0 for the same rows.
-- Safe to run again.
UPDATE `creature` SET `equipment_id`=1 WHERE `guid` BETWEEN 48198300 AND 48198499 AND `id` IN (237736,237738) AND `equipment_id`=0
  AND EXISTS (SELECT 1 FROM `creature_equip_template` e WHERE e.`CreatureID`=`creature`.`id` AND e.`ID`=1);
