-- Copyright (C) 2026 Tempritscher (OxideGer)
-- Licensed under GPL-2.0. Keep this notice, mark your changes and share your source code under the same license.

-- ForeverBots Panel: Raid Inventory (ForeverBots Remote, group orders: GROUP_* in ForeverBotsPanel_Remote.lua; section key "allbots").
--
-- The bags of your own bots logged in as bots in your current party or raid (all subgroups), your other characters played as bots too
-- (Distribute Gear and Share Quest Items leave those out); never players, your own character or other players' bots. Left: the bots, all
-- of them or one. Right: what they carry (GROUP_INV_REQ), one square per item as on My Bots' Inventory page; clicks pick items for
-- "Trade" and "Mail" (to you, another player or a bot) and "Sell". Every order the server offers (GROUP_CAPS) shows first as a preview
-- of exactly what would happen (GROUP_PLAN), in place of the bags, then, after "Confirm", the run with its progress (GROUP_STATUS,
-- EVENT_PUSH group). The server checks everything again when it runs; a preview lives 60 seconds and runs once.

local ADDON, ns = ...
local K = ns.Manager and ns.Manager.Kit
if not (K and ns.Remote and ns.Manager.AddSection and ns.InventoryPage) then return end
local R = ns.Remote
local T, I = K.T, K.I

