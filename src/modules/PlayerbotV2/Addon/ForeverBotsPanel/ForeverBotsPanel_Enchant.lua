-- Copyright (C) 2026 Tempritscher (OxideGer)
-- Licensed under GPL-2.0. Keep this notice, mark your changes and share your source code under the same license.

-- ForeverBots Panel: a bot with Enchanting works for you (ENCH_* of the server module PlayerbotV2, Session/EnchantDesk).
--
-- Enchant: pick the bot and one of its enchants; it walks up, opens a trade, and you lay the piece into the slot at the bottom that is
-- not traded. The materials are the bot's own. What it is missing it buys from vendors nearby when they sell all of it (orange); else it
-- stands in the list: trade it over first.
-- Disenchant: the bot opens a trade, takes the pieces you give it apart and brings you the materials.
-- Collect & Disenchant: all bots of the group bring the picked enchanter what nobody would wear (GROUP_PLAN DISENCHANT_ALL). The preview
-- and the progress are those of the Raid Inventory. The enchanter keeps the materials.

local ADDON, ns = ...
local K = ns.Manager and ns.Manager.Kit
if not (K and ns.Remote and ns.Manager.AddSection) then return end
local R = ns.Remote
local T, I = K.T, K.I
for _, m in ipairs({ "ENCH_CAPS_RESP", "ENCH_LIST_RESP", "ENCH_START_RESP", "ENCH_STOP_RESP" }) do ns.Net.ANSWERS[m] = true end

local ROW_H = 26
local ANSWER = {
    off = "Enchanting by bots is not enabled on this realm.", noenchanter = "This bot cannot do that.", unknown = "The bot does not know this enchant.",
    reagents = "The bot is missing materials. Trade them to it first.", far = "The bot is too far away.", trading = "One of you is already trading.",
    state = "The bot is busy right now.", money = "The bot cannot afford the missing materials.",
}
-- what the bot says on the way (EVENT_PUSH ... enchant)
local EVENT = {
    open = "The trade is open: put your item into the bottom slot, the one that is not traded, then accept.",
    openDis = "The trade is open: give the bot what it shall take apart, then accept.",
    wrong = "This enchant does not go on that item.", done = "Done: your item is enchanted.", left = "Cancelled, nothing was changed.",
    far = "The bot could not get to you.", took = "The bot takes %d items apart.", apart = "The bot is done, there was nothing to bring back.",
    back = "The bot is done and brings you the materials.", nobuy = "The bot could not buy the missing materials.",
    kept = "The bot took %d items apart and keeps the materials. The Raid Inventory can put them into the guild bank.",
    stuck = "%d items could not be taken apart and stay whole.",
}
local en = { caps = nil, bot = nil, list = {}, fail = nil, spell = nil, search = "", off = 0, sure = 0 }
local Refresh

local function UI() return K.UI() end
local function N(v) return tonumber(v) end
local function Frame() local w = K.Win(); return w and w.full and w.full.enchant end
local function Say(text, color) en.msg, en.msgColor = text, color end
local function Answer(code) return ANSWER[code or ""] and T(ANSWER[code]) or R.AnswerText(code) end
local function SpellName(id)
    local name = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)
    if not name and GetSpellInfo then name = GetSpellInfo(id) end
    return name or T("Spell %s"):format(tostring(id))
end
local function ItemName(entry)
    if entry == 0 then return T("the enchanting rod") end
    local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(entry)
    if not name and C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, entry) end
    return name or T("Item %s"):format(tostring(entry))
end

