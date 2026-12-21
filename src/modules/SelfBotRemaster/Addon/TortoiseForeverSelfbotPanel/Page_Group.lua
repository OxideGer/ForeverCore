-- TortoiseForever Selfbot Panel — page "Group": the group status the server sees (".bot self status raid") and the raid bot.

local ADDON, ns = ...
if not ns.forever then return end
local C = ns.C
local T = function(s) return ns.T(s) end
local I = "Interface\\Icons\\"

ns.AddPage({
    key = "group", icon = I .. "INV_Misc_Head_Dragon_01", label = "Group & Raid",
    tip = "What the server sees of your group, and the raid bot.",
    build = function(f)
        local W = ns.PAGE_W
        local y = 0

        local h1 = ns.Heading(f, "GROUP STATUS", C.violet, W - 180)
        h1:SetPoint("TOPLEFT", 0, y - 4)
        local ask = ns.Button(f, 170, 24, "Ask the Server", "primary", I .. "INV_Misc_Spyglass_02")
        ask:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, y)
        ask.tipTitle, ask.tipText, ask.tipCmd = "Ask the Server", "The server reports your group as the self bot sees it.", ".bot self status raid"
        ask.onClick = function() ns.GroupStatus() end
        y = y - 34

        -- stat cards: 5 per row, 5 * 124 + 4 * 10 = 660
        local STATS = {
            { "group", "Group" }, { "members", "Members" }, { "online", "Online" }, { "alive", "Alive" }, { "dead", "Dead" },
            { "subgroup", "Subgroup" }, { "maintank", "Main Tank" }, { "mainassist", "Main Assist" }, { "mode", "Mode" }, { "role", "Role" },
        }
        local cards = {}
        for i, s in ipairs(STATS) do
            local col, row = (i - 1) % 5, math.floor((i - 1) / 5)
            local c = ns.Card(f, 124, 54)
            c:SetPoint("TOPLEFT", col * 134, y - row * 62)
            local lbl = ns.Text(c, 10, C.muted, s[2])
            lbl:SetPoint("TOPLEFT", 8, -8)
            local v = ns.Text(c, 14, C.text)
            v:SetPoint("BOTTOMLEFT", 8, 9)
            v:SetWidth(110)
            if v.SetWordWrap then v:SetWordWrap(false) end
            cards[i] = { key = s[1], value = v }
        end
        y = y - 2 * 62 - 6
        local empty = ns.Text(f, 11, C.muted, "Click Ask the Server to refresh group data.")
        empty:SetPoint("TOPLEFT", 0, y)
        empty:SetWidth(W)
        y = y - 30

        local GROUP_WORD = { raid = "Raid group", party = "Party", none = "No group" }
        local function Paint()
            local g = ns.group
            empty:SetShown(true)
            if g then
                local rule = ({ soak = "Soak", front = "Hold Position", hold = "Hold Damage", freeze = "Pause" })[g.rule]
                empty:SetText(T("Lead interrupt") .. "  " .. (g.kick or "-") .. "     •     " ..
                    T("Healing") .. "  " .. (g.focus or "-") .. "     •     " .. T("Tactics") .. "  " ..
                    (rule and T(rule) or g.rule or "-"))
            end
            for _, c in ipairs(cards) do
                local v = g and g[c.key]
                if c.key == "mode" then v = ns.state.known and ns.ModeName(ns.state.mode) or v
                elseif c.key == "role" then v = ns.state.known and ns.RoleName(ns.state.role) or v
                elseif c.key == "group" and v then v = T(GROUP_WORD[v] or v)
                elseif v == "none" then v = T("none") end
                if g and c.key == "subgroup" and not v then v = "-" end
                c.value:SetText(v or "|cff" .. ns.HEX.muted .. "?|r")
            end
        end
        ns.On("GROUP", Paint)
        ns.On("STATE", Paint)
        ns.On("LANG", Paint)
        Paint()

        -- the raid bot ------------------------------------------------------------------------------
        local h2 = ns.Heading(f, "RAID BOT", C.green, W)
        h2:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local text = ns.Text(f, 11, C.text,
            "Raid mode leaves targeting and taunts to you. Backup interrupts wait until the last 700 ms of a cast if a lead interrupter is available.")
        text:SetPoint("TOPLEFT", 0, y)
        text:SetWidth(W)
        text:SetJustifyV("TOP")
        y = y - 48
        local tiles, th = ns.TileGrid(f, 0, y, 4, 159, 34, 8, {
            { icon = I .. "INV_Misc_Head_Dragon_01", key = "Raid Mode", cmd = ".bot self mode raid",
              tip = "Switches to mode Raid.", onClick = function() ns.SetMode("raid") end },
            { icon = I .. "Ability_DualWield", key = "Combat Mode", cmd = ".bot self mode combat",
              tip = "Switches to mode Combat (dungeons).", onClick = function() ns.SetMode("combat") end },
            { icon = I .. "Spell_Nature_Tranquility", key = "Heal Raid", cmd = ".bot self healraid on / off",
              tip = "Heals the others in a raid group.", onClick = function() ns.ToggleFeature("healraid") end },
            { icon = I .. "Ability_Kick", key = "Interrupts", cmd = ".bot self interrupt on / off",
              tip = "Interrupts and silences casting enemies.", onClick = function() ns.ToggleFeature("interrupt") end },
        }, C.green)
        tiles[3].isToggle, tiles[4].isToggle = true, true
        local plan = ns.SwitchRow(f, W, 34, I .. "Spell_Holy_PrayerOfHealing02", "Raid Plan",
            "Coordinate healing, interrupts and boss tactics in instances for this session? Your manual target always takes priority.", C.green)
        plan:SetPoint("TOPLEFT", 0, y - th - 18)
        plan.onClick = ns.ToggleRaidPlan
        local note = ns.Text(f, 11, C.muted, "Ask the server for current assignments. G13 means groups 1 and 3. A number under Tactics identifies a priority enemy. Start the self bot in an instance to apply the plan.")
        note:SetPoint("TOPLEFT", 0, y - th - 60)
        note:SetWidth(W)
        note:SetJustifyV("TOP")
        local function PaintTiles()
            local st = ns.state
            plan:SetState(st.known and (st.plan and "on" or "off") or nil)
            tiles[1]:SetState(st.known and st.mode == "raid" and "on" or nil)
            tiles[2]:SetState(st.known and st.mode == "combat" and "on" or nil)
            tiles[3]:SetState(st.known and (ns.Has(st.features, 16777216) and "on" or "off") or nil)
            tiles[4]:SetState(st.known and (ns.Has(st.features, 1048576) and "on" or "off") or nil)
        end
        ns.On("STATE", PaintTiles)
        PaintTiles()
    end,
})
