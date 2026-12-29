-- Enchant Gloves - Lotus Claw (spell 1294054, enchant 8695) did nothing: its aura 1294053 is a dummy that no code or data read.
-- Client text: "give a small chance to acquire Death Lotus when gathering any herb in Hyjal".
-- The client enchant row carries 12 as its points. For the other enchants of this shape that number is the chance in percent
-- (Frost Oil 10, Shadow Oil 15, Windwrath 20 = "each hit has a 20% chance"), so the herb loot below uses 12 %.
-- One Death Lotus (248822) per successful roll, only with the aura on the player (condition 1) and inside Mount Hyjal (condition 4, zone 616).
-- Loot ids: every herb that grows in Mount Hyjal, both vanilla copies of each kind where there are two.
SET @AURA := 1294053;
SET @ITEM := 248822;
SET @ZONE := 616;

DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_herbs`;
CREATE TEMPORARY TABLE `tmp_hyjal_herbs` (`Entry` INT UNSIGNED NOT NULL PRIMARY KEY, `Herb` VARCHAR(40) NOT NULL);
INSERT INTO `tmp_hyjal_herbs` (`Entry`,`Herb`) VALUES
(13946,'Dreamfoil'),(13968,'Dreamfoil'),
(13947,'Mountain Silversage'),(13969,'Mountain Silversage'),
(13950,'Black Lotus'),
(13966,'Gromsblood'),
(13967,'Golden Sansam'),
(13971,'Plaguebloom'),
(134635,'Demonsage'),
(134637,'Marefoil');

DELETE FROM `gameobject_loot_template` WHERE `Item`=@ITEM AND `ItemType`=0 AND `Entry` IN (SELECT `Entry` FROM `tmp_hyjal_herbs`);
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT `Entry`,0,@ITEM,12,0,1,0,1,1,CONCAT('Death Lotus - ',`Herb`,' in Hyjal with Lotus Claw') FROM `tmp_hyjal_herbs`;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=4 AND `SourceEntry`=@ITEM AND `SourceGroup` IN (SELECT `Entry` FROM `tmp_hyjal_herbs`);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`)
SELECT 4,`Entry`,@ITEM,0,0,1,0,@AURA,0,0,0,'Death Lotus: gloves enchanted with Lotus Claw' FROM `tmp_hyjal_herbs`;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`)
SELECT 4,`Entry`,@ITEM,0,0,4,0,@ZONE,0,0,0,'Death Lotus: only in Mount Hyjal' FROM `tmp_hyjal_herbs`;

DROP TEMPORARY TABLE `tmp_hyjal_herbs`;
