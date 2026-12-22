-- ForeverCore Selfbot Panel — minimap button, entry in the game's Options, key binding names, slash commands.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

function ns.OpenSettings()
    ns.Toggle(true)
    ns.ShowPage("settings")
end

---------------------------------------------------------------------------------------------------- Options > AddOns
ns.On("READY", function()
    if not (Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory) then return end
    pcall(function()
        local c = CreateFrame("Frame")
        local title = ns.Text(c, 18, C.text)
        title:SetText(ns.TITLE .. "  " .. ns.Paint("faint", ns.VERSION))
        title:SetPoint("TOPLEFT", 16, -16)
        ns.Text(c, 12, C.muted, "Language, window and safety questions of this panel.", { width = 560 }):SetPoint("TOPLEFT", 16, -44)
        ns.Button(c, 200, 32, "Open the Panel", function()
            if SettingsPanel and HideUIPanel then pcall(HideUIPanel, SettingsPanel) end
            ns.OpenSettings()
        end, { kind = "primary" }):SetPoint("TOPLEFT", 16, -74)
        Settings.RegisterAddOnCategory(Settings.RegisterCanvasLayoutCategory(c, ns.TITLE))
    end)
end)

---------------------------------------------------------------------------------------------------- minimap button
local function PlaceMM()
    local a = math.rad(ns.DB.mmAngle or 200)
    local r = (Minimap:GetWidth() / 2) + 6
    ns.mmButton:ClearAllPoints()
    ns.mmButton:SetPoint("CENTER", Minimap, "CENTER", math.cos(a) * r, math.sin(a) * r)
end

local function BuildMM()
    if not Minimap then return end
    local b = CreateFrame("Button", "TortoiseForeverSelfbotPanelMinimapButton", Minimap)
    b:SetSize(31, 31)
    b:SetFrameStrata("MEDIUM")
    b:SetFrameLevel(8)
    b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    local bg = b:CreateTexture(nil, "BACKGROUND")
    bg:SetSize(20, 20)
    bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    bg:SetPoint("TOPLEFT", 7, -5)
    local icon = b:CreateTexture(nil, "ARTWORK")
    icon:SetSize(19, 19)
    icon:SetTexture(ns.LOGO)
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    icon:SetPoint("TOPLEFT", 6, -6)
    local border = b:CreateTexture(nil, "OVERLAY")
    border:SetSize(53, 53)
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetPoint("TOPLEFT")
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    b:RegisterForDrag("LeftButton")
    b:SetScript("OnClick", function(_, mouse)
        if mouse == "RightButton" then
            if IsShiftKeyDown() then ns.OpenSettings() else ns.ToggleActive() end
        else
            ns.Toggle()
        end
    end)
    b:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", function()
            local mx, my = Minimap:GetCenter()
            local cx, cy = GetCursorPosition()
            local s = Minimap:GetEffectiveScale()
            ns.DB.mmAngle = math.deg(math.atan2(cy / s - my, cx / s - mx))
            PlaceMM()
        end)
    end)
    b:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
    b:SetScript("OnEnter", function(self)
        local st = ns.state
        local state = (not st.known and ("|cff" .. ns.HEX.muted .. T("Self bot ?") .. "|r"))
            or (st.attached and ("|cff" .. ns.HEX.ok .. T("Self bot on") .. "|r")) or ("|cff" .. ns.HEX.bad .. T("Self bot off") .. "|r")
        ns.ShowTip(self, function() return ns.TITLE, state .. "\n" .. T("Left click: open / close the window.\nRight click: self bot on / off.\nShift + right click: settings.\nDrag: move the button.") end)
    end)
    b:SetScript("OnLeave", ns.HideTip)
    ns.mmButton = b
    -- self bot on: tint the icon green and pulse the button so it is noticed at a glance
    local flash = b:CreateAnimationGroup()
    flash:SetLooping("BOUNCE")
    local fa = flash:CreateAnimation("Alpha")
    fa:SetFromAlpha(1); fa:SetToAlpha(0.35); fa:SetDuration(0.7)
    local function PaintMM()
        if ns.state.attached then
            icon:SetVertexColor(0.6, 1, 0.7)
            icon:SetDesaturated(false)
            if not flash:IsPlaying() then flash:Play() end
        else
            icon:SetVertexColor(1, 1, 1)
            icon:SetDesaturated(ns.state.known)
            if flash:IsPlaying() then flash:Stop() end
            b:SetAlpha(1)
        end
    end
    ns.On("STATE", PaintMM)
    ns.On("SETTINGS", function() b:SetShown(ns.DB.minimap) end)
    PaintMM()
    PlaceMM()
    b:SetShown(ns.DB.minimap)
