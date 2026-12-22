-- ForeverCore Selfbot Panel — page "Abilities": every switch of the self bot, by group or searched.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

local CARD_H, GAP = 64, 8

-- The switch of one feature; also used by the page "Group".
function ns.FeatureCard(parent, w, ft)
    local card = ns.SwitchCard(parent, w, ft.label, { icon = ft.icon, text = ft.tip, lines = 2, h = CARD_H,
        onClick = function() ns.ToggleFeature(ft.key) end,
        tip = function()
            local text = T(ft.tip) .. "\n" .. ns.Paint("faint", T("Off: ")) .. T(ft.off)
            if ft.needs then text = text .. "\n" .. ns.Paint(ns.Blocked(ft.key) and "warn" or "faint", T("Needs %s on."):format(T(ns.FEATURE_BY_KEY[ft.needs].label))) end
            if ft.optin then text = text .. "\n" .. ns.Paint("info", T("Session only. Disabled when you stop.")) end
            return T(ft.label), text, ".bot self " .. ft.key .. " on / off"
        end })
    local function Paint()
        local st = ns.state
        local on, need = ns.Has(st.features, ft.bit), ns.Blocked(ft.key)
        if not st.known then card.switch:SetOn(nil) else card.switch:SetOn(on, need ~= nil) end
        card.sub:SetText(st.known and need and T("Needs %s on."):format(T(need.label)) or T(ft.tip))
        ns.SetTextColor(card.sub, st.known and need and C.warn or C.muted)
    end
    ns.On("STATE", Paint)
    Paint()
    return card
end

ns.AddPage({
    key = "abilities", glyph = "abilities", label = "Abilities", tip = "What the self bot may do. Every switch takes effect at once.",
    build = function(f)
        local W = ns.PAGE_W
        local group, search = "all", ""
        local items = { { key = "all", label = "All" } }
        for _, g in ipairs(ns.GROUPS) do items[#items + 1] = { key = g.key, label = g.label, tip = g.tip } end
        local tabs = ns.Segments(f, 500, 36, items, function(key) ns.ShowGroup(key) end)
        tabs:SetPoint("TOPLEFT")
        local find = ns.Field(f, W - 510, 36, "Search", "search")
        find.box:SetPoint("TOPRIGHT")

        local scroll = ns.Scroll(f, W, ns.PAGE_H - 48 - 48)
        scroll:SetPoint("TOPLEFT", 0, -48)
        local cardW = (W - 12 - GAP) / 2
        local cards, headings = {}, {}
        for _, g in ipairs(ns.GROUPS) do headings[g.key] = ns.Text(scroll.child, 12, C.muted, g.label) end
        for i, ft in ipairs(ns.FEATURES) do cards[i] = ns.FeatureCard(scroll.child, cardW, ft) end
        local nothing = ns.Text(scroll.child, 12, C.muted, "No switch matches your search.")
        nothing:SetPoint("TOP", 0, -40)

        local function Matches(ft)
            if search ~= "" then
                local hay = (T(ft.label) .. " " .. T(ft.tip) .. " " .. ft.label .. " " .. ft.key):lower()
                return hay:find(search, 1, true) ~= nil
            end
            return group == "all" or ft.group == group
        end
        local function Arrange()
            local y, any = 0, false
            for _, g in ipairs(ns.GROUPS) do
                local n = 0
                for i, ft in ipairs(ns.FEATURES) do
                    if ft.group == g.key then
                        local show = Matches(ft)
                        cards[i]:SetShown(show)
                        if show then
                            if n == 0 and group == "all" then
                                headings[g.key]:SetPoint("TOPLEFT", 2, y - (any and 8 or 0))
                                y = y - (any and 30 or 22)
                            end
                            any = true
                            cards[i]:ClearAllPoints()
                            cards[i]:SetPoint("TOPLEFT", (n % 2) * (cardW + GAP), y - math.floor(n / 2) * (CARD_H + GAP))
                            n = n + 1
                        end
                    end
                end
                headings[g.key]:SetShown(n > 0 and group == "all")
                y = y - math.ceil(n / 2) * (CARD_H + GAP)
            end
            nothing:SetShown(not any)
            scroll:SetContent(-y)
        end

        local count = ns.Text(f, 12, C.muted, nil, { fit = 330 })
        count:SetPoint("BOTTOMLEFT", 2, 17)
        local function Paint()
            local on, all = 0, 0
            for _, ft in ipairs(ns.FEATURES) do
                if group == "all" or ft.group == group then
                    all = all + 1
                    if ns.Has(ns.state.features, ft.bit) then on = on + 1 end
                end
            end
            ns.SetFitted(count, ns.state.known and T("Features on") .. ": " .. ns.Paint("text", on .. " / " .. all) or "")
        end
        local function All(on)
            if group ~= "all" then ns.SetGroup(group, on) else ns.SetMask(on and ns.DEFAULT or 0) end
        end
        local off = ns.Button(f, 140, 32, "All Off", function() All(false) end, { tip = { "All Off", "Switches every feature on this page off." } })
        off:SetPoint("BOTTOMRIGHT", 0, 8)
        local on = ns.Button(f, 140, 32, "All On", function() All(true) end, { tip = { "All On", "Enables all standard features on this page." } })
        on:SetPoint("RIGHT", off, "LEFT", -8, 0)

        function ns.ShowGroup(key)
            group, search = key, ""
            find:SetText("")
            find:ClearFocus()
            tabs:SetValue(key)
            scroll:Top()
            Arrange()
            Paint()
        end
        find.onText = function(text)
            search = ns.Trim(text):lower()
            if search ~= "" then group = "all"; tabs:SetValue("all") end
            scroll:Top()
            Arrange()
            Paint()
        end
        ns.On("STATE", Paint)
        ns.On("LANG", Arrange)
        ns.ShowGroup("all")
    end,
})
