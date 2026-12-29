-- WoW Forever: engineering devices and items whose use or equip effect did nothing on the server, because the client data only holds a dummy
-- and the rest is in the tooltip (src/server/scripts/Custom/Classic/world/classic_item_effects.cpp). Spell ids and numbers from the client
-- data. Safe to run again.
DELETE FROM `spell_script_names` WHERE `ScriptName` IN (
'classic_spell_item_use_corpse',
'classic_spell_item_loot_a_rang',
'classic_spell_item_goblin_glider',
'classic_spell_item_forever_poultryizer',
'classic_spell_item_stealthman',
'classic_spell_item_hyjal_transporter',
'classic_spell_item_crumbling_hearthstone',
'classic_spell_item_death_ray_versus_gnomes',
'classic_spell_item_testament_of_hope',
'classic_spell_item_diamond_flask',
'classic_spell_item_wolfshead_helm',
'classic_spell_item_idol_of_rejuvenation',
'classic_spell_item_idol_of_longevity',
'classic_spell_item_fire_ruby',
'classic_spell_item_fire_ruby_fire_ward');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1298497,'classic_spell_item_use_corpse'),              -- Spectral Essence 13544
(1322303,'classic_spell_item_use_corpse'),              -- Corpse Chopper 271217
(1271485,'classic_spell_item_loot_a_rang'),             -- Loot-A-Rang 260812
(1271049,'classic_spell_item_goblin_glider'),           -- Ultralight Goblin Glider 260825
(1270941,'classic_spell_item_forever_poultryizer'),     -- Gnomish Poultryizer 260824
(1271266,'classic_spell_item_stealthman'),              -- Stealthman 52 260827
(1269339,'classic_spell_item_hyjal_transporter'),       -- Dimensional Transporter - Mt. Hyjal 260823, EZ and SAF Field Transporter 260821
(1312670,'classic_spell_item_crumbling_hearthstone'),   -- Crumbling Hearthstone 282006
(13279,'classic_spell_item_death_ray_versus_gnomes'),   -- Gnomish Death Ray 10645
(17448,'classic_spell_item_testament_of_hope'),         -- Testament of Hope 13315
(363881,'classic_spell_item_diamond_flask'),            -- Diamond Flask 20130
(1322605,'classic_spell_item_wolfshead_helm'),          -- Wolfshead Helm 8345, on Shifting Power
(8936,'classic_spell_item_idol_of_rejuvenation'),       -- Idol of Rejuvenation 22398, on the ranks of Regrowth
(8938,'classic_spell_item_idol_of_rejuvenation'),
(8939,'classic_spell_item_idol_of_rejuvenation'),
(8940,'classic_spell_item_idol_of_rejuvenation'),
(8941,'classic_spell_item_idol_of_rejuvenation'),
(9750,'classic_spell_item_idol_of_rejuvenation'),
(9856,'classic_spell_item_idol_of_rejuvenation'),
(9857,'classic_spell_item_idol_of_rejuvenation'),
(9858,'classic_spell_item_idol_of_rejuvenation'),
(28847,'classic_spell_item_idol_of_longevity'),         -- Idol of Longevity 23004
(24389,'classic_spell_item_fire_ruby'),                 -- Fire Ruby 20036
(543,'classic_spell_item_fire_ruby_fire_ward'),         -- on the ranks of Fire Ward
(8457,'classic_spell_item_fire_ruby_fire_ward'),
(8458,'classic_spell_item_fire_ruby_fire_ward'),
(10223,'classic_spell_item_fire_ruby_fire_ward'),
(10225,'classic_spell_item_fire_ruby_fire_ward');
