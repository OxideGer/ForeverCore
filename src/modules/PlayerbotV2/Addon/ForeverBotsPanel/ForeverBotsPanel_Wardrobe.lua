-- Copyright (C) 2026 Tempritscher (OxideGer)
-- Licensed under GPL-2.0. Keep this notice, mark your changes and share your source code under the same license.

-- ForeverBots Panel: a companion's fixed look (transmog; LOOK_* of the server module PlayerbotV2, Session/BotWardrobe).
--
-- One item look per slot, found by name like the GM panel's item search. The server offers only items the class can wear and asks for
-- no level; the bot keeps its own gear and stats, only what you see changes, and it stays when the bot gets better gear.
-- Two places: the "Transmog" page of a companion in the bot window (changed at once), and a window beside the ForeverBots Creator
-- (sent when the bot has been created).

local ADDON, ns = ...
local K = ns.Manager and ns.Manager.Kit
if not (K and ns.Remote and ns.Manager.AddPage) then return end
local R = ns.Remote
local T, I = K.T, K.I
for _, m in ipairs({ "LOOK_CAPS_RESP", "LOOK_FIND_RESP", "LOOK_GET_RESP", "LOOK_SET_RESP" }) do ns.Net.ANSWERS[m] = true end
R.ANSWER.own = "Transmog for your own characters is switched off on this server."
R.ANSWER.unfit = "This class cannot wear that item in this slot."

local W = {}
ns.Wardrobe = W

-- equipment slot -> label and empty-slot picture
local SLOTS = {
    { 0, "Head", "Head" }, { 2, "Shoulders", "Shoulder" }, { 14, "Back", "Chest" }, { 4, "Chest", "Chest" }, { 3, "Shirt", "Shirt" },
    { 18, "Tabard", "Tabard" }, { 8, "Wrists", "Wrists" }, { 9, "Hands", "Hands" }, { 5, "Waist", "Waist" }, { 6, "Legs", "Legs" },
    { 7, "Feet", "Feet" }, { 15, "Main Hand", "MainHand" }, { 16, "Off Hand", "SecondaryHand" }, { 17, "Ranged", "Ranged" },
}
W.SLOTS = SLOTS
local SLOT_H, HIT_H, LEFT_W = 24, 24, 200

local function UI() return K.UI() end
local function N(v) return tonumber(v) end
local names, quality = {}, {}      -- what the searches told about items

local function ItemName(entry)
    if names[entry] then return names[entry] end
    local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(entry)
    if not name and GetItemInfo then name = GetItemInfo(entry) end
    if not name and C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, entry) end
    return name or T("Item %s"):format(tostring(entry))
end

---------------------------------------------------------------------------------------------------- requests
function W.Caps(cb)
    ns.Net.Request("LOOK_CAPS_REQ", {}, function(f)
        W.on = f and f[1] == "1" or false
        if cb then cb(W.on) end
    end)
