-- ForeverCore Selfbot Panel — page "Settings": language, window, safety, connection.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

local SWITCHES = {
    { "onTop", "Always on top", "The window stays above every other window of the game.", function() ns.ApplyStrata() end },
    { "locked", "Lock the window", "The window can't be dragged." },
    { "minimap", "Show the minimap button", "Left click: window on / off. Right click: self bot on / off. Shift + right click: these settings. Drag it around the minimap." },
    { "quickBar", "Quick bar in battlegrounds and dungeons", "Two buttons, Start and Stop, that also work where the game blocks add-ons: in battlegrounds and boss fights. Shown inside instances only.", function() ns.ShowQuickBar() end },
    { "confirmOff", "Ask before stopping the self bot", "Stopping the self bot (button, minimap, key binding) opens a confirmation window first." },
    { "confirmDelete", "Ask before deleting a profile", "Deleting a saved profile opens a confirmation window first." },
    { "echo", "Echo chat commands", "Every chat command the panel sends is also written into your chat window." },
    { "chatOnly", "Chat commands only", "Sends every switch as a .bot self chat command instead of the hidden add-on channel. Only for servers whose bot module does not answer on the add-on channel. In combat the command waits in the chat box for Enter.", function() ns.Fire("LINK") end },
}

ns.AddPage({
    key = "settings", glyph = "settings", label = "Settings", tip = "Language, window and safety questions of this panel.",
    build = function(f)
        local W = ns.PAGE_W
        local lang = ns.Card(f, W, 166)
        lang:SetPoint("TOPLEFT")
        ns.Text(lang, 14, C.text, "Language", { fit = 300 }):SetPoint("TOPLEFT", 18, -14)
        local chips, w = {}, (W - 34 - 24) / 4
        for i, l in ipairs(ns.LANGS) do
            local b = CreateFrame("Button", nil, lang)
            b:SetSize(w, 32)
            b:SetPoint("TOPLEFT", 17 + ((i - 1) % 4) * (w + 8), -40 - math.floor((i - 1) / 4) * 39)
            ns.Surface(b, C.raised, nil, 6)
            b.label = ns.Text(b, 12, C.text, nil, { fit = w - 16, lang = l.code, align = "CENTER" })
            b.label:SetPoint("CENTER")
            ns.SetFitted(b.label, l.name)
            function b:Look()
                self.fill:SetColor(self.chosen and C.accentDim or self.over and C.hover or C.raised)
                ns.SetTextColor(self.label, self.chosen and C.accent or C.text)
            end
            chips[i] = ns.Clickable(b, function() ns.SetLang(l.code) end)
        end

        local box = ns.Card(f, W, 8 * 34 + 14)
        box:SetPoint("TOPLEFT", 0, -178)
        local rows = {}
        for i, s in ipairs(SWITCHES) do
            local r = ns.SwitchCard(box, W - 36, s[2], { plain = true, h = 34, tip = { s[2], s[3] }, onClick = function()
                ns.DB[s[1]] = not ns.DB[s[1]]
                if s[4] then s[4]() end
                ns.Fire("SETTINGS")
            end })
            r:SetPoint("TOPLEFT", 18, -7 - (i - 1) * 34)
            if i > 1 then
                local rule = ns.Line(r)
                rule:SetPoint("TOPLEFT")
                rule:SetPoint("TOPRIGHT")
            end
            rows[i] = r
        end

        ns.Text(f, 13, C.text, "Window Size", { fit = 150 }):SetPoint("BOTTOMLEFT", 2, 9)
        local minus = ns.Button(f, 32, 28, nil, function() ns.SetScale(ns.DB.scale - 0.05) end)
        minus.label:SetText("–")
        minus:SetPoint("BOTTOMLEFT", 160, 2)
        local size = ns.Text(f, 13, C.text, nil, { fit = 56, align = "CENTER" })
        size:SetPoint("LEFT", minus, "RIGHT", 4, 0)
        local plus = ns.Button(f, 32, 28, nil, function() ns.SetScale(ns.DB.scale + 0.05) end)
        plus.label:SetText("+")
        plus:SetPoint("LEFT", minus, "RIGHT", 64, 0)
        ns.Button(f, 180, 28, "Reset Position", function() ns.ResetPos() end,
            { tip = { "Reset Position", "Moves the window back to the middle of the screen." } }):SetPoint("BOTTOMRIGHT", 0, 2)

        local function Paint()
            for i, l in ipairs(ns.LANGS) do chips[i].chosen = ns.lang == l.code; chips[i]:Look() end
            for i, s in ipairs(SWITCHES) do rows[i].switch:SetOn(ns.DB[s[1]] and true or false) end
            size:SetText(("%d %%"):format(ns.DB.scale * 100 + 0.5))
        end
        ns.On("SETTINGS", Paint)
        Paint()
    end,
})
