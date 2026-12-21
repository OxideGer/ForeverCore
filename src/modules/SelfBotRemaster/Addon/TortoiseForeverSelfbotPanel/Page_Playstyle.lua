-- TortoiseForever Selfbot Panel — page "Playstyle": who steers, how the rotation plays, and the build the server recognised.
-- Needs the SelfBot Remaster module on the server; with an older self bot the page says so.

local ADDON, ns = ...
if not ns.forever then return end
local C = ns.C
local T = function(s) return ns.T(s) end
local I = "Interface\\Icons\\"

local STEERS = {
    { key = "assist", label = "I Steer", icon = I .. "Ability_Rogue_Sprint",
      tip = "You walk. With Short Steps on, the bot only closes the last yards to your selected target." },
    { key = "drive", label = "Bot Steers", icon = I .. "INV_Misc_Map_01",
      tip = "With Short Steps on, the bot walks to its target (up to 40 yards) and out of danger (up to 20 yards). Press a movement key to take over." },
}
local STYLES = {
    { key = "auto", label = "By Talents", icon = I .. "INV_Misc_Book_09",
      tip = "Follows your talent tree. An Affliction warlock plays damage over time only." },
    { key = "dots", label = "DoTs Only", icon = I .. "Spell_Shadow_AbominationExplosion",
      tip = "Warlock: keeps every damage-over-time spell up and channels Drain Life instead of Shadow Bolt." },
    { key = "standard", label = "Standard", icon = I .. "Spell_Shadow_ShadowBolt",
      tip = "The standard rotation of your class, for Affliction too." },
}
-- What the server says it is doing (goal=).
local GOALS = {
    idle = "Waiting for a fight", waiting = "Paused", avoiding = "Leaving danger", potion = "Drinking a potion", rescue = "Healing itself",
    curing = "Dispelling", closing = "Walking to the target", fighting = "Fighting", healing = "Healing", resurrecting = "Resurrecting",
    opening = "Opening a window", resting = "Eating or drinking",
}
local FROM = { talents = "Most talent points", assigned = "Assigned to your bot", spells = "Known spells" }
-- English names; the client's own names are used where it has them.
local SPECS = {
    [71] = "Arms", [72] = "Fury", [73] = "Protection", [65] = "Holy", [66] = "Protection", [70] = "Retribution",
    [253] = "Beast Mastery", [254] = "Marksmanship", [255] = "Survival", [259] = "Assassination", [260] = "Combat", [261] = "Subtlety",
    [256] = "Discipline", [257] = "Holy", [258] = "Shadow", [262] = "Elemental", [263] = "Enhancement", [264] = "Restoration",
    [62] = "Arcane", [63] = "Fire", [64] = "Frost", [265] = "Affliction", [266] = "Demonology", [267] = "Destruction",
    [102] = "Balance", [103] = "Feral", [104] = "Feral", [105] = "Restoration",
}
local function SpecName(id)
    id = tonumber(id) or 0
    if GetSpecializationInfoByID and id ~= 260 and id ~= 103 and id ~= 104 then      -- those have other names in later expansions
        local ok, _, name = pcall(GetSpecializationInfoByID, id)
        if ok and type(name) == "string" and name ~= "" then return name end
    end
    return SPECS[id] or "?"
end
ns.SpecName = SpecName