local function RequestEnchants()
    local bot = en.bot
    en.list, en.fail = {}, nil
    if not bot then return Refresh() end
    en.busy = true
    R.FetchPaged("ENCH_LIST_REQ", function(page) return { tostring(bot), tostring(page) } end, { stateAt = 1, ok = { ok = true }, pageAt = 2, after = 0 },
        function(res, why)
            if en.bot ~= bot then return end
            en.busy, en.fail = false, not res and (why or "timeout") or nil
            for _, rec in ipairs(res and res.recs or {}) do
                local spell, ready, parts = rec:match("^(%d+),(%d),(.*)$")
                if spell then
                    local e = { spell = N(spell), ready = ready == "1", parts = {} }
                    e.buy = not e.ready   -- a vendor nearby sells everything that is missing
                    for item, need, have, sold in parts:gmatch("(%d+):(%d+):(%d+):?(%d*)") do
                        local part = { item = N(item), need = N(need), have = N(have) }
                        e.parts[#e.parts + 1] = part
                        if part.have < part.need and sold ~= "1" then e.buy = false end
                    end
                    en.list[#en.list + 1] = e
                end
            end
            Refresh()
        end)
    Refresh()
end
local function Request()
    ns.Net.Request("ENCH_CAPS_REQ", {}, function(f, why)
        local c = { state = f and f[1] or why or "timeout", service = f and f[2] == "1", collect = f and (N(f[3]) or 0) >= 2, bots = {} }
        for i = 4, f and #f or 0 do
            local b = R.Split(f[i])
            if N(b[1]) then
                c.bots[#c.bots + 1] = { id = N(b[1]), name = b[2], class = R.ClassToken(b[3]), skill = N(b[4]) or 0, max = N(b[5]) or 0 }
                R.names[N(b[1])] = b[2]
            end
        end
        en.caps = c
        local here
        for _, b in ipairs(c.bots) do here = here or b.id == en.bot end
        if not here then en.bot = c.bots[1] and c.bots[1].id or nil; en.spell = nil end
        RequestEnchants()
    end)
end
local function Start(spell)
    if not en.bot then return end
    en.sure, en.dis = 0, spell == 0
    Say(T("Asking the server..."))
    Refresh()
    ns.Net.Request("ENCH_START", { R.Token(), tostring(en.bot), tostring(spell) }, function(f, why)
        local code = f and f[2] or why or "timeout"
        Say(code == "ok" and T(f[3] == "shop" and "The bot buys the missing materials first, then it comes to you." or "The bot is on its way to you.") or Answer(code), code == "ok" and UI().THEME.ok or UI().THEME.bad)
        Refresh()
    end)
end
function R.onEnchantEvent(e)
    local word, n = (e.step or ""):match("^(%a+):?(%d*)$")
    if not word then return end
    local text = EVENT[word == "open" and en.dis and "openDis" or word]
    if not text then return end
    text = T(text)
    if word == "took" or word == "kept" or word == "stuck" then text = text:format(N(n) or 0) end
    local bad = word == "wrong" or word == "left" or word == "far" or word == "nobuy" or word == "stuck"
    Say(text, bad and UI().THEME.bad or UI().THEME.ok)
    if ns.Print then ns.Print(R.BotName(e.bot) .. ": " .. text) end
    if word == "done" or word == "back" or word == "apart" then RequestEnchants() else Refresh() end
end

local function View()
    local out, find = {}, en.search:lower()
    for _, e in ipairs(en.list) do
        if find == "" or SpellName(e.spell):lower():find(find, 1, true) then out[#out + 1] = e end
    end
    return out
end
local function Parts(e, missing)
    local out = {}
    for _, p in ipairs(e.parts) do
        if not missing or p.have < p.need then out[#out + 1] = ItemName(p.item) .. " " .. p.have .. "/" .. p.need end
    end
    return table.concat(out, ", ")
end

local function MakeRow(parent, w)
    local th = UI().THEME
    local r = CreateFrame("Button", nil, parent)
    r:SetSize(w, ROW_H - 2)
    r.bg = UI().Tex(r, "BACKGROUND", th.btn)
    r.bg:SetAllPoints()
    r.bg:SetAlpha(0)
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(20, 20)
    r.icon:SetPoint("LEFT", r, "LEFT", 5, 0)
    r.name = UI().NewText(r, 10, th.text)
    r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 6, 2)
    r.sub = UI().NewText(r, 8, th.muted)
    r.sub:SetPoint("BOTTOMLEFT", r.icon, "BOTTOMRIGHT", 6, -2)
    for _, t in ipairs({ r.name, r.sub }) do t:SetWidth(w - 40); t:SetJustifyH("LEFT"); t:SetWordWrap(false) end
    r:SetScript("OnEnter", function(self)
        self.bg:SetAlpha(0.6)
        if self.tip then UI().ShowTip(self, self.tip[1], self.tip[2], th.gold) end
    end)
    r:SetScript("OnLeave", function(self) self.bg:SetAlpha(self.on and 1 or 0); if GameTooltip then GameTooltip:Hide() end end)
    return r
end

local function Build(p)
    local th = UI().THEME
    local lw = K.FULL_W - K.PANE_W - 12
    local left = CreateFrame("Frame", nil, p)
    left:SetPoint("TOPLEFT", p, "TOPLEFT", 0, 0)
    left:SetSize(lw, K.FULL_H)
    K.Section(left, 0, "ENCHANTERS", th.gold)
    p.leftNote = UI().NewText(left, 9, th.muted)
    p.leftNote:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -20)
    p.leftNote:SetWidth(lw)
    p.leftNote:SetJustifyH("LEFT")
    p.bots = {}
    for i = 1, math.floor((K.FULL_H - 60 - 34) / ROW_H) do
        local r = MakeRow(left, lw)
        r:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -56 - (i - 1) * ROW_H)
        r:SetScript("OnClick", function(self) if self.bot ~= en.bot then en.bot, en.spell, en.off, en.sure = self.bot, nil, 0, 0; RequestEnchants() end end)
        p.bots[i] = r
    end
    p.collect = K.IconButton(left, lw, 28, "Collect & Disenchant", UI().AMBER, I .. "INV_Enchant_DustArcane",
        "All bots in your group bring the picked enchanter the green and better items nobody can use, your own characters among them. You see the list first. The enchanter then takes one after the other apart and keeps the materials. The items are gone for good.",
        function()
            if not en.bot or not ns.AllBots then return end
            ns.Manager.OpenSection("allbots")
            ns.AllBots.Preview("DISENCHANT_ALL", { en.bot })
        end)
    p.collect:SetPoint("BOTTOMLEFT", left, "BOTTOMLEFT", 0, 0)
    local line = UI().Tex(p, "ARTWORK", th.border)
    line:SetWidth(1)
    line:SetPoint("TOPLEFT", left, "TOPRIGHT", 5, 0)
    line:SetPoint("BOTTOMLEFT", left, "BOTTOMRIGHT", 5, 0)

    local right = CreateFrame("Frame", nil, p)
    right:SetPoint("TOPLEFT", left, "TOPRIGHT", 12, 0)
    right:SetSize(K.PANE_W, K.FULL_H)
    K.Section(right, 0, "ENCHANTS", th.gold)
    local box = K.Box(right, th.bg)
    box:SetSize(K.PANE_W, 24)
    box:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -20)
    local eb = CreateFrame("EditBox", nil, box)
    eb:SetPoint("TOPLEFT", 6, 0)
    eb:SetPoint("BOTTOMRIGHT", -6, 0)
    eb:SetFontObject("ChatFontNormal")
    eb:SetAutoFocus(false)
    eb:SetMaxLetters(40)
    local ph = K.Static(UI().NewText(box, 10, th.muted), "Search enchant")
    ph:SetPoint("LEFT", box, "LEFT", 7, 0)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    eb:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    eb:SetScript("OnTextChanged", function(self) ph:SetShown(self:GetText() == ""); en.search, en.off = strtrim(self:GetText() or ""), 0; Refresh() end)
    p.find = box
    box.eb = eb
    p.lines = {}
    for i = 1, math.floor((K.FULL_H - 50 - 66) / ROW_H) do
        local r = MakeRow(right, K.PANE_W)
        r:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -50 - (i - 1) * ROW_H)
        r:SetScript("OnClick", function(self) en.spell, en.sure = self.spell, 0; Refresh() end)
        p.lines[i] = r
    end
    right:EnableMouseWheel(true)
    right:SetScript("OnMouseWheel", function(_, d) en.off = math.max(0, en.off - d); Refresh() end)
    p.pickLine = UI().NewText(right, 10, th.text)
    p.pickLine:SetPoint("BOTTOMLEFT", right, "BOTTOMLEFT", 2, 50)
    p.msg = UI().NewText(right, 9, th.muted)
    p.msg:SetPoint("BOTTOMLEFT", right, "BOTTOMLEFT", 2, 34)
    for _, t in ipairs({ p.pickLine, p.msg }) do t:SetWidth(K.PANE_W - 4); t:SetJustifyH("LEFT"); t:SetWordWrap(false) end
    local bw = math.floor((K.PANE_W - 4) / 2)
    p.enchant = K.IconButton(right, bw, 28, "Enchant My Item", UI().GREEN, I .. "Trade_Engraving",
        "The bot comes to you and opens a trade. Put the item into the bottom slot, the one that is not traded, and accept. The bot uses its own materials.",
        function() if en.spell then Start(en.spell) end end)
    p.enchant:SetPoint("BOTTOMLEFT", right, "BOTTOMLEFT", 0, 0)
    p.dis = K.IconButton(right, bw, 28, "Disenchant My Items", UI().AMBER, I .. "INV_Enchant_Disenchant",
        "The bot opens a trade, takes apart what you give it and brings you the materials. The items are gone for good. Soulbound items cannot be traded.",
        function()
            local now = GetTime and GetTime() or 0
            if en.sure > 0 and now - en.sure < 8 then return Start(0) end
            en.sure = math.max(now, 0.001)
            Say(T("Disenchanting destroys the items for good. Click again to go on."), UI().AMBER)
            Refresh()
        end)
    p.dis:SetPoint("LEFT", p.enchant, "RIGHT", 4, 0)
