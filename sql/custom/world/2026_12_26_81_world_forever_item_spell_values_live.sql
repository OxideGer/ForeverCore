-- Classic 1.60 (Forever): potions, item, enchant and creature spells whose vanilla row in classic_spell_value still replaced live's value.
-- Live changed these spells in Forever's client or by hotfix (healing potions and food +25 % on 1 December, among others), and our
-- table kept the 1.12 number: the Healing Potion 450107 healed 455-585 where live heals 585-715, Skullforge Brand did 2 where live
-- does 21. Without the row the client's value counts, points and spell power factor, with its spread.
-- Live values: wowsims/forever spell data (github.com/wowsims/forever, MIT, 24 December), which agrees with live's public hotfix cache.
-- Each value was compared with the dice (base + die), so rows whose average already matched are in only if the average differs.
-- Kept on purpose:
--  * 18435 Flame Breath and 18500 Wing Buffet (Onyxia, tuned on these values), 9591 Acid Spit (the client value is one worked out for
--    its caster's level, 438.52), 10444 / 29469 / 29470 Flametongue Attack and 12976 Last Stand (the amount comes from a script),
--    18653 Siphon Health (heals by the row; live transfers the damage done).
--  * 10578, 12686, 13439, 13532, 14118, 18089, 18200, 19874, 21949: creatures cast these too (Thunder Clap of the Blackwood Warrior).
--    The row also carries the scaling with the creature's level; without it the core would give creatures the client number flat.
--  * the talent ranks 12320, 12880, 14143, 14521, 14524, 17106, 18462, 19507 (class spells, not items).
-- The rows go to classic_spell_value_holds_1219, as 2026_12_19_20 does. Safe to run again.

DROP TEMPORARY TABLE IF EXISTS `tmp_live_item_spells`;
CREATE TEMPORARY TABLE `tmp_live_item_spells` (`spell_id` INT UNSIGNED NOT NULL, `effect_index` TINYINT UNSIGNED NOT NULL, PRIMARY KEY (`spell_id`,`effect_index`));
INSERT INTO `tmp_live_item_spells` (`spell_id`,`effect_index`) VALUES
(3166,0), -- Lesser Intellect (Elixir of Wisdom 3383): 6, live 3
(7452,0), -- Minor Resistance: 1, live 2
(7455,0), -- Minor Stamina: 1, live 3
(7456,0), -- Minor Spirit: 1, live 3
(7778,0), -- Minor Agility: 1, live 3
(7780,0), -- Minor Strength: 1, live 3
(8313,0), -- Poison (Bite of Serra'kis 6904): 4, live 14
(9057,0), -- Firebolt (Red Whelp Gloves 7284): 15-25, live 40
(9796,0), -- Blight (Blight 7959): 50, live 100
(9796,1), -- Blight (Blight 7959): 15, live 30
(10368,0), -- Uther's Light Effect (Uther's Strength 11302): 200, live 216
(10373,0), -- Fatal Wound (Pendulum of Doom 9425): 250-350, live 311
(11790,0), -- Poison Cloud (Toxic Revenger 9453): 5, live 14
(11828,0), -- Forked Lighting: 147-167, live 162
(12278,0), -- Breath of Fire (Thunderbrew's Boot Flask 744): 50, live 75
(13184,0), -- Goblin Dragon Gun (Goblin Dragon Gun 10727): 61-69, live 70
(13237,0), -- Goblin Mortar (Goblin Mortar 10577): 383-517, live 462
(13438,0), -- Fireball (Excavator's Brand 9386): 40, live 51
(13438,1), -- Fireball (Excavator's Brand 9386): 3, live 4
(13442,0), -- Firebolt (Baron Charr's Sceptre 18671): 35, live 90
(13480,0), -- Shadow Bolt (Night Reaver 1318): 60-90, live 84
(13486,0), -- Wound (Bloodletter Scalpel 9511): 60-70, live 77
(13491,0), -- Pummel (Iron Knuckles 2942): 4, live 25
(13526,0), -- Corrosive Poison (Hookfang Shanker 11635): 7, live 13
(13527,0), -- Lightning Bolt (Supercharger Battle Axe 9486): 80-100, live 105
(13530,0), -- Corruption (Tainted Pierce 8225): 15, live 21
(13744,1), -- Blazing Emblem (Blazing Emblem 2802): 50, live 33
(15602,0), -- Lord General's Sword (Lord General's Sword 11817): 50, live 84
(15604,0), -- Second Wind (Second Wind 11819): 30, live 63
(15662,0), -- Fireball (Smoldering Claw 12243): 135, live 171
(15662,1), -- Fireball (Smoldering Claw 12243): 5, live 6
(15811,1), -- Attack Power 46 (Taut Dragonhide Shoulderpa 19389): 48, live 46
(15822,1), -- Dreamless Sleep (Dreamless Sleep Potion 12190): 300, live 375
(16403,0), -- Rend (Bleeding Crescent 6738): 9, live 17
(16408,0), -- Shadow Bolt (Darkwater Talwar 11121): 25, live 28
(16413,0), -- Fireball (Firebreather 10797): 70, live 77
(16413,1), -- Fireball (Firebreather 10797): 3, live 2
(16414,0), -- Drain Life (Wraith Scythe 11920): 45, live 49
(16433,0), -- Wound (Bloodfist 11744): 20, live 35
(16454,0), -- Searing Blast (Searing Needle 12531): 60, live 56
(16549,0), -- Fatal Wound (Blackhand Doomsaw 12583): 324-540, live 448
(16559,0), -- Flame Wrath (Flame Wrath 11809): 130-170, live 154
(16608,0), -- Drain Life (Demon Forged Breastplate 12628): 30, live 60
(16898,0), -- Blaze (Blazing Rapier 12777): 10, live 20
(17196,0), -- Seeping Willow (Seeping Willow 12969): 20, live 51
(17283,0), -- Smokey's Lighter (Smokey's Lighter 13171): 125, live 210
(17407,1), -- Wound (The Blackrock Slicer 13285): 6, live 13
(17447,0), -- Circle of Flame (Circle of Flame 11808): 75, live 79
(17447,1), -- Circle of Flame (Circle of Flame 11808): 75, live 79
(17448,0), -- Testament of Hope (Testament of Hope 13315): 500, live 616
(17483,1), -- Shadow Bolt (Demonshear 13348): 40, live 34
(17484,0), -- Skullforge Brand (Skullforge Reaver 13361): 2, live 21
(17484,1), -- Skullforge Brand (Skullforge Reaver 13361): 2, live 21
(17496,0), -- Crest of Retribution (Crest of Retribution 13375): 5-35, live 22
(17499,0), -- Surge of Strength: 50, live 53
(17501,0), -- Cannon Fire: 38-62, live 112
(17506,0), -- Soul Breaker (Soul Breaker 13408): 12, live 10
(17625,0), -- Unholy Aura (Runeblade of Baron Rivenda 13505): 20, live 60
(17712,0), -- Lifestone Healing (Lifestone 833): 300-700, live 800
(18081,0), -- Lightning Bolt (Gryphon Rider's Stormhamme 9651): 91-125, live 91
(18082,0), -- Fireball (Volcanic Hammer 12792): 100-128, live 228
(18082,1), -- Fireball (Volcanic Hammer 12792): 6, live 12
(18083,0), -- Firebolt (Galgann's Firehammer 9419): 80-112, live 77
(18084,0), -- Drain Life (Fist of the Damned 10804): 30, live 56
(18086,0), -- Firebolt (Force of Magma 11803): 150, live 182
(18092,0), -- Frost Blast (Shiver Blade 5182): 35, live 50
(18197,0), -- Poison (Serpent's Kiss 5426): 7, live 9
(18202,0), -- Rend (Bloodpike 13057): 11, live 14
(18204,0), -- Frost Blast (Cobalt Crusher 7730): 110-120, live 133
(18206,0), -- Fatal Wound (Diabolic Skiver 9475): 160-180, live 174
(18217,0), -- Shadow Bolt (Duskbringer 2205): 60-100, live 98
(18276,0), -- Frost Blast (Darrowspike 13984): 90, live 105
(18289,0), -- Creeping Mold (Gravestone War Axe 13983): 55, live 42
(18381,0), -- Cripple (Cursed Felblade 14145): -15, live -24
(18633,0), -- Weakening Disease (Frightskull Shaft 14531): 8, live 15
(18652,0), -- Siphon Health (Barovian Family Sword 14541): 30, live 49
(18656,0), -- Corruption (Ebon Hilt of Marduk 14576): 70, live 28
(18805,2), -- Recombobulate (Minor Recombobulator 4381): 150-250, live 128
(18817,0), -- Drain Life (Skullflame Shield 1168): 35, live 270
(18818,0), -- Flamestrike (Skullflame Shield 1168): 75-125, live 115
(18956,0), -- Restore Life (Orb of Soran'ruk 6898): 25, live 48
(19638,0), -- Prismstone (Prismcharm 15867): 20, live 27
(20586,0), -- Windreaper (Windreaper 15853): 10, live 21
(20587,0), -- Ragged John's Neverending Cup (Ragged John's Neverending  15873): -5, live -10
(20587,1), -- Ragged John's Neverending Cup (Ragged John's Neverending  15873): -5, live -10
(20587,2), -- Ragged John's Neverending Cup (Ragged John's Neverending  15873): 10, live 40
(20883,0), -- Arcane Blast (Joonho's Mercy 17054): 70, live 84
(21614,0), -- Vitality: 14, live 51
(21930,0), -- Winter's Might: 7, live 15
(21951,0), -- Fist of Stone (Fist of Stone 17733): 50, live 32
(21952,0), -- Poison (Claw of Celebras 17738): 9, live 13
(21956,0), -- Physical Protection (Mark of Resolution 17759): 350-650, live 780
(21961,0), -- Wound (Princess Theradras' Scepte 17766): 160, live 168
(22639,0), -- Eskhandar's Rake (Eskhandar's Left Claw 18202): 15, live 21
(23064,2), -- Recombobulate (Major Recombobulator 18637): 375-625, live 304
(23682,0), -- Heroism (Darkmoon Card: Heroism 19287): 120-180, live 198
(23797,0), -- Spirit: 20, live 22
(23864,0), -- Revitalize (set> 142): 30, live 18
(24360,1), -- Greater Dreamless Sleep (Greater Dreamless Sleep Po 20002): 525, live 656
(25067,0), -- Increase Healing 35: 30, live 35
(25114,0), -- Increased Mana Regen: 4, live 5
(25115,0), -- Increased Mana Regen: 8, live 10
(25116,0), -- Increased Mana Regen & Healing: 12, live 15
(25116,1), -- Increased Mana Regen & Healing: 25, live 30
(27499,0), -- Crusader's Wrath (set> 516): 95, live 65
(27499,1), -- Crusader's Wrath (set> 516): 95, live 65
(27655,0), -- Flame Lash (Heart of Wyrmthalak 22321): 120-180, live 140
(27775,0), -- The Furious Storm (set> 519): 95, live 65
(27775,1), -- The Furious Storm (set> 519): 95, live 65
(27779,0), -- Divine Protection (set> 514): 350, live 488
(27782,0), -- Nature's Bounty: 300, live 200
(27788,0), -- Rogue Armor Energize (set> 512): 35, live 20
(27851,0), -- Reduced Claw and Rake Cost (Idol of Ferocity 22397): -3, live -2
(27860,0), -- Engulfing Shadows (Blade of Eternal Darkness 17780): 100, live 112
(27860,1), -- Engulfing Shadows (Blade of Eternal Darkness 17780): 100, live 104
(28855,0), -- Reduced Maul and Swipe Cost (Idol of Brutality 23198): -30, live -20
(29502,0), -- Frost Arrow (Hurricane 2824): 31-45, live 8
(29638,0), -- Searing Arrow (Bow of Searing Arrows 2825): 18-26, live 28
(29639,0), -- Flaming Cannonball (Dwarven Hand Cannon 2099): 33-49, live 49
(29641,0), -- Shadow Shot (Dark Iron Rifle 16004): 18-26, live 26
(29644,0), -- Fire Blast (Galgann's Fireblaster 9412): 12-18, live 28
(29646,0), -- Quill Shot (Quillshooter 10567): 66-98, live 33
(29647,0), -- Flaming Shell (Shell Launcher Shotgun 13146): 18-26, live 38.5
(29653,0), -- Venom Shot (Venomstrike 6469): 31-45, live 28
(29655,0), -- Keeper's Sting (Verdant Keeper's Aim 17753): 15-21, live 28
(412202,0), -- Frost Ward: 165, live 330
(412205,0), -- Frost Ward: 290, live 580
(412207,0), -- Frost Ward: 470, live 940
(412209,0), -- Frost Ward: 675, live 1350
(412210,0), -- Frost Ward: 920, live 1840
(412214,0), -- Fire Ward: 165, live 330
(412218,0), -- Fire Ward: 290, live 580
(412230,0), -- Fire Ward: 470, live 940
(412231,0), -- Fire Ward: 675, live 1350
(412232,0), -- Fire Ward: 920, live 1840
(450107,0); -- Healing Potion (Greater Healing Potion 223914): 455-585, live 650

REPLACE INTO `classic_spell_value_holds_1219` SELECT v.* FROM `classic_spell_value` v JOIN `tmp_live_item_spells` t ON t.`spell_id` = v.`spell_id` AND t.`effect_index` = v.`effect_index`;
DELETE v FROM `classic_spell_value` v JOIN `tmp_live_item_spells` t ON t.`spell_id` = v.`spell_id` AND t.`effect_index` = v.`effect_index`;
DROP TEMPORARY TABLE `tmp_live_item_spells`;
