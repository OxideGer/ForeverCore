-- ForeverCore Selfbot Panel — page "Profiles": the presets, and the setups the server keeps for the account.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C
local I, MAX = "Interface\\Icons\\", 8

local PRESETS = {
    { label = "Solo", mode = "auto", icon = I .. "INV_Misc_Map_01", tip = "Solo enables all standard features." },
    { label = "Dungeon", mode = "combat", icon = I .. "INV_Misc_Key_10", tip = "Dungeon enables combat assistance without resurrection." },
    { label = "Raid", mode = "raid", icon = I .. "INV_Misc_Head_Dragon_01", tip = "Raid leaves targeting, taunts and area threat to you." },
}

local function Delete(name)
    local function go() ns.ProfileCmd("delete", name) end
    if not ns.DB.confirmDelete then go(); return end
    ns.Confirm({ title = T("Delete profile?"), text = T("The profile %s is removed from the server for good."):format(name),
        cmd = ".bot self profile delete " .. name, danger = true, okKey = "Delete", accept = go })
end

ns.AddPage({
    key = "profiles", glyph = "profiles", label = "Profiles", tip = "Presets, and your own switch sets saved on the server.",
    onShow = function() if ns.link == "addon" then ns.ProfileCmd("list") end end,
    build = function(f)
        local W = ns.PAGE_W
        local tiles, w = {}, (W - 24) / 3
        for i, p in ipairs(PRESETS) do
            local b = CreateFrame("Button", nil, f)
            b:SetSize(w, 92)
            b:SetPoint("TOPLEFT", (i - 1) * (w + 12), 0)
            ns.Surface(b, C.card, C.line)
            local icon = ns.Icon(b, p.icon, 30)
            icon.back:SetPoint("TOPLEFT", 14, -14)
            ns.Text(b, 14, C.text, p.label, { fit = w - 76 }):SetPoint("TOPLEFT", 58, -13)
            ns.Text(b, 11, C.muted, p.tip, { width = w - 72 }):SetPoint("TOPLEFT", 58, -33)
            function b:Look()
                self.fill:SetColor(self.over and C.raised or C.card)
                self.edge:SetColor(self.chosen and C.accent or C.line)
            end
            tiles[i] = ns.Clickable(b, function() ns.SetMode(p.mode) end)
        end

        local card = ns.Card(f, W, ns.PAGE_H - 132)
        card:SetPoint("TOPLEFT", 0, -104)
        ns.Text(card, 14, C.text, "Your profiles", { fit = 200 }):SetPoint("TOPLEFT", 18, -20)
        local count = ns.Text(card, 12, C.muted, nil, { fit = 60 })
        count:SetPoint("TOPLEFT", 18, -40)
        local save
        local name = ns.Field(card, 280, 34, "a-z, 0-9, _ and -, up to 24")
        name:SetMaxLetters(24)
        name.box:SetPoint("TOPRIGHT", -138, -16)
        local function Save()
            if ns.ProfileCmd("save", name:GetText()) then name:SetText(""); name:ClearFocus() end
        end
        name.onEnter = Save
        save = ns.Button(card, 114, 34, "Save", Save, { kind = "primary",
            tip = { "Save", "Saves the current switches, role and mode under this name (an existing profile of that name is replaced).", ".bot self profile save <name>" } })
        save:SetPoint("TOPRIGHT", -16, -16)
        name.onText = function(text) save:SetOff(ns.ValidProfileName(text) == nil) end
        save:SetOff(true)

        local rows = {}
        for i = 1, MAX do
            local r = CreateFrame("Frame", nil, card)
            r:SetSize(W - 34, 36)
            r:SetPoint("TOPLEFT", 17, -64 - (i - 1) * 36)
            local rule = ns.Line(r)
            rule:SetPoint("TOPLEFT")
            rule:SetPoint("TOPRIGHT")
            r.name = ns.Text(r, 13, C.text, nil, { fit = 380 })
            r.name:SetPoint("LEFT", 2, 0)
            local del = ns.IconButton(r, "delete", 28, function() Delete(r.profile) end, { "Delete", "Removes the profile from the server." })
            del:SetPoint("RIGHT")
            local load = ns.Button(r, 100, 26, "Load", function() ns.ProfileCmd("load", r.profile) end,
                { tip = { "Load", "Applies the profile: switches, role and mode." } })
            load:SetPoint("RIGHT", del, "LEFT", -6, 0)
            r:Hide()
            rows[i] = r
        end
        local empty = ns.Text(card, 12, C.muted, nil, { width = 420, align = "CENTER" })
        empty:SetPoint("TOP", 0, -150)
        local ask = ns.Button(card, 170, 32, "Refresh List", function() ns.ProfileCmd("list") end,
            { glyph = "refresh", tip = { "Refresh List", "Asks the server which profiles your account has.", ".bot self profile list" } })
        ask:SetPoint("TOP", 0, -200)
        local note = ns.Text(f, 11, C.faint, "Stores standard features, role and mode for your account. Session-only actions are never saved.", { fit = W - 4 })
        note:SetPoint("BOTTOMLEFT", 2, 6)

        local function Paint()
            local list = ns.profiles
            for i, r in ipairs(rows) do
                r.profile = list and list[i]
                r:SetShown(r.profile ~= nil)
                if r.profile then ns.SetFitted(r.name, r.profile) end
            end
            count:SetText(list and #list .. " / " .. MAX or "")
            local none = not list or #list == 0
            empty:SetShown(none)
            ask:SetShown(none)
            empty:SetText(T(list and "No profiles saved yet." or "Click Refresh List to ask the server."))
            for i, p in ipairs(PRESETS) do tiles[i].chosen = ns.state.known and ns.state.mode == p.mode; tiles[i]:Look() end
        end
        ns.On("PROFILES", Paint)
        ns.On("STATE", Paint)
        Paint()
    end,
})
