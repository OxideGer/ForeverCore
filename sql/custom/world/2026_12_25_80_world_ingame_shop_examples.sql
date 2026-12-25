-- Trade Prince's Treasures - The In-Game Shop: a filled shop as an example. Change prices and products as you like, then
-- type .shop reload. What an action does is explained in 2026_10_12_42_world_classic_shop_actions.sql.
-- shop_product_rule belongs to the module IngameShop; the core's own shop does not read it.

-- groups 4 to 9, products 100 to 202; products 1 to 20 are the core's own
DELETE FROM `shop_group` WHERE `ID` BETWEEN 4 AND 9;
INSERT INTO `shop_group` (`ID`,`Name`,`IconFileDataID`,`Ordering`) VALUES
(4,'Rare Mounts',132199,4),
(5,'Companions',132834,5),
(6,'Bags',133633,6),
(7,'Fun & Tabards',135808,7),
(8,'Supplies',133682,8),
(9,'Titles & Reputation',135026,9);

DELETE FROM `shop_product` WHERE `ID` BETWEEN 100 AND 202;
INSERT INTO `shop_product` (`ID`,`GroupID`,`Name`,`Description`,`IconFileDataID`,`Price`,`NormalPrice`,`Ordering`,`Enabled`) VALUES
(100,1,'500 Gold','500 gold for this character.',133784,45,0,100,1),
(101,1,'Starter Pack','Four Huge Brown Sacks with 12 slots each, sent by mail. Once per account.',133639,8,0,101,1),
(110,2,'Level 60 Boost','A boost for any character of this account, used on the character screen.',136243,100,0,110,1),
(120,3,'Max Blacksmithing','Blacksmithing at 300 with every recipe. The character must know the profession.',136241,100,0,120,1),
(121,3,'Max Leatherworking','Leatherworking at 300 with every recipe. The character must know the profession.',136247,100,0,121,1),
(122,3,'Max Tailoring','Tailoring at 300 with every recipe. The character must know the profession.',136249,100,0,122,1),
(123,3,'Max Engineering','Engineering at 300 with every recipe. The character must know the profession.',136243,100,0,123,1),
(124,3,'Max Enchanting','Enchanting at 300 with every recipe. The character must know the profession.',136244,100,0,124,1),
(125,3,'Max Herbalism','Herbalism at 300 with every recipe. The character must know the profession.',136246,40,0,125,1),
(126,3,'Max Mining','Mining at 300 with every recipe. The character must know the profession.',136248,40,0,126,1),
(127,3,'Max Skinning','Skinning at 300 with every recipe. The character must know the profession.',134366,40,0,127,1),
(128,3,'Max Cooking','Cooking at 300 with every recipe. The character must know the profession.',133971,25,0,128,1),
(129,3,'Max First Aid','First Aid at 300 with every recipe. The character must know the profession.',135966,25,0,129,1),
(130,3,'Max Fishing','Fishing at 300 with every recipe. The character must know the profession.',136245,25,0,130,1),
(140,4,'Riding Turtle','A rare mount, sent by mail. Needs riding skill.',132199,80,0,140,1),
(141,4,'Reins of the Golden Sabercat','A rare mount, sent by mail. Needs riding skill.',132267,60,0,141,1),
(142,4,'Reins of the Primal Leopard','A rare mount, sent by mail. Needs riding skill.',132242,60,0,142,1),
(143,4,'Reins of the Bengal Tiger','A rare mount, sent by mail. Needs riding skill.',132242,60,0,143,1),
(144,4,'Purple Mechanostrider','A rare mount, sent by mail. Needs riding skill.',132247,60,0,144,1),
(145,4,'Red & Blue Mechanostrider','A rare mount, sent by mail. Needs riding skill.',132247,60,0,145,1),
(146,4,'Skeletal Steed Reins','A rare mount, sent by mail. Needs riding skill.',132264,60,0,146,1),
(147,4,'Horn of the Skeletal Mount','A rare mount, sent by mail. Needs riding skill.',132264,60,0,147,1),
(160,5,'Zergling Leash','A companion, sent by mail.',136217,25,0,160,1),
(161,5,'Panda Collar','A companion, sent by mail.',132494,25,0,161,1),
(162,5,'Diablo Stone','A companion, sent by mail.',132787,25,0,162,1),
(163,5,'Blue Murloc Egg','A companion, sent by mail.',132834,30,0,163,1),
(164,5,'Pink Murloc Egg','A companion, sent by mail.',132834,30,0,164,1),
(165,5,'Polar Bear Collar','A companion, sent by mail.',132498,30,0,165,1),
(166,5,'White Tiger Cub','A companion, sent by mail.',134176,30,0,166,1),
(167,5,'Hippogryph Hatchling','A companion, sent by mail.',132833,30,0,167,1),
(170,6,'Runecloth Bag','A bag with 14 slots, sent by mail.',133652,8,0,170,1),
(171,6,'Traveler''s Backpack','A bag with 16 slots, sent by mail.',133633,15,0,171,1),
(172,6,'Bottomless Bag','A bag with 18 slots, sent by mail.',133646,40,0,172,1),
(180,7,'Firework Pack','Ten red, ten blue and ten green fireworks, sent by mail.',135808,3,0,180,1),
(181,7,'Tabard of Flame','Tabard of Flame, sent by mail.',134473,30,0,181,1),
(182,7,'Tabard of Frost','Tabard of Frost, sent by mail.',135026,30,0,182,1),
(183,7,'Winter Veil Pack','Forty snowballs and twenty blue fireworks, sent by mail. Only for a short time!',132387,5,0,183,1),
(190,8,'Bandage Pack','Twenty Heavy Runecloth Bandages, sent by mail.',133682,3,0,190,1),
(191,8,'Potion Pack','Ten Major Healing Potions and ten Major Mana Potions, sent by mail. Twice a day.',134834,8,0,191,1),
(200,9,'Title: Master Angler','A title for this character.',136245,40,0,200,1),
(201,9,'Title: Bloodsail Admiral','A title for this character.',135026,40,0,201,1),
(202,9,'Timbermaw Hold: Exalted','Raises this character to exalted with Timbermaw Hold.',134473,80,0,202,1);

