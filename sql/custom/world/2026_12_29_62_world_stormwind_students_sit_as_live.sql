-- Stormwind Mage Quarter students Lisan Pierce (1414, guid 20086597) and Suzanne (1415, guid 20089294) sit at their spawn, as live.
-- 2026_12_26_70 gave them the VMaNGOS walk (paths 800865970 / 800892940, StandState 0). Every live capture of both (8 of 8) has
-- them sitting at the spawn spot, never away from it, and 2026_12_25_29 (live stance) sits them. 2026_12_26_70 sorts after that
-- file and would stand them up again, so this file comes after both: no walk, sitting, and no waypoint talk left behind.
UPDATE `creature` SET `MovementType`=0, `wander_distance`=0 WHERE `guid`=20086597 AND `id`=1414;
UPDATE `creature` SET `MovementType`=0, `wander_distance`=0 WHERE `guid`=20089294 AND `id`=1415;
INSERT IGNORE INTO `creature_addon` (`guid`) VALUES (20086597),(20089294);
UPDATE `creature_addon` SET `PathId`=0, `StandState`=1 WHERE `guid` IN (20086597,20089294);
DELETE FROM `waypoint_path_node` WHERE `PathId` IN (800865970,800892940);
DELETE FROM `waypoint_path` WHERE `PathId` IN (800865970,800892940);
-- the only SAI they had were the "waypoint N - say" lines of the walk
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (1414,1415) AND `source_type`=0 AND `event_type`=40;
UPDATE `creature_template` SET `AIName`='' WHERE `entry` IN (1414,1415) AND `AIName`='SmartAI'
    AND NOT EXISTS (SELECT 1 FROM `smart_scripts` s WHERE s.`entryorguid`=`creature_template`.`entry` AND s.`source_type`=0);
