-- Armor and attack power debuffs beside each other, as live (wowsims/forever, MIT, docs/evidence EV-0147, EV-0256 and tools/database/buffmanifest)

-- Puncture Armor (17315) and the Dazzling Longsword's Faerie Fire (13752) no longer replace the druid's Faerie Fire: the core decides which one
-- stays (ClassicArmorDebuff.h). Where two of these stay on a target together, only the strongest lowers its armor.
DELETE FROM `spell_group` WHERE `id` = 1400218 AND `spell_id` IN (13752, 17315);
DELETE FROM `spell_group` WHERE `id` = 1400940 AND `spell_id` IN (13752, 16928, 17315);
INSERT INTO `spell_group` (`id`, `spell_id`) VALUES
(1400940, 13752), (1400940, 16928), (1400940, 17315);

-- 1400942: flat attack power reductions on a target count once, the strongest: Demoralizing Roar, Demoralizing Shout, Demoralizing Screech,
-- Hex of Weakness (every rank, the client has no rank chain for it) and Vindication
-- 1400943: Battle Shout and a wolf's Furious Howl count once, the stronger
DELETE FROM `spell_group` WHERE `id` IN (1400942, 1400943);
INSERT INTO `spell_group` (`id`, `spell_id`) VALUES
(1400942, 99), (1400942, 1160), (1400942, 24423),
(1400942, 9035), (1400942, 19281), (1400942, 19282), (1400942, 19283), (1400942, 19284), (1400942, 19285),
(1400942, 440667),
(1400943, 6673), (1400943, 24604);
DELETE FROM `spell_group_stack_rules` WHERE `group_id` IN (1400942, 1400943);
INSERT INTO `spell_group_stack_rules` (`group_id`, `stack_rule`) VALUES
(1400942, 3), (1400943, 3);

-- Totem buffs of two shamans at different ranks count once (the client has no rank chain for them): 1400944 Stoneskin, 1400945 Windwall,
-- 1400946 Nature Resistance, 1400947 Flametongue Totem
DELETE FROM `spell_group` WHERE `id` BETWEEN 1400944 AND 1400947;
INSERT INTO `spell_group` (`id`, `spell_id`) VALUES
(1400944, 8072), (1400944, 8156), (1400944, 8157), (1400944, 10403), (1400944, 10404), (1400944, 10405),
(1400945, 15108), (1400945, 15109), (1400945, 15110),
(1400946, 10596), (1400946, 10598), (1400946, 10599),
(1400947, 8230), (1400947, 8250), (1400947, 10521), (1400947, 15036);
DELETE FROM `spell_group_stack_rules` WHERE `group_id` BETWEEN 1400944 AND 1400947;
INSERT INTO `spell_group_stack_rules` (`group_id`, `stack_rule`) VALUES
(1400944, 4), (1400945, 4), (1400946, 4), (1400947, 1);