ns.AddPage({
    key = "playstyle", icon = I .. "INV_Misc_Book_11", label = "Playstyle",
    tip = "Who steers, and how the rotation plays.",
    onShow = function() ns.QueryBuild() end,
    build = function(f)
        local W, y = ns.PAGE_W, 0

        local h1 = ns.Heading(f, "STEERING", C.green, W)
        h1:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local defs = {}
        for _, s in ipairs(STEERS) do
            defs[#defs + 1] = { icon = s.icon, key = s.label, tip = s.tip, cmd = ".bot self steer " .. s.key, onClick = function() ns.SetSteer(s.key) end }
        end
        local steerTiles, sh = ns.TileGrid(f, 0, y, 3, 214, 40, 9, defs, C.green)
        y = y - sh - 6
        local moveHint = ns.Text(f, 11, C.amber, "Short Steps is off: the bot never moves you.")
        moveHint:SetPoint("TOPLEFT", 0, y)
        y = y - 26

        local h2 = ns.Heading(f, "ROTATION STYLE", C.teal, W)
        h2:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        defs = {}
        for _, s in ipairs(STYLES) do
            defs[#defs + 1] = { icon = s.icon, key = s.label, tip = s.tip, cmd = ".bot self style " .. s.key, onClick = function() ns.SetStyle(s.key) end }
        end
        local styleTiles, th = ns.TileGrid(f, 0, y, 3, 214, 40, 9, defs, C.teal)
        local _, class = UnitClass("player")
        styleTiles[2]:SetDisabled(class ~= "WARLOCK")
        y = y - th - 20

        local h3 = ns.Heading(f, "YOUR BUILD", C.blue, W)
        h3:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local card = ns.Card(f, W, 92)
        card:SetPoint("TOPLEFT", 0, y)
        local rows = {
            { "Talent tree",   function(b) return SpecName(b.spec) end },
            { "Talent points", function(b) return (b.points or "?"):gsub("/", " / ") end },
            { "Chosen by",     function(b) return T(FROM[b.from] or "?") end },
            { "Role",          function(b) return b.played and ns.RoleName(b.played) or "?" end },
            { "Rotation",      function(b) return T(b.dots == "1" and "DoTs Only" or "Standard") end },
            { "Doing now",     function() return T(ns.state.attached and (GOALS[ns.state.goal] or "?") or "Off") end },
        }
        local vals = {}
        for i, r in ipairs(rows) do
            local x, yy = 12 + ((i - 1) % 3) * 214, -12 - math.floor((i - 1) / 3) * 38
            local label = ns.Text(card, 10, C.muted, r[1])
            label:SetPoint("TOPLEFT", x, yy)
            vals[i] = ns.Text(card, 13, C.text)
            vals[i]:SetPoint("TOPLEFT", x, yy - 13)
            vals[i]:SetWidth(204)
        end
        y = y - 92 - 10
        local note = ns.Text(f, 11, C.muted)
        note:SetPoint("TOPLEFT", 0, y)
        note:SetWidth(W)
        note:SetJustifyV("TOP")

        local function Paint()
            local st, b = ns.state, ns.build
            local ready = st.known and st.remaster
            for i, s in ipairs(STEERS) do steerTiles[i]:SetState(ready and st.steer == s.key and "on" or nil) end
            for i, s in ipairs(STYLES) do styleTiles[i]:SetState(ready and st.style == s.key and "on" or nil) end
            moveHint:SetShown(ready and not ns.Has(st.features, ns.FEATURE_BY_KEY.move.bit) and true or false)
            for i, r in ipairs(rows) do
                local known = i == 6 and ready or i < 6 and b
                vals[i]:SetText(known and (r[2](b)) or "|cff" .. ns.HEX.muted .. "?|r")
            end
            note:SetText(T(st.known and not st.remaster and "This server runs an older self bot without these settings."
                or "Own builds count too: the tree with the most points decides, unless a build is assigned to your character as a bot."))
        end
        -- a new style, role or talent tree changes the build line
        local seen
        ns.On("STATE", function()
            local st = ns.state
            local now = table.concat({ tostring(st.role), tostring(st.style), tostring(st.tree) }, " ")
            if now ~= seen and f:IsVisible() and st.remaster then
                seen = now
                if C_Timer and C_Timer.After then C_Timer.After(0.1, ns.QueryBuild) end
            end
            Paint()
        end)
        ns.On("BUILD", Paint)
        ns.On("LANG", Paint)
        Paint()
    end,
})
