-- WoW Forever: item effects that did nothing, or only half of what the tooltip says (src/server/scripts/Custom/Classic/world/classic_item_effects.cpp).
-- Spell ids and numbers from the client data; proc details from wowsims/forever (MIT), sim/common/forever and docs/evidence. Safe to run again.
DELETE FROM `spell_script_names` WHERE `ScriptName` IN (
'classic_spell_item_area_buff',
'classic_spell_item_sanctified_orb',
'classic_spell_item_area_damage',
'classic_spell_item_area_heal',
'classic_spell_item_mirage_mirror',
'classic_spell_item_conditional_aura',
'classic_spell_item_fingerbreaker_stamp',
'classic_spell_item_legwraps_of_gathering_flame',
'classic_spell_item_natural_flask',
'classic_spell_item_slitherwrap_girdle',
'classic_spell_item_torturing_poker',
'classic_spell_item_rumination',
'classic_spell_item_bulwark_of_lost_seasons',
'classic_spell_item_bolts_charged_eyeball',
'classic_spell_item_everlook_delivery_bot',
'classic_spell_item_roar_of_the_crowd',
'classic_spell_item_riftbite',
'classic_spell_item_blackhands_breadth',
'classic_spell_item_emblem_of_slamming',
'classic_spell_item_relic_on_hit',
'classic_spell_item_relic_on_cast',
'classic_spell_item_steadfast_libram');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(15604,'classic_spell_item_area_buff'),(1249110,'classic_spell_item_area_buff'),(1249113,'classic_spell_item_area_buff'),(1287571,'classic_spell_item_area_buff'),(1287842,'classic_spell_item_area_buff'),(1291105,'classic_spell_item_area_buff'),(1293820,'classic_spell_item_area_buff'),(1320579,'classic_spell_item_area_buff'),(1321558,'classic_spell_item_area_buff'),(1324315,'classic_spell_item_area_buff'),(1324683,'classic_spell_item_area_buff'),
(24865,'classic_spell_item_sanctified_orb'),
(1324685,'classic_spell_item_area_damage'),
(1324296,'classic_spell_item_area_heal'),
(1302833,'classic_spell_item_mirage_mirror'),
(1306158,'classic_spell_item_conditional_aura'),(1307760,'classic_spell_item_conditional_aura'),(1308020,'classic_spell_item_conditional_aura'),(1308023,'classic_spell_item_conditional_aura'),(1308816,'classic_spell_item_conditional_aura'),(1314828,'classic_spell_item_conditional_aura'),(1315339,'classic_spell_item_conditional_aura'),
(1314784,'classic_spell_item_fingerbreaker_stamp'),
(1309241,'classic_spell_item_legwraps_of_gathering_flame'),
(1293740,'classic_spell_item_natural_flask'),(1293741,'classic_spell_item_natural_flask'),(1293742,'classic_spell_item_natural_flask'),(1293743,'classic_spell_item_natural_flask'),
(1292706,'classic_spell_item_slitherwrap_girdle'),
(1293433,'classic_spell_item_torturing_poker'),
(1306682,'classic_spell_item_rumination'),
(1306676,'classic_spell_item_bulwark_of_lost_seasons'),
(1311505,'classic_spell_item_bolts_charged_eyeball'),
(1295271,'classic_spell_item_everlook_delivery_bot'),
(1301123,'classic_spell_item_roar_of_the_crowd'),
(1309191,'classic_spell_item_riftbite'),
(1318944,'classic_spell_item_blackhands_breadth'),
(1315972,'classic_spell_item_emblem_of_slamming'),
(5176,'classic_spell_item_relic_on_hit'),(5177,'classic_spell_item_relic_on_hit'),(5178,'classic_spell_item_relic_on_hit'),(5179,'classic_spell_item_relic_on_hit'),(5180,'classic_spell_item_relic_on_hit'),(6780,'classic_spell_item_relic_on_hit'),(8905,'classic_spell_item_relic_on_hit'),(9912,'classic_spell_item_relic_on_hit'),(5221,'classic_spell_item_relic_on_hit'),(6800,'classic_spell_item_relic_on_hit'),(8992,'classic_spell_item_relic_on_hit'),(9829,'classic_spell_item_relic_on_hit'),(9830,'classic_spell_item_relic_on_hit'),(408423,'classic_spell_item_relic_on_hit'),(408424,'classic_spell_item_relic_on_hit'),(408426,'classic_spell_item_relic_on_hit'),(408427,'classic_spell_item_relic_on_hit'),(408428,'classic_spell_item_relic_on_hit'),(414644,'classic_spell_item_relic_on_hit'),(1235826,'classic_spell_item_relic_on_hit'),(1235827,'classic_spell_item_relic_on_hit'),(1328616,'classic_spell_item_relic_on_hit'),(1328617,'classic_spell_item_relic_on_hit'),
(20271,'classic_spell_item_relic_on_cast'),(8042,'classic_spell_item_relic_on_cast'),(8044,'classic_spell_item_relic_on_cast'),(8045,'classic_spell_item_relic_on_cast'),(8046,'classic_spell_item_relic_on_cast'),(10412,'classic_spell_item_relic_on_cast'),(10413,'classic_spell_item_relic_on_cast'),(10414,'classic_spell_item_relic_on_cast'),(8050,'classic_spell_item_relic_on_cast'),(8052,'classic_spell_item_relic_on_cast'),(8053,'classic_spell_item_relic_on_cast'),(10447,'classic_spell_item_relic_on_cast'),(10448,'classic_spell_item_relic_on_cast'),(29228,'classic_spell_item_relic_on_cast'),(8056,'classic_spell_item_relic_on_cast'),(8058,'classic_spell_item_relic_on_cast'),(10472,'classic_spell_item_relic_on_cast'),(10473,'classic_spell_item_relic_on_cast'),
(20925,'classic_spell_item_steadfast_libram'),(20927,'classic_spell_item_steadfast_libram'),(20928,'classic_spell_item_steadfast_libram');

