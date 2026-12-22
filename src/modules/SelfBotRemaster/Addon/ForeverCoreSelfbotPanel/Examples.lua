-- ForeverCore Selfbot Panel — example rotations, two for each class, named after builds and jokes every player knows.
-- They are written like any other rotation (see Rotation.lua): the player gets a copy and may change it.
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
    },
    PALADIN = {
        { name = "shockadin", text = Text(2, 1,
            "19750@h,fh<45",                -- Flash of Light
            "24275@t,th<20",                -- Hammer of Wrath
            "20216@s,bo=1",                 -- Divine Favor
            "20473@t",                      -- Holy Shock
            "21084@s",                      -- Seal of Righteousness
            "20271@t,bu=21084",             -- Judgement
            "678@t",                        -- Holy Strike
            "26573@s,nc>2,mp>40") },        -- Consecration
        { name = "hammertime-ret", text = Text(2, 3,
            "853@t,ca=1",                   -- Hammer of Justice
            "24275@t,th<20",                -- Hammer of Wrath
            "20375@s",                      -- Seal of Command
            "20271@t,bu=20375",             -- Judgement
            "678@t",                        -- Holy Strike
            "26573@s,nc>2,mp>50") },        -- Consecration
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
            "16166@s,bo=1",                 -- Lightning Mastery
            "8050@t,tl<2,th>25",            -- Flame Shock
            "8042@t,mv=1",                  -- Earth Shock
            "421@t,mv=0,ne>1",              -- Chain Lightning
            "403@t,mv=0") },                -- Lightning Bolt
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
    },
    WARLOCK = {
        { name = "sm-ruin", text = Text(9, 1,
            "686@t,bu=17941",               -- Shadow Bolt, with Shadow Trance
            "172@t,tl<2,th>10",             -- Corruption
            "980@t,tl<2,th>30",             -- Bane of Agony
            "18265@t,tl<2,th>25",           -- Siphon Life
            "1454@s,mp<25,hp>50",           -- Life Tap
            "686@t,mv=0") },                -- Shadow Bolt
        { name = "burn-baby-burn", text = Text(9, 3,
            "348@t,tl<2,th>15,mv=0",        -- Immolate
            "17962@t,td=348",               -- Conflagrate
            "172@t,tl<2,th>25",             -- Corruption
            "17877@t,th<10",                -- Shadowburn
            "1454@s,mp<25,hp>50",           -- Life Tap
            "412758@t,mv=0") },             -- Incinerate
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
    },
}
