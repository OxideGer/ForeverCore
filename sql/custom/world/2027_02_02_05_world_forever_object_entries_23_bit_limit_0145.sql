-- 0.1.45.1 hotfix: the seven released object entries the game can't carry, moved under the 23-bit limit. An object's id (GUID)
-- has room for entries up to 8388607; a higher entry reaches the client as a different, unknown number, so the object has no
-- name and gives no spell focus, and these quests could not be done: Carnage 98283 (Offering Stone), Water of Hyjal 93830,
-- Call of Water red 94499 and blue 94500, 95273 (Deadwood Shallows), Bait the Beast 93444, Dutiful Steps 92872.
--   48198900 -> 8380400  Offering Stone (focus 2326)                    2026_12_20_10
--   48198901-48198906 -> 8380401-8380406  the six spell focuses         2026_12_20_12
-- Same numbers as 2027_02_02_04, which also moves the three unreleased objects (boat, gong, journal) and runs before this file
-- wherever both are new; whichever runs second finds nothing left to move. Safe to run again.
-- Rows touched are kept in forever_entry23h_*_1230 so the undo is exact.
DROP TEMPORARY TABLE IF EXISTS `tmp_entry23h_map`;
CREATE TEMPORARY TABLE `tmp_entry23h_map` (`old` INT UNSIGNED PRIMARY KEY, `new` INT UNSIGNED NOT NULL);
INSERT INTO `tmp_entry23h_map` VALUES (48198900,8380400),(48198901,8380401),(48198902,8380402),(48198903,8380403),(48198904,8380404),
(48198905,8380405),(48198906,8380406);

CREATE TABLE IF NOT EXISTS `forever_entry23h_tmpl_1230` LIKE `gameobject_template`;
CREATE TABLE IF NOT EXISTS `forever_entry23h_addon_1230` LIKE `gameobject_template_addon`;
CREATE TABLE IF NOT EXISTS `forever_entry23h_locale_1230` LIKE `gameobject_template_locale`;
CREATE TABLE IF NOT EXISTS `forever_entry23h_qitem_1230` LIKE `gameobject_questitem`;
CREATE TABLE IF NOT EXISTS `forever_entry23h_qstart_1230` LIKE `gameobject_queststarter`;
CREATE TABLE IF NOT EXISTS `forever_entry23h_qend_1230` LIKE `gameobject_questender`;
CREATE TABLE IF NOT EXISTS `forever_entry23h_spawn_1230` LIKE `gameobject`;
CREATE TABLE IF NOT EXISTS `forever_entry23h_cond_1230` LIKE `conditions`;
CREATE TABLE IF NOT EXISTS `forever_entry23h_sai_1230` LIKE `smart_scripts`;
INSERT IGNORE INTO `forever_entry23h_tmpl_1230` SELECT t.* FROM `gameobject_template` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`entry`;
INSERT IGNORE INTO `forever_entry23h_addon_1230` SELECT t.* FROM `gameobject_template_addon` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`entry`;
INSERT IGNORE INTO `forever_entry23h_locale_1230` SELECT t.* FROM `gameobject_template_locale` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`entry`;
INSERT IGNORE INTO `forever_entry23h_qitem_1230` SELECT t.* FROM `gameobject_questitem` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`GameObjectEntry`;
INSERT IGNORE INTO `forever_entry23h_qstart_1230` SELECT t.* FROM `gameobject_queststarter` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`id`;
INSERT IGNORE INTO `forever_entry23h_qend_1230` SELECT t.* FROM `gameobject_questender` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`id`;
INSERT IGNORE INTO `forever_entry23h_spawn_1230` SELECT t.* FROM `gameobject` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`id`;
INSERT IGNORE INTO `forever_entry23h_cond_1230` SELECT c.* FROM `conditions` c JOIN `tmp_entry23h_map` m
  ON (c.`ConditionTypeOrReference`=30 AND c.`ConditionValue1`=m.`old`)
  OR (c.`ConditionTypeOrReference`=31 AND c.`ConditionValue1`=5 AND c.`ConditionValue2`=m.`old`)
  OR (c.`SourceTypeOrReferenceId`=22 AND c.`SourceId`=1 AND c.`SourceEntry`=m.`old`);
INSERT IGNORE INTO `forever_entry23h_sai_1230` SELECT s.* FROM `smart_scripts` s JOIN `tmp_entry23h_map` m ON m.`old`=s.`entryorguid` AND s.`source_type`=1;

-- templates: a copy under the new entry, then the old one goes
DROP TEMPORARY TABLE IF EXISTS `tmp_entry23h_tmpl`;
CREATE TEMPORARY TABLE `tmp_entry23h_tmpl` SELECT t.* FROM `gameobject_template` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`entry`;
UPDATE `tmp_entry23h_tmpl` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`entry` SET t.`entry`=m.`new`;
DELETE t FROM `gameobject_template` t JOIN `tmp_entry23h_tmpl` n ON n.`entry`=t.`entry`;
INSERT INTO `gameobject_template` SELECT * FROM `tmp_entry23h_tmpl`;
DELETE t FROM `gameobject_template` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`entry`;
DROP TEMPORARY TABLE IF EXISTS `tmp_entry23h_tmpl`;

UPDATE `gameobject_template_addon` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`entry` SET t.`entry`=m.`new`;
UPDATE `gameobject_template_locale` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`entry` SET t.`entry`=m.`new`;
UPDATE `gameobject_questitem` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`GameObjectEntry` SET t.`GameObjectEntry`=m.`new`;
UPDATE `gameobject_queststarter` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`id` SET t.`id`=m.`new`;
UPDATE `gameobject_questender` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`id` SET t.`id`=m.`new`;
UPDATE `gameobject` t JOIN `tmp_entry23h_map` m ON m.`old`=t.`id` SET t.`id`=m.`new`;
UPDATE `conditions` c JOIN `tmp_entry23h_map` m ON c.`ConditionTypeOrReference`=30 AND c.`ConditionValue1`=m.`old` SET c.`ConditionValue1`=m.`new`;
UPDATE `conditions` c JOIN `tmp_entry23h_map` m ON c.`ConditionTypeOrReference`=31 AND c.`ConditionValue1`=5 AND c.`ConditionValue2`=m.`old` SET c.`ConditionValue2`=m.`new`;
UPDATE `conditions` c JOIN `tmp_entry23h_map` m ON c.`SourceTypeOrReferenceId`=22 AND c.`SourceId`=1 AND c.`SourceEntry`=m.`old` SET c.`SourceEntry`=m.`new`;
UPDATE `smart_scripts` s JOIN `tmp_entry23h_map` m ON m.`old`=s.`entryorguid` AND s.`source_type`=1 SET s.`entryorguid`=m.`new`;
DROP TEMPORARY TABLE IF EXISTS `tmp_entry23h_map`;
