-- Classic 1.60 (Forever): quests that pay another amount of money than on live.
-- Amounts: the quest data the live server sends (builds 70888 to 71619). Whenever it holds an amount, players were paid exactly that:
-- 848 of 848 quests with a recorded hand-in. Where it holds 0 it says nothing (18 such quests were paid): those are left alone here.
-- 286 quests get live's amount (most of them level 48 to 60; 88 were seen going up in build 70888) and 58 quests without a fixed amount of their own
-- get one; 91902 and 91907 from their recorded hand-ins. Quests that cost money already match and are not touched.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0. Only the amounts are changed. Safe to run again.

UPDATE `quest_classic_money` SET `RewardMoney`=9263 WHERE `ID`=162; -- Rise of the Silithid: 0 -> 9263
UPDATE `quest_classic_money` SET `RewardMoney`=10000 WHERE `ID`=212; -- A Meal Served Cold: 15000 -> 10000
UPDATE `quest_classic_money` SET `RewardMoney`=400 WHERE `ID`=421; -- Prove Your Worth: 350 -> 400
UPDATE `quest_classic_money` SET `RewardMoney`=14500 WHERE `ID`=656; -- Summoning the Princess: 0 -> 14500
UPDATE `quest_classic_money` SET `RewardMoney`=12263 WHERE `ID`=939; -- Flute of Xavaric: 0 -> 12263
UPDATE `quest_classic_money` SET `RewardMoney`=16783 WHERE `ID`=978; -- Moontouched Wildkin: 8500 -> 16783
UPDATE `quest_classic_money` SET `RewardMoney`=1400 WHERE `ID`=1090; -- Gerenzo's Orders: 0 -> 1400
UPDATE `quest_classic_money` SET `RewardMoney`=13419 WHERE `ID`=1125; -- The Spirits of Southwind: 0 -> 13419
UPDATE `quest_classic_money` SET `RewardMoney`=15750 WHERE `ID`=1126; -- Hive in the Tower: 0 -> 15750
UPDATE `quest_classic_money` SET `RewardMoney`=13419 WHERE `ID`=2623; -- The Swamp Talker: 0 -> 13419
UPDATE `quest_classic_money` SET `RewardMoney`=19819 WHERE `ID`=2681; -- The Stones That Bind Us: 0 -> 19819
UPDATE `quest_classic_money` SET `RewardMoney`=17050 WHERE `ID`=2721; -- Kirith: 0 -> 17050
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=2744; -- The Demon Hunter: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=11813 WHERE `ID`=2783; -- Petty Squabbles: 0 -> 11813
UPDATE `quest_classic_money` SET `RewardMoney`=5525 WHERE `ID`=2844; -- The Giant Guardian: 0 -> 5525
UPDATE `quest_classic_money` SET `RewardMoney`=7850 WHERE `ID`=2877; -- Skulk Rock Clean-up: 5000 -> 7850
UPDATE `quest_classic_money` SET `RewardMoney`=20069 WHERE `ID`=2937; -- Summoning Shadra: 0 -> 20069
UPDATE `quest_classic_money` SET `RewardMoney`=4950 WHERE `ID`=2943; -- Return to Troyas: 0 -> 4950
UPDATE `quest_classic_money` SET `RewardMoney`=6600 WHERE `ID`=2944; -- The Super Snapper FX: 0 -> 6600
UPDATE `quest_classic_money` SET `RewardMoney`=8225 WHERE `ID`=2946; -- Seeing What Happens: 0 -> 8225
UPDATE `quest_classic_money` SET `RewardMoney`=14642 WHERE `ID`=2964; -- A Future Task: 22000 -> 14642
UPDATE `quest_classic_money` SET `RewardMoney`=6600 WHERE `ID`=2989; -- The Altar of Zul: 0 -> 6600
UPDATE `quest_classic_money` SET `RewardMoney`=8225 WHERE `ID`=3126; -- Treant Muisek: 0 -> 8225
UPDATE `quest_classic_money` SET `RewardMoney`=8225 WHERE `ID`=3127; -- Mountain Giant Muisek: 0 -> 8225
UPDATE `quest_classic_money` SET `RewardMoney`=8175 WHERE `ID`=3181; -- The Horn of the Beast: 0 -> 8175
UPDATE `quest_classic_money` SET `RewardMoney`=10100 WHERE `ID`=3182; -- Proof of Deed: 14000 -> 10100
UPDATE `quest_classic_money` SET `RewardMoney`=6600 WHERE `ID`=3367; -- Suntara Stones: 0 -> 6600
UPDATE `quest_classic_money` SET `RewardMoney`=10100 WHERE `ID`=3368; -- Suntara Stones: 14000 -> 10100
UPDATE `quest_classic_money` SET `RewardMoney`=13419 WHERE `ID`=3371; -- Dwarven Justice: 0 -> 13419
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=3372; -- Release Them: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=15750 WHERE `ID`=3382; -- A Crew Under Fire: 0 -> 15750
UPDATE `quest_classic_money` SET `RewardMoney`=10100 WHERE `ID`=3442; -- The Flawless Flame: 14000 -> 10100
UPDATE `quest_classic_money` SET `RewardMoney`=10100 WHERE `ID`=3443; -- Forging the Shaft: 14000 -> 10100
UPDATE `quest_classic_money` SET `RewardMoney`=6844 WHERE `ID`=3445; -- The Sunken Temple: 0 -> 6844
UPDATE `quest_classic_money` SET `RewardMoney`=10413 WHERE `ID`=3452; -- The Flame's Casing: 7500 -> 10413
UPDATE `quest_classic_money` SET `RewardMoney`=8394 WHERE `ID`=3505; -- Betrayed: 0 -> 8394
UPDATE `quest_classic_money` SET `RewardMoney`=17050 WHERE `ID`=3509; -- The Name of the Beast: 0 -> 17050
UPDATE `quest_classic_money` SET `RewardMoney`=29196 WHERE `ID`=3510; -- The Name of the Beast: 26500 -> 29196
UPDATE `quest_classic_money` SET `RewardMoney`=9975 WHERE `ID`=3512; -- In Eranikus' Own Words: 0 -> 9975
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=3517; -- Stealing Knowledge: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=14700 WHERE `ID`=3562; -- Magatha's Payment to Jediga: 6000 -> 14700
UPDATE `quest_classic_money` SET `RewardMoney`=14700 WHERE `ID`=3563; -- Jes'rimon's Payment to Jediga: 6000 -> 14700
UPDATE `quest_classic_money` SET `RewardMoney`=15200 WHERE `ID`=3564; -- Andron's Payment to Jediga: 7500 -> 15200
UPDATE `quest_classic_money` SET `RewardMoney`=9600 WHERE `ID`=3565; -- Xylem's Payment to Jediga: 6000 -> 9600
UPDATE `quest_classic_money` SET `RewardMoney`=12700 WHERE `ID`=3570; -- Seeping Corruption: 7500 -> 12700
UPDATE `quest_classic_money` SET `RewardMoney`=33458 WHERE `ID`=3602; -- Azsharite: 26500 -> 33458
UPDATE `quest_classic_money` SET `RewardMoney`=12788 WHERE `ID`=3621; -- The Formation of Felbane: 0 -> 12788
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=3627; -- Uniting the Shattered Amulet: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=12454 WHERE `ID`=3764; -- Un'Goro Soil: 14500 -> 12454
UPDATE `quest_classic_money` SET `RewardMoney`=11156 WHERE `ID`=3824; -- Gor'tesh the Brute Lord: 0 -> 11156
UPDATE `quest_classic_money` SET `RewardMoney`=12263 WHERE `ID`=4022; -- A Taste of Flame: 0 -> 12263
UPDATE `quest_classic_money` SET `RewardMoney`=18450 WHERE `ID`=4082; -- KILL ON SIGHT: High Ranking Dark Iron Officials: 16500 -> 18450
UPDATE `quest_classic_money` SET `RewardMoney`=13419 WHERE `ID`=4083; -- The Spectral Chalice: 0 -> 13419
UPDATE `quest_classic_money` SET `RewardMoney`=13419 WHERE `ID`=4101; -- Cleansing Felwood: 0 -> 13419
UPDATE `quest_classic_money` SET `RewardMoney`=33458 WHERE `ID`=4121; -- Precarious Predicament: 26500 -> 33458
UPDATE `quest_classic_money` SET `RewardMoney`=17050 WHERE `ID`=4122; -- Grark Lorkrub: 0 -> 17050
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=4141; -- Muigin and Larion: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=7600 WHERE `ID`=4142; -- A Visit to Gregan: 0 -> 7600
UPDATE `quest_classic_money` SET `RewardMoney`=12700 WHERE `ID`=4143; -- Haze of Evil: 7500 -> 12700
UPDATE `quest_classic_money` SET `RewardMoney`=8394 WHERE `ID`=4144; -- Bloodpetal Sprouts: 0 -> 8394
UPDATE `quest_classic_money` SET `RewardMoney`=18450 WHERE `ID`=4182; -- Dragonkin Menace: 16500 -> 18450
UPDATE `quest_classic_money` SET `RewardMoney`=9225 WHERE `ID`=4183; -- The True Masters: 0 -> 9225
UPDATE `quest_classic_money` SET `RewardMoney`=9225 WHERE `ID`=4184; -- The True Masters: 0 -> 9225
UPDATE `quest_classic_money` SET `RewardMoney`=12263 WHERE `ID`=4186; -- The True Masters: 0 -> 12263
UPDATE `quest_classic_money` SET `RewardMoney`=15367 WHERE `ID`=4262; -- Overmaster Pyron: 15500 -> 15367
UPDATE `quest_classic_money` SET `RewardMoney`=12200 WHERE `ID`=4293; -- A Sample of Slime...: 6000 -> 12200
UPDATE `quest_classic_money` SET `RewardMoney`=17208 WHERE `ID`=4294; -- ... and a Batch of Ooze: 6500 -> 17208
UPDATE `quest_classic_money` SET `RewardMoney`=23144 WHERE `ID`=4362; -- The Fate of the Kingdom: 0 -> 23144
UPDATE `quest_classic_money` SET `RewardMoney`=12263 WHERE `ID`=4421; -- The Corruption of the Jadefire: 0 -> 12263
UPDATE `quest_classic_money` SET `RewardMoney`=12263 WHERE `ID`=4441; -- Felbound Ancients: 0 -> 12263
UPDATE `quest_classic_money` SET `RewardMoney`=12263 WHERE `ID`=4507; -- Pawn Captures Queen: 0 -> 12263
UPDATE `quest_classic_money` SET `RewardMoney`=15200 WHERE `ID`=4512; -- A Little Slime Goes a Long Way: 7500 -> 15200
UPDATE `quest_classic_money` SET `RewardMoney`=27025 WHERE `ID`=4721; -- Wild Guardians: 18000 -> 27025
UPDATE `quest_classic_money` SET `RewardMoney`=22713 WHERE `ID`=4864; -- Enraged Wildkin: 9000 -> 22713
UPDATE `quest_classic_money` SET `RewardMoney`=13800 WHERE `ID`=4901; -- Guardians of the Altar: 0 -> 13800
UPDATE `quest_classic_money` SET `RewardMoney`=9225 WHERE `ID`=4984; -- The Wildlife Suffers Too: 0 -> 9225
UPDATE `quest_classic_money` SET `RewardMoney`=10875 WHERE `ID`=4985; -- The Wildlife Suffers Too: 0 -> 10875
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5047; -- Pip Quickwit, At Your Service!: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=5048; -- Good Natured Emma: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=14500 WHERE `ID`=5086; -- Toxic Horrors: 0 -> 14500
UPDATE `quest_classic_money` SET `RewardMoney`=15750 WHERE `ID`=5087; -- Winterfall Runners: 0 -> 15750
UPDATE `quest_classic_money` SET `RewardMoney`=12700 WHERE `ID`=5092; -- Clear the Way: 7500 -> 12700
UPDATE `quest_classic_money` SET `RewardMoney`=18042 WHERE `ID`=5097; -- All Along the Watchtowers: 8500 -> 18042
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5103; -- Hot Fiery Death: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=18400 WHERE `ID`=5128; -- Words of the High Chief: 0 -> 18400
UPDATE `quest_classic_money` SET `RewardMoney`=9975 WHERE `ID`=5141; -- Dragonscale Leatherworking: 0 -> 9975
UPDATE `quest_classic_money` SET `RewardMoney`=9975 WHERE `ID`=5143; -- Tribal Leatherworking: 0 -> 9975
UPDATE `quest_classic_money` SET `RewardMoney`=9975 WHERE `ID`=5144; -- Elemental Leatherworking: 0 -> 9975
UPDATE `quest_classic_money` SET `RewardMoney`=9975 WHERE `ID`=5145; -- Dragonscale Leatherworking: 0 -> 9975
UPDATE `quest_classic_money` SET `RewardMoney`=9975 WHERE `ID`=5146; -- Elemental Leatherworking: 0 -> 9975
UPDATE `quest_classic_money` SET `RewardMoney`=9975 WHERE `ID`=5148; -- Tribal Leatherworking: 0 -> 9975
UPDATE `quest_classic_money` SET `RewardMoney`=10875 WHERE `ID`=5153; -- A Strange Historian: 0 -> 10875
UPDATE `quest_classic_money` SET `RewardMoney`=14500 WHERE `ID`=5154; -- The Annals of Darrowshire: 0 -> 14500
UPDATE `quest_classic_money` SET `RewardMoney`=14500 WHERE `ID`=5168; -- Heroes of Darrowshire: 0 -> 14500
UPDATE `quest_classic_money` SET `RewardMoney`=15750 WHERE `ID`=5181; -- Villains of Darrowshire: 0 -> 15750
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5206; -- Marauders of Darrowshire: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=11156 WHERE `ID`=5216; -- Target: Felstone Field: 0 -> 11156
UPDATE `quest_classic_money` SET `RewardMoney`=13419 WHERE `ID`=5219; -- Target: Dalson's Tears: 0 -> 13419
UPDATE `quest_classic_money` SET `RewardMoney`=13419 WHERE `ID`=5222; -- Target: Writhing Haunt: 0 -> 13419
UPDATE `quest_classic_money` SET `RewardMoney`=17050 WHERE `ID`=5225; -- Target: Gahrron's Withering: 0 -> 17050
UPDATE `quest_classic_money` SET `RewardMoney`=17050 WHERE `ID`=5235; -- Target: Gahrron's Withering: 0 -> 17050
UPDATE `quest_classic_money` SET `RewardMoney`=14500 WHERE `ID`=5245; -- Troubled Spirits of Kel'Theril: 0 -> 14500
UPDATE `quest_classic_money` SET `RewardMoney`=14500 WHERE `ID`=5246; -- Fragments of the Past: 0 -> 14500
UPDATE `quest_classic_money` SET `RewardMoney`=15750 WHERE `ID`=5247; -- Fragments of the Past: 0 -> 15750
UPDATE `quest_classic_money` SET `RewardMoney`=12788 WHERE `ID`=5248; -- Tormented By the Past: 0 -> 12788
UPDATE `quest_classic_money` SET `RewardMoney`=12788 WHERE `ID`=5252; -- Remorseful Highborne: 0 -> 12788
UPDATE `quest_classic_money` SET `RewardMoney`=28800 WHERE `ID`=5341; -- Barov Family Fortune: 18000 -> 28800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5383; -- Krastinov's Bag of Horrors: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5504; -- Mantles of the Dawn: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5507; -- Mantles of the Dawn: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5525; -- Free Knot!: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19585 WHERE `ID`=5534; -- Kim'jael's "Missing" Equipment: 16000 -> 19585
UPDATE `quest_classic_money` SET `RewardMoney`=14500 WHERE `ID`=5542; -- Demon Dogs: 0 -> 14500
UPDATE `quest_classic_money` SET `RewardMoney`=14500 WHERE `ID`=5543; -- Blood Tinged Skies: 0 -> 14500
UPDATE `quest_classic_money` SET `RewardMoney`=14500 WHERE `ID`=5544; -- Carrion Grubbage: 0 -> 14500
UPDATE `quest_classic_money` SET `RewardMoney`=15750 WHERE `ID`=5781; -- Of Forgotten Memories: 0 -> 15750
UPDATE `quest_classic_money` SET `RewardMoney`=11813 WHERE `ID`=5802; -- Fire Plume Forged: 0 -> 11813
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=5804; -- Araj's Scarab: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=17050 WHERE `ID`=5845; -- Of Lost Honor: 0 -> 17050
UPDATE `quest_classic_money` SET `RewardMoney`=17050 WHERE `ID`=5846; -- Of Love and Family: 0 -> 17050
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5848; -- Of Love and Family: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=5861; -- Find Myranda: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=5862; -- Scarlet Subterfuge: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=16783 WHERE `ID`=5901; -- A Plague Upon Thee: 8500 -> 16783
UPDATE `quest_classic_money` SET `RewardMoney`=16783 WHERE `ID`=5903; -- A Plague Upon Thee: 8500 -> 16783
UPDATE `quest_classic_money` SET `RewardMoney`=17208 WHERE `ID`=6004; -- Unfinished Business: 6500 -> 17208
UPDATE `quest_classic_money` SET `RewardMoney`=21175 WHERE `ID`=6022; -- To Kill With Purpose: 9000 -> 21175
UPDATE `quest_classic_money` SET `RewardMoney`=18594 WHERE `ID`=6023; -- Unfinished Business: 6500 -> 18594
UPDATE `quest_classic_money` SET `RewardMoney`=25071 WHERE `ID`=6025; -- Unfinished Business: 17500 -> 25071
UPDATE `quest_classic_money` SET `RewardMoney`=25071 WHERE `ID`=6026; -- That's Asking A Lot: 17500 -> 25071
UPDATE `quest_classic_money` SET `RewardMoney`=13419 WHERE `ID`=6032; -- Sacred Cloth: 0 -> 13419
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=6145; -- The Crimson Courier: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=6146; -- Nathanos' Ruse: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=6184; -- Flint Shadowmore: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=6185; -- The Eastern Plagues: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=6186; -- The Blightcaller Cometh: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=16783 WHERE `ID`=6389; -- A Plague Upon Thee: 8500 -> 16783
UPDATE `quest_classic_money` SET `RewardMoney`=16783 WHERE `ID`=6390; -- A Plague Upon Thee: 8500 -> 16783
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=6403; -- The Great Masquerade: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=6585; -- The Test of Skulls, Axtroz: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=6601; -- Ascension...: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=7081; -- Alterac Valley Graveyards: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=7101; -- Towers and Bunkers: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=7122; -- Capture a Mine: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=28800 WHERE `ID`=7124; -- Capture a Mine: 18000 -> 28800
UPDATE `quest_classic_money` SET `RewardMoney`=43350 WHERE `ID`=7141; -- The Battle of Alterac: 27000 -> 43350
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7223; -- Armor Scraps: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7224; -- Enemy Booty: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7261; -- The Sovereign Imperative: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7281; -- Brotherly Love: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7282; -- Brotherly Love: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7301; -- Fallen Sky Lords: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7302; -- Fallen Sky Lords: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7367; -- Defusing the Threat: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7368; -- Defusing the Threat: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7463; -- Arcane Refreshment: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=33900 WHERE `ID`=7482; -- Elven Legends: 18000 -> 33900
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7487; -- Attunement to the Core: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=7490; -- Victory for the Horde: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=7495; -- Victory for the Alliance: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=7507; -- Nostro's Compendium: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=21313 WHERE `ID`=7563; -- Rage of Blood: 0 -> 21313
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7581; -- The Prison's Bindings: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7582; -- The Prison's Casing: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=13419 WHERE `ID`=7602; -- Flawless Fel Essence: 0 -> 13419
UPDATE `quest_classic_money` SET `RewardMoney`=17050 WHERE `ID`=7623; -- Lord Banehollow: 0 -> 17050
UPDATE `quest_classic_money` SET `RewardMoney`=17050 WHERE `ID`=7624; -- Ulathek the Traitor: 0 -> 17050
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7625; -- Xorothian Stardust: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7626; -- Bell of Dethmoora: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7627; -- Wheel of the Black March: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7628; -- Doomsday Candle: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7629; -- Imp Delivery: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7630; -- Arcanite: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7631; -- Dreadsteed of Xoroth: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=7632; -- The Ancient Leaf: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7640; -- Exorcising Terrordale: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=7643; -- Ancient Equine Spirit: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=7644; -- Blessed Arcanite Barding: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=7647; -- Judgment and Redemption: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7648; -- Grimand's Finest Work: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=7667; -- Material Assistance: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=10413 WHERE `ID`=7722; -- What the Flux?: 7500 -> 10413
UPDATE `quest_classic_money` SET `RewardMoney`=11850 WHERE `ID`=7729; -- JOB OPPORTUNITY: Culling the Competition: 21000 -> 11850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7761; -- Blackhand's Command: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=7781; -- The Lord of Blackrock: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=7783; -- The Lord of Blackrock: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7795; -- A Donation of Runecloth: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7800; -- A Donation of Runecloth: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7805; -- A Donation of Runecloth: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7811; -- A Donation of Runecloth: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7818; -- A Donation of Runecloth: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7823; -- A Donation of Runecloth: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7824; -- A Donation of Runecloth: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=7836; -- A Donation of Runecloth: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=23315 WHERE `ID`=7873; -- Vanquish the Invaders!: 25000 -> 23315
UPDATE `quest_classic_money` SET `RewardMoney`=23315 WHERE `ID`=7876; -- Quell the Silverwing Usurpers: 25000 -> 23315
UPDATE `quest_classic_money` SET `RewardMoney`=23315 WHERE `ID`=8080; -- Arathi Basin Resources!: 25000 -> 23315
UPDATE `quest_classic_money` SET `RewardMoney`=19950 WHERE `ID`=8105; -- The Battle for Arathi Basin!: 16500 -> 19950
UPDATE `quest_classic_money` SET `RewardMoney`=43350 WHERE `ID`=8114; -- Control Four Bases: 27000 -> 43350
UPDATE `quest_classic_money` SET `RewardMoney`=19950 WHERE `ID`=8120; -- The Battle for Arathi Basin!: 16500 -> 19950
UPDATE `quest_classic_money` SET `RewardMoney`=43350 WHERE `ID`=8121; -- Take Four Bases: 27000 -> 43350
UPDATE `quest_classic_money` SET `RewardMoney`=23315 WHERE `ID`=8123; -- Cut Arathor Supply Lines: 25000 -> 23315
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=8153; -- Courser Antlers: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=25575 WHERE `ID`=8182; -- The Hand of Rastakhan: 0 -> 25575
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=8231; -- Wavethrashing: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=12200 WHERE `ID`=8234; -- Sealed Azure Bag: 6000 -> 12200
UPDATE `quest_classic_money` SET `RewardMoney`=12700 WHERE `ID`=8235; -- Encoded Fragments: 7500 -> 12700
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=8255; -- Of Coursers We Know: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=8256; -- The Ichor of Undeath: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=16783 WHERE `ID`=8277; -- Deadly Desert Venom: 8500 -> 16783
UPDATE `quest_classic_money` SET `RewardMoney`=29400 WHERE `ID`=8279; -- The Twilight Lexicon: 9000 -> 29400
UPDATE `quest_classic_money` SET `RewardMoney`=23188 WHERE `ID`=8281; -- Stepping Up Security: 17000 -> 23188
UPDATE `quest_classic_money` SET `RewardMoney`=21175 WHERE `ID`=8284; -- The Twilight Mystery: 9000 -> 21175
UPDATE `quest_classic_money` SET `RewardMoney`=13800 WHERE `ID`=8285; -- The Deserter: 0 -> 13800
UPDATE `quest_classic_money` SET `RewardMoney`=28800 WHERE `ID`=8287; -- A Terrible Purpose: 18000 -> 28800
UPDATE `quest_classic_money` SET `RewardMoney`=33300 WHERE `ID`=8291; -- Vanquish the Invaders!: 27000 -> 33300
UPDATE `quest_classic_money` SET `RewardMoney`=33300 WHERE `ID`=8294; -- Quell the Silverwing Usurpers: 27000 -> 33300
UPDATE `quest_classic_money` SET `RewardMoney`=33300 WHERE `ID`=8297; -- Arathi Basin Resources!: 27000 -> 33300
UPDATE `quest_classic_money` SET `RewardMoney`=33300 WHERE `ID`=8299; -- Cut Arathor Supply Lines: 27000 -> 33300
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8304; -- Dearest Natalia: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=38400 WHERE `ID`=8309; -- Glyph Chasing: 27000 -> 38400
UPDATE `quest_classic_money` SET `RewardMoney`=38400 WHERE `ID`=8310; -- Breaking the Code: 27000 -> 38400
UPDATE `quest_classic_money` SET `RewardMoney`=19469 WHERE `ID`=8313; -- Sharing the Knowledge: 8500 -> 19469
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=8314; -- Unraveling the Mystery: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=8315; -- The Calling: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=28800 WHERE `ID`=8318; -- Secret Communication: 18000 -> 28800
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=8320; -- Twilight Geolords: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=22713 WHERE `ID`=8323; -- True Believers: 9000 -> 22713
UPDATE `quest_classic_money` SET `RewardMoney`=38400 WHERE `ID`=8367; -- For Great Honor: 27000 -> 38400
UPDATE `quest_classic_money` SET `RewardMoney`=38400 WHERE `ID`=8371; -- Concerted Efforts: 27000 -> 38400
UPDATE `quest_classic_money` SET `RewardMoney`=33900 WHERE `ID`=8375; -- Remember Alterac Valley!: 18000 -> 33900
UPDATE `quest_classic_money` SET `RewardMoney`=22713 WHERE `ID`=8395; -- Claiming Arathi Basin: 9000 -> 22713
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=8396; -- Claiming Arathi Basin: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=22713 WHERE `ID`=8402; -- Fight for Warsong Gulch: 9000 -> 22713
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=8403; -- Fight for Warsong Gulch: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=4500 WHERE `ID`=8405; -- Fight for Warsong Gulch: 0 -> 4500
UPDATE `quest_classic_money` SET `RewardMoney`=7600 WHERE `ID`=8410; -- Elemental Mastery: 0 -> 7600
UPDATE `quest_classic_money` SET `RewardMoney`=7600 WHERE `ID`=8411; -- Mastering the Elements: 0 -> 7600
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=8412; -- Spirit Totem: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=8414; -- Dispelling Evil: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=7600 WHERE `ID`=8419; -- An Imp's Request: 0 -> 7600
UPDATE `quest_classic_money` SET `RewardMoney`=7600 WHERE `ID`=8420; -- Hot and Itchy: 0 -> 7600
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=8421; -- The Wrong Stuff: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=22713 WHERE `ID`=8429; -- Battle of Warsong Gulch: 9000 -> 22713
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=8430; -- Battle of Warsong Gulch: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=22713 WHERE `ID`=8438; -- Conquering Arathi Basin: 9000 -> 22713
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=8439; -- Conquering Arathi Basin: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=8446; -- Shrouded in Nightmare: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=8484; -- The Brokering of Peace: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=8485; -- The Brokering of Peace: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8579; -- Mortal Champions: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=8801; -- C'Thun's Legacy: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8930; -- In Search of Anthion: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8947; -- Anthion's Strange Request: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8948; -- Anthion's Old Friend: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8950; -- The Instigator's Enchantment: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8961; -- Three Kings of Flame: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8962; -- Components of Importance: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8963; -- Components of Importance: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8964; -- Components of Importance: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8965; -- Components of Importance: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=8966; -- The Left Piece of Lord Valthalak's Amulet: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=8967; -- The Left Piece of Lord Valthalak's Amulet: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=8968; -- The Left Piece of Lord Valthalak's Amulet: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=8969; -- The Left Piece of Lord Valthalak's Amulet: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8970; -- I See Alcaz Island In Your Future...: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8978; -- Return to Mokvar: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=8989; -- The Right Piece of Lord Valthalak's Amulet: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=8990; -- The Right Piece of Lord Valthalak's Amulet: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=8991; -- The Right Piece of Lord Valthalak's Amulet: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=24900 WHERE `ID`=8992; -- The Right Piece of Lord Valthalak's Amulet: 0 -> 24900
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=8994; -- Final Preparations: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=29850 WHERE `ID`=8995; -- Mea Culpa, Lord Valthalak: 0 -> 29850
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=9015; -- The Challenge: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=9030; -- Anthion's Parting Words: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=10200 WHERE `ID`=9051; -- Toxic Test: 0 -> 10200
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=9250; -- Frame of Atiesh: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=9362; -- Warlord Krellian: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=19800 WHERE `ID`=9364; -- Fragmented Magic: 0 -> 19800
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=9556; -- To The Victor...: 0 -> 14850
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=9664; -- Establishing New Outposts: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=24300 WHERE `ID`=9665; -- Bolstering Our Defenses: 9000 -> 24300
UPDATE `quest_classic_money` SET `RewardMoney`=43350 WHERE `ID`=84377; -- End of the Dark Horde: 27000 -> 43350
UPDATE `quest_classic_money` SET `RewardMoney`=500 WHERE `ID`=86615; -- Treaty Obligations: 800 -> 500
UPDATE `quest_classic_money` SET `RewardMoney`=8200 WHERE `ID`=86620; -- Fledgling Rescue: 11531 -> 8200
UPDATE `quest_classic_money` SET `RewardMoney`=14850 WHERE `ID`=97168; -- Material Assistance: 0 -> 14850

