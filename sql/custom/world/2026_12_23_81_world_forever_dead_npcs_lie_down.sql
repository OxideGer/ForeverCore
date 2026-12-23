-- Dead NPCs that stood upright, ForeverCore #537 and part of #462. They get Permanent Feign Death (29266) like Dead Cultist 253372
-- and Peacekeeper Vaaniel 252155; its script lays the creature down and leaves the quest givers clickable.
--  * The quest text says they are dead: Night Elf Courier 268925 (Stonetalon Supply Run 86574, "The unfortunate body here ..."),
--    Fallen Adventurer 262016 (94350, "the body has clearly been here for quite some time"), Fallen Skyborne 270191 (7790, "these
--    two elves appear to have died").
--  * INFERRED from the name only (none has a script or a path): Slain Scarlet Crusader 217957, Rotting Dwarf Corpse 229018,
--    Mangled Corpse 255831, Diemetradon Corpse 261941, Dead Orc 264663.
-- Safe to run again.
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES
(268925,'29266'),
(262016,'29266'),
(270191,'29266'),
(217957,'29266'),
(229018,'29266'),
(255831,'29266'),
(261941,'29266'),
(264663,'29266')
ON DUPLICATE KEY UPDATE `auras` = VALUES(`auras`);
