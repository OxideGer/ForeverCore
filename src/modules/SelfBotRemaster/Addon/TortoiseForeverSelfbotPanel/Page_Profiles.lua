-- TortoiseForever Selfbot Panel — page "Profiles": the presets and the profiles the server keeps for your account
-- (".bot self profile list | save | load | delete <name>", ".bot self preset solo | dungeon | raid").

local ADDON, ns = ...
if not ns.forever then return end
local C = ns.C
local T = function(s) return ns.T(s) end
local I = "Interface\\Icons\\"

ns.AddPage({
    key = "profiles", icon = I .. "INV_Misc_Book_08", label = "Profiles",
    tip = "Presets, and your own switch sets saved on the server.",
    build = function(f)
        local W = ns.PAGE_W
        local y = 0

        -- presets ------------------------------------------------------------------------------------
        local h1 = ns.Heading(f, "PRESETS", C.green, W)
        h1:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local PRESETS = {
            { key = "Solo",    mode = "auto",   icon = I .. "INV_Misc_Map_01",
              tip = "Solo enables all standard features." },
            { key = "Dungeon", mode = "combat", icon = I .. "INV_Misc_Key_10",
              tip = "Dungeon enables combat assistance without resurrection." },
            { key = "Raid",    mode = "raid",   icon = I .. "INV_Misc_Head_Dragon_01",
              tip = "Raid leaves targeting, taunts and area threat to you." },
        }
        local defs = {}
        for _, p in ipairs(PRESETS) do
            defs[#defs + 1] = { icon = p.icon, key = p.key, tip = p.tip, cmd = ".bot self preset " .. p.key:lower(),
                onClick = function() ns.SetMode(p.mode) end }
        end
        local presetTiles, ph = ns.TileGrid(f, 0, y, 3, 214, 38, 9, defs, C.green)   -- 3 * 214 + 2 * 9 = 660
        y = y - ph - 16

        -- saved profiles -----------------------------------------------------------------------------
        local h2 = ns.Heading(f, "SAVED PROFILES", C.gold, W)
        h2:SetPoint("TOPLEFT", 0, y)
        y = y - 24
        local LW = 300
        local info = ns.Text(f, 11, C.muted,
            "Stores standard features, role and mode for your account. Session-only actions are never saved.")
        info:SetPoint("TOPLEFT", 0, y)
        info:SetWidth(LW)
        info:SetJustifyV("TOP")
        local nameLbl = ns.Text(f, 11, C.text, "Profile name")
        nameLbl:SetPoint("TOPLEFT", 0, y - 64)
        local box = ns.Input(f, LW, 26, "a-z, 0-9, _ and -, up to 24")
        box:SetPoint("TOPLEFT", 0, y - 80)
        box:SetMaxLetters(24)
        local list   -- filled below
        local function Name()
            local n = ns.ValidProfileName(box:Value())
            if not n then ns.PrintT("A profile name has 1 to 24 letters a-z, digits, _ or -.") end
            return n
        end
        local bw = (LW - 8) / 2
        local save = ns.Button(f, bw, 26, "Save", "primary", I .. "INV_Misc_Note_01")
        save:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 0, -8)
        save.tipTitle, save.tipText, save.tipCmd = "Save", "Saves the current switches, role and mode under this name (an existing profile of that name is replaced).", ".bot self profile save <name>"
        save.onClick = function() local n = Name(); if n then ns.ProfileCmd("save", n) end end
        local load = ns.Button(f, bw, 26, "Load", "normal", I .. "Spell_Holy_Restoration")
        load:SetPoint("LEFT", save, "RIGHT", 8, 0)
        load.tipTitle, load.tipText, load.tipCmd = "Load", "Applies the profile: switches, role and mode.", ".bot self profile load <name>"
        load.onClick = function() local n = Name(); if n then ns.ProfileCmd("load", n) end end
        local del = ns.Button(f, bw, 26, "Delete", "danger", I .. "Spell_Shadow_SacrificialShield")
        del:SetPoint("TOPLEFT", save, "BOTTOMLEFT", 0, -8)
        del.tipTitle, del.tipText, del.tipCmd = "Delete", "Removes the profile from the server.", ".bot self profile delete <name>"
        del.onClick = function()
            local n = Name()
            if not n then return end
            if ns.DB.confirmDelete then
                ns.Confirm({ title = T("Delete profile?"), text = T("The profile %s is removed from the server for good."):format(n),
                    cmd = ".bot self profile delete " .. n, danger = true, okKey = "Delete",
                    accept = function() ns.ProfileCmd("delete", n) end })
            else
                ns.ProfileCmd("delete", n)
            end
        end
        local refresh = ns.Button(f, bw, 26, "Refresh List", "normal", I .. "INV_Misc_Spyglass_02")
        refresh:SetPoint("LEFT", del, "RIGHT", 8, 0)
        refresh.tipTitle, refresh.tipText, refresh.tipCmd = "Refresh List", "Asks the server which profiles your account has.", ".bot self profile list"
        refresh.onClick = function() ns.ProfileCmd("list") end
        box.onEnter = function(self) self:ClearFocus(); local n = Name(); if n then ns.ProfileCmd("load", n) end end

        -- the list
        local LX = LW + 20
        local lh = ns.Text(f, 10, C.muted, "Your profiles (double click: load)")
        lh:SetPoint("TOPLEFT", LX, y)
        list = ns.List(f, W - LX, 462 - (-y) - 40 - 18, {
            rowH = 26, icon = true,
            empty = function()
                return T(ns.profiles == nil and "Click Refresh List to ask the server." or "No profiles saved yet.")
            end,
            onSelect = function(item) box:SetText(item.key); box.ph:Hide() end,
            onDouble = function(item) ns.ProfileCmd("load", item.key) end,
        })
        list:SetPoint("TOPLEFT", LX, y - 16)
        local function Fill()
            local items = {}
            for _, n in ipairs(ns.profiles or {}) do
                items[#items + 1] = { key = n, title = n, icon = I .. "INV_Misc_Note_01" }
            end
            list:SetItems(items, true)
        end
        ns.On("PROFILES", Fill)
        Fill()

        local function PaintPresets()
            local st = ns.state
            for i, p in ipairs(PRESETS) do presetTiles[i]:SetState(st.known and st.mode == p.mode and "on" or nil) end
        end
        ns.On("STATE", PaintPresets)
        PaintPresets()
    end,
})
