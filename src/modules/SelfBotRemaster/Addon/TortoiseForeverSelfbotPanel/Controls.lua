-- ForeverCore Selfbot Panel — the controls: buttons, switches, segmented choices, fields, scroll areas, tooltips.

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

---------------------------------------------------------------------------------------------------- one choice out of a few
-- items = { { key, label, tip, cmd } }
function ns.Segments(parent, w, h, items, onPick)
    local bar = CreateFrame("Frame", nil, parent)
    bar:SetSize(w, h)
    ns.Surface(bar, C.well, C.line)
    local each = (w - 6) / #items      -- equal shares, as long as every label fits into its share
    bar.byKey = {}                     -- apart from the list: a key may be a number
    bar.buttons = {}
    for i, item in ipairs(items) do
        local b = CreateFrame("Button", nil, bar)
        b.item = item
        ns.Surface(b, C.accentDim, nil, 5)
        b.label = ns.Text(b, 12, C.text, item.label, { fit = each - 12, align = "CENTER" })
        b.label:SetPoint("CENTER")
        function b:Look()
            self.fill:SetColor(self.chosen and C.accentDim or C.raised, (self.chosen or self.over and not self.off) and 1 or 0)
            ns.SetTextColor(self.label, self.chosen and C.accent or self.over and not self.off and C.text or C.muted)
            self:SetAlpha(self.off and 0.35 or 1)
        end
        ns.Clickable(b, function() onPick(item.key) end, item.tip and function()
            return T(item.label), T(item.tip) .. (b.off and "\n" .. ns.Paint("bad", T(item.why or "Your class cannot play this role.")) or ""), item.cmd
        end)
        bar.buttons[i] = b
        bar.byKey[item.key] = b
    end
    local function Arrange()
        local want, sum, widest = {}, 0, 0
        for i, b in ipairs(bar.buttons) do
            b.label.fit = nil
            b.label:SetWidth(0)
            ns.SetLabel(b.label, b.item.label)
            want[i] = b.label:GetStringWidth() + 14
            sum, widest = sum + want[i], math.max(widest, want[i])
        end
        local x = 3
        for i, b in ipairs(bar.buttons) do
            local share = widest <= each and each or want[i] * math.min(1, (w - 6) / sum) + math.max(0, w - 6 - sum) / #items
            b:SetSize(share - 2, h - 6)
            b:SetPoint("LEFT", x + 1, 0)
            b.label.fit = share - 8
            b.label:SetWidth(share - 8)
            ns.SetLabel(b.label, b.item.label)
            x = x + share
        end
    end
    ns.On("LANG", Arrange)
    Arrange()
    function bar:SetValue(key)
        for _, b in ipairs(self.buttons) do b.chosen = b.item.key == key; b:Look() end
    end
    return bar
end

---------------------------------------------------------------------------------------------------- text field
function ns.Field(parent, w, h, hint, glyph)
    local box = CreateFrame("Frame", nil, parent)
    box:SetSize(w, h)
    ns.Surface(box, C.well, C.line)
    local x = 10
    if glyph then ns.Glyph(box, glyph, 16):SetPoint("LEFT", 9, 0); x = 32 end
    local e = CreateFrame("EditBox", nil, box)
    e:SetPoint("TOPLEFT", x, 0)
    e:SetPoint("BOTTOMRIGHT", -10, 0)
    e:SetFont(STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF", 12, "")
    e:SetTextColor(C.text[1], C.text[2], C.text[3])
    e:SetAutoFocus(false)
    e.hint = ns.Text(box, 12, C.faint, hint, { fit = w - x - 10 })
    e.hint:SetPoint("LEFT", x, 0)
    e.box = box
    e:SetScript("OnTextChanged", function(self)
        self.hint:SetShown(self:GetText() == "")
        if self.onText then self.onText(self:GetText()) end
    end)
    e:SetScript("OnEditFocusGained", function() box.edge:SetColor(C.accent) end)
    e:SetScript("OnEditFocusLost", function() box.edge:SetColor(C.line) end)
    e:SetScript("OnEscapePressed", e.ClearFocus)
    e:SetScript("OnEnterPressed", function(self) self:ClearFocus(); if self.onEnter then self.onEnter(self:GetText()) end end)
    return e
end

-- a link to copy: whatever is typed, the link comes back
function ns.LinkField(parent, w, url)
    local e = ns.Field(parent, w, 30)
    e.onText = function(text) if text ~= url then e:SetText(url); e:HighlightText() end end
    e:HookScript("OnEditFocusGained", function(self) self:HighlightText() end)
    e:SetText(url)
    return e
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