-- Vis'kag the Bloodletter 17075, Fatal Wound: 75% more below 25% health; Amalgamation Splitter 280207, Split: 3 times as much from the front
DELETE FROM `spell_script_names` WHERE (`spell_id`=1305394 AND `ScriptName`='classic_spell_item_fatal_wound')
    OR (`spell_id`=1308463 AND `ScriptName`='classic_spell_item_rend_bonus');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(1305394,'classic_spell_item_fatal_wound'),(1308463,'classic_spell_item_rend_bonus');

-- Bulwark of Lost Seasons: every block (the client flags alone hear every hit taken). Rumination: misses only, 50%, 6 s (client).
-- The Gladiator 4 pieces: 7.2% a hit was measured with allies near (EV-0166); the script drops half of the doubled chance then.
DELETE FROM `spell_proc` WHERE `SpellId` IN (1306676,1306682,1301123);
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,
`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(1306676,0,0,0,0,0,0,0,0,0,2,64,0,0,0,0,0,0),
(1306682,0,0,0,0,0,0,0,0,0,2,4,0,0,0,50,6000,0),
(1301123,0,0,0,0,0,0,0,0,1,2,0,0,6,0,14.4,0,0);

-- Damage against one kind of enemy. Murloc 32768 and Ogre 65536 are new groups (ClassicVersusBonus.h).
DELETE FROM `spell_versus_bonus` WHERE `spell_id` IN (17501,1292675,1300240,1300782,1315996,1325229);
INSERT INTO `spell_versus_bonus` (`spell_id`,`kind`,`source_spell`,`source_effect`,`factor`,`versus_groups`,`versus_types`,`comment`) VALUES
(17501,0,17501,0,2,0,32,'Cannonball Runner 13382, Cannon Fire: 2 times as much damage to Undead'),
(1292675,0,1292674,0,0,32768,0,'Cursed Murloc Eye 273840: $s1 (of 1292674) times as much damage to Murlocs'),
(1300240,0,1300240,1,2,1,0,'Cloud of Chained Essence: $s2 times as much damage to Trolls'),
(1300782,0,1300782,1,0,8,0,'Kindling Stave, Ignition: $s2 times as much damage to Plants'),
(1315996,0,1311505,1,0,4096,0,'Bolt''s Charged Eyeball 280032, Grounded Electroshock: $s2 (of 1311505) times as much damage to Dinosaurs'),
(1325229,0,1325229,0,3,0,32,'Gloves of Holy Might: 3 times as much damage to Undead');

-- The humanoid creatures that are murlocs or ogres: by tribe name, and any creature that shares a model with them.
UPDATE `creature_versus_group` SET `groups` = `groups` & ~98304 WHERE `groups` & 98304;
DELETE FROM `creature_versus_group` WHERE `groups` = 0;
INSERT INTO `creature_versus_group` (`entry`,`groups`) VALUES
(46,32768),(126,32768),(127,32768),(171,32768),(285,32768),(286,32768),(391,32768),(422,32768),(456,32768),(458,32768),(513,32768),(515,32768),
(517,32768),(519,32768),(520,32768),(544,32768),(545,32768),(548,32768),(578,32768),(645,32768),(732,32768),(735,32768),(747,32768),(749,32768),
(750,32768),(751,32768),(871,32768),(873,32768),(875,32768),(877,32768),(879,32768),(950,32768),(1024,32768),(1025,32768),(1026,32768),(1027,32768),
(1028,32768),(1029,32768),(1083,32768),(1259,32768),(1418,32768),(1541,32768),(1543,32768),(1544,32768),(1545,32768),(1767,32768),(1768,32768),(1908,32768),
(1909,32768),(1910,32768),(1911,32768),(1957,32768),(1958,32768),(2201,32768),(2202,32768),(2203,32768),(2204,32768),(2205,32768),(2206,32768),(2207,32768),
(2208,32768),(2374,32768),(2375,32768),(2376,32768),(2377,32768),(3654,32768),(3737,32768),(3739,32768),(3740,32768),(3742,32768),(4358,32768),(4359,32768),
(4360,32768),(4361,32768),(4362,32768),(4363,32768),(4457,32768),(4458,32768),(4459,32768),(4460,32768),(4461,32768),(4818,32768),(4819,32768),(4820,32768),
(6138,32768),(6371,32768),(7015,32768),(10323,32768),(10643,32768),(14230,32768),(14270,32768),(14276,32768),(14446,32768),(14447,32768),(14487,32768),(15668,32768),
(15669,32768),(15670,32768),(17102,32768),(17190,32768),(17191,32768),(17192,32768),(17325,32768),(17326,32768),(17327,32768),(17328,32768),(17329,32768),(17330,32768),
(17475,32768),(17496,32768),(17638,32768),(17654,32768),(21224,32768),(21225,32768),(21227,32768),(21228,32768),(21920,32768),(23701,32768),(23841,32768),(24459,32768),
(24460,32768),(24461,32768),(24544,32768),(239971,32768),(248278,32768),(250282,32768),(250283,32768),(255898,32768),(255899,32768),(256801,32768),(257001,32768),(258573,32768),
(258574,32768),(258849,32768),(276180,32768)
ON DUPLICATE KEY UPDATE `groups` = `groups` | 32768;
INSERT INTO `creature_versus_group` (`entry`,`groups`) VALUES
(211,65536),(212,65536),(300,65536),(644,65536),(678,65536),(679,65536),(680,65536),(709,65536),(710,65536),(723,65536),(818,65536),(889,65536),
(891,65536),(892,65536),(1142,65536),(1144,65536),(1178,65536),(1179,65536),(1180,65536),(1181,65536),(1183,65536),(1210,65536),(1251,65536),(1487,65536),
(2252,65536),(2253,65536),(2254,65536),(2255,65536),(2256,65536),(2257,65536),(2287,65536),(2416,65536),(2420,65536),(2562,65536),(2564,65536),(2566,65536),
(2567,65536),(2569,65536),(2570,65536),(2571,65536),(2601,65536),(2603,65536),(2604,65536),(2701,65536),(2715,65536),(2716,65536),(2717,65536),(2718,65536),
(2719,65536),(2720,65536),(2766,65536),(2773,65536),(2906,65536),(2907,65536),(4502,65536),(4503,65536),(4620,65536),(4707,65536),(4879,65536),(4881,65536),
(4883,65536),(4884,65536),(4983,65536),(5087,65536),(5229,65536),(5231,65536),(5232,65536),(5234,65536),(5236,65536),(5237,65536),(5238,65536),(5239,65536),
(5240,65536),(5241,65536),(5471,65536),(5472,65536),(5473,65536),(5474,65536),(5475,65536),(5787,65536),(5974,65536),(5975,65536),(5976,65536),(5977,65536),
(5978,65536),(7033,65536),(7034,65536),(7035,65536),(7369,65536),(7371,65536),(7373,65536),(7379,65536),(8201,65536),(8296,65536),(8297,65536),(8977,65536),
(8980,65536),(9030,65536),(9197,65536),(9198,65536),(9199,65536),(9200,65536),(9201,65536),(9216,65536),(9217,65536),(9218,65536),(9219,65536),(9602,65536),
(9604,65536),(10036,65536),(10584,65536),(10601,65536),(10602,65536),(10800,65536),(11440,65536),(11441,65536),(11442,65536),(11443,65536),(11444,65536),(11445,65536),
(11448,65536),(11450,65536),(11501,65536),(12046,65536),(14321,65536),(14322,65536),(14323,65536),(14324,65536),(14325,65536),(14326,65536),(14351,65536),(14488,65536),
(14731,65536),(14827,65536),(17134,65536),(17135,65536),(17136,65536),(17137,65536),(17388,65536),(17836,65536),(18064,65536),(18065,65536),(18117,65536),(18118,65536),
(18119,65536),(18121,65536),(18159,65536),(18160,65536),(18260,65536),(18262,65536),(18352,65536),(18396,65536),(18402,65536),(18413,65536),(18440,65536),(18475,65536),
(18585,65536),(18835,65536),(18836,65536),(18992,65536),(19389,65536),(19732,65536),(19948,65536),(19952,65536),(19957,65536),(19997,65536),(20334,65536),(20442,65536),
(20443,65536),(20444,65536),(20540,65536),(20723,65536),(20730,65536),(20756,65536),(20768,65536),(21254,65536),(21640,65536),(22143,65536),(22144,65536),(22148,65536),
(22263,65536),(23022,65536),(23052,65536),(23053,65536),(23115,65536),(23217,65536),(23218,65536),(23387,65536),(23450,65536),(23511,65536),(23685,65536),(23696,65536),
(24436,65536),(24897,65536),(222233,65536),(255850,65536),(257055,65536),(257057,65536),(257058,65536),(257281,65536),(257888,65536),(258048,65536),(258687,65536),(259988,65536),
(260419,65536),(260931,65536),(260973,65536),(260993,65536),(260995,65536),(261208,65536),(261710,65536),(263230,65536),(263440,65536),(270919,65536)
ON DUPLICATE KEY UPDATE `groups` = `groups` | 65536;
