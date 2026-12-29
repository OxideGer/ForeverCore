-- Classic dungeons: two levers opened nothing. Their SmartAI rows still named the doors by their old spawn ids; the classic
-- dungeon objects were moved to 30000000 + old id, so the target was never found.
-- Blackrock Depths, The Shadowforge Lock 161460: Giant Door Mechanism, Giant Doors, Giant Door Fake Collision, BigDoorDummyCollision02.
UPDATE `smart_scripts` SET `target_param1`=30015639 WHERE `entryorguid`=161460 AND `source_type`=1 AND `id`=0 AND `target_type`=14 AND `target_param1`=15639;
UPDATE `smart_scripts` SET `target_param1`=30015576 WHERE `entryorguid`=161460 AND `source_type`=1 AND `id`=1 AND `target_type`=14 AND `target_param1`=15576;
UPDATE `smart_scripts` SET `target_param1`=30015640 WHERE `entryorguid`=161460 AND `source_type`=1 AND `id`=2 AND `target_type`=14 AND `target_param1`=15640;
UPDATE `smart_scripts` SET `target_param1`=30015352 WHERE `entryorguid`=161460 AND `source_type`=1 AND `id`=3 AND `target_type`=14 AND `target_param1`=15352;
-- Scholomance, Torch 177385: the hidden Door 175610.
UPDATE `smart_scripts` SET `target_param1`=30043178 WHERE `entryorguid`=177385 AND `source_type`=1 AND `id`=0 AND `target_type`=14 AND `target_param1`=43178;