end

ns.On("READY", function()
    BuildMM()
end)

---------------------------------------------------------------------------------------------------- key bindings (Bindings.xml)
BINDING_HEADER_TFSP = "ForeverCore Selfbot Panel"
BINDING_NAME_TFSP_TOGGLE_WINDOW = "Open / close the window"
BINDING_NAME_TFSP_TOGGLE_BOT = "Self bot on / off"
ns.On("READY", function()
    BINDING_NAME_TFSP_TOGGLE_WINDOW = T("Open / close the window")
    BINDING_NAME_TFSP_TOGGLE_BOT = T("Self bot on / off")
end)

---------------------------------------------------------------------------------------------------- slash commands
SLASH_TORTOISEFOREVERSELFBOT1 = "/tfsb"
SLASH_TORTOISEFOREVERSELFBOT2 = "/tfsp"
SlashCmdList.TORTOISEFOREVERSELFBOT = function(msg)
    local verb, arg = strsplit(" ", strlower(strtrim(msg or "")), 2)
    if verb == "on" or verb == "start" then
        ns.SetActive(true)
    elseif verb == "off" or verb == "stop" then
        ns.SetActive(false)
    elseif verb == "toggle" then
        ns.ToggleActive()
    elseif verb == "status" then
        ns.QueryStatus()
        local st = ns.state
        if st.known then
            ns.PrintT("Self bot: %s, mode %s, role %s, %d of %d features on.", T(st.attached and "on" or "off"),
                ns.ModeName(st.mode), ns.RoleName(st.role), ns.CountOn(st.features), ns.COUNT)
        end
    elseif verb == "mode" and arg then
        ns.SetMode(arg)
    elseif verb == "role" and arg then
        ns.SetRole(arg)
    elseif (verb == "set" or verb == "feature") and arg then
        local key, st = strsplit(" ", arg, 2)
        if ns.FEATURE_BY_KEY[key] and (st == "on" or st == "off") then ns.SetFeature(key, st == "on")
        elseif ns.FEATURE_BY_KEY[key] then ns.ToggleFeature(key)
        else ns.PrintT("Unknown feature: %s", tostring(key)) end
    elseif verb == "settings" or verb == "options" or verb == "config" then
        ns.OpenSettings()
    elseif verb == "reset" then
        ns.ResetPos(); ns.Toggle(true)
    elseif verb == "lang" or verb == "language" then
        local code = arg and (ns.LANG_ALIASES[arg] or (ns.LANG_BY_CODE[arg] and arg))
        if not code and arg then
            for _, l in ipairs(ns.LANGS) do if l.code:lower() == arg then code = l.code end end
        end
        if code then ns.SetLang(code) else ns.Print("/tfsb lang en | gb | de | es | mx | fr | it | ko | br | ru | cn | tw") end
    elseif verb == "minimap" then
        ns.DB.minimap = not ns.DB.minimap
        if ns.mmButton then ns.mmButton:SetShown(ns.DB.minimap) end
        ns.Fire("SETTINGS")
    elseif verb == "help" then
        ns.PrintT("%s %s — /tfsb opens the window.", ns.TITLE, ns.VERSION)
        ns.Print("/tfsb on | off | toggle | status  ·  /tfsb mode auto|combat|raid|custom  ·  /tfsb role auto|tank|healer|dps")
        ns.Print("/tfsb set <feature> [on|off]  ·  /tfsb settings  ·  /tfsb reset  ·  /tfsb lang <code>  ·  /tfsb minimap")
    elseif verb ~= "" and ns.pages then
        for _, p in ipairs(ns.pages) do
            if p.key == verb then ns.Toggle(true); ns.ShowPage(p.key); return end
        end
        ns.Toggle()
    else
        ns.Toggle()
    end
end