end
function W.Find(cls, slot, page, text, cb)
    ns.Net.Request("LOOK_FIND_REQ", { tostring(cls), tostring(slot), tostring(page), text }, function(f, why)
        if not f then return cb(nil, why or "timeout") end
        if f[1] ~= "ok" then return cb(nil, f[1]) end
        local out = { page = N(f[4]) or 1, pages = N(f[5]) or 0, found = N(f[6]) or 0, items = {} }
        for i = 7, #f do
            local e, q, lvl, inv, name = (f[i] or ""):match("^(%d+),(%d+),(%d+),(%d+),(.*)$")
            if e then
                e = N(e)
                names[e], quality[e] = name, N(q)
                out.items[#out.items + 1] = { entry = e, quality = N(q), level = N(lvl), name = name }
            end
        end
        cb(out)
    end)
end
local function ParseLooks(text)
    local looks = {}
    for s, e in (text or ""):gmatch("(%d+):(%d+)") do looks[N(s)] = N(e) end
    return looks
end
function W.Get(bot, cb)
    ns.Net.Request("LOOK_GET_REQ", { tostring(bot) }, function(f, why)
        if not f then return cb(nil, why or "timeout") end
        if f[2] ~= "ok" then return cb(nil, f[2]) end
        cb({ class = N(f[3]) or 0, looks = ParseLooks(f[4]) })
    end)
end
-- looks = { [slot] = entry, 0 = the worn item again }
function W.Set(bot, looks, cb)
    local parts = {}
    for s, e in pairs(looks) do parts[#parts + 1] = s .. ":" .. e end
    table.sort(parts)
    if #parts == 0 then return cb("empty") end
    ns.Net.Request("LOOK_SET", { tostring(bot), R.Token(), table.concat(parts, ";") }, function(f, why)
        if not f then return cb(why or "timeout") end
        cb(f[3], f[4] and f[3] == "ok" and ParseLooks(f[4]) or nil)
    end)
end

-- After the Creator made a bot: its look. The bot is still being set up for a moment, so a refusal is asked again a few times.
function W.SetLater(bot, looks, cb, try)
    try = try or 1
    W.Set(bot, looks, function(answer)
        if answer == "ok" or answer == "unfit" or answer == "own" or answer == "off" or try >= 5 then return cb and cb(answer) end
        K.After(2 * try, function() W.SetLater(bot, looks, cb, try + 1) end)
    end)
end

---------------------------------------------------------------------------------------------------- the picker
-- ctx: { class (number or nil), looks = { [slot] = entry }, pick(slot, entry or 0) }
local function ShowItemTip(owner, entry, extra)
    if not (GameTooltip and entry) then return end
    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    if not pcall(GameTooltip.SetHyperlink, GameTooltip, "item:" .. entry) then GameTooltip:SetText(ItemName(entry)) end
    if extra then GameTooltip:AddLine(extra, 0.6, 0.8, 1, true) end
    GameTooltip:Show()
end
local function DressUp(entry)
    if IsControlKeyDown and IsControlKeyDown() and DressUpItemLink then pcall(DressUpItemLink, "item:" .. entry) return true end
end

local function MakeRow(parent, w, h)
    local th = UI().THEME
    local r = CreateFrame("Button", nil, parent)
    r:SetSize(w, h - 2)
    r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    r.bg = UI().Tex(r, "BACKGROUND", th.btn)
    r.bg:SetAllPoints()
    r.bg:SetAlpha(0)
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(18, 18)
    r.icon:SetPoint("LEFT", r, "LEFT", 4, 0)
    r.name = UI().NewText(r, 10, th.text)
    r.name:SetPoint("LEFT", r.icon, "RIGHT", 6, 0)
    r.name:SetJustifyH("LEFT")
    r.name:SetWordWrap(false)
    r.right = UI().NewText(r, 9, th.muted)
    r.right:SetPoint("RIGHT", r, "RIGHT", -5, 0)
    r.right:SetJustifyH("RIGHT")
    r.right:SetWordWrap(false)
    r:SetScript("OnEnter", function(self)
        self.bg:SetAlpha(0.6)
        if self.entry then ShowItemTip(self, self.entry, self.hint and T(self.hint)) end
    end)
    r:SetScript("OnLeave", function(self) self.bg:SetAlpha(self.on and 1 or 0); if GameTooltip then GameTooltip:Hide() end end)
    return r
end

function W.BuildPicker(parent, w, h, ctx)
    local th = UI().THEME
    local p = CreateFrame("Frame", nil, parent)
    p:SetSize(w, h)
    p.ctx, p.slot, p.page, p.text = ctx, 0, 1, ""
    local rw = w - LEFT_W - 12

    p.slots = {}
    for i, s in ipairs(SLOTS) do
        local r = MakeRow(p, LEFT_W, SLOT_H)
        r:SetPoint("TOPLEFT", p, "TOPLEFT", 0, -(i - 1) * SLOT_H)
        r.name:SetWidth(LEFT_W - 34)
        r.slot, r.hint = s[1], "Right-click: the bot's own gear again."
        r:SetScript("OnClick", function(self, button)
            if button == "RightButton" then
                if ctx.looks[self.slot] then ctx.pick(self.slot, 0) end
                return
            end
            if self.entry and DressUp(self.entry) then return end
            p.slot, p.page = self.slot, 1
            p:Search()
        end)
        p.slots[i] = r
    end
    local line = UI().Tex(p, "ARTWORK", th.border)
    line:SetWidth(1)
    line:SetPoint("TOPLEFT", p, "TOPLEFT", LEFT_W + 5, 0)
    line:SetPoint("BOTTOMLEFT", p, "BOTTOMLEFT", LEFT_W + 5, 0)

    local box = K.Box(p, th.bg)
    box:SetSize(rw, 24)
    box:SetPoint("TOPLEFT", p, "TOPLEFT", LEFT_W + 12, 0)
    local eb = CreateFrame("EditBox", nil, box)
    eb:SetPoint("TOPLEFT", 6, 0)
    eb:SetPoint("BOTTOMRIGHT", -6, 0)
    eb:SetFontObject("ChatFontNormal")
    eb:SetAutoFocus(false)
    eb:SetMaxLetters(40)
    local ph = K.Static(UI().NewText(box, 10, th.muted), "Search item")
    ph:SetPoint("LEFT", box, "LEFT", 7, 0)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    eb:SetScript("OnEnterPressed", function(self) self:ClearFocus(); p:Search() end)
    eb:SetScript("OnTextChanged", function(self)
        ph:SetShown(self:GetText() == "")
        local text = strtrim(self:GetText() or ""):gsub("|", "")
        if text == p.text then return end
        p.text, p.page = text, 1
        local mine = (p.typed or 0) + 1   -- asks once the typing stops
        p.typed = mine
        K.After(0.5, function() if p.typed == mine then p:Search() end end)
    end)
    p.eb = eb

    p.info = UI().NewText(p, 9, th.muted)
    p.info:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 2, -5)
    p.info:SetWidth(rw)
    p.info:SetJustifyH("LEFT")
    p.info:SetWordWrap(false)
    p.hits = {}
    local nHits = math.floor((h - 46 - 30) / HIT_H)
    for i = 1, nHits do
        local r = MakeRow(p, rw, HIT_H)
        r:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 0, -20 - (i - 1) * HIT_H)
        r.name:SetWidth(rw - 80)
        r.hint = "Click: take this look. Ctrl-click: try it on yourself."
        r:SetScript("OnClick", function(self)
            if not self.entry or DressUp(self.entry) then return end
            ctx.pick(p.slot, self.entry)
        end)
        p.hits[i] = r
    end
    p.prev = K.Button(p, 60, 22, "<", UI().GREY, nil, function() p:Turn(-1) end)
    p.prev:SetPoint("BOTTOMLEFT", p, "BOTTOMLEFT", LEFT_W + 12, 0)
    p.next = K.Button(p, 60, 22, ">", UI().GREY, nil, function() p:Turn(1) end)
    p.next:SetPoint("LEFT", p.prev, "RIGHT", 4, 0)
    p.pageText = UI().NewText(p, 9, th.muted)
    p.pageText:SetPoint("LEFT", p.next, "RIGHT", 8, 0)
    p.off = 0
    p:EnableMouseWheel(true)
    p:SetScript("OnMouseWheel", function(_, d) p:Turn(-d) end)

    -- The server's pages hold 30 items, the list shows fewer: the arrows walk through the page first, then ask for the next.
    function p:Turn(d)
        local res = self.res
        if not res then return end
        local off = self.off + d * #self.hits
        if off >= 0 and off < #res.items then self.off = off return self:Refresh() end
        local page = res.page + d
        if page < 1 or page > res.pages then return end
        self.page = page
        self:Search(d < 0)
    end
    function p:Search(fromEnd)
        self.off, self.res, self.fail = 0, nil, nil
        local cls = ctx.class
        if not cls or cls == 0 then return self:Refresh() end
        local ask = (self.asked or 0) + 1
        self.asked, self.busy = ask, true
        self:Refresh()
        W.Find(cls, self.slot, self.page, self.text, function(res, why)
            if self.asked ~= ask then return end   -- a newer search is on its way
            self.busy, self.res, self.fail = false, res, why
            if res and fromEnd and #res.items > 0 then self.off = math.floor((#res.items - 1) / #self.hits) * #self.hits end
            self:Refresh()
        end)
    end
    function p:Refresh()
        for i, s in ipairs(SLOTS) do
            local r, entry = self.slots[i], ctx.looks[s[1]]
            r.entry, r.on = entry, s[1] == self.slot
            r.icon:SetTexture(entry and K.ItemIcon(entry) or ("Interface\\PaperDoll\\UI-PaperDoll-Slot-" .. s[3]))
            r.name:SetText(entry and ItemName(entry) or T(s[2]))
            local c = entry and (K.QualityColor(quality[entry]) or th.text) or th.muted
            r.name:SetTextColor(c[1], c[2], c[3])
            r.bg:SetAlpha(r.on and 1 or 0)
        end
        local items = self.res and self.res.items or {}
        for i, r in ipairs(self.hits) do
            local it = items[self.off + i]
            r.entry = it and it.entry
            r:SetShown(it ~= nil)
            if it then
                r.on = ctx.looks[self.slot] == it.entry
                r.bg:SetAlpha(r.on and 1 or 0)
                r.icon:SetTexture(K.ItemIcon(it.entry))
                r.name:SetText(it.name)
                local c = K.QualityColor(it.quality) or th.text
                r.name:SetTextColor(c[1], c[2], c[3])
                r.right:SetText(it.level > 0 and T("Level %d"):format(it.level) or "")
            end
        end
        local text
        if not ctx.class or ctx.class == 0 then text = T("Pick a class first.")
        elseif self.busy then text = T("Asking the server...")
        elseif self.fail then text = R.AnswerText(self.fail)
        elseif self.res then text = #items == 0 and T("Nothing found.") or T("%d looks found"):format(self.res.found) end
        self.info:SetText(text or "")
        local first = #items > 0 and ((self.res.page - 1) * 30 + self.off + 1) or 0
        self.pageText:SetText(#items > 0 and (first .. "-" .. (first + math.min(#self.hits, #items - self.off) - 1) .. " / " .. self.res.found) or "")
        K.Enable(self.prev, self.res ~= nil and (self.off > 0 or self.res.page > 1))
        K.Enable(self.next, self.res ~= nil and (self.off + #self.hits < #items or self.res.page < self.res.pages))
    end
    return p
end

---------------------------------------------------------------------------------------------------- the page of a bot
local pg = { bot = nil, ctx = { class = nil, looks = {} } }

local function PageMsg(text, color)
    if not pg.msg then return end
    local c = color or UI().THEME.muted
    pg.msg:SetText(text or "")
    pg.msg:SetTextColor(c[1], c[2], c[3])
end
local function Take(looks)
    local bot = pg.bot
    if not bot then return end
    PageMsg(T("Asking the server..."))
    W.Set(bot, looks, function(answer, now)
        if pg.bot ~= bot then return end
        if now then pg.ctx.looks = now end
        PageMsg(answer == "ok" and T("The look is saved.") or R.AnswerText(answer), answer == "ok" and UI().THEME.ok or UI().THEME.bad)
        pg.picker:Refresh()
        K.Enable(pg.clear, next(pg.ctx.looks) ~= nil)
    end)
end
pg.ctx.pick = function(slot, entry) Take({ [slot] = entry }) end

local function LoadBot(b)
    if pg.bot ~= b.id then
        pg.bot, pg.ctx.class, pg.ctx.looks = b.id, nil, {}
        pg.picker.res, pg.picker.fail = nil, nil
    end
    W.Get(b.id, function(d, why)
        if pg.bot ~= b.id then return end
        if not d then
            pg.picker.fail = why
            PageMsg(R.AnswerText(why), UI().THEME.bad)
            return pg.picker:Refresh()
        end
        local fresh = pg.ctx.class ~= d.class
        pg.ctx.class, pg.ctx.looks = d.class, d.looks
        K.Enable(pg.clear, next(d.looks) ~= nil)
        if fresh then PageMsg(T("Only the look changes: gear and stats stay.")); pg.picker.page = 1; pg.picker:Search() else pg.picker:Refresh() end
    end)
end

ns.Manager.AddPage("transmog", {
    every = 60,
    build = function(parent)
        pg.picker = W.BuildPicker(parent, K.PANE_W, K.PANE_H - 30, pg.ctx)
        pg.picker:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, 0)
        pg.msg = UI().NewText(parent, 9, UI().THEME.muted)
        pg.msg:SetPoint("BOTTOMLEFT", parent, "BOTTOMLEFT", 2, 6)
        pg.msg:SetWidth(K.PANE_W - 150)
        pg.msg:SetJustifyH("LEFT")
        pg.clear = K.Button(parent, 140, 22, "All own gear", UI().GREY, "Takes every look off: the bot shows its own gear again.", function()
            local off = {}
            for s in pairs(pg.ctx.looks) do off[s] = 0 end
            if next(off) then Take(off) end
        end)
        pg.clear:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", 0, 0)
    end,
    refresh = function(b)
        if not b then return end
        if pg.bot ~= b.id then LoadBot(b) end
        pg.picker:Refresh()
        K.Enable(pg.clear, next(pg.ctx.looks) ~= nil)
    end,
    request = function(b) if b then LoadBot(b) end end,
}, "Transmog", I .. "INV_Chest_Cloth_17")

---------------------------------------------------------------------------------------------------- the window beside the Creator
local win
local wctx = { class = nil, looks = {} }
function W.Close() if win then win:Hide() end end
-- looks is the Creator's own table: every pick lands in it; onChange() after each.
function W.OpenFor(anchor, class, looks, onChange)
    if not win then
        local th = UI().THEME
        local w, h = 520, 440
        win = K.Box(UIParent, th.bg)
        win:SetSize(w, h)
        win:SetFrameStrata("DIALOG")
        win:SetClampedToScreen(true)
        win:EnableMouse(true)
        win:SetMovable(true)
        win:RegisterForDrag("LeftButton")
        win:SetScript("OnDragStart", function(self) self:StartMoving() end)
        win:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)
        win.title = K.Static(UI().NewText(win, 13, th.gold), "Transmog for the new bot")
        win.title:SetPoint("TOPLEFT", win, "TOPLEFT", 12, -12)
        win.note = K.Static(UI().NewText(win, 9, th.muted), "Only the look changes: gear and stats stay.")
        win.note:SetPoint("TOPLEFT", win.title, "BOTTOMLEFT", 0, -4)
        win.picker = W.BuildPicker(win, w - 24, h - 90, wctx)
        win.picker:SetPoint("TOPLEFT", win, "TOPLEFT", 12, -46)
        win.done = K.Button(win, 120, 26, "Done", UI().GREEN, nil, function() win:Hide() end)
        win.done:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", -12, 10)
        win.clear = K.Button(win, 140, 26, "All own gear", UI().GREY, "Takes every look off: the bot shows its own gear again.", function()
            for s in pairs(wctx.looks) do wctx.looks[s] = nil end
            if wctx.change then wctx.change() end
            win.picker:Refresh()
        end)
        win.clear:SetPoint("BOTTOMLEFT", win, "BOTTOMLEFT", 12, 10)
    end
    wctx.class, wctx.looks, wctx.change = class, looks, onChange
    wctx.pick = function(slot, entry)
        looks[slot] = entry ~= 0 and entry or nil
        if onChange then onChange() end
        win.picker:Refresh()
    end
    win:ClearAllPoints()
    win:SetPoint("CENTER", anchor or UIParent, "CENTER", 0, 0)
    win:Show()
    win.picker.page = 1
    win.picker:Search()
end
W.page, W.Window = pg, function() return win end