local ROW_H = 26
local SLOT_SIZE, SLOT_STEP, COLS, ROWS = 30, 32, 15, 9   -- the grid of My Bots' Inventory page, three rows more
local PLAN_TOP = 40
local FILTERS, FILTER_LABEL = {}, { nosale = "Cannot be sold" }   -- the kinds of My Bots' Inventory page and one more
for i, f in ipairs(ns.InventoryPage.FILTERS) do FILTERS[i], FILTER_LABEL[f] = f, ns.InventoryPage.FILTER_LABEL[f] end
FILTERS[#FILTERS + 1] = "nosale"
local FLAG_NOT_GREY, FLAG_SOULBOUND, FLAG_BOE, FLAG_RARE = 1, 2, 4, 8

local ACTION_LABEL = { SELL_ALL = "Sell All", SELL_ONE = "Sell", DELETE_ITEMS = "Delete", DELETE_ONE = "Delete", GEAR_SHARE = "Distribute Gear", QUEST_SHARE = "Share Quest Items",
                       GET_ITEMS = "Get Items", SUPPLY_SHARE = "Share Healing Supplies", DISENCHANT = "To the Enchanter", DISENCHANT_ALL = "Disenchant", HAND_BACK = "Your Materials" }
local STATE_LABEL = { planned = "planned", moving = "moving", working = "working", done = "done", skipped = "skipped",
                      failed = "failed", cancelled = "cancelled" }
-- why a copy is kept back or a task ended (the server's reason codes)
local REASON = {
    delete = "is deleted", nodestroy = "the game does not allow it", keep = "the bot needs it itself",
    sell = "sells", need = "your bot's quest needs it", quest = "quest item", place = "not in the bags", container = "a bag",
    trade = "in a trade", loot = "being looted", locked = "locked", noprice = "no sell price", reserved = "in another order",
    upgrade = "an upgrade for one of your bots", off = "selling is off", changed = "moved or changed", novendor = "no vendor near",
    left = "left the group", busy = "busy with another order", order = "your order goes first", room = "no room in the bags",
    bound = "soulbound", far = "too far apart", refused = "the game refused it", mismatch = "not as expected (see the log)",
    noupgrade = "no upgrade any more", own = "its own upgrade", equip = "could not put it on", logout = "you logged out",
    dead = "dead", combat = "in combat", flight = "on a flight", timeout = "took too long", vendor = "no vendor near",
    amount = "wrong amount", nothing = "nothing to do", nomail = "cannot be mailed", mails = "too many mails at once",
    postage = "the bot cannot pay the postage", yourroom = "no room in your bags", declined = "you did not accept the trade",
    noguild = "not in your guild", nobanktab = "your guild has no bank tab yet", bankright = "its guild rank may not put anything in, or the tab is full",
    novault = "no guild bank within 200 yards", bank = "into the guild bank",
    tooffline = "the receiver is offline", notaccepted = "the trade was not accepted",
}
function ns.GroupReason(code)
    code = tostring(code or "")
    local base, rest = code:match("^([^:]+):?(.*)$")
    if base == "partial" then
        local n, why = rest:match("^(%d+):(.+)$")
        return T("partly: %s"):format(ns.GroupReason(why or rest))
    end
    local key = REASON[base or code]
    return key and T(key) or code
end

local ab = { search = "", filter = "all", amount = 0, to = "", bot = nil, caps = nil, inv = nil, fail = nil, asking = false, picked = {},
             offset = 0, leftOff = 0, plan = nil, planAt = 0, planTo = nil, planFail = nil, planning = false, status = nil, statusId = 0,
             rightOff = 0, msg = nil, msgColor = nil }

local function UI() return K.UI() end
local function Frame() local w = K.Win(); return w and w.full and w.full.allbots end
local function LeftW() return K.FULL_W - K.PANE_W - 12 end

local function ItemName(entry)
    local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(entry)
    if not name and GetItemInfo then name = GetItemInfo(entry) end
    if not name and C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, entry) end
    return name or T("Item %s"):format(tostring(entry))
end
local function BotName(id) return id and id ~= 0 and R.BotName(id) or "?" end

local Refresh   -- below

local function Say(text, color) ab.msg, ab.msgColor = text, color end

local function PickedIds()
    local ids = {}
    for entry, on in pairs(ab.picked) do if on then ids[#ids + 1] = entry end end
    table.sort(ids)
    return ids
end

local function Can(action) return ab.caps and ab.caps.state == "ok" and ab.caps.actions[action] or false end
-- one bot's things only, and another receiver than you: the server must know both
local function CanSend() return Can("SEND_ITEMS") end
local function Receiver() return CanSend() and ab.to or "" end

-- Get Items: the picked items, "amount" of each (0 = all), by trade or by mail, for whom, from which bot (0 = all)
local function GetArgs(mode)
    local parts = {}
    for _, e in ipairs(PickedIds()) do parts[#parts + 1] = ab.amount > 0 and (e .. ":" .. ab.amount) or tostring(e) end
    local args = { table.concat(parts, ","), mode }
    if CanSend() then
        args[3] = ab.to ~= "" and ab.to or (UnitName("player"))
        args[4] = ab.bot or 0
    end
    return args
end

local function Request()
    R.GroupCaps(function(c)
        if c then ab.caps = c end
        Refresh()
    end)
    if ab.asking then return end
    ab.asking = true
    R.GroupInventory(function(d, why)
        ab.asking = false
        if d then ab.inv, ab.fail = d, nil else ab.fail = why end
        if ab.inv then
            -- a picked item no bot carries any more is no longer picked, a bot that left is no longer shown
            local have, here = {}, false
            for _, it in ipairs(ab.inv.items) do have[it.entry] = true end
            for entry in pairs(ab.picked) do if not have[entry] then ab.picked[entry] = nil end end
            for _, b in ipairs(ab.inv.bots) do here = here or b.bot == ab.bot end
            if not here then ab.bot = nil end
        end
        Refresh()
    end)
end

local function RequestStatus()
    if ab.statusId == 0 then return end
    R.GroupStatus(ab.statusId, function(st) if st then ab.status = st end; Refresh() end)
end

local function Preview(action, args)
    if ab.planning then return end
    ab.planning, ab.plan, ab.planFail, ab.status, ab.rightOff = true, nil, nil, nil, 0
    Say(T("Asking the server..."), UI().THEME.muted)
    Refresh()
    R.GroupPlan(action, args, function(plan, why)
        ab.planning = false
        if plan then
            ab.plan, ab.planAt = plan, (GetTime and GetTime() or 0)
            Say(nil)
        else
            ab.planFail = why
            Say(R.AnswerText(why), UI().THEME.bad)
        end
        Refresh()
    end)
end

local function Run(plan)
    R.GroupRun(plan.id, function(answer, tasks)
        if R.IsOk(answer) then
            ab.statusId, ab.plan = plan.id, nil
            ab.status = { id = plan.id, action = plan.action, job = "running", tasks = {} }
            Say(T("Started: %d orders."):format(tasks or 0), UI().THEME.ok)
            RequestStatus()
        else
            Say(R.AnswerText(answer), UI().THEME.bad)
        end
        Refresh()
    end)
end

local function Confirm()
    local plan = ab.plan
    if not plan then return end
    local count, rare = 0, false
    if plan.action == "DELETE_ITEMS" then
        for _, l in ipairs(plan.lines) do
            if l.run then
                count = count + (l.count or 0)
                rare = rare or math.floor((l.flags or 0) / FLAG_RARE) % 2 == 1
            end
        end
    end
    if not rare then return Run(plan) end   -- the preview was the question
    ns.ConfirmDelete(T("Delete %d items? This cannot be undone."):format(count), true, function() if ab.plan == plan then Run(plan) end end)
end

local function Stop()
    R.GroupCancel(ab.statusId, function(answer, stopped)
        Say(R.IsOk(answer) and T("Stopped: %d orders."):format(stopped or 0) or R.AnswerText(answer),
            R.IsOk(answer) and UI().THEME.ok or UI().THEME.bad)
        RequestStatus()
        Refresh()
    end)
end

-- progress pushes: the status again (at most once a second), and the bags when a run has ended
local lastStatusAsk = 0
R.onGroupEvent = function(e)
    local now = GetTime and GetTime() or 0
    local plan, task = (e.step or ""):match("^(%d+):([^:]+)")
    if tonumber(plan) ~= ab.statusId then return end
    if task == "end" then K.After(1.0, Request) end
    if now - lastStatusAsk >= 1 then lastStatusAsk = now; RequestStatus() end
end

---------------------------------------------------------------------------------------------------- rows
local function MakeRow(parent, w)
    local th = UI().THEME
    local r = CreateFrame("Button", nil, parent)
    r:SetSize(w, ROW_H - 2)
    r.bg = UI().Tex(r, "BACKGROUND", th.btn)
    r.bg:SetAllPoints()
    r.bg:SetAlpha(0)
    r.mark = UI().Tex(r, "ARTWORK", th.gold)
    r.mark:SetPoint("TOPLEFT")
    r.mark:SetPoint("BOTTOMLEFT")
    r.mark:SetWidth(3)
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(20, 20)
    r.icon:SetPoint("LEFT", r, "LEFT", 7, 0)
    r.name = UI().NewText(r, 10, th.text)
    r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 6, 2)
    r.name:SetWidth(w - 110)
    r.name:SetJustifyH("LEFT")
    r.name:SetWordWrap(false)
    r.sub = UI().NewText(r, 8, th.muted)
    r.sub:SetPoint("BOTTOMLEFT", r.icon, "BOTTOMRIGHT", 6, -2)
    r.sub:SetWidth(w - 110)
    r.sub:SetJustifyH("LEFT")
    r.sub:SetWordWrap(false)
    r.right = UI().NewText(r, 10, th.gold)
    r.right:SetPoint("RIGHT", r, "RIGHT", -6, 0)
    r.right:SetWidth(96)
    r.right:SetJustifyH("RIGHT")
    r.right:SetWordWrap(false)
    r:SetScript("OnEnter", function(self)
        self.bg:SetAlpha(0.5)
        if self.tip then UI().ShowTip(self, self.tip[1], self.tip[2], th.gold) end
    end)
    r:SetScript("OnLeave", function(self)
        self.bg:SetAlpha(self.on and 1 or 0)
        if GameTooltip then GameTooltip:Hide() end
    end)
    return r
end

local function SetRow(r, entry, quality, name, sub, right, on, tip)
    local qc = K.QualityColor(quality) or UI().THEME.text
    r.icon:SetTexture(entry and K.ItemIcon(entry) or nil)
    r.name:SetText(name or "")
    r.name:SetTextColor(qc[1], qc[2], qc[3])
    r.sub:SetText(sub or "")
    r.right:SetText(right or "")
    r.on, r.tip = on, tip
    r.bg:SetAlpha(on and 1 or 0)
    r.mark:SetShown(on and true or false)
    r:Show()
end

---------------------------------------------------------------------------------------------------- the items
local function InFilter(it)
    if ab.filter == "all" then return true end
    if ab.filter == "nosale" then return it.sellable == 0 and (it.reasons.noprice or it.reasons.quest) and true or false end
    return ns.InventoryPage.FilterOf(it.entry) == ab.filter
end
-- What the grid shows: one square per item, of all bots or of the one picked on the left ("have": how many of it that is).
local function ItemsView()
    local list, want = {}, ab.search:lower()
    for _, it in ipairs(ab.inv and ab.inv.items or {}) do
        local have = it.total
        if ab.bot then
            have = 0
            for _, h in ipairs(it.perBot) do if h.bot == ab.bot then have = have + h.count end end
        end
        if have > 0 and InFilter(it)
            and (want == "" or ItemName(it.entry):lower():find(want, 1, true)) then
            list[#list + 1] = { it = it, have = have, name = ItemName(it.entry) }
        end
    end
    table.sort(list, function(a, b)
        if (a.it.quality or 0) ~= (b.it.quality or 0) then return (a.it.quality or 0) > (b.it.quality or 0) end
        if a.name ~= b.name then return a.name < b.name end
        return a.it.entry < b.it.entry
    end)
    return list
end

local function Unpick(entry)
    ab.picked[entry] = nil
    Refresh()
end
local function ClickCell(cell, button)
    if not cell then return end
    local entry = cell.it.entry
    if button == "RightButton" then return Unpick(entry) end
    if K.LinkToChat({ entry = entry }) then return end
    if ab.picked[entry] then return Unpick(entry) end
    if #PickedIds() < (ab.caps and ab.caps.maxIds or R.GROUP_MAX_IDS) then
        ab.picked[entry] = true
        Say(nil)
    else Say(R.AnswerText("toomany"), UI().THEME.bad) end
    Refresh()
end

local function Tooltip(btn)
    local cell = btn.cell
    if not cell then return end
    local it = cell.it
    GameTooltip:SetOwner(btn, "ANCHOR_RIGHT")
    if not pcall(GameTooltip.SetHyperlink, GameTooltip, K.ItemString(it.entry)) then GameTooltip:SetText(cell.name) end
    local who = {}
    for _, h in ipairs(it.perBot) do who[#who + 1] = BotName(h.bot) .. " x" .. h.count end
    GameTooltip:AddLine(T("Carried by: %s"):format(table.concat(who, ", ")), 0.6, 0.8, 1, true)
    local free = {}
    if Can("GET_ITEMS") then free[#free + 1] = T("%d for you"):format(it.givable or 0) end
    if Can("SELL_ALL") then free[#free + 1] = T("%d free to sell"):format(it.sellable) end
    if #free > 0 then GameTooltip:AddLine(table.concat(free, "  ·  "), 0.6, 0.8, 1, true) end
    local reasons = {}
    for code in pairs(it.reasons) do reasons[#reasons + 1] = ns.GroupReason(code) end
    table.sort(reasons)
    if #reasons > 0 then GameTooltip:AddLine(T("Kept back: %s"):format(table.concat(reasons, ", ")), 0.9, 0.7, 0.5, true) end
    GameTooltip:AddLine(T("Click: pick or unpick. Right-click: unpick. Shift-click: link in chat."), 0.5, 1, 0.5, true)
    GameTooltip:Show()
end

-- who may get the items: you, the players and the bots of your group
local function ReceiverMenu(owner, eb)
    if not (MenuUtil and MenuUtil.CreateContextMenu) then return end
    MenuUtil.CreateContextMenu(owner, function(_, root)
        root:CreateTitle(T("Give to"))
        root:CreateButton(T("Me"), function() eb:SetText("") end)
        local raid = IsInRaid and IsInRaid()
        for i = 1, raid and 40 or 4 do
            local unit = (raid and "raid" or "party") .. i
            if UnitExists(unit) and not UnitIsUnit(unit, "player") then
                local name = UnitName(unit)
                if name then root:CreateButton(name, function() eb:SetText(name) end) end
            end
        end
    end)
end

---------------------------------------------------------------------------------------------------- build
local function Input(parent, w, letters, hint, onText)
    local th = UI().THEME
    local box = K.Box(parent, th.bg)
    box:SetSize(w, 22)
    local eb = CreateFrame("EditBox", nil, box)
    eb:SetPoint("TOPLEFT", 6, 0)
    eb:SetPoint("BOTTOMRIGHT", -6, 0)
    eb:SetFontObject("ChatFontNormal")
    eb:SetAutoFocus(false)
    eb:SetMaxLetters(letters)
    local ph = K.Static(UI().NewText(box, 10, th.muted), hint)
    ph:SetPoint("LEFT", box, "LEFT", 7, 0)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    eb:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    eb:SetScript("OnEditFocusGained", function() UI().SetTex(box.bd, th.gold) end)
    eb:SetScript("OnEditFocusLost", function() UI().SetTex(box.bd, th.border) end)
    eb:SetScript("OnTextChanged", function(self)
        ph:SetShown(self:GetText() == "")
        onText(strtrim(self:GetText() or ""))
        Refresh()
    end)
    box.eb = eb
    return box
end
local function BoxTip(box, title, text)
    box.eb:SetScript("OnEnter", function(self) UI().ShowTip(self, T(title), T(text), UI().THEME.gold) end)
    box.eb:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
end

local function BuildLeft(p)
    local th, lw = UI().THEME, LeftW()
    local left = CreateFrame("Frame", nil, p)
    left:SetPoint("TOPLEFT", p, "TOPLEFT", 0, 0)
    left:SetSize(lw, K.FULL_H)
    p.left = left
    K.Section(left, 0, "RAID BOTS", th.gold)
    p.bots = {}
    for i = 1, math.floor((K.FULL_H - 20 - 78) / ROW_H) do
        local r = MakeRow(left, lw)
        r.name:SetWidth(lw - 40)
        r.sub:SetWidth(lw - 40)
        r.right:Hide()
        r:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -20 - (i - 1) * ROW_H)
        r:SetScript("OnClick", function(self)
            if ab.bot == self.bot then return end
            ab.bot, ab.picked, ab.offset = self.bot, {}, 0
            Refresh()
        end)
        p.bots[i] = r
    end
    left:EnableMouseWheel(true)
    left:SetScript("OnMouseWheel", function(_, d) ab.leftOff = math.max(0, ab.leftOff - d); Refresh() end)
    local s = K.Section(left, -(K.FULL_H - 72), "FOR ALL BOTS", th.gold)
    p.allHead = s
    local function Order(i, key, color, icon, tip, fn)
        local b = K.IconButton(left, lw, 22, key, color, I .. icon, tip, fn)
        b:SetPoint("BOTTOMLEFT", left, "BOTTOMLEFT", 0, (2 - i) * 25)
        return b
    end
    p.gear = Order(1, "Distribute Gear", UI().GREEN, "INV_Chest_Chain_04",
        "A preview: spare gear in your bots' bags goes to the worst equipped bot that can really use it, one piece after the other.",
        function() Preview("GEAR_SHARE", {}) end)
    p.quest = Order(2, "Share Quest Items", UI().TEAL, "INV_Misc_Note_02",
        "A preview: quest items one bot has beyond its own quests go to bots that still need them.",
        function() Preview("QUEST_SHARE", {}) end)
end

-- the bags: as My Bots' Inventory page, one square per item of all bots
local function BuildItems(p, pane)
    local th, W = UI().THEME, K.PANE_W
    p.search = Input(pane, 210, 30, "Search item", function(text) ab.search = text; ab.offset = 0 end)
    p.search:SetPoint("TOPLEFT", pane, "TOPLEFT", 0, 0)
    p.filterBtn = K.Button(pane, W - 210 - 4, 22, FILTER_LABEL.all, th.gold, "Which items the grid shows. Click: the next kind.", function()
        local i = 1
        for k, f in ipairs(FILTERS) do if f == ab.filter then i = k end end
        ab.filter = FILTERS[i % #FILTERS + 1]
        ab.offset = 0
        K.SetLabel(p.filterBtn, FILTER_LABEL[ab.filter])
        Refresh()
    end)
    p.filterBtn:SetPoint("LEFT", p.search, "RIGHT", 4, 0)

    local tw = math.floor((W - 12) / 3)
    p.tBots = K.Tile(pane, tw, "Bots", th.gold, I .. "INV_Misc_GroupNeedMore")
    p.tBots:SetPoint("TOPLEFT", pane, "TOPLEFT", 0, -28)
    p.tFree = K.Tile(pane, tw, "Free slots", UI().TEAL, I .. "INV_Misc_Bag_08")
    p.tFree:SetPoint("TOPLEFT", p.tBots, "TOPRIGHT", 6, 0)
    p.tItems = K.Tile(pane, W - 2 * (tw + 6), "Different items", UI().VIOLET, I .. "INV_Misc_Spyglass_02")
    p.tItems:SetPoint("TOPLEFT", p.tFree, "TOPRIGHT", 6, 0)

    local area = CreateFrame("Frame", nil, pane)
    area:SetPoint("TOPLEFT", pane, "TOPLEFT", 0, -68)
    area:SetSize(COLS * SLOT_STEP, ROWS * SLOT_STEP)
    area:EnableMouseWheel(true)
    area:SetScript("OnMouseWheel", function(_, delta) ab.offset = math.max(0, ab.offset - delta); Refresh() end)
    p.cells = {}
    for i = 1, COLS * ROWS do
        local b = K.Slot(area, SLOT_SIZE)
        b:SetPoint("TOPLEFT", area, "TOPLEFT", ((i - 1) % COLS) * SLOT_STEP, -math.floor((i - 1) / COLS) * SLOT_STEP)
        b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        b.pick = UI().Tex(b, "OVERLAY", th.gold, 0.35)
        b.pick:SetPoint("TOPLEFT", 2, -2)
        b.pick:SetPoint("BOTTOMRIGHT", -2, 2)
        b.pick:Hide()
        b:SetScript("OnEnter", function(self) self.hl:Show(); Tooltip(self) end)
        b:SetScript("OnLeave", function(self) self.hl:Hide(); GameTooltip:Hide() end)
        b:SetScript("OnClick", function(self, button) ClickCell(self.cell, button) end)
        p.cells[i] = b
    end
    p.note = UI().NewText(pane, 10, th.muted)
    p.note:SetPoint("TOPLEFT", area, "TOPLEFT", 0, -4)
    p.note:SetWidth(W)
    p.note:SetJustifyH("LEFT")
    p.scroll = UI().NewText(pane, 9, th.muted)
    p.scroll:SetPoint("TOPRIGHT", area, "BOTTOMRIGHT", -2, -2)

    p.selLine = UI().NewText(pane, 10, th.text)
    p.selLine:SetPoint("BOTTOMLEFT", pane, "BOTTOMLEFT", 0, 78)
    p.selLine:SetWidth(W - 90)
    p.selLine:SetJustifyH("LEFT")
    p.selLine:SetWordWrap(false)
    p.del = K.IconButton(pane, 88, 20, "Delete", th.bad, I .. "INV_Misc_Bone_HumanSkull_01",
        "A preview of deleting the picked items for good, also what no vendor buys. \"Amount\" counts here too. What a quest of a bot needs stays.", function()
            local ids = PickedIds()
            if #ids == 0 then return end
            local parts = {}
            for _, e in ipairs(ids) do parts[#parts + 1] = ab.amount > 0 and (e .. ":" .. ab.amount) or tostring(e) end
            Preview("DELETE_ITEMS", { table.concat(parts, ","), CanSend() and ab.bot or nil })
        end)
    p.del:SetPoint("BOTTOMRIGHT", pane, "BOTTOMRIGHT", 0, 74)
    p.msgLine = UI().NewText(pane, 9, th.muted)
    p.msgLine:SetPoint("BOTTOMLEFT", pane, "BOTTOMLEFT", 0, 63)
    p.msgLine:SetWidth(W)
    p.msgLine:SetJustifyH("LEFT")
    p.msgLine:SetWordWrap(false)

    p.to = Input(pane, W - 90 - 90 - 8, 48, "To: me, or a player's name", function(text) ab.to = text end)
    p.to:SetPoint("BOTTOMLEFT", pane, "BOTTOMLEFT", 0, 34)
    BoxTip(p.to, "Give to", "Who gets the items: you (empty), another player or one of your bots.")
    p.choose = K.Button(pane, 90, 22, "Choose", th.gold, "Who gets the items: you (empty), another player or one of your bots.",
        function(self) ReceiverMenu(self or p.choose, p.to.eb) end)
    p.choose:SetPoint("LEFT", p.to, "RIGHT", 4, 0)
    p.amount = Input(pane, 90, 5, "Amount", function(text) ab.amount = math.floor(tonumber(text) or 0) end)
    p.amount:SetPoint("BOTTOMRIGHT", pane, "BOTTOMRIGHT", 0, 34)
    p.amount.eb:SetNumeric(true)
    BoxTip(p.amount, "Amount", "How many of each picked item change hands. Empty: all of them.")

    local bw = math.floor((W - 4 * 4) / 5)
    p.give = K.IconButton(pane, bw, 28, "Trade", UI().GREEN, I .. "INV_Misc_Bag_08",
        "A preview: the bots go to the receiver one after the other and open a trade. The receiver must be in your group or near you.",
        function() if #PickedIds() > 0 then ab.planTo = Receiver(); Preview("GET_ITEMS", GetArgs("trade")) end end)
    p.mail = K.IconButton(pane, bw, 28, "Mail", UI().TEAL, I .. "INV_Letter_15",
        "A preview: the bots mail the picked items to the receiver from where they stand. Each stack costs the bot 30 copper.",
        function() if #PickedIds() > 0 then ab.planTo = Receiver(); Preview("GET_ITEMS", GetArgs("mail")) end end)
    p.bank = K.IconButton(pane, bw, 28, "Guild Bank", UI().GOLD or th.gold, I .. "INV_Misc_Coin_01",
        "A preview: the bots of your guild put the picked items into the guild bank. A vault must be within 200 yards of them, and their rank must be allowed to put things in.",
        function() if #PickedIds() > 0 then ab.planTo = T("Guild Bank"); Preview("GET_ITEMS", GetArgs("bank")) end end)
    p.sellAll = K.IconButton(pane, bw, 28, "Sell", UI().AMBER, I .. "INV_Misc_Coin_02",
        "A preview of selling every free copy of the picked items. Nothing is sold without your OK.", function()
            local ids = PickedIds()
            if #ids == 0 then return end
            local parts = {}
            for _, e in ipairs(ids) do parts[#parts + 1] = tostring(e) end
            Preview("SELL_ALL", { table.concat(parts, ","), CanSend() and ab.bot or nil })
        end)
    p.clearBtn = K.IconButton(pane, W - 4 * (bw + 4), 28, "Deselect", UI().GREY, I .. "Spell_ChargeNegative", "Unpicks everything.", function()
        ab.picked = {}
        Refresh()
    end)
    for i, b in ipairs({ p.give, p.mail, p.bank, p.sellAll, p.clearBtn }) do b:SetPoint("BOTTOMLEFT", pane, "BOTTOMLEFT", (i - 1) * (bw + 4), 0) end
end

-- the preview of an order and its progress, in place of the bags
local function BuildPlan(p, pane)
    local th, W = UI().THEME, K.PANE_W
    p.head = UI().NewText(pane, 10, th.text)
    p.head:SetPoint("TOPLEFT", pane, "TOPLEFT", 0, -4)
    p.head:SetWidth(W)
    p.head:SetJustifyH("LEFT")
    p.head:SetWordWrap(false)
    p.warn = UI().NewText(pane, 9, UI().AMBER)
    p.warn:SetPoint("TOPLEFT", p.head, "BOTTOMLEFT", 0, -3)
    p.warn:SetWidth(W)
    p.warn:SetJustifyH("LEFT")
    p.warn:SetWordWrap(false)
    pane:EnableMouseWheel(true)
    pane:SetScript("OnMouseWheel", function(_, delta) ab.rightOff = math.max(0, ab.rightOff - delta); Refresh() end)
    p.lines = {}
    for i = 1, math.floor((K.FULL_H - PLAN_TOP - 52) / ROW_H) do
        local r = MakeRow(pane, W)
        r:SetPoint("TOPLEFT", pane, "TOPLEFT", 0, -PLAN_TOP - (i - 1) * ROW_H)
        p.lines[i] = r
    end
    p.msg = UI().NewText(pane, 9, th.muted)
    p.msg:SetPoint("BOTTOMLEFT", pane, "BOTTOMLEFT", 0, 34)
    p.msg:SetWidth(W)
    p.msg:SetJustifyH("LEFT")
    p.msg:SetWordWrap(false)
    local cw = math.floor((W - 4) / 2)
    p.confirm = K.IconButton(pane, cw, 28, "Confirm", UI().GREEN, I .. "Spell_ChargePositive",
        "Runs exactly this preview. The server checks every line again first.", Confirm)
    p.confirm:SetPoint("BOTTOMLEFT", pane, "BOTTOMLEFT", 0, 0)
    p.stop = K.IconButton(pane, cw, 28, "Stop", UI().AMBER, I .. "Spell_Holy_Silence",
        "Stops the running orders. What is done stays done; the rest of the items stay where they are.", Stop)
    p.stop:SetPoint("BOTTOMLEFT", pane, "BOTTOMLEFT", 0, 0)
    local function Leave()
        ab.plan, ab.planFail, ab.status, ab.rightOff = nil, nil, nil, 0
        Say(nil)
        Refresh()
    end
    p.discard = K.IconButton(pane, W - cw - 4, 28, "Discard", UI().GREY, I .. "Spell_ChargeNegative", "Drops the preview; nothing happens.", Leave)
    p.discard:SetPoint("BOTTOMRIGHT", pane, "BOTTOMRIGHT", 0, 0)
    p.back = K.IconButton(pane, W - cw - 4, 28, "Back to Items", UI().GREY, I .. "INV_Misc_Bag_10_Blue",
        "Shows the items again. Orders that still run go on.", Leave)
    p.back:SetPoint("BOTTOMRIGHT", pane, "BOTTOMRIGHT", 0, 0)
end

local function Build(p)
    BuildLeft(p)
    local line = UI().Tex(p, "ARTWORK", UI().THEME.border)
    line:SetWidth(1)
    line:SetPoint("TOPLEFT", p.left, "TOPRIGHT", 5, 0)
    line:SetPoint("BOTTOMLEFT", p.left, "BOTTOMRIGHT", 5, 0)
    local function Pane()
        local f = CreateFrame("Frame", nil, p)
        f:SetPoint("TOPLEFT", p.left, "TOPRIGHT", 12, 0)
        f:SetSize(K.PANE_W, K.FULL_H)
        return f
    end
    p.itemsPane, p.planPane = Pane(), Pane()
    BuildItems(p, p.itemsPane)
    BuildPlan(p, p.planPane)
    p.planPane:Hide()
end

---------------------------------------------------------------------------------------------------- refresh
local function PlanLineRow(l, action)
    local name = ItemName(l.entry)
    local who = BotName(l.bot)
    if action == "GET_ITEMS" then who = l.run and (who .. " -> " .. ((ab.planTo or "") ~= "" and ab.planTo or T("Me"))) or who
    elseif l.target and l.target ~= 0 then who = who .. " -> " .. BotName(l.target) end
    local sub, right = who, ""
    if not l.run then
        sub = who .. "  ·  " .. ns.GroupReason(l.reason)
    elseif action == "SELL_ALL" or action == "SELL_ONE" then
        right = K.Money(l.value or 0)
    elseif action == "GEAR_SHARE" then
        local before, after = (l.variant or ""):match(">?:?(%d+%.?%d*)>(%d+%.?%d*)$")
        if before then sub = who .. "  ·  " .. T("average item level %s -> %s"):format(before, after) end
        right = "+" .. tostring(l.value or 0)
    end
    local warn = {}
    if (l.flags or 0) % 2 == 1 then warn[#warn + 1] = T("better than grey") end
    if math.floor((l.flags or 0) / FLAG_SOULBOUND) % 2 == 1 then warn[#warn + 1] = T("soulbound") end
    if math.floor((l.flags or 0) / FLAG_BOE) % 2 == 1 then warn[#warn + 1] = T("binds when equipped") end
    if #warn > 0 and l.run then sub = sub .. "  ·  " .. table.concat(warn, ", ") end
    return name .. ((l.count or 0) > 1 and (" x" .. l.count) or ""), sub, right
end

local function RefreshLeft(p)
    local th = UI().THEME
    local bots = ab.inv and ab.inv.bots or {}
    ab.leftOff = math.min(ab.leftOff, math.max(0, #bots + 1 - #p.bots))
    for i, r in ipairs(p.bots) do
        local n = i + ab.leftOff - 1   -- 0: all of them
        local b = bots[n]
        if n == 0 then
            SetRow(r, nil, nil, T("All bots"), T("%d in your group"):format(#bots), "", ab.bot == nil)
            r.bot = nil
            r.icon:SetTexture(I .. "INV_Misc_GroupNeedMore")
            r.icon:SetTexCoord(0, 1, 0, 1)
            r.icon:Show()
        elseif b then
            SetRow(r, nil, nil, b.name, T("Level %d"):format(b.level or 0) .. "  ·  " .. T("%d free slots"):format(b.free or 0), "", ab.bot == b.bot)
            r.bot = b.bot
            K.SetClassTex(r.icon, b.class)
            local c = K.ClassColor(b.class) or th.text
            r.name:SetTextColor(c[1], c[2], c[3])
        else r:Hide() end
    end
    p.gear:SetShown(Can("GEAR_SHARE") and true or false)
    p.quest:SetShown(Can("QUEST_SHARE") and true or false)
    K.Enable(p.gear, not ab.planning)
    K.Enable(p.quest, not ab.planning)
end

local function RefreshItems(p)
    local th = UI().THEME
    local bots, free = ab.inv and ab.inv.bots or {}, 0
    for _, b in ipairs(bots) do if not ab.bot or b.bot == ab.bot then free = free + (b.free or 0) end end
    local list = ItemsView()
    p.tBots.value:SetText(ab.inv and (ab.bot and BotName(ab.bot) or tostring(#bots)) or "-")
    p.tFree.value:SetText(ab.inv and tostring(free) or "-")
    p.tItems.value:SetText(ab.inv and tostring(#list) or "-")
    local maxOffset = math.max(0, math.ceil(#list / COLS) - ROWS)
    if ab.offset > maxOffset then ab.offset = maxOffset end
    for i, b in ipairs(p.cells) do
        local cell = list[i + ab.offset * COLS]
        b.cell = cell
        if cell then
            K.SetSlot(b, { entry = cell.it.entry, quality = cell.it.quality, count = cell.have })
            b.pick:SetShown(ab.picked[cell.it.entry] and true or false)
            b:Show()
        else b:Hide() end
    end
    p.scroll:SetText(maxOffset > 0 and T("Scroll for more") or "")
    local note
    if ab.caps and ab.caps.state ~= "ok" then note = R.AnswerText(ab.caps.state)
    elseif not ab.inv then note = ab.fail and R.AnswerText(ab.fail) or T("Asking the server...")
    elseif #bots == 0 then note = R.AnswerText("nogroup")
    elseif #list == 0 then note = (ab.search ~= "" or ab.filter ~= "all") and T("No item matches.") or T("Nothing here.") end
    p.note:SetText(note or "")
    p.note:SetShown(note ~= nil)

    local ids = PickedIds()
    local text
    if #ids == 1 then
        local q
        for _, it in ipairs(ab.inv and ab.inv.items or {}) do if it.entry == ids[1] then q = it.quality end end
        text = K.Hex(K.QualityColor(q) or th.text) .. ItemName(ids[1]) .. "|r"
    elseif #ids > 1 then text = T("%d items picked"):format(#ids)
    else text = T("Click items to pick them, up to %d."):format(ab.caps and ab.caps.maxIds or R.GROUP_MAX_IDS) end
    p.selLine:SetText(text)
    local get, sell, send = Can("GET_ITEMS") and true or false, Can("SELL_ALL") and true or false, CanSend() and true or false
    -- a server that does not know single bots would take the items from all of them
    local ready = #ids > 0 and not ab.planning and (ab.bot == nil or send)
    p.give:SetShown(get)
    p.mail:SetShown(get)
    p.bank:SetShown(get)   -- grey on a server without it
    K.Enable(p.bank, ready and Can("BANK_ITEMS") and true or false)
    local del = Can("DELETE_ITEMS") and true or false
    p.amount:SetShown(get or del)
    p.del:SetShown(del)
    K.Enable(p.del, ready)
    p.to:SetShown(send)
    p.choose:SetShown(send and MenuUtil ~= nil and MenuUtil.CreateContextMenu ~= nil)
    p.sellAll:SetShown(sell)
    K.Enable(p.give, ready)
    K.Enable(p.mail, ready)
    K.Enable(p.sellAll, ready)
    K.Enable(p.clearBtn, #ids > 0)
end

local function RefreshPlan(p)
    local shown, head, warn = {}, "", ""
    local plan, st = ab.plan, ab.status
    local runs = 0
    if plan then
        local now = GetTime and GetTime() or 0
        local left = math.max(0, math.floor((plan.validMs or 0) / 1000 - (now - ab.planAt)))
        local copper, nGrey, nBound, nBoe = 0, 0, 0, 0
        for _, l in ipairs(plan.lines) do
            if l.run then
                runs = runs + 1
                copper = copper + (l.value or 0)
                if (l.flags or 0) % 2 == 1 then nGrey = nGrey + 1 end
                if math.floor((l.flags or 0) / FLAG_SOULBOUND) % 2 == 1 then nBound = nBound + 1 end
                if math.floor((l.flags or 0) / FLAG_BOE) % 2 == 1 then nBoe = nBoe + 1 end
            end
            shown[#shown + 1] = { PlanLineRow(l, plan.action) }
            shown[#shown].entry, shown[#shown].run = l.entry, l.run
        end
        head = T("Preview: %s, %d lines, valid %d s"):format(T(ACTION_LABEL[plan.action] or plan.action), runs, left)
        if plan.action == "SELL_ALL" then head = head .. "  ·  " .. K.Money(copper) end
        local w = {}
        if nGrey > 0 then w[#w + 1] = T("%d better than grey"):format(nGrey) end
        if nBound > 0 then w[#w + 1] = T("%d soulbound"):format(nBound) end
        if nBoe > 0 then w[#w + 1] = T("%d bind when equipped"):format(nBoe) end
        warn = #w > 0 and (T("Check: %s"):format(table.concat(w, ", "))) or ""
        if plan.action == "DELETE_ITEMS" then warn = T("Deleted items are gone for good.") .. (warn ~= "" and "  ·  " .. warn or "") end
        if plan.action == "DISENCHANT_ALL" then warn = T("Items taken apart are gone for good.") end
    elseif st then
        local copper, done = 0, 0
        for _, t in ipairs(st.tasks or {}) do
            copper = copper + (t.copper or 0)
            if t.state == "done" then done = done + 1 end
            local who = BotName(t.bot) .. ((t.partner or 0) ~= 0 and (" -> " .. BotName(t.partner)) or "")
            local sub = who .. "  ·  " .. T(STATE_LABEL[t.state] or t.state)
            if t.reason ~= "" then sub = sub .. ": " .. ns.GroupReason(t.reason) end
            shown[#shown + 1] = { ItemName(t.entry) .. " " .. t.done .. "/" .. t.planned, sub, (t.copper or 0) > 0 and K.Money(t.copper) or "" }
            shown[#shown].entry, shown[#shown].run = t.entry, t.state == "done"
        end
        head = T("%s: %s, %d of %d done"):format(T(ACTION_LABEL[st.action] or st.action or "?"), T(st.job or "?"), done, #(st.tasks or {}))
        if copper > 0 then head = head .. "  ·  " .. K.Money(copper) end
    end
    p.head:SetText(head)
    p.warn:SetText(warn)
    ab.rightOff = math.min(ab.rightOff, math.max(0, #shown - #p.lines))
    for i, r in ipairs(p.lines) do
        local s = shown[i + ab.rightOff]
        if s then
            SetRow(r, s.entry, nil, s[1], s[2], s[3], false, nil)
            local g = s.run and 1 or 0.6
            r.name:SetTextColor(g, g, g)
        else r:Hide() end
    end
    p.confirm:SetShown(plan ~= nil)
    p.discard:SetShown(plan ~= nil)
    p.back:SetShown(plan == nil)
    p.stop:SetShown(plan == nil and st ~= nil and st.job == "running")
    K.Enable(p.confirm, runs > 0)
end

function Refresh()
    local p = Frame()
    if not p or ns.Manager.section ~= "allbots" or not p.cells then return end
    local planning = ab.plan ~= nil or ab.status ~= nil
    p.itemsPane:SetShown(not planning)
    p.planPane:SetShown(planning)
    RefreshLeft(p)
    if planning then RefreshPlan(p) else RefreshItems(p) end
    local c = ab.msgColor or UI().THEME.muted
    for _, fs in ipairs({ p.msgLine, p.msg }) do
        fs:SetText(ab.msg or "")
        fs:SetTextColor(c[1], c[2], c[3])
    end
end

ns.AllBots = { state = ab, Refresh = function() Refresh() end, Request = Request, Preview = Preview, ItemsView = ItemsView, PlanLineRow = PlanLineRow }

ns.Manager.AddSection("allbots", {
    every = 5,
    build = Build,
    refresh = function() Refresh() end,
    request = function()
        Request()
        if ab.status and ab.status.job == "running" then RequestStatus() end
    end,
}, "Raid Inventory", I .. "INV_Misc_Bag_10_Blue",
    "What all bots of your group or raid carry, in one bag: trade, mail or sell it. Also Distribute Gear and Share Quest Items.")
