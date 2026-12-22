-- ForeverCore Selfbot Panel — question window, link windows (Discord, coffee).

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

local function Window(name, w, h, level)
    local f = CreateFrame("Frame", name, UIParent)
    f:SetSize(w, h)
    f:SetPoint("CENTER", 0, 110)
    f:SetFrameStrata("FULLSCREEN_DIALOG")
    if level then f:SetFrameLevel(level) end
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:SetMovable(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    ns.Shadow(f)
    ns.Surface(f, C.window, C.line, 10)
    f.title = ns.Text(f, 16, C.text, nil, { fit = w - 44 })
    f.title:SetPoint("TOPLEFT", 22, -20)
    f:Hide()
    if UISpecialFrames then table.insert(UISpecialFrames, name) end     -- Esc closes it
    return f
end
ns.DialogWindow = Window

---------------------------------------------------------------------------------------------------- pick one out of a long list
local pick
local ROWS, ROW_H = 9, 34
-- opts: title, items = { { key, label, icon, tip } }, accept(key), number = true: a typed number can be picked, too
function ns.Pick(opts)
    if not pick then
        pick = Window("TortoiseForeverSelfbotPanelPick", 380, 452, 200)
        local close = ns.IconButton(pick, "close", 28, function() pick:Hide() end, { "Cancel" })
        close:SetPoint("TOPRIGHT", -12, -12)
        pick.find = ns.Field(pick, 336, 34, "Search", "search")
        pick.find.box:SetPoint("TOPLEFT", 22, -54)
        pick.scroll = ns.Scroll(pick, 336, ROWS * (ROW_H + 2))
        pick.scroll:SetPoint("TOPLEFT", 22, -98)
        pick.none = ns.Text(pick, 12, C.muted, "Nothing found.")
        pick.none:SetPoint("TOP", 0, -120)
        pick.rows = {}
        local function Fill()
            local search, y, n = ns.Trim(pick.find:GetText()):lower(), 0, 0
            local function Show(item)
                n = n + 1
                local b = pick.rows[n]
                if not b then
                    b = CreateFrame("Button", nil, pick.scroll.child)
                    b:SetSize(324, ROW_H)
                    b:SetPoint("TOPLEFT", 0, -(n - 1) * (ROW_H + 2))
                    ns.Surface(b, C.raised, nil, 5)
                    b.icon = ns.Icon(b, ns.LOGO, 22)
                    b.icon.back:SetPoint("LEFT", 6, 0)
                    b.label = ns.Text(b, 12, C.text, nil, { fit = 280 })
                    function b:Look() self.fill:SetColor(C.raised, self.over and 1 or 0.35) end
                    ns.Clickable(b, function(self)
                        local accept = pick.accept
                        pick:Hide()
                        accept(self.item.key)
                    end, function(self) if self.item.tip then return self.item.label, self.item.tip end end)
                    pick.rows[n] = b
                end
                b.item = item
                b.icon:SetShown(item.icon ~= nil)
                b.icon.back:SetShown(item.icon ~= nil)
                if item.icon then ns.SetIcon(b.icon, item.icon) end
                b.label:ClearAllPoints()
                b.label:SetPoint("LEFT", item.icon and 38 or 12, 0)
                ns.SetFitted(b.label, item.label)
                b:Show()
            end
            local id = pick.number and tonumber(search:match("^%d+$") or "")
            if id and id > 0 and id <= 9999999 then
                local name, icon = ns.Rotations.SpellInfo(id)
                Show({ key = id, label = name .. " (" .. id .. ")", icon = icon })
            end
            for _, item in ipairs(pick.items) do if search == "" or item.label:lower():find(search, 1, true) then Show(item) end end
            for i = n + 1, #pick.rows do pick.rows[i]:Hide() end
            pick.none:SetShown(n == 0)
            pick.scroll:SetContent(n * (ROW_H + 2))
            pick.scroll:Top()
        end
        pick.Fill = Fill
        pick.find.onText = Fill
        pick.find.onEnter = function() if pick.rows[1] and pick.rows[1]:IsShown() then pick.rows[1]:GetScript("OnClick")(pick.rows[1]) end end
    end
    ns.SetFitted(pick.title, opts.title)
    ns.SetLabel(pick.find.hint, opts.number and "Name or spell ID" or "Search")
    pick.items, pick.accept, pick.number = opts.items, opts.accept, opts.number
    pick:SetScale(ns.DB.scale)
    pick:Show()
    pick.find:SetText("")
    pick.Fill()
end

local ask
-- opts: title, text, icon, cmd, danger, okKey, accept
function ns.Confirm(opts)
    if not ask then
        ask = Window("TortoiseForeverSelfbotPanelConfirm", 440, 220)
        ask.icon = ns.Icon(ask, ns.LOGO, 40)
        ask.icon.back:SetPoint("TOPLEFT", 22, -54)
        ask.text = ns.Text(ask, 12, C.muted, nil, { width = 338 })
        ask.text:SetPoint("TOPLEFT", 78, -54)
        ask.cmd = ns.Text(ask, 11, C.info, nil, { fit = 338 })
        ask.cmd:SetPoint("BOTTOMLEFT", 78, 62)
        -- Send first, hide after: the chat send needs the click's hardware event, and hiding the window first ends it.
        ask.ok = ns.Button(ask, 150, 32, "Do it", function()
            local accept = ask.accept
            ask.accept = nil
            if accept then accept() end
            if not ask.accept then ask:Hide() end       -- accept may have asked the next question
        end, { kind = "primary" })
        ask.ok:SetPoint("BOTTOMRIGHT", -22, 18)
        ask.no = ns.Button(ask, 110, 32, "Cancel", function() ask:Hide() end)
        ask.no:SetPoint("RIGHT", ask.ok, "LEFT", -8, 0)
    end
    ns.SetFitted(ask.title, opts.title or T("Are you sure?"))
    ask.text:SetText(opts.text or "")
    ask.cmd:SetText(opts.cmd or "")
    ns.SetIcon(ask.icon, opts.icon or ns.LOGO)
    ask.ok:SetKind(opts.danger and "danger" or "primary")
    ns.SetLabel(ask.ok.label, opts.okKey or "Do it")
    ask.accept = opts.accept
    ask:SetScale(ns.DB.scale)
    ask:Show()
end

local discord
function ns.ShowDiscord()
    if not discord then
        discord = Window("TortoiseForeverSelfbotPanelDiscord", 420, 250)
        discord.title:SetText("Discord")
        ns.Text(discord, 12, C.muted, "Press Ctrl+C to copy the link, then paste it into your browser.", { width = 376 }):SetPoint("TOPLEFT", 22, -48)
        for i, link in ipairs({ { "ForeverCore", ns.DISCORD_URL }, { "TortoiseBots", ns.TORTOISE_DISCORD_URL } }) do
            local label = ns.Text(discord, 12)
            label:SetText(link[1])
            label:SetPoint("TOPLEFT", 22, -84 - (i - 1) * 56)
            local e = ns.LinkField(discord, 376, link[2])
            e.box:SetPoint("TOPLEFT", 22, -100 - (i - 1) * 56)
        end
        ns.Button(discord, 100, 28, "Close", function() discord:Hide() end):SetPoint("BOTTOMRIGHT", -22, 14)
    end
    discord:SetScale(ns.DB.scale)
    discord:Show()
end

local coffee
function ns.ShowDonate()
    if not coffee then
        coffee = Window("TortoiseForeverSelfbotPanelDonate", 420, 250)
        ns.SetLabel(coffee.title, "Buy Me a Coffee")
        ns.Text(coffee, 12, C.text, "Built on long nights and strong coffee. If the panel saves you time, fuel my next late-night shift!", { width = 376 }):SetPoint("TOPLEFT", 22, -48)
        ns.Text(coffee, 12, C.muted, "My add-ons are free and always will be. A coffee is a thank-you, never a must.", { width = 376 }):SetPoint("TOPLEFT", 22, -88)
        ns.Text(coffee, 11, C.faint, "Press Ctrl+C to copy the link, then paste it into your browser.", { width = 376 }):SetPoint("TOPLEFT", 22, -128)
        ns.LinkField(coffee, 376, ns.DONATE_URL).box:SetPoint("TOPLEFT", 22, -158)
        ns.Button(coffee, 100, 28, "Close", function() coffee:Hide() end):SetPoint("BOTTOMRIGHT", -22, 14)
    end
    coffee:SetScale(ns.DB.scale)
    coffee:Show()
end
