-- WoW Forever: chance-on-hit rates as live, in procs per minute on the weapon's own speed (Player::CastItemCombatSpell).
-- Source: wowsims/forever (MIT, https://github.com/wowsims/forever), tools/database/overrides/weapon_procs.go, gear_proc_rates.go and
-- enchant_procs.go at 81ff9b7 (24 December 2026), measured in the Forever Warcraft Logs reports; the evidence id is on each line.
-- Most of these weapons had no rate of their own here, so the server fell back to the weapon speed rule: about one proc a minute, on
-- white swings only. Live is mostly two a minute, some four or five, a few less than one. The others move from the vanilla rate or from
-- an older count to the newest one. Raid weapons set in 2026_12_12_80 keep their rates. Rates wowsims only carries over from vanilla (Thunderfury, Nightfall, Sulfuras ...) are left alone.
-- Safe to run again.
INSERT INTO `item_template_addon` (`Id`,`SpellPPMChance`) VALUES
(1318,1.95), -- Night Reaver: spell 13480, was 0, EV-0136
(8708,1.95), -- Hammer of Expertise: spell 1317432, was 0, EV-0136
(18324,1.95), -- Waveslicer: spell 1302166, was 0, EV-0136
(274271,2), -- Deadhead Blade: spell 1293518, was 0, EV-0136
(7730,2), -- Cobalt Crusher: spell 18204, was 0, EV-0136
(2256,0.95), -- Skeletal Club: spell 13440, was 0, EV-0136
(9485,1), -- Vibroblade: spell 1293005, was 0, EV-0136
(15814,1), -- Hameya's Slayer: spell 16406, was 0, EV-0136
(3194,1.95), -- Black Malice: spell 1292155, was 0, EV-0136
(6909,2), -- Strike of the Hydra: spell 1292657, was 0, EV-0136
(14024,2.05), -- Frightalon: spell 19755, was 0, EV-0136
(17738,2), -- Claw of Celebras: spell 21952, was 0, EV-0136
(8190,0.95), -- Hanzo Sword: spell 16405, was 0, EV-0136
(2299,0.95), -- Burning War Axe: spell 18199, was 0, EV-0136
(2825,4.9), -- Bow of Searing Arrows: spell 29638, was 5.4, EV-0136
(9379,2.05), -- Sang'thraze the Deflector: spell 1294243, was 0, EV-0136
(9446,3.95), -- Electrocutioner Leg: spell 1292851, was 4.25, EV-0136
(10761,2.95), -- Coldrage Dagger: spell 1293790, was 2.85, EV-0136
(10772,2), -- Glutton's Cleaver: spell 18075, was 0, EV-0136
(11121,2.95), -- Darkwater Talwar: spell 16408, was 0, EV-0136
(11816,2), -- Angerforge's Battle Axe: spell 1300783, was 0, EV-0153
(11817,2), -- Lord General's Sword: spell 15602, was 2.1, EV-0136
(14145,2.05), -- Cursed Felblade: spell 18381, was 0, EV-0136
(279876,2), -- Plaguefang: spell 1309315, was 0, EV-0153
(286430,2), -- Toofbreaker: spell 1320269, was 1.95, EV-0136
(5752,2.05), -- Wyvern Tailspike: spell 16400, was 0, EV-0153
(8223,1.1), -- Blade of the Basilisk: spell 10351, was 0, EV-0153
(13953,1.45), -- Silent Fang: spell 1293654, was 0, EV-0153
(2000,1), -- Archeus: spell 18091, was 0, EV-0153
(6738,1), -- Bleeding Crescent: spell 16403, was 0, observed
(17752,1.95), -- Satyr's Lash: spell 1292155, was 2.1, observed
(809,1), -- Bloodrazor: spell 17504, was 0, EV-0136
(1263,0.95), -- Brain Hacker: spell 17148, was 1, EV-0132
(1265,0.95), -- Scorpion Sting: spell 18208, was 0, EV-0136
(5197,1.95), -- Cookie's Tenderizer: spell 1292008, was 0, EV-0136
(5756,2), -- Sliverblade: spell 1293653, was 0, EV-0136
(9372,1.45), -- Sul'thraze the Lasher: spell 1294430, was 1.5, EV-0136
(12992,2), -- Searing Blade: spell 1299850, was 0, EV-0136
(13032,1), -- Sword of Corruption: spell 17510, was 1.4, EV-0136
(13035,1), -- Serpent Slicer: spell 17511, was 0, EV-0136
(13246,1.05), -- Argent Avenger: spell 17352, was 1, EV-0126
(281665,2.95), -- Twilight Forgehammer: spell 1312176, was 0, EV-0136
(286650,1.95), -- Pyromancer's Baton: spell 1320925, was 0, EV-0136
(647,1), -- Destiny: spell 17152, was 1.2, EV-0132
(14541,1.9), -- Barovian Family Sword: spell 18652, was 0, EV-0179
(12592,1), -- Blackblade of Shahram: spell 16602, was 1.15, EV-0125
(10623,3), -- Winter's Bite: spell 13439, was 0, EV-0186
(10626,2), -- Ragehammer: spell 12686, was 0, EV-0186
(12590,0.5), -- Felstriker: spell 16551, was 1, EV-0136
(13401,2.05), -- The Cruel Hand of Timmy: spell 17505, was 0, EV-0136
(14555,1.95), -- Alcor's Sunrazor: spell 18833, was 1.3, EV-0221
(12528,1.05), -- The Judge's Gavel: spell 56, was 0, EV-0221
(2291,1), -- Kang the Decapitator: spell 17153, was 0, EV-0136
(6622,2), -- Sword of Zeal: spell 8191, was 0, EV-0175
(9425,1), -- Pendulum of Doom: spell 10373, was 1.05, EV-0136
(9486,2.1), -- Supercharger Battle Axe: spell 13527, was 0, EV-0136
(11920,3.8), -- Wraith Scythe: spell 16414, was 0, EV-0153
(14576,1.95), -- Ebon Hilt of Marduk: spell 18656, was 1.8, EV-0234
(2243,1), -- Hand of Edward the Odd: spell 18803, was 2, EV-0234
(7959,1), -- Blight: spell 9796, was 0, EV-0234
(13408,1.95), -- Soul Breaker: spell 17506, was 2.6, EV-0234
(18498,2.05), -- Hedgecutter: spell 1302344, was 0, EV-0183
(899,1), -- Venom Web Fang: spell 18077, was 0, EV-0183
(12531,2.95), -- Searing Needle: spell 16454, was 0, EV-0183
(19323,1), -- The Unstoppable Force: spell 23454, was 0, EV-0183
(3336,0.95), -- Flesh Piercer: spell 18078, was 0, EV-0183
(14531,3), -- Frightskull Shaft: spell 18633, was 0, EV-0183
(19100,1.3), -- Electrified Dagger: spell 23592, was 0, EV-0183
(13399,2), -- Gargoyle Shredder Talons: spell 1320824, was 0, EV-0183
(811,1.9), -- Axe of the Deep Woods: spell 18104, was 0.8, EV-0146
(869,2.75), -- Dazzling Longsword: spell 13752, was 2.8, EV-0136
(934,1.25), -- Stalvan's Reaper: spell 13524, was 0, EV-0136
(937,1.05), -- Black Duskwood Staff: spell 18138, was 0, EV-0136
(1727,1.05), -- Sword of Decay: spell 13528, was 0, EV-0136
(2164,1.5), -- Gut Ripper: spell 18107, was 1.55, EV-0136
(2942,1.95), -- Iron Knuckles: spell 13491, was 0, EV-0136
(4090,2.15), -- Mug O' Hurt: spell 13496, was 0, EV-0183
(7710,2), -- Loksey's Training Stick: spell 1293482, was 0, EV-0136
(7753,0.9), -- Bloodspiller: spell 18200, was 0, EV-0136
(7961,2), -- Phantom Blade: spell 9806, was 0, EV-0136
(8006,3.55), -- The Ziggler: spell 13482, was 0, EV-0136
(8225,2.05), -- Tainted Pierce: spell 13530, was 2.15, EV-0136
(9467,2.05), -- Gahz'rilla Fang: spell 3742, was 2.1, EV-0136
(9475,1.85), -- Diabolic Skiver: spell 18206, was 0, EV-0153
(9651,1.9), -- Gryphon Rider's Stormhammer: spell 18081, was 0, EV-0136
(10758,1.95), -- X'caliboar: spell 1293787, was 0, EV-0136
(10797,2.05), -- Firebreather: spell 16413, was 0, EV-0136
(10803,2), -- Blade of the Wretched: spell 18088, was 2.6, EV-0136
(10804,3.05), -- Fist of the Damned: spell 18084, was 0, EV-0136
(10805,1.8), -- Eater of the Dead: spell 1299869, was 0, EV-0136
(12583,1), -- Blackhand Doomsaw: spell 16549, was 0, EV-0178
(13016,1), -- Killmaim: spell 13318, was 0, EV-0136
(13198,2), -- Hurd Smasher: spell 17308, was 0, EV-0177
(13285,1.95), -- The Blackrock Slicer: spell 17407, was 0, EV-0136
(13361,2), -- Skullforge Reaver: spell 17484, was 1.95, EV-0121
(13393,2), -- Malown's Slam: spell 17500, was 0, EV-0150
(13952,2), -- Iceblade Hacker: spell 1298416, was 1.9, EV-0136
(14487,1.95), -- Bonechill Hammer: spell 18276, was 0, EV-0136
(272999,3.05), -- Barbaric Crossbow: spell 1291551, was 3.45, EV-0136
(273819,3.05), -- Boneslicer: spell 1292573, was 0, EV-0136
(274265,2.1), -- Brush Cutter: spell 1293518, was 0, EV-0136
(274484,2.1), -- Axe of Inevitable Ruin: spell 1294226, was 0, EV-0136
(12791,1.95), -- Barman Shanker: spell 1300787, was 0, EV-0146
(3822,1.95), -- Runic Darkblade: spell 16409, was 0, EV-0183
(810,4.65), -- Hammer of the Northern Wind: spell 13439, was 0, observed
(871,1.75), -- Flurry Axe: spell 18797, was 1.65, observed
(2099,4), -- Dwarven Hand Cannon: spell 29639, was 4.3, observed
(3078,2.1), -- Naga Heartpiercer: spell 1292647, was 2.2, observed
(4446,3.9), -- Blackvenom Blade: spell 13518, was 0, observed
(4449,2.1), -- Naraxis' Fang: spell 16400, was 0, observed
(6469,1.85), -- Venomstrike: spell 29653, was 2.05, observed
(6681,2.05), -- Thornspike: spell 1293183, was 0, observed
(9412,4), -- Galgann's Fireblaster: spell 29644, was 4.25, observed
(10567,2.95), -- Quillshooter: spell 29646, was 2.9, observed
(11635,2), -- Hookfang Shanker: spell 13526, was 0, observed
(13057,1), -- Bloodpike: spell 18202, was 0, observed
(13146,3.95), -- Shell Launcher Shotgun: spell 29647, was 0, observed
(278219,1.95), -- Featherstorm Longbow: spell 1306765, was 0, observed
(13204,3), -- Bashguuder: spell 17315, was 0, observed
(13218,1), -- Fang of the Crystal Spider: spell 17331, was 0, observed
(13286,1.95), -- Rivenspike: spell 17315, was 1, observed
(13984,2), -- Darrowspike: spell 18276, was 0, observed
(274952,1.95), -- Jom-jom's Gabbar: spell 1295736, was 0, observed
(275439,1.95), -- Blunderflame Bone Bow: spell 1296730, was 0, observed
(282561,5.25), -- Siegebreaker's Blaster: spell 1314040, was 0, observed
(282703,4), -- Needletooth's Needletooth: spell 1314305, was 0, observed
(285102,4.05), -- Darkmist Dirk: spell 1317583, was 0, observed
(12794,1), -- Masterwork Stormhammer: spell 16921, was 0, observed
(12969,2.1), -- Seeping Willow: spell 17196, was 0.9, observed
(12621,3.85), -- Demonfork: spell 16603, was 0, EV-0228
(284386,1), -- Whipfang's Skinsearer: spell 1316039, was 0, observed
(2163,1), -- Shadowblade: spell 18138, was 0, observed
(15418,2), -- Shimmering Platinum Warhammer: spell 19874, was 0, observed
(10627,2.95), -- Bludgeon of the Grinning Dog: spell 1300209, was 0, observed
(11902,1.95), -- Linken's Sword of Mastery: spell 18089, was 0, observed
(1726,0.85), -- Poison-tipped Bone Spear: spell 16401, was 0, observed
(285332,2.45), -- Puncturing Spear: spell 1318250, was 0, observed
(11809,1.9), -- Flame Wrath: spell 16559, was 0, EV-0136
(12469,4.8), -- Mutilator: spell 10370, was 0, EV-0145
(18538,2.05), -- Treant's Bane: spell 1302354, was 0, EV-0271
(10628,1.95), -- Deathblow: spell 1300185, was 0, EV-0285
(17075,0.95), -- Vis'kag the Bloodletter: spell 1305394, was 0.6, EV-0293
(18202,2), -- Eskhandar's Left Claw: spell 22639, was 0, EV-0293
(18203,1.5), -- Eskhandar's Right Claw: spell 22640, was 0, EV-0293
(870,0.95), -- Fiery War Axe: spell 18796, was 0, EV-0136
(1982,1.95), -- Nightblade: spell 18211, was 2, EV-0136
(13051,1), -- Witchfury: spell 18214, was 0, EV-0136
(13054,1), -- Grim Reaper: spell 14126, was 0, EV-0136
(12792,0.5), -- Volcanic Hammer: spell 18082, was 0, observed
(273841,1.9), -- Twilight Maul: spell 1292679, was 1.85, observed
(279895,2.95), -- Ironforge Greathammer: spell 1322295, was 3.3, observed
(17068,2), -- Deathbringer: spell 1305398, was 0.8, observed
(18348,2), -- Quel'Serrar: spell 22850, was 1.75, EV-0298
(280207,2.25), -- Amalgamation Splitter: spell 1308463, was 0, EV-0299
(15853,2), -- Windreaper: spell 20586, was 0, EV-0300
(278957,3), -- Buriza-Do Kyanon: spell 1309005, was 0, observed
(278665,4.2), -- Riftbite: spell 1309191, was 0, EV-0316
(9386,2), -- Excavator's Brand: spell 13438, was 0, EV-0318
(13053,0.95), -- Doombringer: spell 18211, was 0, observed
(12777,1), -- Blazing Rapier: spell 16898, was 0, EV-0319
(1728,1.9), -- Teebu's Blazing Longsword: spell 1300753, was 0, observed
(5616,2.05), -- Gutwrencher: spell 1294426, was 0, observed
(7736,0.45), -- Fight Club: spell 1293654, was 0, observed
(11608,0.2), -- Dark Iron Pulverizer: spell 15283, was 0, observed
(12243,1.8), -- Smoldering Claw: spell 15662, was 0, observed
(12790,0.5), -- Arcanite Champion: spell 16916, was 0, observed
(16004,4.9), -- Dark Iron Rifle: spell 29641, was 0, observed
(17002,1.05), -- Ichor Spitter: spell 17511, was 0, observed
(18755,1.9), -- Xorothian Firestick: spell 1302343, was 0, observed
(2205,1.9), -- Duskbringer: spell 18217, was 0, observed
(6331,1.05), -- Howling Blade: spell 13490, was 0, observed
(7954,0.7), -- The Shatterer: spell 13534, was 0, observed
(284050,1.1) -- High Elf's Recurve: spell 1314888, was 0, observed
ON DUPLICATE KEY UPDATE `SpellPPMChance`=VALUES(`SpellPPMChance`);

-- Equip effects whose client row says 100 % and no rate, so every hit fired them.
--   1291686 Firebelcher 4.05 a minute, 1302348 Mana Channeling Wand 4.15 a minute (wand shots); EV-0136.
--   1301123 The Gladiator, 4 pieces: 7.2 % of melee hits (EV-0166). 1299740 Bloodmail Regalia, 3 pieces: 10.7 % of white swings (EV-0167).
--   1299737 Necropile Raiment, 3 pieces: 13.9 % of harmful spell hits (EV-0168).
--   Spell effects that every harmful (or healing) spell set off, now a minute rate on the cast time, at least 1.5 s:
--   1300781 Kindling Stave 1.85, 1302190 Energetic Rod 2.05, 1299948 Spire of Hakkar 1.85, 1294644 Farraki Kris 1.75, 1293980 Galgann's
--   Firehammer 2, 1297085 Depleted Eye of Influence 0.9, 1305732 Matron's Call 3.75 (heals), 1324318 / 1324323 Violet Sorcerer's Vestments
--   4 and 5 pieces 1 and 0.95; 1324684 Defias Enforcer's Garb 5 pieces 1 (melee hits) (EV-0219, 0239, 0321, 0307, 0169, 0170).
--   1300435 Moonshadow Stave 1.6 (was 1.5), 1318159 Highborne Research Tablet 2.95 on weapon hits (was 2.6).
--   15600 Hand of Justice 1 %, 1301046 Ironfoe 3 %: the client's 3 % and 6 % are the chances against Dwarves and Orcs, which
--   spell_versus_bonus already multiplies in, so they read 9 % and 12 % there and 3 % and 6 % on anyone else (EV-0007).
--   23689 Darkmoon Card: Heroism: 2 a minute, was 3, twice that in Strongholds and Cities (EV-0291): the row holds the doubled rate.
DELETE FROM `spell_proc` WHERE `SpellId` IN (1291686,1302348,1301123,1299740,1299737,23689,15600,1301046,1300781,1302190,1299948,1294644,
1293980,1297085,1305732,1324318,1324323,1324684);
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(1291686,0,0,0,0,0,0,0,0,1,2,0,0,0,4.05,0,0,0),
(1302348,0,0,0,0,0,0,0,0,1,2,0,0,0,4.15,0,0,0),
(1301123,0,0,0,0,0,0,0,0,1,2,0,0,0,0,7.2,0,0),
(1299740,0,0,0,0,0,0,0,0,1,2,0,0,0,0,10.7,0,0),
(1299737,0,0,0,0,0,0,0,0,5,2,0,0,0,0,13.9,0,0),
(15600,0,0,0,0,0,0,0,0,1,2,0,0,0,0,1,0,0),
(1301046,0,0,0,0,0,0,0,0,1,2,0,0,0,0,3,0,0),
(1300781,0,0,0,0,0,0,0,0,5,2,0,0,0,1.85,0,0,0),
(1302190,0,0,0,0,0,0,0,0,1,2,0,0,0,2.05,0,0,0),
(1299948,0,0,0,0,0,0,0,0,5,2,0,0,0,1.85,0,0,0),
(1294644,0,0,0,0,0,0,0,0,5,2,0,0,0,1.75,0,0,0),
(1293980,0,0,0,0,0,0,0,0,5,2,0,0,0,2,0,0,0),
(1297085,0,0,0,0,0,0,0,0,5,2,0,0,0,0.9,0,0,0),
(1305732,0,0,0,0,0,0,0,0,6,2,0,0,0,3.75,0,0,0),
(1324318,0,0,0,0,0,0,0,0,1,2,0,0,0,1,0,0,0),
(1324323,0,0,0,0,0,0,0,0,1,2,0,0,0,0.95,0,0,0),
(1324684,0,0,0,0,0,0,0,0,1,2,0,0,0,1,0,0,0),
(23689,0,0,0,0,0,0,0,0,1,2,0,0,0,4,0,0,0);
UPDATE `spell_proc` SET `ProcsPerMinute`=1.6 WHERE `SpellId`=1300435;
UPDATE `spell_proc` SET `ProcsPerMinute`=2.95 WHERE `SpellId`=1318159;

-- "This chance is doubled in ...": the client holds the doubled chance, scripts drop half of the procs elsewhere. Lion Horn 5 %, Heroism 2 a
-- minute (Strongholds and Cities), Uther's Strength 2 % (Wasteland and Haunted areas)
DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('classic_spell_item_stronghold_doubled_proc','classic_spell_item_haunted_doubled_proc');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(20847,'classic_spell_item_stronghold_doubled_proc'),
(23689,'classic_spell_item_stronghold_doubled_proc'),
(8397,'classic_spell_item_haunted_doubled_proc');

-- Weapon enchants: Lifestealing 4 a minute (was 6), Icy Chill 1 a minute (was 1.6)
UPDATE `spell_enchant_proc_data` SET `ProcsPerMinute`=4 WHERE `EnchantID`=1898;
UPDATE `spell_enchant_proc_data` SET `ProcsPerMinute`=1 WHERE `EnchantID`=1894;
