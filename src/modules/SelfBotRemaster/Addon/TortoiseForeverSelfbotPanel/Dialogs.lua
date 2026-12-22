-- ForeverCore Selfbot Panel — question window, link windows (Discord, coffee).

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

local function Window(name, w, h)
    local f = CreateFrame("Frame", name, UIParent)
    f:SetSize(w, h)
    f:SetPoint("CENTER", 0, 110)
    f:SetFrameStrata("FULLSCREEN_DIALOG")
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
