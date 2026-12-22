-- ForeverCore Hub — the controls: buttons, switches, scroll areas, tooltips.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

---------------------------------------------------------------------------------------------------- tooltips
-- tip = { title, text, cmd } with English texts, or a function returning title, text, cmd already translated
function ns.ShowTip(owner, tip)
    if not (GameTooltip and tip) then return end
    local title, text, cmd
    if type(tip) == "function" then title, text, cmd = tip(owner)
    else title, text, cmd = T(tip[1]), tip[2] and T(tip[2]), tip[3] end
    if not title then return end
    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    GameTooltip:SetText(title, 1, 1, 1, 1, true)
    if text then GameTooltip:AddLine(text, 0.78, 0.81, 0.86, true) end
    if cmd then GameTooltip:AddLine(T("Command: ") .. cmd, C.info[1], C.info[2], C.info[3], true) end
    GameTooltip:Show()
end
function ns.HideTip() if GameTooltip then GameTooltip:Hide() end end

function ns.Click()
    if PlaySound and SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON then pcall(PlaySound, SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON) end
end

-- hover and press for anything clickable: frame:Look() paints from self.over, self.down, self.off
function ns.Clickable(b, onClick, tip)
    b.tip = tip
    b:RegisterForClicks("LeftButtonUp")
    b:SetScript("OnEnter", function(self) self.over = true; self:Look(); ns.ShowTip(self, self.tip) end)
    b:SetScript("OnLeave", function(self) self.over, self.down = false, false; self:Look(); ns.HideTip() end)
    b:SetScript("OnMouseDown", function(self) self.down = true; self:Look() end)
    b:SetScript("OnMouseUp", function(self) self.down = false; self:Look() end)
    b:SetScript("OnClick", function(self)
        if self.off then return end
        ns.Click()
        onClick(self)
    end)
    function b:SetOff(off) self.off = off and true or false; self:Look() end
    b:Look()
    return b
end

---------------------------------------------------------------------------------------------------- buttons
local KINDS = {
    primary = { fill = C.accent, over = ns.C.accent, text = C.onAccent },
    danger  = { fill = { 0.24, 0.12, 0.14, 1 }, over = { 0.34, 0.15, 0.17, 1 }, text = C.bad },
    normal  = { fill = C.raised, over = C.hover, text = C.text },
}

-- opts: kind, glyph, tip, size (font)
function ns.Button(parent, w, h, key, onClick, opts)
    opts = opts or {}
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(w, h)
    b.kind = opts.kind or "normal"
    ns.Surface(b, C.raised, nil, 6)
    local room = w - 20
    if opts.glyph then b.glyph = ns.Glyph(b, opts.glyph, 16); room = room - 22 end
    b.label = ns.Text(b, opts.size or 12, C.text, nil, { align = "CENTER" })
    b.label:SetWordWrap(false)
    b.label.fit = room
    b.label:SetPoint("CENTER", opts.glyph and 11 or 0, 0)
    if b.glyph then b.glyph:SetPoint("RIGHT", b.label, "LEFT", -6, 0) end
    function b:Look()
        local k = KINDS[self.kind]
        self.fill:SetColor(self.over and not self.off and k.over or k.fill, self.kind == "primary" and self.over and not self.off and 0.88 or 1)
        ns.SetTextColor(self.label, k.text)
        if self.glyph then self.glyph:SetVertexColor(k.text[1], k.text[2], k.text[3]) end
        self:SetAlpha(self.off and 0.4 or self.down and 0.8 or 1)
    end
    function b:SetKind(kind) self.kind = kind; self:Look() end
    if key then ns.SetLabel(b.label, key) end
    return ns.Clickable(b, onClick, opts.tip)
end

function ns.IconButton(parent, glyph, size, onClick, tip)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(size, size)
    ns.Surface(b, C.raised, nil, 6)
    b.glyph = ns.Glyph(b, glyph, size - 10)
    b.glyph:SetPoint("CENTER")
    function b:Look()
        self.fill:SetColor(C.raised, self.over and not self.off and 1 or 0)
        local c = self.over and not self.off and C.text or C.muted
        self.glyph:SetVertexColor(c[1], c[2], c[3])
        self:SetAlpha(self.off and 0.4 or 1)
    end
    return ns.Clickable(b, onClick, tip)
end

