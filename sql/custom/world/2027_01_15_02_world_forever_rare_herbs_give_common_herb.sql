-- Demonsage (566786) and Marefoil (566788) also give the herb of the common plant, Mountain Silversage and Dreamfoil, as live.
-- Their rows asked for group 1 of the reference lists 12014 and 12013, but those lists have no groups, so nothing ever came out.
-- Safe to run again.
UPDATE `gameobject_loot_template` SET `GroupId`=0 WHERE `ItemType`=1 AND `GroupId`=1 AND ((`Entry`=134635 AND `Item`=12014) OR (`Entry`=134637 AND `Item`=12013));
