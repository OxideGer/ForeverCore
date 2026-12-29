-- Profession trainers teach what they teach on live Forever.
-- Source: live TRAINER_LIST packets in the Dec 1-16 captures (Lawrence Schneider, Lucan Cordell, Vosur Brakthel, Sellandus and
-- 24 more trainers) and EG Link trainer lists for builds 70205-71619 (Efficient Games, CC BY 4.0). A journeyman trainer on live
-- teaches only the journeyman-level recipes; ours also sold expert and artisan recipes (Lawrence Schneider 44 of them).
-- Every price and level ours keeps already matches live. Trainers with the same list as a checked trainer of the same kind
-- get the same change (journeyman alchemists, expert enchanters, journeyman tailors, the Ironforge mining trainer).
-- Only rows come out; nothing is added.
-- Carolai Anise (Journeyman Alchemist), Kray (Journeyman Alchemist), Iaadaria Bitterwind (Alchemist), Valiena Swiftgale (Alchemist), Nyassa Swiftdraught (Alchemist): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Elixir of Lesser Fortitude, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=353 AND `SpellId` IN (3171,3173,3176,3177,3450,7179,7836,7837,7841,7845);
-- Kil'hala (Journeyman Tailor), Bowen Brisboise (Journeyman Tailor), Vhan (Journeyman Tailor): Brown Linen Shirt, Simple Linen Pants
DELETE FROM `trainer_spell` WHERE `TrainerId`=369 AND `SpellId` IN (3915,12044);
-- Eldrin (Journeyman Tailor): Brown Linen Shirt, Simple Linen Pants
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001103 AND `SpellId` IN (3915,12044);
-- Alchemist Mallory (Journeyman Alchemist): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001215 AND `SpellId` IN (3171,3173,3176,3177,7179,7836,7837,7841,7845);
-- Vosur Brakthel (Journeyman Alchemist): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001246 AND `SpellId` IN (3171,3173,3176,3177,7179,7836,7837,7841,7845);
-- Lawrence Schneider (Journeyman Tailor): Green Woolen Vest, Woolen Boots, Gray Woolen Shirt, Woolen Bag, Small Silk Pack, Bolt of Silk Cloth, Heavy Woolen Gloves, Soft-soled Linen Boots, Double-stitched Woolen Shoulders, Heavy Woolen Pants, Gloves of Meditation, Spidersilk Boots, Azure Silk Vest, Long Silken Cloak, Bolt of Mageweave, Stylish Red Shirt, Formal White Shirt, Brown Linen Shirt, Pearl-clasped Cloak, Lesser Wizard's Robe, White Woolen Dress, White Swashbuckler's Shirt, Red Swashbuckler's Shirt, Azure Silk Pants, Azure Silk Hood, Silk Headband, Earthen Vest, Azure Silk Belt, Robe of Power, Crimson Silk Belt, Green Silken Shoulders, Crimson Silk Vest, Crimson Silk Pantaloons, Crimson Silk Gloves, Simple Linen Pants, Black Mageweave Vest, Black Mageweave Leggings, Black Mageweave Robe, Black Mageweave Gloves, Orange Mageweave Shirt, Mageweave Bag, Dreamweave Gloves, Cindercloth Robe, Dreamweave Vest
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001300 AND `SpellId` IN (2399,2401,2406,3757,3813,3839,3843,3845,3848,3850,3852,3855,3859,3861,3865,3866,3871,3915,6521,6690,8467,8483,8489,8758,8760,8762,8764,8766,8770,8772,8774,8791,8799,8804,12044,12048,12049,12050,12053,12061,12065,12067,12069,12070);
-- Lucan Cordell (Expert Enchanter): Enchant Bracer - Minor Deflect, Enchant Shield - Lesser Stamina, Enchant Cloak - Defense, Enchant Boots - Lesser Agility, Enchant Chest - Greater Stamina, Enchant Boots - Lesser Stamina, Lesser Mystic Wand
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001317 AND `SpellId` IN (7428,13631,13635,13637,13640,13644,14809);
-- Ghak Healtouch (Journeyman Alchemist): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001470 AND `SpellId` IN (3171,3173,3176,3177,7179,7836,7837,7841,7845);
-- Uthrar Threx (Journeyman Tailor): Brown Linen Shirt, Simple Linen Pants
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001703 AND `SpellId` IN (3915,12044);
-- Snang (Journeyman Tailor): Brown Linen Shirt, Simple Linen Pants
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002855 AND `SpellId` IN (3915,12044);
-- Teg Dawnstrider (Expert Enchanter): Enchant Bracer - Minor Deflect
DELETE FROM `trainer_spell` WHERE `TrainerId`=1003011 AND `SpellId` IN (7428);
-- Matt Johnson (Mining Trainer): Transmute: Iron to Gold, Transmute: Mithril to Truesilver
DELETE FROM `trainer_spell` WHERE `TrainerId`=1003137 AND `SpellId` IN (11479,11480);
-- Miao'zan (Journeyman Alchemist): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=1003184 AND `SpellId` IN (3171,3173,3176,3177,7179,7836,7837,7841,7845);
-- Godan (Expert Enchanter): Enchant Bracer - Minor Deflect
DELETE FROM `trainer_spell` WHERE `TrainerId`=1003345 AND `SpellId` IN (7428);
-- Yelmak (Expert Alchemist): Troll's Blood Elixir
DELETE FROM `trainer_spell` WHERE `TrainerId`=1003347 AND `SpellId` IN (3451);
-- Saru Steelfury (Artisan Blacksmith): Heavy Mithril Breastplate, Big Black Mace
DELETE FROM `trainer_spell` WHERE `TrainerId`=1003355 AND `SpellId` IN (9959,10001);
-- Cyndra Kindwhisper (Journeyman Alchemist): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=1003603 AND `SpellId` IN (3171,3173,3176,3177,7179,7836,7837,7841,7845);
-- Grondal Moonbreeze (Journeyman Tailor): Brown Linen Shirt, Simple Linen Pants
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004193 AND `SpellId` IN (3915,12044);
-- Taladan (Expert Enchanter): Enchant Bracer - Minor Deflect
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004213 AND `SpellId` IN (7428);
-- Geofram Bouldertoe (Mining Trainer): Transmute: Iron to Gold, Transmute: Mithril to Truesilver
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004254 AND `SpellId` IN (11479,11480);
-- Bengus Deepforge (Artisan Blacksmith): Heavy Mithril Breastplate, Big Black Mace
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004258 AND `SpellId` IN (9959,10001);
-- Lavinia Crowe (Expert Enchanter): Enchant Bracer - Minor Deflect
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004616 AND `SpellId` IN (7428);
-- Gimble Thistlefuzz (Expert Enchanter): Enchant Bracer - Minor Deflect
DELETE FROM `trainer_spell` WHERE `TrainerId`=1005157 AND `SpellId` IN (7428);
-- Tel'Athir (Journeyman Alchemist): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=1005500 AND `SpellId` IN (3171,3173,3176,3177,7179,7836,7837,7841,7845);
-- Xylinnia Starshine (Expert Enchanter): Enchant Bracer - Minor Deflect
DELETE FROM `trainer_spell` WHERE `TrainerId`=1007949 AND `SpellId` IN (7428);
-- Milla Fairancora (Journeyman Alchemist): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011041 AND `SpellId` IN (3171,3173,3176,3177,7179,7836,7837,7841,7845);
-- Sylvanna Forestmoon (Expert Alchemist): Lesser Invisibility Potion, Greater Mana Potion, Oil of Immolation
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011042 AND `SpellId` IN (3448,11448,11451);
-- Doctor Martin Felben (Journeyman Alchemist Trainer): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011044 AND `SpellId` IN (3171,3173,3176,3177,7179,7836,7837,7841,7845);
-- Whuut (Journeyman Alchemist): Elixir of Wisdom, Lesser Mana Potion, Lesser Troll's Blood Elixir, Elixir of Lesser Defense, Draught of Water Breathing, Blackmouth Oil, Fire Oil, Swim Speed Potion, Elixir of Fire Power
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011046 AND `SpellId` IN (3171,3173,3176,3177,7179,7836,7837,7841,7845);
-- Victor Ward (Journeyman Tailor): Brown Linen Shirt, Simple Linen Pants
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011048 AND `SpellId` IN (3915,12044);
-- Trianna (Journeyman Tailor): Brown Linen Shirt, Simple Linen Pants
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011050 AND `SpellId` IN (3915,12044);
-- Hgarth (Artisan Enchanter): Enchant Bracer - Minor Deflect
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011074 AND `SpellId` IN (7428);
-- Drakk Stonehand (Master Leatherworking Trainer): Feathered Breastplate
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011097 AND `SpellId` IN (10647);
-- Hahrana Ironhide (Master Leatherworker): Feathered Breastplate
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011098 AND `SpellId` IN (10647);
