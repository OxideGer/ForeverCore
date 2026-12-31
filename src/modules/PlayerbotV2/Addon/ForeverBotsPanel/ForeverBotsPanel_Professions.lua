-- Copyright (C) 2026 Tempritscher (OxideGer)
-- Licensed under GPL-2.0. Keep this notice, mark your changes and share your source code under the same license.

-- ForeverBots Panel: the Recipes view of the Guild Orders page (ForeverBots Remote, phase 4 on the server). It was a section of its own.
--
-- What the picked bot can make (PROF_REQ <bot>): a filter per profession, "craftable now", search. The picked recipe goes into the new
-- order; its reagents (a click asks who of your bots has one: MAT_FIND), a plan for the order's amount (CRAFT_PLAN: what is missing, who
-- would hand it over) and Craft (CRAFT_ORDER, the same as the whispered "craft": from what the bot carries, by mail or in a trade window).
-- Hand-overs stay with you: the Inventory page's Give. ForeverBotsPanel_Orders.lua builds the view and says which bot and how many.

local ADDON, ns = ...
local K = ns.Manager and ns.Manager.Kit
if not (K and ns.Remote and ns.Manager.AddSection) then return end
local R = ns.Remote
local T, I = K.T, K.I

local RROW_H, RLIST_TOP, RESULT_LINES = 22, 28, 5
local MAX_PROFS = 7

-- The profession names are the panel's own (in the panel's language), as the races of the window; others come from the client.
local SKILL = {
    [164] = { "Blacksmithing", "Trade_BlackSmithing" }, [165] = { "Leatherworking", "Trade_LeatherWorking" },
    [171] = { "Alchemy", "Trade_Alchemy" }, [182] = { "Herbalism", "Trade_Herbalism" }, [185] = { "Cooking", "INV_Misc_Food_15" },
    [186] = { "Mining", "Trade_Mining" }, [197] = { "Tailoring", "Trade_Tailoring" }, [202] = { "Engineering", "Trade_Engineering" },
    [333] = { "Enchanting", "Trade_Engraving" }, [356] = { "Fishing", "Trade_Fishing" }, [393] = { "Skinning", "INV_Misc_Pelt_Wolf_01" },
    [755] = { "Jewelcrafting", "INV_Misc_Gem_01" }, [773] = { "Inscription", "INV_Inscription_Tradeskill01" },
    [129] = { "First Aid", "Spell_Holy_SealOfSacrifice" }, [794] = { "Archaeology", "Trade_Archaeology" },
}
local function SkillName(id)
    local s = SKILL[id or 0]
    if s then return T(s[1]) end
    if C_TradeSkillUI and C_TradeSkillUI.GetTradeSkillDisplayName then
        local ok, name = pcall(C_TradeSkillUI.GetTradeSkillDisplayName, id)
        if ok and type(name) == "string" and name ~= "" then return name end
    end
    return T("Profession %d"):format(id or 0)
end
local function SkillIcon(id)
    local s = SKILL[id or 0]
    return I .. (s and s[2] or "INV_Misc_QuestionMark")
end

ns.ProfessionInfo = { Name = SkillName, Icon = SkillIcon }   -- the Guild Orders and Enchanting pages list the professions too

-- RecipeColor on the server: 1 orange, 2 yellow, 3 green, 4 grey (0 unknown)
local COLOR = { { 1, 0.5, 0.25 }, { 1, 1, 0 }, { 0.25, 0.75, 0.25 }, { 0.5, 0.5, 0.5 } }

local pf = { list = nil, asking = false, sel = nil, rec = nil, recFail = nil, recAsking = false, skill = 0, craftable = false,
             search = "", offset = 0, pick = nil, lines = {}, lineOffset = 0, asked = 0, host = nil }   -- host: what the page gave Build
local view   -- the frame, once built

