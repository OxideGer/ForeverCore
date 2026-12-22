-- ForeverCore Selfbot Panel — the quick bar: Start and Stop that work in a battleground and in a boss fight.
-- There the client refuses every message an add-on sends. A click on a secure button still runs the player's own chat line, so these two
-- buttons are macros, like the Lazy Keys. Secure frames can not be made, shown, hidden or moved in a fight: all that waits for its end.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

local BUTTONS = {
    { name = "TFSPSelfOn", key = "Start", cmd = ".bot self on", glyph = "power", color = C.accent, title = "Start the self bot (works everywhere)" },
    { name = "TFSPSelfOff", key = "Stop", cmd = ".bot self off", glyph = "power", color = C.bad, title = "Stop the self bot (works everywhere)" },
}

local bar = CreateFrame("Frame", "TFSPQuickBar", UIParent)
bar:SetSize(234, 38)
bar:SetFrameStrata("MEDIUM")
bar:SetClampedToScreen(true)
bar:SetMovable(true)
bar:EnableMouse(true)
bar:RegisterForDrag("LeftButton")
bar:Hide()

-- The secure buttons exist from the start, so that their keys work even when the bar is switched off.
for i, b in ipairs(BUTTONS) do
    local f = CreateFrame("Button", b.name, bar, "SecureActionButtonTemplate")
    f:SetSize(94, 28)
    f:SetPoint("LEFT", 34 + (i - 1) * 98, 0)
    f:RegisterForClicks("AnyUp", "AnyDown")
    f:SetAttribute("type", "macro")
    f:SetAttribute("macrotext", b.cmd)
    b.frame = f
end

local function Locked() return InCombatLockdown and InCombatLockdown() and true or false end

local function InInstance()
    local ok, inside = pcall(function() return IsInInstance and IsInInstance() end)
    return ok and inside and true or false
end

local function Place()
    local p = ns.DB.barPos
    bar:ClearAllPoints()
    if type(p) == "table" and p.pt then bar:SetPoint(p.pt, UIParent, p.rpt or p.pt, p.x or 0, p.y or 0)
    else bar:SetPoint("TOP", UIParent, "TOP", 0, -140) end
end

local late = false
function ns.ShowQuickBar()
    if Locked() then late = true; return end
    late = false
    bar:SetShown(ns.DB.quickBar and InInstance())
end

local function Names()
    for _, b in ipairs(BUTTONS) do _G["BINDING_NAME_CLICK " .. b.name .. ":LeftButton"] = T(b.title) end
end

ns.On("READY", function()
    ns.Surface(bar, C.window, C.line, 8)
    local logo = ns.Icon(bar, ns.LOGO, 20)
    logo.back:SetPoint("LEFT", 8, 0)
    for _, b in ipairs(BUTTONS) do
        local f = b.frame
        ns.Surface(f, C.raised, nil, 6)
        local glyph = ns.Glyph(f, b.glyph, 14, b.color)
        glyph:SetPoint("LEFT", 8, 0)
        ns.Text(f, 12, C.text, b.key, { fit = 62 }):SetPoint("LEFT", 27, 0)
        f:SetScript("OnEnter", function(self)
            self.fill:SetColor(C.hover)
            ns.ShowTip(self, { b.title, "Runs as your own chat command, so it also works where the game blocks add-ons. Drag the bar at its icon.", b.cmd })
        end)
        f:SetScript("OnLeave", function(self) self.fill:SetColor(C.raised); GameTooltip:Hide() end)
    end
    bar:SetScript("OnDragStart", function(self) if not Locked() then self.moving = true; self:StartMoving() end end)
    bar:SetScript("OnDragStop", function(self)
        if not self.moving or Locked() then return end
        self.moving = nil
        self:StopMovingOrSizing()
        local pt, _, rpt, x, y = self:GetPoint()
        ns.DB.barPos = { pt = pt, rpt = rpt, x = x, y = y }
    end)
    Names()
    if not Locked() then Place() end
    ns.ShowQuickBar()
end)
ns.On("LANG", Names)

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("PLAYER_REGEN_DISABLED")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function(_, event)
    if not ns.DB then return end
    -- a moment before the lock: a drag must end now
    if event == "PLAYER_REGEN_DISABLED" then local stop = bar:GetScript("OnDragStop"); if bar.moving and stop then stop(bar) end; return end
    if event == "PLAYER_ENTERING_WORLD" or late then ns.ShowQuickBar() end
end)
