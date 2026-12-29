-- WoW Forever: two quest bug reports from Discord and two repeatable quests that could only be done once.
-- Safe to run again.

-- 1. Highway Robbery 79229 (Desolace, Discord 2026-12-25): the pillaged campsite should show one Extinguished Campfire and
--    two corpses; ours showed three campfires. Live has one campfire spot (EG Link object record, CC BY 4.0, place 47.5 54.7)
--    and the quest story names the dead. The two extra campfires become Human Skeletons on the same spots (the skeletons
--    added with the campfire, 417357 and 417359). Which skeleton models live uses there is ESTIMATED.
UPDATE `gameobject` SET `id` = 417357 WHERE `guid` = 47610001 AND `id` IN (417353, 417357);
UPDATE `gameobject` SET `id` = 417359 WHERE `guid` = 47610002 AND `id` IN (417353, 417359);

-- 2. Fish in a Bucket 5421 (Jinar'Zillen, Shadowprey Village, Discord 2026-12-25): the Drysnap Crawler 11562 that comes out
--    of a booby-trapped Shellfish Trap sat still. The traps lie under water, and the crawler could only walk the sea floor,
--    so it never went for a swimming player. VMaNGOS has it on land and in water (inhabit type 3, unit flag can swim).
--    The empty trap staying open is fixed in the core (game objects: consumable chest with no loot despawns once used).
UPDATE `creature_template_difficulty` SET `StaticFlags1` = `StaticFlags1` | 0x10000000 WHERE `Entry` = 11562;

-- 3. Orgrimmar Hallow's End treat quests: Incoming Gumdrop 8358 and Flexing for Nougat 8359 could be done only once, while
--    the other six emote quests of the set (8353-8357, 8360) repeat. VMaNGOS and the AllTheThings data have both repeatable.
UPDATE `quest_template_addon` SET `SpecialFlags` = `SpecialFlags` | 1 WHERE `ID` IN (8358, 8359);
