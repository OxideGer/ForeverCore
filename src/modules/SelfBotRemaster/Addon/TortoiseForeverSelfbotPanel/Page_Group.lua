-- ForeverCore Selfbot Panel — page "Group & Raid": the group as the server sees it, and the raid plan.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C
local WORD = { raid = "Raid group", party = "Party", none = "No group" }

ns.AddPage({
    key = "group", glyph = "group", label = "Group & Raid", tip = "What the server sees of your group, and the raid bot.",
    onShow = function() if ns.link == "addon" then ns.GroupStatus() end end,
    build = function(f)
        local W = ns.PAGE_W
        local function Name(v) return v and v ~= "none" and v ~= "-" and v:gsub("_", " ") or "–" end
        local card = ns.Card(f, W, 190)
        card:SetPoint("TOPLEFT")
        local kind = ns.Text(card, 17, C.text, nil, { fit = 380 })
        kind:SetPoint("TOPLEFT", 18, -18)
        ns.Button(card, 180, 32, "Ask the Server", function() ns.GroupStatus() end, { glyph = "refresh",
            tip = { "Ask the Server", "The server reports your group as the self bot sees it.", ".bot self status raid" } }):SetPoint("TOPRIGHT", -16, -14)
        local facts = {}
        for i, fact in ipairs({
            { "Members", function(g) return g.members end }, { "Online", function(g) return g.online end },
            { "Alive", function(g) return g.alive end }, { "Dead", function(g) return g.dead end },
            { "Main Tank", function(g) return Name(g.maintank) end }, { "Main Assist", function(g) return Name(g.mainassist) end },
            { "Lead interrupt", function(g) return Name(g.kick) end }, { "Heal groups", function(g) return Name(g.focus) end },
        }) do
            local x, y = 18 + ((i - 1) % 4) * 168, -62 - math.floor((i - 1) / 4) * 60
            ns.Text(card, 11, C.muted, fact[1], { fit = 156 }):SetPoint("TOPLEFT", x, y)
            local value = ns.Text(card, 15, C.text, nil, { fit = 156 })
            value:SetPoint("TOPLEFT", x, y - 19)
            facts[i] = { text = value, get = fact[2] }
        end

        local plan = ns.SwitchCard(f, W, "Raid Plan", { h = 58, icon = "Interface\\Icons\\Spell_Holy_PrayerOfHealing02",
            text = "Shares heal groups and interrupts among the self bots of your raid.", onClick = function() ns.ToggleRaidPlan() end,
            tip = { "Raid Plan", "Shares heal groups and interrupts among the self bots of your raid.", ".bot self plan on / off" } })
        plan:SetPoint("TOPLEFT", 0, -202)
        local w = (W - 8) / 2
        for i, key in ipairs({ "healgroup", "healraid", "interrupt", "resurrect" }) do
            ns.FeatureCard(f, w, ns.FEATURE_BY_KEY[key]):SetPoint("TOPLEFT", ((i - 1) % 2) * (w + 8), -268 - math.floor((i - 1) / 2) * 72)
        end
        ns.Text(f, 12, C.muted, "Raid mode leaves targeting and taunts to you. Backup interrupts wait until the last 700 ms of a cast if a lead interrupter is available.",
            { width = W - 4 }):SetPoint("TOPLEFT", 2, -422)

        local function Paint()
            local g, st = ns.group, ns.state
            ns.SetFitted(kind, g and T(WORD[g.group] or g.group) .. (g.subgroup and "  " .. ns.Paint("muted", T("Subgroup") .. " " .. g.subgroup) or "") or T("Not asked yet"))
            for _, fact in ipairs(facts) do ns.SetFitted(fact.text, g and (fact.get(g)) or ns.Paint("faint", "–")) end
            if st.known then plan.switch:SetOn(st.plan and true or false) else plan.switch:SetOn(nil) end
        end
        ns.On("GROUP", Paint)
        ns.On("STATE", Paint)
        Paint()
    end,
})
