-- ForeverCore Selfbot Panel — the ready-made rotations: at least one for every talent tree, named after builds and jokes every player
-- knows. The page My Rotation always lists them; they are written like any other rotation (see Rotation.lua), and a change makes a copy.
-- The spell in the comment is the one behind the number; the self bot always casts the highest known rank.

local _, ns = ...
if not ns.forever then return end

local function Text(cls, tree, ...) return table.concat({ "1", cls, tree, 1, ... }, ";") end

ns.Examples = {
    WARRIOR = {
        { name = "leeroy-fury", text = Text(1, 2,
            "6552@t",                       -- Pummel
            "6673@s,bl<5",                  -- Battle Shout
            "5308@t,th<20",                 -- Execute
            "12328@s,bo=1",                 -- Death Wish
            "1719@s,bo=1,th<30",            -- Recklessness
            "2687@s,ra<30",                 -- Bloodrage
            "23881@t",                      -- Bloodthirst
            "1680@s,nc>1",                  -- Whirlwind
            "78@t,ra>60") },                -- Heroic Strike
        { name = "mortal-slam", text = Text(1, 1,
            "6673@s,bl<5",                  -- Battle Shout
            "772@t,tl<2,th>25",             -- Rend
            "7384@t,bu=1282733",            -- Overpower, with the Bloodthrill proc
            "5308@t,th<20",                 -- Execute
            "2687@s,ra<30",                 -- Bloodrage
            "12294@t",                      -- Mortal Strike
            "1680@s,nc>2",                  -- Whirlwind
            "1464@t,mv=0,ra>30",            -- Slam
            "78@t,ra>70") },                -- Heroic Strike
        { name = "sunder-wall", text = Text(1, 3,
            "71@s",                         -- Defensive Stance
            "355@t,ag=0,cb=1",              -- Taunt
            "72@t",                         -- Shield Bash
            "12975@s,hp<25",                -- Last Stand
            "2565@s,ag=1",                  -- Shield Block
            "6572@t",                       -- Revenge
            "23922@t",                      -- Shield Slam
            "6343@s,nc>2",                  -- Thunder Clap
            "1160@s,tn=1160",               -- Demoralizing Shout
            "7386@t,st<5",                  -- Sunder Armor, five times
            "78@t,ra>50") },                -- Heroic Strike
        { name = "beyblade-fury", text = Text(1, 2,
            "6673@s,bl<5",                  -- Battle Shout
            "2687@s,ra<30",                 -- Bloodrage
            "12328@s,nc>2",                 -- Death Wish
            "1680@s",                       -- Whirlwind
            "5308@t,th<20",                 -- Execute
            "23881@t",                      -- Bloodthirst
            "845@t,ne>1,ra>50",             -- Cleave
            "78@t,ne<2,ra>60") },           -- Heroic Strike
    },
    PALADIN = {
        { name = "shockadin", text = Text(2, 1,
            "19750@h,fh<45",                -- Flash of Light
            "24275@t,th<20",                -- Hammer of Wrath
            "20216@s,bo=1",                 -- Divine Favor
            "20473@t,mp>20",                -- Holy Shock
            "20166@s,mp<20",                -- Seal of Wisdom while short on mana
            "21084@s,mp>50",                -- Seal of Righteousness
            "21084@s,nb=20166",             -- Seal of Righteousness, not over Wisdom
            "20271@t",                      -- Judgement
            "678@t",                        -- Holy Strike
            "26573@s,nc>2,mp>40") },        -- Consecration
        { name = "hammertime-ret", text = Text(2, 3,
            "853@t,ca=1",                   -- Hammer of Justice
            "24275@t,th<20",                -- Hammer of Wrath
            "20166@s,mp<20",                -- Seal of Wisdom while short on mana
            "20375@s,mp>50",                -- Seal of Command
            "20375@s,nb=20166",             -- Seal of Command, not over Wisdom
            "20271@t",                      -- Judgement
            "678@t",                        -- Holy Strike
            "26573@s,nc>2,mp>50") },        -- Consecration
        { name = "tankadin-aoe", text = Text(2, 2,
            "25780@s",                      -- Righteous Fury
            "633@s,hp<15",                  -- Lay on Hands
            "20166@s,mp<20",                -- Seal of Wisdom while short on mana
            "21084@s,mp>50",                -- Seal of Righteousness
            "21084@s,nb=20166",             -- Seal of Righteousness, not over Wisdom
            "20925@s",                      -- Holy Shield
            "26573@s,nc>1,mp>30",           -- Consecration
            "20271@t",                      -- Judgement
            "24275@t,th<20",                -- Hammer of Wrath
            "678@t") },                     -- Holy Strike
        { name = "flash-of-light-spam", text = Text(2, 1,
            "633@h,fh<12",                  -- Lay on Hands
            "20216@s,fh<40",                -- Divine Favor
            "20473@h,fh<45",                -- Holy Shock
            "635@h,fh<55,mv=0",             -- Holy Light
            "19750@h,fh<88,mv=0") },        -- Flash of Light
    },
    HUNTER = {
        { name = "huntard", text = Text(3, 2,
            "1130@t,tn=1130,th>30",         -- Hunter's Mark
            "13165@s",                      -- Aspect of the Hawk
            "1495@t,ds<5",                  -- Mongoose Bite
            "2973@t,ds<5",                  -- Raptor Strike
            "3045@s,bo=1",                  -- Rapid Fire
            "1978@t,tl<2,th>20",            -- Serpent Sting
            "19434@t,mv=0",                 -- Aimed Shot
            "2643@t",                       -- Multi-Shot
            "3044@t,mv=1") },               -- Arcane Shot
        { name = "beast-within", text = Text(3, 1,
            "1130@t,tn=1130,th>30",         -- Hunter's Mark
            "13165@s",                      -- Aspect of the Hawk
            "19574@s,pe=1,th>30",           -- Bestial Wrath
            "2973@t,ds<5",                  -- Raptor Strike
            "1978@t,tl<2,th>20",            -- Serpent Sting
            "2643@t,ne>2",                  -- Multi-Shot
            "3044@t,mp>20") },              -- Arcane Shot
        { name = "melee-hunter-lives", text = Text(3, 3,
            "1130@t,tn=1130,th>30",         -- Hunter's Mark
            "2973@t,ds<5",                  -- Raptor Strike
            "1495@t,ds<5",                  -- Mongoose Bite
            "13795@s,nc>1",                 -- Immolation Trap
            "1317257@t,ds<5",               -- Strider Kick
            "3045@s,bo=1",                  -- Rapid Fire
            "1978@t,ds>8,tl<2,th>25",       -- Serpent Sting
            "3044@t,ds>8,mp>20") },         -- Arcane Shot
        { name = "lone-wolf-sniper", text = Text(3, 2,
            "1130@t,tn=1130,th>30",         -- Hunter's Mark
            "13165@s",                      -- Aspect of the Hawk
            "2973@t,ds<5",                  -- Raptor Strike
            "3045@s,th>50",                 -- Rapid Fire
            "2643@t,ne>2,mp>20",            -- Multi-Shot
            "1978@t,tl<2,th>25",            -- Serpent Sting
            "3044@t,mp>20",                 -- Arcane Shot
            "19434@t,mv=0,mp>30",           -- Aimed Shot
            "1310687@t,mv=0,mp>40") },      -- Sniper Shot
    },
    ROGUE = {
        { name = "sinister-swords", text = Text(4, 2,
            "1766@t",                       -- Kick
            "5171@s,cp>2,bl<3",             -- Slice and Dice
            "13877@s,nc>1",                 -- Blade Flurry
            "13750@s,bo=1,en<40",           -- Adrenaline Rush
            "2098@t,cp>5",                  -- Eviscerate
            "1329549@t,en<60",              -- Shank
            "1752@t") },                    -- Sinister Strike
        { name = "hemo-ninja", text = Text(4, 3,
            "8676@t,bu=1784,bh=1",          -- Ambush, out of Stealth
            "1766@t",                       -- Kick
            "5171@s,cp>2,bl<3",             -- Slice and Dice
            "1316709@t,cp>5",               -- Death Mark
            "1943@t,cp>5,tl<2,th>35",       -- Rupture
            "2098@t,cp>5",                  -- Eviscerate
            "14278@t",                      -- Ghostly Strike
            "1329549@t,en<60",              -- Shank
            "16511@t") },                   -- Hemorrhage
        { name = "mutilate-mayhem", text = Text(4, 1,
            "703@t,bu=1784,bh=1",           -- Garrote, out of Stealth
            "1766@t",                       -- Kick
            "5171@s,cp>1,bl<3",             -- Slice and Dice
            "14177@s,cp>5,bo=1",            -- Cold Blood
            "2098@t,cp>5",                  -- Eviscerate
            "1329549@t,en<60",              -- Shank
            "399956@t") },                  -- Mutilate
        { name = "backstab-bandit", text = Text(4, 2,
            "1766@t",                       -- Kick
            "5277@s,hp<40,ag=1",            -- Evasion
            "5171@s,cp>2,bl<3",             -- Slice and Dice
            "13877@s,nc>1",                 -- Blade Flurry
            "13750@s,bo=1,en<40",           -- Adrenaline Rush
            "2098@t,cp>5",                  -- Eviscerate
            "1329549@t,en<60",              -- Shank
            "53@t,bh=1",                    -- Backstab
            "1752@t,bh=0") },               -- Sinister Strike
    },
    PRIEST = {
        { name = "face-melter", text = Text(5, 3,
            "15487@t",                      -- Silence
            "15473@s",                      -- Shadowform
            "589@t,tl<2,th>15",             -- Shadow Word: Pain
            "1309595@t,th<20,hp>50",        -- Shadow Word: Death
            "8092@t,mv=0",                  -- Mind Blast
            "15407@t,mv=0,mp>10",           -- Mind Flay
            "5019@t,mp<10") },              -- Shoot
        { name = "holy-healbot", text = Text(5, 2,
            "17@h,fh<35",                   -- Power Word: Shield
            "2061@h,fh<50,mv=0",            -- Flash Heal
            "2060@h,fh<70,mv=0",            -- Greater Heal
            "139@h,fh<85,tl<1") },          -- Renew
        { name = "bubble-disc", text = Text(5, 1,
            "17@h,fh<65",                   -- Power Word: Shield
            "402174@h,fh<50,mv=0",          -- Penance
            "2061@h,fh<45,mv=0",            -- Flash Heal
            "2060@h,fh<65,mv=0",            -- Greater Heal
            "139@h,fh<85,tl<1") },          -- Renew
        { name = "wand-specialist", text = Text(5, 0,
            "17@s,hp<60,ag=1",              -- Power Word: Shield
            "139@s,hp<50",                  -- Renew
            "589@t,tl<2,th>35",             -- Shadow Word: Pain
            "8092@t,mv=0,th>60,mp>50",      -- Mind Blast
            "5019@t") },                    -- Shoot
    },
    SHAMAN = {
        { name = "thrall-would-be-proud", text = Text(7, 2,
            "324@s",                        -- Lightning Shield
            "425336@s,bo=1",                -- Rage of the Farseer
            "17364@t",                      -- Stormstrike
            "8050@t,tl<2,th>25",            -- Flame Shock
            "8042@t,mp>30") },              -- Earth Shock
        { name = "lightning-overload", text = Text(7, 1,
            "8004@s,hp<35",                 -- Lesser Healing Wave
            "16190@s,mp<40,cb=1",           -- Mana Tide Totem
            "408510@s,mp<50",               -- Water Shield
            "16166@s,bo=1",                 -- Lightning Mastery
            "8050@t,tl<2,th>25",            -- Flame Shock
            "8042@t,mv=1",                  -- Earth Shock
            "421@t,mv=0,ne>1",              -- Chain Lightning
            "403@t,mv=0") },                -- Lightning Bolt
        { name = "chain-heal-spam", text = Text(7, 3,
            "16190@s,mp<40,cb=1",           -- Mana Tide Totem
            "408510@s",                     -- Water Shield
            "16188@s,fh<25",                -- Nature's Swiftness
            "8004@h,fh<35,mv=0",            -- Lesser Healing Wave
            "1064@h,fh<80,mv=0,gr=1",       -- Chain Heal
            "331@h,fh<80,mv=0") },          -- Healing Wave
    },
    MAGE = {
        { name = "frostbolt-spam", text = Text(8, 3,
            "2139@t",                       -- Counterspell
            "11426@s",                      -- Ice Barrier
            "12051@s,mp<10",                -- Evocation
            "120@t,ds<8,nc>2",              -- Cone of Cold
            "1312002@t,bu=400670",          -- Ice Lance, with Fingers of Frost
            "2136@t,mv=1",                  -- Fire Blast
            "116@t,mv=0") },                -- Frostbolt
        { name = "pom-pyro", text = Text(8, 0,
            "2139@t",                       -- Counterspell
            "12042@s,th>50",                -- Arcane Power
            "12043@s,th>30",                -- Presence of Mind
            "11366@t,bu=12043",             -- Pyroblast, with Presence of Mind
            "12051@s,mp<10",                -- Evocation
            "2136@t",                       -- Fire Blast
            "133@t,mv=0") },                -- Fireball
        { name = "arcane-overload", text = Text(8, 1,
            "2139@t",                       -- Counterspell
            "12051@s,mp<10",                -- Evocation
            "12042@s,bu=400573,th>40",      -- Arcane Power, with Arcane Blast stacked
            "5143@t,bu=400589,mv=0",        -- Arcane Missiles, with Missile Barrage
            "12043@s,th>30",                -- Presence of Mind
            "1326079@t",                    -- Arcane Wrath
            "1239700@t,mv=0,mp>25",         -- Arcane Blast
            "5143@t,mv=0") },               -- Arcane Missiles
        { name = "ignite-king", text = Text(8, 2,
            "2139@t",                       -- Counterspell
            "12051@s,mp<10",                -- Evocation
            "2948@t,tn=22959,mv=0",         -- Scorch, until Fire Vulnerability is up
            "11129@s,th>50",                -- Combustion
            "11113@s,nc>2",                 -- Blast Wave
            "2136@t",                       -- Fire Blast
            "133@t,mv=0") },                -- Fireball
    },
    WARLOCK = {
        { name = "sm-ruin", text = Text(9, 1,
            "686@t,bu=17941",               -- Shadow Bolt, with Shadow Trance
            "172@t,tl<2,th>10",             -- Corruption
            "980@t,tl<2,th>30",             -- Bane of Agony
            "18265@t,tl<2,th>25",           -- Siphon Life
            "1454@s,mp<40,hp>50",           -- Life Tap
            "686@t,mv=0") },                -- Shadow Bolt
        { name = "burn-baby-burn", text = Text(9, 3,
            "348@t,tl<2,th>15,mv=0",        -- Immolate
            "17962@t,td=348",               -- Conflagrate
            "172@t,tl<2,th>25",             -- Corruption
            "17877@t,th<10",                -- Shadowburn
            "1454@s,mp<40,hp>50",           -- Life Tap
            "412758@t,mv=0") },             -- Incinerate
        { name = "wrack-and-roll", text = Text(9, 1,
            "686@t,bu=17941",               -- Shadow Bolt, with Shadow Trance
            "980@t,tl<2,th>25",             -- Bane of Agony
            "172@t,tl<2,th>20",             -- Corruption
            "18265@t,tl<2,th>25",           -- Siphon Life
            "1311680@t,tl<2,bo=1",          -- Curse of the Elements
            "1454@s,mp<40,hp>50",           -- Life Tap
            "1316697@t,mv=0") },            -- Wrack
        { name = "drain-tanker", text = Text(9, 1,
            "686@t,bu=17941",               -- Shadow Bolt, with Shadow Trance
            "980@t,tl<2,th>30",             -- Bane of Agony
            "172@t,tl<2,th>25",             -- Corruption
            "18265@t,tl<2,th>30",           -- Siphon Life
            "1454@s,mp<50,hp>70",           -- Life Tap: the health is drained back
            "1120@t,th<20,mv=0,gr=0",       -- Drain Soul
            "689@t,mv=0") },                -- Drain Life
        { name = "demon-lord", text = Text(9, 2,
            "603@t,bo=1,tl<2",              -- Bane of Doom
            "980@t,bo=0,tl<2,th>30",        -- Bane of Agony
            "348@t,tl<2,th>20,mv=0",        -- Immolate
            "172@t,tl<2,th>25",             -- Corruption
            "6353@t,bu=440873",             -- Soul Fire, with Decimation
            "1454@s,mp<40,hp>50",           -- Life Tap
            "686@t,mv=0") },                -- Shadow Bolt
    },
    DRUID = {
        { name = "oomkin", text = Text(11, 1,
            "24858@s",                      -- Moonkin Form
            "29166@s,mp<20",                -- Innervate
            "770@t,tn=770,th>30",           -- Faerie Fire
            "5570@t,tl<2,th>25",            -- Insect Swarm
            "8921@t,tl<2,th>20",            -- Moonfire
            "2912@t,bu=408255,mv=0",        -- Starfire, with Eclipse
            "5176@t,mv=0") },               -- Wrath
        { name = "powershift-cat", text = Text(11, 2,
            "768@s",                        -- Cat Form
            "1322605@s,en<20,mp>30",        -- Shifting Power
            "1079@t,cp>5,tl<2,th>25",       -- Rip
            "22568@t,cp>5",                 -- Ferocious Bite
            "1822@t,tl<2,th>20",            -- Rake
            "5221@t,bh=1",                  -- Shred
            "1082@t") },                    -- Claw
        { name = "bear-with-me", text = Text(11, 2,
            "9634@s",                       -- Dire Bear Form
            "5487@s,nb=9634",               -- Bear Form, before Dire Bear Form
            "6795@t,ag=0,cb=1",             -- Growl
            "5211@t,ca=1",                  -- Bash
            "22842@s,hp<30",                -- Frenzied Regeneration
            "5229@s,ra<10,hp>50",           -- Enrage
            "99@s,tn=99",                   -- Demoralizing Roar
            "779@t,nc>2",                   -- Swipe
            "6807@t,ra>15") },              -- Maul
        { name = "tree-hugger", text = Text(11, 3,
            "29166@s,mp<25",                -- Innervate
            "18562@h,fh<45",                -- Swiftmend
            "17116@s,fh<25",                -- Nature's Swiftness
            "774@h,fh<88,tl<1",             -- Rejuvenation
            "8936@h,fh<50,tl<1,mv=0",       -- Regrowth
            "5185@h,fh<70,mv=0") },         -- Healing Touch
    },
}