---------------------------------------------------------------------------------------------------- the on/off switch (a picture; its row is what gets clicked)
function ns.Switch(parent)
    local s = CreateFrame("Frame", nil, parent)
    s:SetSize(36, 18)
    local track = ns.Shape(s, "pill", 36, 18, "BORDER")
    track:SetPoint("CENTER")
    local knob = ns.Shape(s, "disc", 12, 12, "ARTWORK")
    local function Place(at)
        s.at = at
        knob:ClearAllPoints()
        knob:SetPoint("LEFT", 3 + 18 * at, 0)
    end
    Place(0)
    -- on = true, false or nil (the server has not said yet); idle = on, but without effect
    function s:SetOn(on, idle)
        local c = on and (idle and C.warn or C.accent) or C.track
        track:SetVertexColor(c[1], c[2], c[3], on and idle and 0.55 or 1)
        c = on and C.onAccent or C.muted
        knob:SetVertexColor(c[1], c[2], c[3], 1)
        self:SetAlpha(on == nil and 0.4 or 1)
        local goal = on and 1 or 0
        if not self:IsVisible() then self:SetScript("OnUpdate", nil); Place(goal); return end
        if self.at == goal then return end
        self:SetScript("OnUpdate", function(_, elapsed)
            local step = elapsed / 0.12
            local at = goal == 1 and math.min(1, s.at + step) or math.max(0, s.at - step)
            Place(at)
            if at == goal then s:SetScript("OnUpdate", nil) end
        end)
    end
    s:SetOn(nil)
    return s
end

-- a row or card with a text on the left and a switch on the right. opts: icon, text, lines (of text), tip, onClick, plain (no card), h
function ns.SwitchCard(parent, w, key, opts)
    local b = CreateFrame("Button", nil, parent)
    local h = opts.h or 50
    b:SetSize(w, h)
    if not opts.plain then ns.Surface(b, C.card, C.line) end
    local x = opts.plain and 0 or 12
    if opts.icon then
        b.icon = ns.Icon(b, opts.icon, 28)
        b.icon.back:SetPoint("LEFT", x - 2, 0)
        x = x + 38
    end
    b.switch = ns.Switch(b)
    b.switch:SetPoint("RIGHT", opts.plain and 0 or -12, 0)
    local room = w - x - (opts.plain and 48 or 60)
    b.title = ns.Text(b, 13, C.text, key, { fit = room })
    if opts.text then
        b.title:SetPoint("TOPLEFT", x, opts.lines == 2 and -9 or -h / 2 + 17)
        b.sub = ns.Text(b, 11, C.muted, opts.text, { width = room })
        b.sub:SetMaxLines(opts.lines or 1)
        b.sub:SetPoint("TOPLEFT", x, opts.lines == 2 and -27 or -h / 2 - 2)
    else
        b.title:SetPoint("LEFT", x, 0)
    end
    function b:Look()
        if self.fill then self.fill:SetColor(self.over and C.raised or C.card) end
        self:SetAlpha(self.off and 0.45 or 1)
    end
    return ns.Clickable(b, opts.onClick, opts.tip)
end

---------------------------------------------------------------------------------------------------- scroll area
function ns.Scroll(parent, w, h)
    local s = CreateFrame("ScrollFrame", nil, parent)
    s:SetSize(w, h)
    local child = CreateFrame("Frame", nil, s)
    child:SetSize(w - 12, h)
    s:SetScrollChild(child)
    s.child = child
    local track = CreateFrame("Frame", nil, parent)
    track:SetPoint("TOPRIGHT", s)
    track:SetPoint("BOTTOMRIGHT", s)
    track:SetWidth(5)
    local thumb = CreateFrame("Button", nil, track)
    thumb:SetWidth(5)
    ns.Surface(thumb, C.hover, nil, 2)
    local at, range = 0, 0
    local function Move(to)
        at = math.max(0, math.min(range, to))
        s:SetVerticalScroll(at)
        thumb:ClearAllPoints()
        thumb:SetPoint("TOP", 0, range > 0 and -(h - thumb:GetHeight()) * at / range or 0)
    end
    function s:SetContent(height)
        child:SetHeight(math.max(h, height))
        range = math.max(0, height - h)
        thumb:SetHeight(math.max(30, h * h / math.max(h, height)))
        track:SetShown(range > 0)
        Move(at)
    end
    function s:Top() Move(0) end
    s:EnableMouseWheel(true)
    s:SetScript("OnMouseWheel", function(_, delta) Move(at - delta * 60) end)
    thumb:SetScript("OnMouseDown", function(self)
        local _, y0 = GetCursorPosition()
        local from, scale = at, self:GetEffectiveScale()
        self:SetScript("OnUpdate", function()
            local _, y = GetCursorPosition()
            Move(from + (y0 - y) / scale * range / math.max(1, h - self:GetHeight()))
        end)
    end)
    thumb:SetScript("OnMouseUp", function(self) self:SetScript("OnUpdate", nil) end)
    thumb:SetScript("OnHide", function(self) self:SetScript("OnUpdate", nil) end)
    s:SetContent(h)
    return s
end

---------------------------------------------------------------------------------------------------- small caption above a block
function ns.Caption(parent, key, x, y)
    local fs = ns.Text(parent, 12, C.muted, key)
    fs:SetPoint("TOPLEFT", x, y)
    return fs
end
