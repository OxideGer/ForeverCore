-- The rotation a character's player wrote or imported for the SelfBot Remaster module (src/modules/SelfBotRemaster), one per character.
-- Safe to run again; unused without the module. The text is described in Rules/Rotation.h.
CREATE TABLE IF NOT EXISTS `selfbot_rotation` (
  `guid` bigint unsigned NOT NULL COMMENT 'characters.guid',
  `name` varchar(24) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `rotation` varchar(1400) CHARACTER SET ascii COLLATE ascii_bin NOT NULL COMMENT 'version;class;tree;fill;line;line...',
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='SelfBot Remaster: own rotations';
