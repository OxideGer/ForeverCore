-- Classic dungeon and raid entrances: no server portal objects, as on live (GitHub #520, D4rd0's report and his PR #522).
-- The blue "Instance Portal" objects 1100000/1100001 were added here: retail spawns of retail-only portals (2026_09_28_18) and one
-- at each classic entrance trigger. The classic client draws its own portal at these entrances, so ours showed doubled, turned or
-- floating next to it. Live spawns no portal object at any classic entrance: EG Link's object data (CC BY 4.0, Efficient Games,
-- every wowf build to 1.60.1.71619, the objects players' clients were sent) has Instance Portals only at the Forever dungeons and
-- raids (617475, 620182, 620184, 630537, 630538, 630546, 630766), which stay. The teleports are area triggers and do not need
-- these objects. The removed rows are kept in `gameobject_backup_1225_portals`. Safe to run again.
CREATE TABLE IF NOT EXISTS `gameobject_backup_1225_portals` LIKE `gameobject`;
INSERT IGNORE INTO `gameobject_backup_1225_portals` SELECT * FROM `gameobject` WHERE `id` IN (1100000,1100001);
DELETE FROM `gameobject_addon` WHERE `guid` IN (SELECT `guid` FROM `gameobject` WHERE `id` IN (1100000,1100001));
DELETE FROM `gameobject` WHERE `id` IN (1100000,1100001);
