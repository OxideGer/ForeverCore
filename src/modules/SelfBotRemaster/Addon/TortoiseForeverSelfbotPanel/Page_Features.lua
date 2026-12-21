-- TortoiseForever Selfbot Panel — one page per feature group (General, Combat, Tank, Healer, DPS & Pet): a switch row per feature.

local ADDON, ns = ...
if not ns.forever then return end
local C = ns.C
local T = function(s) return ns.T(s) end

local NOTES = {
    general = nil,
    combat  = "Join Fights, Area Spells, Auto Attack and Taunt require Combat Rotation.",
    tank    = "These switches matter while you play a tank (role Tank, or tank talents with role Auto).",
    healer  = "Heal Myself, Heal Party and Heal Raid narrow Healing down: they need Healing on.",
    dps     = "The pet switch covers every pet class (Hunter, Warlock); Damage over Time covers every class with such spells.",
}

local function BuildGroup(f, g)
    local W = ns.PAGE_W
    local accent = C[g.color] or C.gold
    local feats = {}
    for _, ft in ipairs(ns.FEATURES) do if ft.group == g.key then feats[#feats + 1] = ft end end

    local head = ns.Heading(f, g.label, accent, W - 190)
    head:SetPoint("TOPLEFT", 0, -4)
    local on = ns.Button(f, 88, 22, "All On", "normal")
    on:SetPoint("TOPRIGHT", f, "TOPRIGHT", -94, 0)
    on.tipTitle, on.tipText = "All On", "Enables all standard features on this page."
    on.onClick = function() ns.SetGroup(g.key, true) end
    local off = ns.Button(f, 88, 22, "All Off", "normal")
    off:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
    off.tipTitle, off.tipText = "All Off", "Switches every feature on this page off."
    off.onClick = function() ns.SetGroup(g.key, false) end

    local rowH, gap = #feats > 12 and 29 or 33, 3
    local y = -30
    local rows = {}
    for i, ft in ipairs(feats) do
        local r = ns.SwitchRow(f, W, rowH, ft.icon, ft.label, ft.tip, accent)
        r:SetPoint("TOPLEFT", 0, y - (i - 1) * (rowH + gap))
        r.tipFn = function(self)
            local st = ns.state
            local cur = st.known and (ns.Has(st.features, ft.bit) and ("|cff" .. ns.HEX.ok .. T("ON") .. "|r") or ("|cff" .. ns.HEX.bad .. T("OFF") .. "|r"))
                or ("|cff" .. ns.HEX.muted .. "?|r")
            local text = T(ft.tip) .. "\n|cff" .. ns.HEX.muted .. T("Off: ") .. "|r" .. T(ft.off) .. "\n" .. T("State: ") .. cur
            local need = ft.needs and ns.FEATURE_BY_KEY[ft.needs]
            if need then
                local blocked = st.known and ns.Blocked(ft.key)
                text = text .. "\n|cff" .. ns.HEX[blocked and "amber" or "muted"] .. T("Needs %s on."):format(T(need.label)) .. "|r"
            end
            ns.Tip(self, T(ft.label), text, accent, T("Command: ") .. ".bot self " .. ft.key .. " on / off")
        end
        r.onClick = function() ns.ToggleFeature(ft.key) end
        r.feature = ft
        rows[#rows + 1] = r
    end
    y = y - #feats * (rowH + gap) - 8

    local note = NOTES[g.key]
    if note then
        local fs = ns.Text(f, 11, C.muted, note)
        fs:SetPoint("TOPLEFT", 0, y)
        fs:SetWidth(W)
    end

    local function Paint()
        local st = ns.state
        for _, r in ipairs(rows) do
            if st.known then
                r:SetState(ns.Has(st.features, r.feature.bit) and "on" or "off", ns.Blocked(r.feature.key) ~= nil)
            else
                r:SetState(nil)
            end
        end
    end
    ns.On("STATE", Paint)
    Paint()
end

for _, g in ipairs(ns.GROUPS) do
    ns.AddPage({
        key = g.key, icon = g.icon, label = g.label, tip = g.tip,
        build = function(f) BuildGroup(f, g) end,
    })
end