end

function Refresh()
    local p = Frame()
    if not p or ns.Manager.section ~= "enchant" or not p.lines then return end
    local th = UI().THEME
    local bots = en.caps and en.caps.bots or {}
    for i, r in ipairs(p.bots) do
        local b = bots[i]
        r:SetShown(b ~= nil)
        if b then
            r.bot, r.on = b.id, b.id == en.bot
            K.SetClassTex(r.icon, b.class)
            r.name:SetText(b.name)
            r.sub:SetText(ns.ProfessionInfo.Name(333) .. " " .. b.skill .. "/" .. b.max)
            r.bg:SetAlpha(r.on and 1 or 0)
        end
    end
    local note
    if not en.caps then note = T("Asking the server...")
    elseif en.caps.state ~= "ok" then note = Answer(en.caps.state)
    elseif not en.caps.service then note = Answer("off")
    elseif #bots == 0 then note = T("None of your bots online has Enchanting.")
    else note = T("Pick a bot, then the enchant.") end
    p.leftNote:SetText(note)

    local list = View()
    en.off = math.min(en.off, math.max(0, #list - #p.lines))
    local picked
    for _, e in ipairs(en.list) do if e.spell == en.spell then picked = e end end
    for i, r in ipairs(p.lines) do
        local e = list[i + en.off]
        r:SetShown(e ~= nil)
        if e then
            r.spell, r.on = e.spell, e.spell == en.spell
            r.icon:SetTexture(I .. "Trade_Engraving")
            r.name:SetText(SpellName(e.spell))
            local c = (e.ready or e.buy) and th.text or th.muted
            r.name:SetTextColor(c[1], c[2], c[3])
            r.sub:SetText(e.ready and Parts(e) or T(e.buy and "buys at a vendor: %s" or "missing: %s"):format(Parts(e, true)))
            c = e.ready and th.ok or e.buy and UI().AMBER or th.muted
            r.sub:SetTextColor(c[1], c[2], c[3])
            r.bg:SetAlpha(r.on and 1 or 0)
            r.tip = { SpellName(e.spell), Parts(e) }
        end
    end
    p.pickLine:SetText(picked and SpellName(picked.spell) or "")
    K.Enable(p.enchant, picked ~= nil and (picked.ready or picked.buy))
    K.Enable(p.dis, en.bot ~= nil)
    p.collect:SetShown(en.caps ~= nil and en.caps.collect and true or false)
    K.Enable(p.collect, en.bot ~= nil)
    local text, c = en.msg, en.msgColor or th.muted
    if not text then
        c = th.muted
        text = en.fail and Answer(en.fail) or en.busy and T("Asking the server...") or en.bot and #en.list == 0 and T("This bot knows no enchant yet.") or ""
    end
    p.msg:SetText(text)
    p.msg:SetTextColor(c[1], c[2], c[3])
end

ns.Enchant = { state = en, Request = Request, Refresh = function() Refresh() end }
ns.Manager.AddSection("enchant", { build = Build, refresh = function() Refresh() end, request = Request },
    "Enchanting", I .. "Trade_Engraving", "A bot with Enchanting enchants your items or takes them apart for you, over a trade window.")
