-- Self-bot profiles of the SelfBot Remaster module (src/modules/SelfBotRemaster), up to eight per account.
-- Safe to run again; unused without the module.
CREATE TABLE IF NOT EXISTS `selfbot_profile` (
  `account` int unsigned NOT NULL COMMENT 'account.id',
  `name` varchar(24) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `class` tinyint unsigned NOT NULL COMMENT 'ChrClasses id the profile was made for',
  `settings` varchar(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL COMMENT 'version;features;mode;role;steer;style',
  PRIMARY KEY (`account`,`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='SelfBot Remaster: saved switch profiles';