DELETE FROM `quest_classic_money` WHERE `ID` IN (
78091,78124,78127,78132,78133,78146,78148,78699,79091,79358,79535,81955,84400,84401,84402,86585,86758,86776,
87760,91738,91740,91746,91777,91860,91862,91902,91907,92109,92110,92818,92850,92910,93963,94413,94440,95065,
95195,95217,96204,96264,96294,96779,96874,96875,97244,97257,97263,97284,97926,98042,98156,98300,98321,98461,
98887,98895,98906,99050);
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES
(78091,2500,0), -- Earning Your Salt
(78124,125,0), -- Nar'thalas Almanac
(78127,125,0), -- The Dalaran Digest
(78132,3500,0), -- Dragonslayer's Helm
(78133,3500,0), -- Dragonslayer's Shield
(78146,125,0), -- Goaz Scrolls
(78148,125,0), -- Runes of the Sorcerer-Kings
(78699,7500,0), -- The Eye of Bhossca
(79091,125,0), -- Archmage Antonidas: The Unabridged Autobiography
(79358,6000,0), -- Storm, Earth, and Fire
(79535,350,0), -- Basilisks: Should Petrification be Feared?
(81955,600,0), -- A Mind of Metal
(84400,900,0), -- The Knight and the Lady
(84401,900,0), -- Scourge: Undead Menace or Misunderstood?
(84402,900,0), -- Necromancy 101
(86585,900,0), -- Banner of the Fallen
(86758,800,0), -- Twisting the Knife
(86776,2500,0), -- Ingredients for the Forge
(87760,1200,0), -- Holy Diver
(91738,85,0), -- An Apple Treat
(91740,400,0), -- Croaky's Head
(91746,500,0), -- Elmpaw's Head
(91777,350,0), -- Rare Books
(91860,350,0), -- A Grim Fate
(91862,1400,0), -- Lumina Windsinger
(91902,1000,0), -- A Sealed Crate
(91907,2000,0), -- A Sealed Crate
(92109,175,0), -- My First Alchemy Set
(92110,175,0), -- My First Real Potion
(92818,1800,0), -- Big, No, MASSIVE Iron Axes
(92850,700,0), -- The Missing Scholar
(92910,350,0), -- Harvesting the Harvesters
(93963,600,0), -- Exploring the Alliance
(94413,125,0), -- A Magical Affront
(94440,500,0), -- A Lesson in Divinity
(95065,250,0), -- Fishin' Time
(95195,4500,0), -- Bloodied Insignia
(95217,175,0), -- The Quarry's Smith
(96204,1400,0), -- The Windshaper's Wrath
(96264,3500,0), -- Elemental Aid
(96294,1400,0), -- A Darker Truth
(96779,1700,0), -- Syndicate Sabotage
(96874,175,0), -- This Is Spinal Axe
(96875,175,0), -- Beasts of Thunder Ridge
(97244,350,0), -- Call of Fire
(97257,350,0), -- Call of Fire
(97263,8,0), -- Your Package Has Arrived
(97284,6500,0), -- Vahlarriel's Vengeance
(97926,90,0), -- Making Do
(98042,900,0), -- It's All Fun and Games Until...
(98156,1300,0), -- Packaged Pristine Pelts
(98300,1700,0), -- Word to Ironforge
(98321,45,0), -- Flintfire's Shipment
(98461,125,0), -- Unrequited Love
(98887,4500,0), -- Conflict at Darkspear Islands
(98895,4500,0), -- Darkspear Islands Clash
(98906,9000,0), -- The Battle for Darkspear Islands!
(99050,85,0); -- The Great Tree Provides
