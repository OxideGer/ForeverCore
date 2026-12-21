-- TortoiseForever Selfbot Panel — page "Overview": the big on/off switch, what the server reports, mode, role, quick actions.

local ADDON, ns = ...
if not ns.forever then return end
local C = ns.C
local T = function(s) return ns.T(s) end
local I = "Interface\\Icons\\"

local function ModeName(k)
    for _, m in ipairs(ns.MODES) do if m.key == k then return T(m.label) end end
    return tostring(k or "?")
end
local function RoleName(k)
    for _, r in ipairs(ns.ROLES) do if r.key == k then return T(r.label) end end
    return tostring(k or "?")
end
ns.ModeName, ns.RoleName = ModeName, RoleName

ns.AddPage({
    key = "overview", icon = ns.LOGO, label = "Overview",
    tip = "Start and stop the self bot, mode, role and quick actions.",
    build = function(f)
        local W = ns.PAGE_W
        local y = 0

        -- status card ------------------------------------------------------------------------------
        local card = ns.Card(f, W, 112)
        card:SetPoint("TOPLEFT", 0, y)
        local big = ns.Button(card, 196, 46, "Start Self Bot", "primary", ns.LOGO, C.ok)
        big:SetPoint("TOPLEFT", 12, -14)
        big.onClick = function() ns.ToggleActive() end
        big.tipFn = function(self)
            ns.Tip(self, T(ns.state.attached and "Stop Self Bot" or "Start Self Bot"),
                T(ns.state.attached and "The bot logic lets go of your character. You steer yourself again."
                    or "Combat assistance starts with your selected settings. Sensitive actions require individual confirmation."),
                C.green, T("Command: ") .. ".bot self " .. (ns.state.attached and "off" or "on"))
        end
        local bindHint = ns.Text(card, 9, C.muted, "Key binding: Options > Key Bindings > AddOns")
        bindHint:SetPoint("TOPLEFT", big, "BOTTOMLEFT", 0, -8)
        bindHint:SetWidth(196)

        -- the reported values in two columns
        local rows = {
            { "State",          function(st) return st.attached and ("|cff" .. ns.HEX.ok .. T("Active") .. "|r") or ("|cff" .. ns.HEX.bad .. T("Off") .. "|r") end },
            { "Movement keys",  function(st) return st.keys == "server" and T("the bot") or T("you") end },
            { "Features on",    function(st) return ("%d / %d"):format(ns.CountOn(st.features), ns.COUNT) end },
            { "Mode",           function(st) return ModeName(st.mode) end },
            { "Role",           function(st) return RoleName(st.role) end },
            { "Character",      function() return (UnitName and UnitName("player") or "?") .. "  " .. (UnitClass and UnitClass("player") or "") end },
        }
        local vals = {}
        for i, r in ipairs(rows) do
            local col, row = math.floor((i - 1) / 3), (i - 1) % 3
            local x, yy = 236 + col * 210, -14 - row * 28
            local lbl = ns.Text(card, 10, C.muted, r[1])
            lbl:SetPoint("TOPLEFT", x, yy)
            local v = ns.Text(card, 13, C.text)
            v:SetPoint("TOPLEFT", x, yy - 12)
            v:SetWidth(200)
            if v.SetWordWrap then v:SetWordWrap(false) end
            vals[i] = v
        end
        local refresh = ns.IconButton(card, 22, "Interface\\Buttons\\UI-RefreshButton", "Refresh",
            "Asks the server for the self bot's state now.")
        refresh:SetPoint("TOPRIGHT", -8, -8)
        refresh.onClick = function() ns.QueryStatus() end

        local function PaintCard()
            local st = ns.state
            big:SetKey(st.attached and "Stop Self Bot" or "Start Self Bot")
            big.style = st.attached and "danger" or "primary"
            big.accent = st.attached and C.bad or C.ok
            ns.PaintButton(big)
            for i, r in ipairs(rows) do
                if st.known or i == 6 then vals[i]:SetText(r[2](st)) else vals[i]:SetText("|cff" .. ns.HEX.muted .. "?|r") end
            end
        end
        y = y - 112 - 12

        -- mode --------------------------------------------------------------------------------------
        local tw, th, gap = 159, 36, 8           -- 4 * 159 + 3 * 8 = 660
        local h1 = ns.Heading(f, "MODE", C.green, W)
        h1:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local modeDefs = {}
        for _, m in ipairs(ns.MODES) do
            modeDefs[#modeDefs + 1] = { icon = m.icon, key = m.label, tip = m.tip, cmd = ".bot self mode " .. m.key,
                onClick = function() ns.SetMode(m.key) end }
        end
        local modeTiles, mh = ns.TileGrid(f, 0, y, 4, tw, th, gap, modeDefs, C.green)
        y = y - mh - 14

        -- role --------------------------------------------------------------------------------------
        local h2 = ns.Heading(f, "ROLE", C.blue, W)
        h2:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local roleDefs = {}
        for _, r in ipairs(ns.ROLES) do
            roleDefs[#roleDefs + 1] = { icon = r.icon, key = r.label, cmd = ".bot self role " .. r.key,
                tipFn = function(self)
                    local extra = ns.RoleAllowed(r.key) and "" or ("\n|cff" .. ns.HEX.bad .. T("Your class cannot play this role.") .. "|r")
                    ns.Tip(self, T(r.label), T(r.tip) .. extra, C.blue, T("Command: ") .. ".bot self role " .. r.key)
                end,
                onClick = function() ns.SetRole(r.key) end }
        end
        local roleTiles, rh = ns.TileGrid(f, 0, y, 4, tw, th, gap, roleDefs, C.blue)
        y = y - rh - 14

        -- quick actions -----------------------------------------------------------------------------
        local h3 = ns.Heading(f, "QUICK ACTIONS", C.teal, W)
        h3:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local _, qh = ns.TileGrid(f, 0, y, 4, tw, 32, gap, {
            { icon = I .. "Spell_Holy_PowerInfusion", key = "All On", cmd = ".bot self set " .. tostring(ns.DEFAULT),
              tip = "Restores all standard features. Session-only actions stay off.",
              onClick = function() ns.SetMask(ns.DEFAULT) end },
            { icon = I .. "Spell_Shadow_SacrificialShield", key = "All Off", cmd = ".bot self set 0",
              tip = "Switches every feature off. The self bot stays on but does nothing until you switch features on again.",
              onClick = function() ns.SetMask(0) end },
            { icon = I .. "INV_Misc_Spyglass_02", key = "Status in Chat", cmd = ".bot self status",
              tip = "The server writes the full status line into your chat.",
              onClick = function() ns.SendChat(".bot self status") end },
            { icon = I .. "INV_Misc_Book_09", key = "Help in Chat", cmd = ".bot self help",
              tip = "The server lists every self-bot command and feature in your chat.",
              onClick = function() ns.SendChat(".bot self help") end },
        }, C.teal)
        y = y - qh - 12

        -- warnings ----------------------------------------------------------------------------------
        local warnIcon = f:CreateTexture(nil, "OVERLAY")
        warnIcon:SetSize(16, 16)
        warnIcon:SetPoint("TOPLEFT", 0, y)
        warnIcon:SetTexture(ns.WARN_ICON)
        local warn = ns.Text(f, 11, C.amber)
        warn:SetPoint("TOPLEFT", warnIcon, "TOPRIGHT", 6, -1)
        warn:SetWidth(W - 24)
        warn:SetJustifyV("TOP")
        local hint = ns.Text(f, 11, C.muted)
        hint:SetPoint("TOPLEFT", 0, y)
        hint:SetWidth(W)
        hint:SetJustifyV("TOP")

        local function Paint()
            PaintCard()
            local st = ns.state
            for i, m in ipairs(ns.MODES) do modeTiles[i]:SetState(st.known and st.mode == m.key and "on" or nil) end
            for i, r in ipairs(ns.ROLES) do
                roleTiles[i]:SetState(st.known and st.role == r.key and "on" or nil)
                roleTiles[i]:SetDisabled(not ns.RoleAllowed(r.key))
            end
            local w = st.known and ns.Warnings() or {}
            if #w > 0 then
                warn:SetText(table.concat(w, "\n", 1, math.min(#w, 4)))
                warn:Show(); warnIcon:Show(); hint:Hide()
            else
                warn:Hide(); warnIcon:Hide()
                hint:SetText(st.known and T("Every switch takes effect at once. While the self bot is off, changes wait for the next start.")
                    or T("Not known yet: the server has not answered. Click Refresh, or start the self bot."))
                hint:Show()
            end
        end
        ns.On("STATE", Paint)
        ns.On("LANG", Paint)
        Paint()
    end,
})
