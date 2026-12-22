-- ForeverCore Selfbot Panel — page "Overview": the recognised build, and the four choices that shape how the self bot plays.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

local STEERS = {
    { key = "assist", label = "I Steer", tip = "You walk. With Short Steps on, the bot only closes the last yards to your selected target." },
    { key = "drive", label = "Bot Steers", tip = "With Short Steps on, the bot walks to its target (up to 40 yards) and out of danger (up to 20 yards). Press a movement key to take over." },
}
local STYLES = {
    { key = "auto", label = "By Talents", tip = "Follows your talent tree. An Affliction warlock plays damage over time only." },
    { key = "dots", label = "DoTs Only", tip = "Warlock: keeps every damage-over-time spell up and channels Drain Life instead of Shadow Bolt.", why = "Only for warlocks." },
    { key = "standard", label = "Standard", tip = "The standard rotation of your class, for Affliction too." },
}
local FROM = { talents = "Most talent points", assigned = "Assigned to your bot", spells = "Known spells" }

ns.AddPage({
    key = "overview", glyph = "overview", label = "Overview", tip = "How the self bot plays your character.",
    onShow = function() ns.QueryBuild() end,
    build = function(f)
        local W = ns.PAGE_W

        -- the build -------------------------------------------------------------------------------------
        local card = ns.Card(f, W, 78)
        card:SetPoint("TOPLEFT")
        local facts = {}
        for i, fact in ipairs({
            { "Talent tree", function(b) return ns.SpecName(b.spec) end },
            { "Talent points", function(b) return (b.points or "?"):gsub("/", " / ") end },
            { "Chosen by", function(b) return T(FROM[b.from] or "?") end },
            { "Role", function(b) return ns.RoleName(b.played) end },
        }) do
            local x, w = 18 + (i - 1) * 168, 156
            ns.Text(card, 11, C.muted, fact[1], { fit = w }):SetPoint("TOPLEFT", x, -17)
            local value = ns.Text(card, 15, C.text, nil, { fit = w })
            value:SetPoint("TOPLEFT", x, -37)
            facts[i] = { text = value, get = fact[2] }
        end

        -- the four choices -----------------------------------------------------------------------------
        local ROW = 72
        local box = ns.Card(f, W, 4 * ROW)
        box:SetPoint("TOPLEFT", 0, -90)
        local function Choice(i, label, word, list, pick)
            local items = {}
            for _, it in ipairs(list) do
                items[#items + 1] = { key = it.key, label = it.label, tip = it.tip, why = it.why, cmd = ".bot self " .. word .. " " .. it.key }
            end
            local top = -(i - 1) * ROW
            if i > 1 then
                local rule = ns.Line(box)
                rule:SetPoint("TOPLEFT", 1, top)
                rule:SetPoint("TOPRIGHT", -1, top)
            end
            ns.Text(box, 14, C.text, label, { fit = 210 }):SetPoint("TOPLEFT", 18, top - 14)
            local bar = ns.Segments(box, 430, 34, items, pick)
            bar:SetPoint("TOPRIGHT", -16, top - 9)
            bar.note = ns.Text(box, 11, C.muted, nil, { fit = W - 36 })
            bar.note:SetPoint("TOPLEFT", 18, top - 50)
            bar.list = list
            function bar:Show_(key)
                self:SetValue(key)
                local text = ""
                for _, it in ipairs(self.list) do if it.key == key then text = T(it.tip) end end
                ns.SetFitted(self.note, text)
            end
            return bar
        end
        local mode = Choice(1, "Mode", "mode", ns.MODES, ns.SetMode)
        local role = Choice(2, "Role", "role", ns.ROLES, ns.SetRole)
        local steer = Choice(3, "Steering", "steer", STEERS, ns.SetSteer)
        local style = Choice(4, "Rotation", "style", STYLES, ns.SetStyle)
        for _, r in ipairs(ns.ROLES) do role.byKey[r.key]:SetOff(not ns.RoleAllowed(r.key)) end
        local _, class = UnitClass("player")
        style.byKey.dots:SetOff(class ~= "WARLOCK")

        -- what needs attention, and shortcuts ----------------------------------------------------------
        local warn = ns.Text(f, 12, C.warn, nil, { width = W - 4 })
        warn:SetPoint("TOPLEFT", 2, -392)
        local x = 0
        for _, a in ipairs({
            { "All On", "Restores all standard features. Session-only actions stay off.", ".bot self set " .. ("%.0f"):format(ns.DEFAULT), function() ns.SetMask(ns.DEFAULT) end },
            { "All Off", "Switches every feature off. The self bot stays on but does nothing until you switch features on again.", ".bot self set 0", function() ns.SetMask(0) end },
            { "Status in Chat", "The server writes the full status line into your chat.", ".bot self status", function() ns.SendChat(".bot self status") end },
            { "Help in Chat", "The server lists every self-bot command and feature in your chat.", ".bot self help", function() ns.SendChat(".bot self help") end },
        }) do
            local b = ns.Button(f, 169, 32, a[1], a[4], { tip = { a[1], a[2], a[3] } })
            b:SetPoint("BOTTOMLEFT", x, 8)
            x = x + 177
        end

        local function Paint()
            local st, b = ns.state, ns.build
            for _, fact in ipairs(facts) do
                ns.SetFitted(fact.text, b and (fact.get(b)) or ns.Paint("faint", st.known and not st.remaster and "–" or "?"))
            end
            mode:Show_(st.known and st.mode)
            role:Show_(st.known and st.role)
            steer:Show_(st.remaster and st.steer)
            style:Show_(st.remaster and st.style)
            if st.own == 1 then ns.SetFitted(style.note, ns.Paint("accent", T("Your own rotation plays. This choice only fills its gaps."))) end
            if st.own == 2 then ns.SetFitted(style.note, ns.Paint("warn", T("Your own rotation is for another talent tree and rests."))) end
            local lines = {}
            if not st.known then lines[1] = T("Not known yet: the server has not answered. Click Refresh, or start the self bot.")
            else
                if not st.remaster then lines[1] = T("This server runs an older self bot without these settings.")
                elseif st.steer == "drive" and not ns.Has(st.features, ns.FEATURE_BY_KEY.move.bit) then lines[1] = T("Short Steps is off: the bot never moves you.") end
                for _, w in ipairs(ns.Warnings()) do if #lines < 3 then lines[#lines + 1] = w end end
            end
            warn:SetText(table.concat(lines, "\n"))
        end
        local seen      -- another style, role or talent tree changes the build line
        ns.On("STATE", function()
            local st = ns.state
            local now = table.concat({ tostring(st.role), tostring(st.style), tostring(st.tree) }, " ")
            if now ~= seen and st.remaster and f:IsVisible() then
                seen = now
                C_Timer.After(0.1, ns.QueryBuild)
            end
            Paint()
        end)
        ns.On("BUILD", Paint)
        Paint()
    end,
})
