-- A container can hold the same item in two loot slots (two stacks). The key had no slot number, so saving that container's loot
-- failed as a whole and the container was filled again after a restart. Safe to run again.
ALTER TABLE `item_loot_items` DROP PRIMARY KEY, ADD PRIMARY KEY (`container_id`,`item_type`,`item_id`,`item_index`);
