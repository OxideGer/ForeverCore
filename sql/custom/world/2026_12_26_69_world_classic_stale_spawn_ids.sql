-- Spawn ids that point at nothing. The classic world's creatures live at 20000000 + their old id and its objects at
-- 30000000 + old id, but some SmartAI targets and spell conditions still named the old ids, so they found nothing.
-- Each new id below was checked against the row's own entry (target_param2, ConditionValue2) or, where the row gives
-- none, against the only spawn of that creature. Re-runnable: each UPDATE matches only the old value.

-- Gnomeregan: the area trigger and Kernobee ("A Fine Mess") tell the Alarm-a-bomb 2600 (7897).
UPDATE `smart_scripts` SET `target_param1`=20030134 WHERE `entryorguid`=1105 AND `source_type`=2 AND `id`=0 AND `target_type`=10 AND `target_param1`=30134;
UPDATE `smart_scripts` SET `target_param1`=20030134 WHERE `entryorguid`=7850 AND `source_type`=0 AND `id`=8 AND `target_type`=10 AND `target_param1`=30134;
-- Stormwind, The Missing Diplomat (Part 11): Mikhail sends Tapoke "Slim" Jahn (4962) at the player.
UPDATE `smart_scripts` SET `target_param1`=20010873 WHERE `entryorguid`=4963 AND `source_type`=0 AND `id` IN (2,4) AND `target_type`=10 AND `target_param1`=10873;
-- The Barrens, area trigger 6135: Kreenig Snarlsnout (3438).
UPDATE `smart_scripts` SET `target_param1`=20014386 WHERE `entryorguid`=6135 AND `source_type`=2 AND `id`=0 AND `target_type`=10 AND `target_param1`=303897;
-- Scarlet Monastery: the Torch and the two levers open their doors (97700, 101854, 104591).
UPDATE `smart_scripts` SET `target_param1`=30011876 WHERE `entryorguid`=97701 AND `source_type`=1 AND `id`=0 AND `target_type`=14 AND `target_param1`=11876;
UPDATE `smart_scripts` SET `target_param1`=30032250 WHERE `entryorguid`=101855 AND `source_type`=1 AND `id`=0 AND `target_type`=14 AND `target_param1`=32250;
UPDATE `smart_scripts` SET `target_param1`=30011875 WHERE `entryorguid`=104589 AND `source_type`=1 AND `id`=0 AND `target_type`=14 AND `target_param1`=11875;
-- Scarlet Monastery courtyard: each lever opens the door 3 yards from it (Armory Door 101851, Cathedral Door 101850).
UPDATE `smart_scripts` SET `target_param1`=30015013 WHERE `entryorguid`=101852 AND `source_type`=1 AND `id`=0 AND `target_type`=14 AND `target_param1`=200252;
UPDATE `smart_scripts` SET `target_param1`=30015012 WHERE `entryorguid`=101853 AND `source_type`=1 AND `id`=0 AND `target_type`=14 AND `target_param1`=200251;
-- Brazier of Beckoning / Invocation (Dungeon Set 2): the five summon triggers 16044-16048.
UPDATE `smart_scripts` SET `target_param1`=20045841 WHERE `entryorguid` IN (181045,181051) AND `source_type`=1 AND `id`=0 AND `target_type`=10 AND `target_param1`=45841;
UPDATE `smart_scripts` SET `target_param1`=20048937 WHERE `entryorguid` IN (181045,181051) AND `source_type`=1 AND `id`=1 AND `target_type`=10 AND `target_param1`=48937;
UPDATE `smart_scripts` SET `target_param1`=20084386 WHERE `entryorguid` IN (181045,181051) AND `source_type`=1 AND `id`=2 AND `target_type`=10 AND `target_param1`=84386;
UPDATE `smart_scripts` SET `target_param1`=20053937 WHERE `entryorguid` IN (181045,181051) AND `source_type`=1 AND `id`=3 AND `target_type`=10 AND `target_param1`=53937;
UPDATE `smart_scripts` SET `target_param1`=20301241 WHERE `entryorguid` IN (181045,181051) AND `source_type`=1 AND `id`=4 AND `target_type`=10 AND `target_param1`=137927;

-- Naxxramas, Gothik: the dead trainees, death knights and riders cross over by spells that pick their anchor (16137) by
-- these conditions, and none of the four old ids exists, so nobody crossed over. The script's own rule
-- (classic_instance_naxxramas GetClosestAnchorForGoth: high anchor = within 5 yd of Gothik's height, side = which side of
-- the combat gate) gives: first hop (27892/27928/27935) to the high anchors on the gate's south side, 20127622 and
-- 20127627; second hop (27893/27929/27936) to the high anchors on the north side, 20127620 and 20127630.
UPDATE `conditions` SET `ConditionValue3`=20127622 WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (27892,27928,27935) AND `ConditionTypeOrReference`=31 AND `ConditionValue2`=16137 AND `ConditionValue3`=127618;
UPDATE `conditions` SET `ConditionValue3`=20127627 WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (27892,27928,27935) AND `ConditionTypeOrReference`=31 AND `ConditionValue2`=16137 AND `ConditionValue3`=127619;
UPDATE `conditions` SET `ConditionValue3`=20127620 WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (27893,27929,27936) AND `ConditionTypeOrReference`=31 AND `ConditionValue2`=16137 AND `ConditionValue3`=127620;
UPDATE `conditions` SET `ConditionValue3`=20127630 WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (27893,27929,27936) AND `ConditionTypeOrReference`=31 AND `ConditionValue2`=16137 AND `ConditionValue3`=127621;

-- Leftovers of spawns that were deleted or replaced (each now has its own entry script), so nothing uses them:
-- Sentinel Lynessa Duskblossom's three old spawns (now one spawn, 48201203, with entry 275744's script) and their pool rows,
-- and the old Mausoleum Trigger (VMaNGOS 44766; now entry 706178's script).
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-27574400,-27574401,-27574402) AND `source_type`=0;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (27574400,27574401,27574402);
DELETE FROM `smart_scripts` WHERE `entryorguid`=-30044766 AND `source_type`=1;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=-30044766;
-- Spawn group rows (901035/901036, the open-world respawn groups) whose creatures were deleted later.
DELETE FROM `spawn_group` WHERE `spawnType`=0 AND `groupId` IN (901035,901036) AND `spawnId` NOT IN (SELECT `guid` FROM `creature`);
