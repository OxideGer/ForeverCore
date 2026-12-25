-- ForeverCore Hub — the window: tabs on the left, the open tab on the right.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

local W, H, RAIL, HEAD, FOOT, PAD = 900, 600, 208, 74, 34, 24
ns.PAGE_W = W - RAIL - 2 * PAD      -- 644
ns.PAGE_H = H - HEAD - FOOT - 8     -- 484

ns.pages = {}
local byKey, win, body, head = {}, nil, nil, {}
local current

-- def = { key, glyph or icon, label (translated) or title (a name), tip, build(frame), onShow(), modules = { whose tab it is } }
function ns.AddPage(def)
    ns.pages[#ns.pages + 1] = def
    byKey[def.key] = def
end

---------------------------------------------------------------------------------------------------- window state
function ns.SetScale(v)
    ns.DB.scale = math.max(0.6, math.min(1.5, math.floor(v * 20 + 0.5) / 20))
    win:SetScale(ns.DB.scale)
    ns.Fire("SETTINGS")
end
function ns.ApplyStrata() win:SetFrameStrata(ns.DB.onTop and "DIALOG" or "HIGH") end
local function SavePos()
    local pt, _, rpt, x, y = win:GetPoint(1)
    if pt then ns.DB.pos = { pt = pt, rpt = rpt, x = math.floor(x + 0.5), y = math.floor(y + 0.5) } end
end
function ns.ResetPos()
    win:ClearAllPoints()
    win:SetPoint("CENTER", 0, 30)
    SavePos()
    ns.PrintT("Position reset to the middle of the screen.")
end

local function SetName(fs, def)
    if def.title then ns.SetLabel(fs, nil); ns.SetFitted(fs, def.title) else ns.SetLabel(fs, def.label) end
end

function ns.ShowPage(key)
    current = byKey[key] or ns.pages[1]
    if not current.frame then
        current.frame = CreateFrame("Frame", nil, body)
        current.frame:SetPoint("TOPLEFT", PAD, 0)
        current.frame:SetSize(ns.PAGE_W, ns.PAGE_H)
        current.build(current.frame)
    end
    for _, d in ipairs(ns.pages) do
        if d.frame then d.frame:SetShown(d == current) end
        d.nav.chosen = d == current
        d.nav:Look()
    end
    SetName(head.title, current)
    ns.SetLabel(head.tip, current.tip)
    ns.DB.page = current.key
    ns.Note()
    ns.AskPage(current)
    if current.onShow then current.onShow() end
end

function ns.Toggle(show)
    if not win then return end
    if show == nil then show = not win:IsShown() end
    win:SetShown(show)
    if show then ns.ShowPage(ns.DB.page) end
end

---------------------------------------------------------------------------------------------------- the tabs
local function BuildRail()
    local rail = CreateFrame("Frame", nil, win)
    rail:SetPoint("TOPLEFT", 1, -1)
    rail:SetPoint("BOTTOMLEFT", 1, 1)
    rail:SetWidth(RAIL)
    ns.Surface(rail, C.rail, nil, 9)
    local w = RAIL - 24

    local logo = ns.Icon(rail, ns.LOGO, 26)
    logo.back:SetPoint("TOPLEFT", 14, -16)
    local name = ns.Text(rail, 14, C.text, nil, { fit = w - 38 })
    name:SetText(ns.TITLE)
    name:SetPoint("TOPLEFT", 50, -16)
    local version = ns.Text(rail, 10, C.faint, nil, { fit = w - 38 })
    version:SetText(ns.VERSION)
    version:SetPoint("TOPLEFT", 50, -33)

    local y = -68
    for _, def in ipairs(ns.pages) do
        local b = CreateFrame("Button", nil, rail)
        b:SetSize(w, 38)
        if def.key == "settings" then
            b:SetPoint("BOTTOMLEFT", 12, 34)
        else
            b:SetPoint("TOPLEFT", 12, y)
            y = y - 42
        end
        ns.Surface(b, C.raised)
        if def.icon then
            b.icon = ns.Icon(b, def.icon, 20)
            b.icon.back:SetPoint("LEFT", 10, 0)
        else
            b.glyph = ns.Glyph(b, def.glyph, 18)
            b.glyph:SetPoint("LEFT", 12, 0)
        end
        b.label = ns.Text(b, 13, C.text, nil, { fit = w - 52 })
        SetName(b.label, def)
        b.label:SetPoint("LEFT", 40, 0)
        function b:Look()
            self.fill:SetColor(self.chosen and C.accentDim or C.raised, (self.chosen or self.over) and 1 or 0)
            local c = self.chosen and C.accent or self.over and C.text or C.muted
            if self.glyph then self.glyph:SetVertexColor(c[1], c[2], c[3]) end
            if self.icon then
                local here = false
                for _, m in ipairs(def.modules) do here = here or m.here == true end
                self.icon:SetDesaturated(not here)
            end
            ns.SetTextColor(self.label, self.chosen and C.text or c)
        end
        def.nav = ns.Clickable(b, function() ns.ShowPage(def.key) end)
    end
    ns.On("MODULES", function() for _, def in ipairs(ns.pages) do def.nav:Look() end end)

    local credit = ns.Text(rail, 10, C.faint, nil, { fit = w })
    credit:SetText(ns.CREDITS)
    credit:SetPoint("BOTTOMLEFT", 14, 13)
end

---------------------------------------------------------------------------------------------------- the page side
local note
-- one line at the bottom: what the server or the add-on has to say. text is translated already
function ns.Note(text, color)
    if not note then return end
    ns.SetFitted(note, text or "")
    ns.SetTextColor(note, color or C.muted)
end

local function BuildBody()
    local side = CreateFrame("Frame", nil, win)
    side:SetPoint("TOPLEFT", RAIL, 0)
    side:SetPoint("BOTTOMRIGHT")

    head.title = ns.Text(side, 21, C.text, nil, { fit = 460 })
    head.title:SetPoint("TOPLEFT", PAD, -18)
    head.tip = ns.Text(side, 12, C.muted, nil, { fit = 540 })
    head.tip:SetPoint("TOPLEFT", PAD, -45)

    local close = ns.IconButton(side, "close", 28, function() win:Hide() end, { "Close" })
    close:SetPoint("TOPRIGHT", -14, -14)
    local lock = ns.IconButton(side, "lock", 28, function() ns.DB.locked = not ns.DB.locked; ns.Fire("SETTINGS") end,
        { "Lock", "Locks or unlocks the window position." })
    lock:SetPoint("RIGHT", close, "LEFT", -4, 0)
    local function PaintLock() ns.SetGlyph(lock.glyph, ns.DB.locked and "lock" or "unlock") end
    ns.On("SETTINGS", PaintLock)
    PaintLock()
    local refresh = ns.IconButton(side, "refresh", 28, function() ns.Note(); ns.AskModules() end,
        { "Refresh", "Asks the server for its modules and their state." })
    refresh:SetPoint("RIGHT", lock, "LEFT", -4, 0)

    body = CreateFrame("Frame", nil, side)
    body:SetPoint("TOPLEFT", 0, -HEAD)
    body:SetPoint("BOTTOMRIGHT", 0, FOOT)

    local rule = ns.Line(side)
    rule:SetPoint("BOTTOMLEFT", PAD, FOOT)
    rule:SetPoint("BOTTOMRIGHT", -PAD, FOOT)
    note = ns.Text(side, 12, C.muted, nil, { fit = ns.PAGE_W })
    note:SetPoint("BOTTOMLEFT", PAD, 10)
end

---------------------------------------------------------------------------------------------------- build
ns.On("READY", function()
    win = CreateFrame("Frame", "ForeverCoreHubFrame", UIParent)
    win:SetSize(W, H)
    win:SetClampedToScreen(true)
    win:SetMovable(true)
    win:EnableMouse(true)
    win:SetToplevel(true)
    win:Hide()
    ns.Shadow(win)
    ns.Surface(win, C.window, C.line, 10)
    ns.ApplyStrata()
    win:SetScale(ns.DB.scale)
    local p = ns.DB.pos
    if p and p.pt then win:SetPoint(p.pt, UIParent, p.rpt or p.pt, p.x or 0, p.y or 0) else win:SetPoint("CENTER", 0, 30) end
    win:RegisterForDrag("LeftButton")
    win:SetScript("OnDragStart", function() if not ns.DB.locked then win:StartMoving() end end)
    win:SetScript("OnDragStop", function() win:StopMovingOrSizing(); SavePos() end)
    -- the server reports its changes itself; who leads the group and who fights is only known by asking
    local waited = 0
    win:SetScript("OnUpdate", function(_, elapsed)
        waited = waited + elapsed
        if waited < 3 then return end
        waited = 0
        if current then ns.AskPage(current, true) end
    end)
    if UISpecialFrames then table.insert(UISpecialFrames, "ForeverCoreHubFrame") end
    BuildRail()
    BuildBody()
end)

function ForeverCoreHub_Toggle() ns.Toggle() end      -- Bindings.xml and macros
