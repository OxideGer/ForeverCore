-- ForeverCore Hub — minimap button, key binding, slash command.

local _, ns = ...
if not ns.forever then return end
local T = ns.T

local button
local function Place()
    local a = math.rad(ns.DB.mmAngle)
    local r = Minimap:GetWidth() / 2 + 6
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", math.cos(a) * r, math.sin(a) * r)
end

ns.On("READY", function()
    BINDING_NAME_FCHUB_TOGGLE = T("Open / close the window")
    if not Minimap then return end
    button = CreateFrame("Button", "ForeverCoreHubMinimapButton", Minimap)
    button:SetSize(31, 31)
    button:SetFrameStrata("MEDIUM")
    button:SetFrameLevel(8)
    button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    local function Layer(layer, file, size, x, y)
        local tex = button:CreateTexture(nil, layer)
        tex:SetSize(size, size)
        tex:SetTexture(file)
        tex:SetPoint("TOPLEFT", x, y)
        return tex
    end
    Layer("BACKGROUND", "Interface\\Minimap\\UI-Minimap-Background", 20, 7, -5)
    Layer("ARTWORK", ns.LOGO, 19, 6, -6):SetTexCoord(0.07, 0.93, 0.07, 0.93)
    Layer("OVERLAY", "Interface\\Minimap\\MiniMap-TrackingBorder", 53, 0, 0)
    button:RegisterForClicks("LeftButtonUp")
    button:RegisterForDrag("LeftButton")
    button:SetScript("OnClick", function() ns.Toggle() end)
    button:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", function()
            local mx, my = Minimap:GetCenter()
            local cx, cy = GetCursorPosition()
            local s = Minimap:GetEffectiveScale()
            ns.DB.mmAngle = math.deg(math.atan2(cy / s - my, cx / s - mx))
            Place()
        end)
    end)
    button:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
    button:SetScript("OnEnter", function(self)
        ns.ShowTip(self, function() return ns.TITLE, T("Click: open / close the window.\nDrag: move the button.") end)
    end)
    button:SetScript("OnLeave", ns.HideTip)
    Place()
    local function Show() button:SetShown(ns.DB.minimap and true or false) end
    ns.On("SETTINGS", Show)
    Show()
end)

BINDING_HEADER_FCHUB = ns.TITLE
BINDING_NAME_FCHUB_TOGGLE = "Open / close the window"

-- /hub, /hub reset, /hub <tab>
SLASH_FOREVERCOREHUB1 = "/hub"
SLASH_FOREVERCOREHUB2 = "/fchub"
SlashCmdList.FOREVERCOREHUB = function(msg)
    local word = strlower(strtrim(msg or ""))
    if word == "reset" then
        ns.ResetPos()
        ns.Toggle(true)
        return
    end
    for _, page in ipairs(ns.pages) do
        if page.key == word then
            ns.Toggle(true)
            ns.ShowPage(word)
            return
        end
    end
    ns.Toggle()
end
