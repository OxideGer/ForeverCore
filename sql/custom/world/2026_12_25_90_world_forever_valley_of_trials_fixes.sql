-- Valley of Trials (public issue #669, DeadDreams86).
-- Mottled Boar 3098 dropped Elixir of Endless Opportunity 289087, Scroll of Endless Speed 289330 and Elixir of Endless Intellect 289082. Our
--    2026_11_20_72 took them from EG Link loot data, but every one of those drops is from build 70532 (pre-launch, where the
--    same 9 boars "dropped" 33 different 288xxx-289xxx items). From 70790 on, 80 more boar kills in EG Link show none of them,
--    and Wowhead lists both as not available to players. Data from Efficient Games (CC BY 4.0), picked and compared.
-- Safe to run again.
DELETE FROM `creature_loot_template` WHERE `Entry` = 3098 AND `ItemType` = 0 AND `Item` IN (289082,289087,289330);