DELETE FROM `shop_product_action` WHERE `ProductID` BETWEEN 100 AND 202;
INSERT INTO `shop_product_action` (`ProductID`,`Index`,`Action`,`Param1`,`Param2`) VALUES
(100,0,2,5000000,0),
(101,0,1,4499,4),
(110,0,10,6,0),
(120,0,5,164,300),
(121,0,5,165,300),
(122,0,5,197,300),
(123,0,5,202,300),
(124,0,5,333,300),
(125,0,5,182,300),
(126,0,5,186,300),
(127,0,5,393,300),
(128,0,5,185,300),
(129,0,5,129,300),
(130,0,5,356,300),
(140,0,1,23720,1),
(141,0,1,12327,1),
(142,0,1,12325,1),
(143,0,1,8630,1),
(144,0,1,13323,1),
(145,0,1,13324,1),
(146,0,1,23193,1),
(147,0,1,8583,1),
(160,0,1,13582,1),
(161,0,1,13583,1),
(162,0,1,13584,1),
(163,0,1,20371,1),
(164,0,1,22114,1),
(165,0,1,22781,1),
(166,0,1,23712,1),
(167,0,1,23713,1),
(170,0,1,14046,1),
(171,0,1,4500,1),
(172,0,1,14156,1),
(180,0,1,9318,10),
(180,1,1,9312,10),
(180,2,1,9313,10),
(181,0,1,23705,1),
(182,0,1,23709,1),
(183,0,1,17202,40),
(183,1,1,9312,20),
(190,0,1,14530,20),
(191,0,1,13446,10),
(191,1,1,13444,10),
(200,0,7,1313,0),
(201,0,7,144,0),
(202,0,8,576,42000);

-- the core's two strongest products cost more, unless the price was already changed
UPDATE `shop_product` SET `Price` = 100 WHERE (`ID` = 14 AND `Price` = 50) OR (`ID` = 20 AND `Price` = 25);

-- offers: until a date, percent off, per account, per day, from a level
CREATE TABLE IF NOT EXISTS `shop_product_rule` (
  `ProductID` int unsigned NOT NULL,
  `StartTime` datetime DEFAULT NULL COMMENT 'for sale from, NULL = always',
  `EndTime` datetime DEFAULT NULL COMMENT 'for sale until, NULL = always',
  `Discount` tinyint unsigned NOT NULL DEFAULT 0 COMMENT 'percent',
  `LimitPerAccount` int unsigned NOT NULL DEFAULT 0,
  `LimitPerDay` int unsigned NOT NULL DEFAULT 0 COMMENT 'per account',
  `MinLevel` tinyint unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ProductID`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Shop: times, discounts and limits of products';

DELETE FROM `shop_product_rule` WHERE `ProductID` BETWEEN 100 AND 202;
INSERT INTO `shop_product_rule` (`ProductID`,`EndTime`,`Discount`,`LimitPerAccount`,`LimitPerDay`,`MinLevel`) VALUES
(101,NULL,0,1,0,0),
(140,NULL,0,0,0,40),
(141,NULL,0,0,0,40),
(142,NULL,0,0,0,40),
(143,NULL,0,0,0,40),
(144,NULL,0,0,0,40),
(145,NULL,0,0,0,40),
(146,NULL,0,0,0,40),
(147,NULL,0,0,0,40),
(165,NULL,25,0,0,0),
(183,'2027-01-07 00:00:00',0,0,0,0),
(191,NULL,0,0,2,45);