local function UI() return K.UI() end
local function ItemName(entry)
    if not entry then return "?" end
    local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(entry)
    if not name and GetItemInfo then name = GetItemInfo(entry) end
    if not name and C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, entry) end
    return name or T("Item %s"):format(tostring(entry))
end
local function ItemQuality(entry)
    if C_Item and C_Item.GetItemQualityByID then
        local ok, q = pcall(C_Item.GetItemQualityByID, entry)
        if ok and q then return q end
    end
    if GetItemInfo then
        local ok, _, _, q = pcall(GetItemInfo, entry)
        if ok and q then return q end
    end
    return 1
end
local function BotName(id)
    for _, b in ipairs(pf.list and pf.list.bots or {}) do if b.bot == id then return b.name end end
    local r = K.InRoster(id)
    return r and r.name or ("#" .. tostring(id))
end
local function Picked()
    for _, b in ipairs(pf.list and pf.list.bots or {}) do if b.bot == pf.sel then return b end end
    return nil
end
local function Recipes()
    if not (pf.rec and pf.rec.bot == pf.sel) then return {} end
    local out, q = {}, pf.search:lower()
    for _, r in ipairs(pf.rec.recipes) do
        local ok = (pf.skill == 0 or r.skill == pf.skill) and (not pf.craftable or r.casts > 0)
        if ok and q ~= "" then ok = ItemName(r.item):lower():find(q, 1, true) ~= nil end
        if ok then out[#out + 1] = r end
    end
    table.sort(out, function(a, b)
        local ca, cb = a.color == 0 and 9 or a.color, b.color == 0 and 9 or b.color
        if ca ~= cb then return ca < cb end
        return ItemName(a.item) < ItemName(b.item)
    end)
    return out
end
local function PickedRecipe()
    if not (pf.pick and pf.rec and pf.rec.bot == pf.sel) then return nil end
    for _, r in ipairs(pf.rec.recipes) do if r.spell == pf.pick then return r end end
    return nil
end

local Refresh   -- below

-- the lines under the recipe: a plan, who has a material, the last answer
local function SetLines(lines)
    pf.lines, pf.lineOffset = lines, 0
    Refresh()
end
local function Say(text, color) SetLines({ { text, color } }) end

---------------------------------------------------------------------------------------------------- requests
local function RequestRecipes()
    local id = pf.sel
    if not id or pf.recAsking then return end
    pf.recAsking = true
    R.Professions(id, function(d, why)
        pf.recAsking = false
        if pf.sel ~= id then return RequestRecipes() end
        if d then pf.rec, pf.recFail = d, nil else pf.rec, pf.recFail = nil, why end
        if pf.rec then pf.rec.bot = id end
        Refresh()
    end)
end

-- your bots online with their professions, also those in no guild or group of yours: cb() when they are there
local function RequestList(cb)
    if pf.asking then return end
    pf.asking = true
    R.Professions(0, function(d)
        pf.asking = false
        if d then pf.list = d end
        cb()
    end)
end

local function FindMat(entry, wanted)
    Say(T("Asking the server..."), UI().THEME.muted)
    R.MatFind(entry, wanted, function(m, why)
        if not m then return Say(R.AnswerText(why), UI().THEME.bad) end
        local th = UI().THEME
        local lines = { { T("%s: who of your bots has it (wanted %d)"):format(ItemName(entry), m.wanted), th.gold } }
        if #m.holders == 0 then lines[#lines + 1] = { T("None of your bots that are logged in carries it."), th.muted } end
        for _, h in ipairs(m.holders) do
            lines[#lines + 1] = { T("%s: %d in the bags, %d in the bank, can hand over %d"):format(BotName(h.bot), h.bags, h.bank, h.give), th.text }
        end
        if #m.takes > 0 then
            local parts = {}
            for _, t in ipairs(m.takes) do parts[#parts + 1] = BotName(t.bot) .. " " .. t.count end
            lines[#lines + 1] = { T("Take from: %s"):format(table.concat(parts, ", ")), th.ok }
        end
        if m.unmet > 0 then lines[#lines + 1] = { T("%d nobody has."):format(m.unmet), th.bad } end
        SetLines(lines)
    end)
end

-- the amount of the new order; a craft takes at most 200
local function Count() return math.max(1, math.min(200, pf.host.count())) end

local function Plan()
    local r, bot = PickedRecipe(), pf.sel
    if not (r and bot) then return end
    Say(T("Asking the server..."), UI().THEME.muted)
    R.CraftPlan(bot, { { item = r.item, count = Count() } }, function(plan, why)
        if not plan then return Say(R.AnswerText(why), UI().THEME.bad) end
        local th = UI().THEME
        local lines, gives = {}, false
        for _, c in ipairs(plan.crafts) do
            lines[#lines + 1] = { T("%s x%d: %d casts (%d each)"):format(ItemName(c.item), c.count, c.casts, c.yield), th.gold }
            if not c.toolsOk then lines[#lines + 1] = { T("A tool is missing."), th.bad } end
        end
        for _, item in ipairs(plan.norecipe) do
            lines[#lines + 1] = { T("%s: the bot has no recipe for it."):format(ItemName(item)), th.bad }
        end
        for _, m in ipairs(plan.mats) do
            local text = T("%s: needs %d, has %d"):format(ItemName(m.item), m.need, m.have)
            local color = th.ok
            if m.missing > 0 then
                text = text .. "  ·  " .. T("missing %d"):format(m.missing)
                color = th.bad
                if #m.takes > 0 then
                    local parts = {}
                    for _, t in ipairs(m.takes) do parts[#parts + 1] = BotName(t.bot) .. " " .. t.count end
                    text = text .. "  ·  " .. T("from %s"):format(table.concat(parts, ", "))
                    color, gives = UI().AMBER, true
                end
                if m.unmet > 0 then text = text .. "  ·  " .. T("%d nobody has."):format(m.unmet); color = th.bad end
            end
            lines[#lines + 1] = { text, color }
        end
        if gives then lines[#lines + 1] = { T("Hand-overs: pick the item on the giving bot's Inventory page, then Give."), th.muted } end
        SetLines(lines)
    end)
end

StaticPopupDialogs.FBPANEL_PROF_CRAFT = {
    text = "%s", button1 = YES or "Yes", button2 = NO or "No",
    OnAccept = function(_, data)
        if not data then return end
        Say(T("Asking the server..."), UI().THEME.muted)
        R.CraftOrder(data.bot, data.item, data.count, function(answer, detail)
            if R.IsOk(answer) then
                Say(T("Queued: the bot crafts it and sends it by mail (or opens a trade)."), UI().THEME.ok)
                K.After(3, RequestRecipes)
            elseif answer == "refused" then
                Say(T("The bot refused: it whispers you why."), UI().THEME.bad)
            else
                Say(R.AnswerText(answer, detail), UI().THEME.bad)
            end
        end)
    end,
    timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
}

local function Craft()
    local r, b = PickedRecipe(), Picked()
    if not (r and b) then return end
    StaticPopup_Show("FBPANEL_PROF_CRAFT", T("Let %s craft %d x %s?"):format(b.name, Count(), ItemName(r.item)), nil,
        { bot = b.bot, item = r.item, count = Count() })
end

---------------------------------------------------------------------------------------------------- build
local function RecipeTip(self)
    local r = self.recipe
    if not r then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    local ok = pcall(GameTooltip.SetHyperlink, GameTooltip, "item:" .. r.item)
    if not ok then GameTooltip:SetText(ItemName(r.item)) end
    GameTooltip:AddLine(T("Crafts now: %d"):format(r.casts), 0.6, 0.8, 1)
    if r.binds then GameTooltip:AddLine(T("Binds when picked up: it stays with the bot."), 0.9, 0.5, 0.5, true) end
    GameTooltip:AddLine(T("Click: put it into the order."), 0.5, 1, 0.5)
    GameTooltip:Show()
end

-- host = { count() -> the order's amount, pick(entry, name) }
local function Build(right, W, H, host)
    local th, p = UI().THEME, right
    view, pf.host = right, host
    local lw = math.floor(W / 2) - 4
    local rows = math.floor((H - RLIST_TOP - RESULT_LINES * 13 - 6) / RROW_H)
    p.allBtn = K.Button(right, 40, 22, "All", th.gold, "Recipes of every profession.", function()
        pf.skill, pf.offset = 0, 0
        Refresh()
    end)
    p.allBtn.isSegment = true
    p.allBtn:SetPoint("TOPLEFT", right, "TOPLEFT", 0, 0)
    p.profBtns = {}
    for i = 1, MAX_PROFS do
        local b = K.Button(right, 26, 22, "", th.gold, nil, function(self)
            if self.skill then pf.skill, pf.offset = self.skill, 0; Refresh() end
        end)
        b.isSegment = true
        b:SetPoint("TOPLEFT", right, "TOPLEFT", 42 + (i - 1) * 27, 0)
        b.pic = b:CreateTexture(nil, "OVERLAY")
        b.pic:SetSize(18, 18)
        b.pic:SetPoint("CENTER")
        b.tipFn = function(self)
            if self.prof then
                UI().ShowTip(self, SkillName(self.prof.skill), T("Skill %d / %d"):format(self.prof.value, self.prof.max), th.gold)
            end
        end
        p.profBtns[i] = b
    end
    local search = K.Box(right, th.bg)
    search:SetPoint("TOPLEFT", right, "TOPLEFT", 42 + MAX_PROFS * 27 + 4, 0)
    search:SetSize(W - 42 - MAX_PROFS * 27 - 4 - 114, 22)
    local eb = CreateFrame("EditBox", nil, search)
    eb:SetPoint("TOPLEFT", 6, 0)
    eb:SetPoint("BOTTOMRIGHT", -6, 0)
    eb:SetFontObject("ChatFontNormal")
    eb:SetAutoFocus(false)
    eb:SetMaxLetters(30)
    local ph = K.Static(UI().NewText(search, 10, th.muted), "Search recipe")
    ph:SetPoint("LEFT", search, "LEFT", 7, 0)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    eb:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    eb:SetScript("OnEditFocusGained", function() UI().SetTex(search.bd, th.gold) end)
    eb:SetScript("OnEditFocusLost", function() UI().SetTex(search.bd, th.border) end)
    eb:SetScript("OnTextChanged", function(self)
        pf.search = strtrim(self:GetText() or "")
        ph:SetShown(self:GetText() == "")
        pf.offset = 0
        Refresh()
    end)
    p.craftBtn = K.Button(right, 110, 22, "Craftable now", UI().GREEN, "Only the recipes the bot can craft now with what it carries.", function()
        pf.craftable, pf.offset = not pf.craftable, 0
        Refresh()
    end)
    p.craftBtn.isSegment = true
    p.craftBtn:SetPoint("LEFT", search, "RIGHT", 4, 0)
    p.recCount = UI().NewText(right, 9, th.muted)
    p.recCount:SetPoint("BOTTOMRIGHT", right, "BOTTOMRIGHT", 0, 0)

    -- the recipes
    local list = CreateFrame("Frame", nil, right)
    list:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -RLIST_TOP)
    list:SetSize(lw, rows * RROW_H)
    list:EnableMouseWheel(true)
    list:SetScript("OnMouseWheel", function(_, delta)
        pf.offset = math.max(0, pf.offset - delta)
        Refresh()
    end)
    p.recRows = {}
    for i = 1, rows do
        local r = CreateFrame("Button", nil, list)
        r:SetSize(lw, RROW_H - 2)
        r:SetPoint("TOPLEFT", list, "TOPLEFT", 0, -(i - 1) * RROW_H)
        r.bg = UI().Tex(r, "BACKGROUND", th.btn)
        r.bg:SetAllPoints()
        r.bg:SetAlpha(0)
        r.icon = r:CreateTexture(nil, "ARTWORK")
        r.icon:SetSize(18, 18)
        r.icon:SetPoint("LEFT", r, "LEFT", 3, 0)
        r.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        r.name = UI().NewText(r, 10, th.text)
        r.name:SetPoint("LEFT", r.icon, "RIGHT", 7, 0)
        r.name:SetWidth(lw - 82)
        r.name:SetJustifyH("LEFT")
        r.name:SetWordWrap(false)
        r.casts = UI().NewText(r, 10, th.ok)
        r.casts:SetPoint("RIGHT", r, "RIGHT", -6, 0)
        r:SetScript("OnClick", function(self)
            if not self.recipe then return end
            if IsModifiedClick and IsModifiedClick("CHATLINK") then
                local _, link = GetItemInfo(self.recipe.item)
                if link then K.InsertLink(link) return end
            end
            pf.pick, pf.lines, pf.lineOffset = self.recipe.spell, {}, 0
            Refresh()
            pf.host.pick(self.recipe.item, ItemName(self.recipe.item))
        end)
        r:SetScript("OnEnter", function(self) if self.recipe and self.recipe.spell ~= pf.pick then self.bg:SetAlpha(0.5) end; RecipeTip(self) end)
        r:SetScript("OnLeave", function(self)
            self.bg:SetAlpha(self.recipe and self.recipe.spell == pf.pick and 1 or 0)
            if GameTooltip then GameTooltip:Hide() end
        end)
        p.recRows[i] = r
    end
    p.recNote = UI().NewText(list, 10, th.muted)
    p.recNote:SetPoint("TOPLEFT", list, "TOPLEFT", 0, -4)
    p.recNote:SetWidth(lw)
    p.recNote:SetJustifyH("LEFT")

    -- the picked recipe: name, reagents (a click: who has it), tools
    local box = K.Box(right, th.header)
    box:SetPoint("TOPLEFT", list, "TOPRIGHT", 8, 0)
    box:SetSize(W - lw - 8, rows * RROW_H - 2)
    local bw = W - lw - 8
    p.box = box
    p.recName = UI().NewText(box, 11, th.text)
    p.recName:SetPoint("TOPLEFT", box, "TOPLEFT", 8, -6)
    p.recName:SetWidth(bw - 16)
    p.recName:SetJustifyH("LEFT")
    p.recName:SetWordWrap(false)
    p.mats = {}
    for i = 1, 8 do
        local m = CreateFrame("Button", nil, box)
        m:SetSize(bw - 16, 17)
        m:SetPoint("TOPLEFT", box, "TOPLEFT", 8, -24 - (i - 1) * 17)
        m.icon = m:CreateTexture(nil, "ARTWORK")
        m.icon:SetSize(15, 15)
        m.icon:SetPoint("LEFT")
        m.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        m.text = UI().NewText(m, 9, th.text)
        m.text:SetPoint("LEFT", m.icon, "RIGHT", 5, 0)
        m.text:SetWidth(bw - 38)
        m.text:SetJustifyH("LEFT")
        m.text:SetWordWrap(false)
        m:SetScript("OnClick", function(self)
            local g = self.mat
            if g then FindMat(g.item, math.max(1, g.per * Count() - g.carried)) end
        end)
        m:SetScript("OnEnter", function(self)
            if not self.mat then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            local ok = pcall(GameTooltip.SetHyperlink, GameTooltip, "item:" .. self.mat.item)
            if not ok then GameTooltip:SetText(ItemName(self.mat.item)) end
            GameTooltip:AddLine(T("Click: who of your bots has it."), 0.5, 1, 0.5)
            GameTooltip:Show()
        end)
        m:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
        p.mats[i] = m
    end
    p.tools = UI().NewText(box, 9, th.muted)
    p.tools:SetPoint("BOTTOMLEFT", box, "BOTTOMLEFT", 8, 36)
    p.tools:SetWidth(bw - 16)
    p.tools:SetJustifyH("LEFT")

    -- the answer lines: plan, who has it, the last answer
    local res = CreateFrame("Frame", nil, right)
    res:SetPoint("BOTTOMLEFT", right, "BOTTOMLEFT", 0, 0)
    res:SetSize(W, RESULT_LINES * 13)
    res:EnableMouseWheel(true)
    res:SetScript("OnMouseWheel", function(_, delta)
        pf.lineOffset = math.max(0, math.min(math.max(0, #pf.lines - RESULT_LINES), pf.lineOffset - delta))
        Refresh()
    end)
    p.lines = {}
    for i = 1, RESULT_LINES do
        local fs = UI().NewText(res, 9, th.text)
        fs:SetPoint("TOPLEFT", res, "TOPLEFT", 0, -(i - 1) * 13)
        fs:SetWidth(W)
        fs:SetJustifyH("LEFT")
        fs:SetWordWrap(false)
        p.lines[i] = fs
    end
    p.more = UI().NewText(res, 8, th.muted)
    p.more:SetPoint("TOPRIGHT", res, "TOPRIGHT", 0, 0)

    -- plan and craft, for the amount of the new order
    local hw = math.floor((bw - 20) / 2)
    p.planBtn = K.IconButton(box, hw, 24, "Plan", th.gold, I .. "INV_Misc_Note_01",
        "What the bot needs for this amount, what it has, and who of your bots would hand over the rest. Changes nothing.", Plan)
    p.planBtn:SetPoint("BOTTOMLEFT", box, "BOTTOMLEFT", 8, 8)
    p.orderBtn = K.IconButton(box, hw, 24, "Craft", UI().GREEN, I .. "Trade_BlackSmithing",
        "The bot crafts this amount (as the whispered \"craft\" order) and sends it to you by mail, or opens a trade.", Craft)
    p.orderBtn:SetPoint("LEFT", p.planBtn, "RIGHT", 4, 0)
end

---------------------------------------------------------------------------------------------------- refresh
function Refresh()
    local p = view
    if not (p and p:IsShown()) then return end
    local th = UI().THEME

    local b = Picked()
    p.allBtn.active = pf.skill == 0
    UI().Paint(p.allBtn)
    for i, btn in ipairs(p.profBtns) do
        local pr = b and b.profs[i]
        btn.prof, btn.skill = pr, pr and pr.skill
        if pr then
            K.SetIconTex(btn.pic, SkillIcon(pr.skill))
            btn.active = pf.skill == pr.skill
            UI().Paint(btn)
            btn:Show()
        else
            btn:Hide()
        end
    end
    p.craftBtn.active = pf.craftable
    UI().Paint(p.craftBtn)

    local list = Recipes()
    local max = math.max(0, #list - #p.recRows)
    if pf.offset > max then pf.offset = max end
    for i, r in ipairs(p.recRows) do
        local rec = list[i + pf.offset]
        r.recipe = rec
        if rec then
            K.SetIconTex(r.icon, K.ItemIcon(rec.item))
            local c = COLOR[rec.color] or th.text
            r.name:SetText(ItemName(rec.item) .. (rec.yield > 1 and (" x" .. rec.yield) or ""))
            r.name:SetTextColor(c[1], c[2], c[3])
            r.casts:SetText(rec.casts > 0 and T("%d now"):format(rec.casts) or "-")
            local cc = rec.casts > 0 and th.ok or th.muted
            r.casts:SetTextColor(cc[1], cc[2], cc[3])
            r.bg:SetAlpha(rec.spell == pf.pick and 1 or 0)
            r:Show()
        else
            r:Hide()
        end
    end
    local note
    if not pf.sel then note = T("Pick a bot on the left first.")
    elseif not (pf.rec and pf.rec.bot == pf.sel) then
        note = pf.recFail and (pf.recFail ~= "timeout" and R.AnswerText(pf.recFail) or T("No answer from the server (%s)."):format(pf.recFail))
            or T("Asking the server...")
    elseif #pf.rec.recipes == 0 then note = T("The bot knows no recipe.")
    elseif #list == 0 then note = T("No recipe matches.")
    end
    p.recNote:SetText(note or "")
    p.recNote:SetShown(note ~= nil)
    p.recCount:SetText(#list > #p.recRows and ((pf.offset + 1) .. "-" .. math.min(#list, pf.offset + #p.recRows) .. " / " .. #list) or tostring(#list))

    -- the picked recipe
    local r = PickedRecipe()
    if r then
        local qc = K.QualityColor(ItemQuality(r.item)) or th.text
        p.recName:SetText(K.Hex(qc) .. ItemName(r.item) .. "|r" .. (r.yield > 1 and ("  " .. T("makes %d"):format(r.yield)) or "")
            .. "   " .. T("Crafts now: %d"):format(r.casts))
        for i, m in ipairs(p.mats) do
            local g = r.reagents[i]
            m.mat = g
            if g then
                K.SetIconTex(m.icon, K.ItemIcon(g.item))
                local enough = g.carried >= g.per
                m.text:SetText(ItemName(g.item) .. "  " .. (enough and K.Hex(th.ok) or K.Hex(th.bad)) .. g.carried .. " / " .. g.per .. "|r")
                m:Show()
            else
                m:Hide()
            end
        end
        local tools = {}
        for _, t in ipairs(r.tools) do
            local name = t.kind == "i" and ItemName(t.id) or T("tool kind %d"):format(t.id)
            tools[#tools + 1] = (t.has and K.Hex(th.ok) or K.Hex(th.bad)) .. name .. "|r"
        end
        if r.focus > 0 then tools[#tools + 1] = T("needs a place to craft at (a forge, an anvil, a fire ...)") end
        p.tools:SetText(#tools > 0 and (T("Tools: %s"):format(table.concat(tools, ", "))) or "")
    else
        p.recName:SetText(T("Click a recipe to pick it."))
        for _, m in ipairs(p.mats) do m.mat = nil; m:Hide() end
        p.tools:SetText("")
    end

    -- answer lines
    for i, fs in ipairs(p.lines) do
        local l = pf.lines[i + pf.lineOffset]
        fs:SetText(l and l[1] or "")
        local c = l and l[2] or th.text
        fs:SetTextColor(c[1], c[2], c[3])
    end
    p.more:SetText(#pf.lines > RESULT_LINES and T("Scroll for more") or "")

    K.Enable(p.planBtn, r ~= nil)
    K.Enable(p.orderBtn, r ~= nil and b ~= nil)
end

-- item names arrive later than the list: draw again once a moment after the last one
local namesDue = false
local ev = CreateFrame("Frame")
ev:RegisterEvent("GET_ITEM_INFO_RECEIVED")
ev:SetScript("OnEvent", function()
    if namesDue or not (view and view:IsVisible()) then return end
    namesDue = true
    K.After(0.4, function() namesDue = false; Refresh() end)
end)

-- the picked bot of the page; its recipes again once a minute (what it carries changes "craftable now")
local function SetBot(id)
    local now = GetTime and GetTime() or 0
    if pf.sel ~= id then
        pf.sel, pf.rec, pf.recFail, pf.pick, pf.skill, pf.offset, pf.lines, pf.lineOffset = id, nil, nil, nil, 0, 0, {}, 0
    elseif (pf.rec or pf.recFail) and now - pf.asked < 60 then return Refresh() end
    pf.asked = now
    Refresh()
    RequestRecipes()
end

ns.Recipes = { state = pf, Build = Build, Refresh = function() Refresh() end, SetBot = SetBot, RequestList = RequestList,
               Bots = function() return pf.list and pf.list.bots or {} end }
