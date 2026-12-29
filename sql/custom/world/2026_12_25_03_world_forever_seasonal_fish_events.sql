-- Seasonal and day/night fish: Winter Squid, Raw Summer Bass, Raw Nightfin Snapper and Raw Sunscale Salmon could be fished all
-- year and at any hour. The fishing loot came over from VMaNGOS without its conditions, while the four game events those
-- conditions use are already here (VMaNGOS 45 summer period, 46 winter period, 47 Sunscale cycle, 48 Nightfin cycle). Each fish
-- now drops only while its event runs (conditions source 3 = fishing loot, type 12 = game event active), in every zone where it
-- is in the fishing loot. Fishing loot is the fisher's own, so the group roll skips a fish whose event is off.
-- Safe to run again.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=3 AND `SourceEntry` IN (13755,13756,13759,13760) AND `ConditionTypeOrReference`=12;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT 3, `Entry`, `Item`, 0, 0, 12, 0,
       CASE `Item` WHEN 13755 THEN 46 WHEN 13756 THEN 45 WHEN 13759 THEN 48 ELSE 47 END, 0, 0, '', 0, 0, 0, '',
       CASE `Item` WHEN 13755 THEN 'Winter Squid only in the winter period (event 46)'
                   WHEN 13756 THEN 'Raw Summer Bass only in the summer period (event 45)'
                   WHEN 13759 THEN 'Raw Nightfin Snapper only in the Nightfin cycle (event 48)'
                   ELSE 'Raw Sunscale Salmon only in the Sunscale cycle (event 47)' END
FROM `fishing_loot_template` WHERE `Item` IN (13755,13756,13759,13760) AND `ItemType`=0;
