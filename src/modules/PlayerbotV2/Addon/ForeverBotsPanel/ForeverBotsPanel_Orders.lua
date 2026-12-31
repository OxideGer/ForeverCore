-- Copyright (C) 2026 Tempritscher (OxideGer)
-- Licensed under GPL-2.0. Keep this notice, mark your changes and share your source code under the same license.

-- ForeverBots Panel: guild orders (ORDER_* of the server module PlayerbotV2, Session/GuildOrderDesk and Fleet/GuildOrders).
--
-- "Bring me 20 Copper Ore": a bot of your guild or your group gathers, hunts or makes the item and mails it to you. A bot of your group
-- leaves it for the order and comes back when the order is over or when it dies. Left: the bots that would take an order. Right: a new
-- order, the running ones and the log of what happened, and a bot of another guild taken into yours. "Choose Item" lists what the
-- professions make and need, and finds every item by name (ORDER_ITEMS_REQ): a click puts it into the new order. "Recipes" is what the
-- picked bot can make, with materials, plan and craft (ForeverBotsPanel_Professions.lua); your own bots are listed for it as well.

local ADDON, ns = ...
local K = ns.Manager and ns.Manager.Kit
if not (K and ns.Remote and ns.Manager.AddSection) then return end
local R = ns.Remote
local T, I = K.T, K.I
for _, m in ipairs({ "ORDER_CAPS_RESP", "ORDER_LIST_RESP", "ORDER_LOG_RESP", "ORDER_NEW_RESP", "ORDER_CANCEL_RESP", "ORDER_RECRUIT_RESP", "ORDER_ITEMS_RESP" }) do
    ns.Net.ANSWERS[m] = true
end

local ROW_H, LIST_TOP, BODY = 26, 48, 120   -- BODY: where the lists under the tabs begin
local RECRUIT = {
    nobot = "There is no bot of that name online.", noguild = "You are not in a guild. A game master makes one with: .guild create \"Name\"",
    rank = "Your guild rank may not invite.", member = "The bot is already in your guild.", faction = "The bot belongs to the other faction.",
    owned = "That bot belongs to another player.", master = "The bot is the guild master of its guild and stays there.",
    stuck = "The bot could not leave its guild.", full = "Your guild did not take the bot in.",
}
local EVENT = {
    taken = "takes the order", resumed = "goes on with the order", left = "leaves the group and sets off", spot = "tries another place",
    progress = "is making progress", died = "died and comes back", mailed = "is done and mailed it to you", failed = "gave the order up",
    cancelled = "order cancelled", called = "was called back, order over", returned = "is back in your group",
    fetch = "gets a part", buy = "buys a part from a vendor", make = "is crafting", auction = "buys a part at the auction house",
    fish = "is fishing for it", frombank = "takes a part from the guild bank", tobank = "has everything and goes to the guild bank",
    banked = "is done, it lies in the guild bank", nobank = "could not use the guild bank and mails it",
    pickup = "takes a part from the mailbox", tomail = "has everything and goes to a mailbox",
    lost = "did not get back to you", refused = "does not take the order", joined = "joined your guild",
}
local WHY = { bankoff = "the guild bank is not enabled on this realm", bankguild = "is not in your guild", bags = "had it in its bags", craft = "makes it itself", mail = "the mail failed", nobox = "could not get to a mailbox", map = "had to leave the continent",
              source = "found no more of it", stuck = "got stuck making it", time = "took too long",
              unknown = "does not know this item", bound = "soulbound", owned = "belongs to another player",
              not_guild = "only takes orders from its guild or group", in_group = "is busy with its group", busy = "already works for someone else" }
local STATE = { work = "working", mail = "mailing", tomail = "on the way to the mailbox", tobank = "on the way to the guild bank", wait = "waits: bot or you offline", back = "on its way back" }
local BAD = { died = true, failed = true, lost = true, refused = true }

local od = { caps = nil, bots = {}, orders = {}, log = {}, fail = nil, picked = nil, item = nil, itemText = "", count = 20, leftOff = 0, rightOff = 0,
             view = "orders", bank = false,
             pick = { skill = 164, rank = 1, text = "", page = 1 } }   -- skill 0 = every item by name
-- the professions a bot can get something with; 0 = the search over all items
local PICK_SKILLS = { 0, 171, 164, 185, 356, 333, 202, 129, 182, 165, 186, 393, 197 }
local RANKS = { "Apprentice", "Journeyman", "Expert", "Artisan" }   -- skill to 75, 150, 225, 300
local function RankOf(skill) return RANKS[skill <= 75 and 1 or skill <= 150 and 2 or skill <= 225 and 3 or 4] end
local GATHER = { [182] = true, [393] = true, [356] = true }
local NO_RANK = { [0] = true, [393] = true, [356] = true }   -- leather and fish have no recipe skill of their own   -- these make nothing
local Refresh

local function UI() return K.UI() end
local function N(v) return tonumber(v) end
local function Frame() local w = K.Win(); return w and w.full and w.full.orders end
local function LeftW() return K.FULL_W - K.PANE_W - 12 end
local function Say(text, color) od.msg, od.msgColor = text, color end
local function Answer(code) return RECRUIT[code or ""] and T(RECRUIT[code]) or R.AnswerText(code) end
local function ItemName(entry)
    local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(entry)
    if not name and GetItemInfo then name = GetItemInfo(entry) end
    if not name and C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, entry) end
    return name or T("Item %s"):format(tostring(entry))
end

-- An item the way a player names it: a link (shift-click), a number, or the exact name of an item this client knows.
local function ParseItem(text)
    text = strtrim(text or "")
    local id = N(text:match("item:(%d+)")) or N(text:match("^(%d+)$"))
    if not id and text ~= "" and C_Item and C_Item.GetItemInfoInstant then
        local ok, found = pcall(C_Item.GetItemInfoInstant, text)
        if ok then id = N(found) end
    end
    return id
end

---------------------------------------------------------------------------------------------------- requests
-- two columns: what the profession makes, and the materials; the gathering professions and the search fill both with one list
local function TwoLists() return od.pick.skill ~= 0 and not GATHER[od.pick.skill] end
local function ReadItems(f)
    local list = { page = N(f[2]) or 1, pages = N(f[3]) or 1, found = N(f[4]) or 0, items = {} }
    for i = 5, #f do
        if f[i] ~= "" then
            local r = R.Split(f[i])
            local flags = N(r[4]) or 0
            list.items[#list.items + 1] = { entry = N(r[1]) or 0, quality = N(r[2]) or 1, skill = N(r[3]) or 0, known = flags % 2 == 1,
                                            trainer = math.floor(flags / 2) % 2 == 1, level = N(r[5]) or 0, name = table.concat(r, ",", 6) }
        end
    end
    return list
end
-- a page of the item list: what the picked profession makes and needs, or every item by name
local function RequestItems()
    local pk = od.pick
    if not (od.caps and od.caps.items) then return end
    pk.asked = (pk.asked or 0) + 1
    local ask, page = pk.asked, pk.page
    pk.fail, pk.short = nil, pk.skill == 0 and #pk.text < 2
    if pk.short then pk.res, pk.busy = nil, false; return Refresh() end
    pk.busy = true
    local two = TwoLists()
    local kinds = two and { "made", "mat" } or { GATHER[pk.skill] and "mat" or "made" }
    local left, res = #kinds, { page = page, pages = 1 }
    for i, kind in ipairs(kinds) do
        ns.Net.Request("ORDER_ITEMS_REQ", { tostring(od.picked or 0), tostring(pk.skill), kind, tostring(page),
            tostring(two and pk.rows or 2 * pk.rows), pk.text, tostring(NO_RANK[pk.skill] and 0 or pk.rank) }, function(f, why)
            if pk.asked ~= ask then return end   -- a newer question is on its way
            if not f or f[1] ~= "ok" then
                pk.asked = ask + 1               -- the other half does not matter any more
                pk.busy, pk.res, pk.fail = false, nil, f and f[1] or why or "timeout"
                return Refresh()
            end
            local list = ReadItems(f)
            if list.page ~= page then list.items = {} end   -- this column is shorter than the other: the server sent its last page again
            res[i], res.pages = list, math.max(res.pages, list.pages)
            left = left - 1
            if left == 0 then pk.busy, pk.res = false, res; Refresh() end
        end)
    end
    Refresh()
end
local function PickSkill(skill)
    local pk = od.pick
    if pk.skill ~= skill then pk.skill, pk.page, pk.res = skill, 1, nil end
    RequestItems()
end
local function PickTurn(d)
    local pk = od.pick
    if pk.busy or not pk.res or pk.page + d < 1 or pk.page + d > pk.res.pages then return end
    pk.page = pk.page + d
    RequestItems()
end
-- a bot of the left list by its id
local function BotOf(id)
    for _, b in ipairs(od.bots) do if b.id == id then return b end end
    return nil
end
-- The left list: who takes orders (ORDER_LIST), then your other bots online. Those take no order, but make what they know (Recipes).
local function MergeBots()
    local seen, out = {}, {}
    for _, b in ipairs(od.takers or {}) do seen[b.id] = true; out[#out + 1] = b end
    for _, b in ipairs(ns.Recipes.Bots()) do
        if not seen[b.bot] then
            out[#out + 1] = { id = b.bot, name = b.name, class = b.class, level = b.level, own = true, profs = b.profs }
        end
    end
    od.bots = out
end
local function ShowRecipes()
    od.view = "recipes"
    Refresh()
    ns.Recipes.SetBot(od.picked)
end
-- a click on an item of the list: it is the item of the new order
local function PickItem(it)
    local p = Frame()
    if not (p and it) then return end
    od.chosen = { text = it.name, entry = it.entry }   -- the box shows the name; the order goes out with the number
    od.item, od.itemText = it.entry, it.name
    p.item.eb:SetText(it.name)
    p.item.eb:SetCursorPosition(0)
    Say(T(od.picked and "Set the amount and send the order." or "Pick a bot on the left first."))
    Refresh()
end
local function RequestList()
    if od.asking then return end
    od.asking = true
    R.FetchPaged("ORDER_LIST_REQ", function(page) return { tostring(page) } end, { stateAt = 1, ok = { ok = true }, pageAt = 2, after = 0 },
        function(res, why)
            od.asking, od.fail = false, not res and why or nil
            if res then
                od.takers, od.orders = {}, {}
                for _, rec in ipairs(res.recs) do
                    local f = R.Split(rec)
                    if N(f[2]) and f[3] then R.names[N(f[2])] = f[3] end
                    if f[1] == "C" then
                        local profs = {}   -- "skill:value:max;..."
                        for s, v, m in (f[8] or ""):gmatch("(%d+):(%d+):(%d+)") do
                            if s ~= "762" then profs[#profs + 1] = { skill = N(s), value = N(v), max = N(m) } end
                        end
                        od.takers[#od.takers + 1] = { id = N(f[2]), name = f[3], class = R.ClassToken(f[4]), level = N(f[5]) or 0, guild = f[6] == "1",
                                                  group = f[7] == "1", profs = profs }
                    elseif f[1] == "O" then
                        od.orders[#od.orders + 1] = { bot = N(f[2]), name = f[3], item = N(f[4]) or 0, have = N(f[5]) or 0, want = N(f[6]) or 0,
                            state = f[7], away = f[8] == "1", spot = N(f[9]) or 0, spots = N(f[10]) or 0, secs = N(f[11]) or 0,
                            zone = table.concat(f, ",", 12) }
                    end
                end
                MergeBots()
            end
            Refresh()
        end)
end
local function RequestLog(cb)
    R.FetchPaged("ORDER_LOG_REQ", function(page) return { tostring(page) } end, { stateAt = 1, ok = { ok = true }, pageAt = 2, after = 0 },
        function(res)
            if res then
                od.log = {}
                for _, rec in ipairs(res.recs) do
                    local f = R.Split(rec)
                    if f[1] == "L" then
                        if N(f[3]) and (f[4] or "") ~= "" then R.names[N(f[3])] = f[4] end
                        od.log[#od.log + 1] = { at = N(f[2]) or 0, bot = N(f[3]), name = f[4], event = f[5], item = N(f[6]) or 0, have = N(f[7]) or 0,
                                                want = N(f[8]) or 0, detail = table.concat(f, ",", 9) }
                    end
                end
            end
            Refresh()
            if cb then cb() end
        end)
end
local function Request()
    ns.Net.Request("ORDER_CAPS_REQ", {}, function(f, why)
        od.caps = f and { state = f[2], max = N(f[3]) or 100, guild = f[4] or "", invite = f[5] == "1", items = f[6] == "2", bank = f[7] == "1" } or { state = why or "timeout", max = 100, guild = "" }
        Refresh()
    end)
    RequestList()
    K.After(0.4, function() RequestLog() end)
    K.After(0.8, function()
        ns.Recipes.RequestList(function() MergeBots(); Refresh() end)
        if od.view == "recipes" and od.picked then ns.Recipes.SetBot(od.picked) end
    end)
end
local function Act(mtype, args, okText)
    local f = { R.Token() }
    for _, a in ipairs(args) do f[#f + 1] = tostring(a) end
    Say(T("Asking the server..."))
    Refresh()
    ns.Net.Request(mtype, f, function(ans, why)
        local code = ans and ans[2] or why or "timeout"
        Say(code == "ok" and T(okText) or Answer(code), code == "ok" and UI().THEME.ok or UI().THEME.bad)
        Refresh()
        K.After(1.5, function() RequestList(); K.After(0.7, function() RequestLog() end) end)
    end)
end

-- a new line of the log: the lists again, at most once in two seconds, and one line in the chat for what the player waits for
local lastAsk, TELL = 0, { left = true, died = true, mailed = true, banked = true, nobank = true, failed = true, returned = true, lost = true, refused = true }
local function EventText(event, item, have, want)
    local text = T(EVENT[event] or event)
    if item > 0 then text = text .. ": " .. ItemName(item) .. " " .. have .. "/" .. want end
    return text
end
function R.onOrderEvent(e)
    local event, item, have, want = (e.step or ""):match("^(%a+):(%d+):(%d+):(%d+)$")
    if not event then return end
    if TELL[event] and ns.Print then
        local function tell() ns.Print(R.BotName(e.bot) .. " " .. EventText(event, N(item), N(have), N(want))) end
        -- the name of a guild bot is not known yet: the log has it
        if R.BotName(e.bot):sub(1, 1) == "#" then RequestLog(tell) else tell() end
    end
    local now = GetTime and GetTime() or 0
    if Frame() and Frame():IsVisible() and now - lastAsk > 2 then
        lastAsk = now
        K.After(0.5, function() RequestList(); K.After(0.7, function() RequestLog() end) end)
    end
end

---------------------------------------------------------------------------------------------------- build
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
    r.name:SetWidth(w - 100)
    r.name:SetJustifyH("LEFT")
    r.name:SetWordWrap(false)
    r.sub = UI().NewText(r, 8, th.muted)
    r.sub:SetPoint("BOTTOMLEFT", r.icon, "BOTTOMRIGHT", 6, -2)
    r.sub:SetWidth(w - 100)
    r.sub:SetJustifyH("LEFT")
    r.sub:SetWordWrap(false)
    r.right = UI().NewText(r, 9, th.gold)
    r.right:SetPoint("RIGHT", r, "RIGHT", -5, 0)
    r.right:SetWidth(66)
    r.right:SetJustifyH("RIGHT")
    r.right:SetWordWrap(false)
    r:SetScript("OnEnter", function(self)
        self.bg:SetAlpha(0.6)
        if self.tip then UI().ShowTip(self, self.tip[1], self.tip[2], th.gold) end
    end)
    r:SetScript("OnLeave", function(self) self.bg:SetAlpha(self.on and 1 or 0); if GameTooltip then GameTooltip:Hide() end end)
    return r
end

local function Build(p)
    local th = UI().THEME
    local lw = LeftW()
    local left = CreateFrame("Frame", nil, p)
    left:SetPoint("TOPLEFT", p, "TOPLEFT", 0, 0)
    left:SetSize(lw, K.FULL_H)
    K.Section(left, 0, "BOTS FOR ORDERS", th.gold)
    p.leftNote = UI().NewText(left, 9, th.muted)
    p.leftNote:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -20)
    p.leftNote:SetWidth(lw)
    p.leftNote:SetJustifyH("LEFT")
    p.bots = {}
    local nLeft = math.floor((K.FULL_H - LIST_TOP - 62) / ROW_H)
    for i = 1, nLeft do
        local r = MakeRow(left, lw)
        r:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -LIST_TOP - (i - 1) * ROW_H)
        r:SetScript("OnClick", function(self)
            od.picked = self.bot
            if od.view == "pick" then RequestItems()   -- the list marks what this bot can make
            elseif od.view == "recipes" then ShowRecipes()
            else Refresh() end
        end)
        p.bots[i] = r
    end
    left:EnableMouseWheel(true)
    left:SetScript("OnMouseWheel", function(_, d) od.leftOff = math.max(0, od.leftOff - d); Refresh() end)
    local function Input(parent, w, letters, hint, onText)
        local box = K.Box(parent, th.bg)
        box:SetSize(w, 24)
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
        eb:SetScript("OnTextChanged", function(self) ph:SetShown(self:GetText() == ""); onText(self:GetText() or ""); Refresh() end)
        box.eb = eb
        return box
    end
    -- a bot of another guild into yours
    p.recruitName = Input(left, lw - 84, 24, "Bot of another guild", function(t) od.recruit = strtrim(t) end)
    p.recruitName:SetPoint("BOTTOMLEFT", left, "BOTTOMLEFT", 0, 20)
    p.recruit = K.Button(left, 80, 24, "Take In", UI().TEAL,
        "The bot leaves its guild and joins yours. A guild master refuses and whispers you why. /ginvite does the same.", function()
            if (od.recruit or "") ~= "" then Act("ORDER_RECRUIT", { od.recruit }, "The bot is in your guild now.") end
        end)
    p.recruit:SetPoint("LEFT", p.recruitName, "RIGHT", 4, 0)
    p.guild = UI().NewText(left, 9, th.muted)
    p.guild:SetPoint("BOTTOMLEFT", left, "BOTTOMLEFT", 2, 4)
    p.guild:SetWidth(lw)
    p.guild:SetJustifyH("LEFT")
    p.guild:SetWordWrap(false)

    local line = UI().Tex(p, "ARTWORK", th.border)
    line:SetWidth(1)
    line:SetPoint("TOPLEFT", left, "TOPRIGHT", 5, 0)
    line:SetPoint("BOTTOMLEFT", left, "BOTTOMRIGHT", 5, 0)

    local right = CreateFrame("Frame", nil, p)
    right:SetPoint("TOPLEFT", left, "TOPRIGHT", 12, 0)
    right:SetSize(K.PANE_W, K.FULL_H)
    K.Section(right, 0, "NEW ORDER", th.gold)
    p.item = Input(right, K.PANE_W - 74 - 124 - 8, 400, "Item: shift-click, drag or name", function(t)
        od.itemText = t
        if od.chosen and od.chosen.text == t then od.item = od.chosen.entry else od.chosen, od.item = nil, ParseItem(t) end
    end)
    p.item:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -20)
    p.count = Input(right, 74, 4, "Amount", function(t) od.count = math.floor(tonumber(t) or 0) end)
    p.count:SetPoint("LEFT", p.item, "RIGHT", 4, 0)
    p.count.eb:SetNumeric(true)
    p.send = K.IconButton(right, 124, 24, "Send Order", UI().GREEN, I .. "INV_Misc_Note_01",
        "The picked bot gets the item: from its bags, by gathering, hunting or making it. It mails it to you. A bot of your group leaves the group for it and comes back when it is done or dies.",
        function()
            local name = (od.itemText or ""):gsub("|", "")
            name = strtrim(name)
            if not od.picked then Say(T("Pick a bot on the left first."), UI().THEME.bad); Refresh(); return end
            local b = BotOf(od.picked)
            if b and b.own then Say(T("Orders go to bots of your guild or group. This bot makes what it knows: Recipes, then Craft."), UI().THEME.bad); Refresh(); return end
            if not od.item and name == "" then Say(T("Name an item first: choose one from the list, shift-click one, drag it here or type its name."), UI().THEME.bad); Refresh(); return end
            local args = { od.picked, od.item or 0, math.max(1, od.count) }
            args[4] = not od.item and name or ""     -- the bot looks the name up
            args[5] = od.bank and od.caps and od.caps.bank and 1 or 0
            Act("ORDER_NEW", args, "The bot has your order: it whispers you what it does.")
        end)
    p.send:SetPoint("LEFT", p.count, "RIGHT", 4, 0)
    p.forText = UI().NewText(right, 9, th.muted)
    p.forText:SetPoint("TOPLEFT", right, "TOPLEFT", 2, -49)
    p.forText:SetWidth(K.PANE_W - 4)
    p.forText:SetJustifyH("LEFT")
    p.forText:SetWordWrap(false)
    -- the picked bot's professions, and where the order goes
    p.profs = {}
    for i = 1, 6 do
        local b = CreateFrame("Frame", nil, right)
        b:SetSize(50, 18)
        b:SetPoint("TOPLEFT", right, "TOPLEFT", (i - 1) * 52, -67)
        b.icon = b:CreateTexture(nil, "ARTWORK")
        b.icon:SetSize(16, 16)
        b.icon:SetPoint("LEFT", b, "LEFT", 2, 0)
        b.text = UI().NewText(b, 9, th.text)
        b.text:SetPoint("LEFT", b.icon, "RIGHT", 4, 0)
        b:EnableMouse(true)
        b:SetScript("OnEnter", function(self)
            if self.prof then UI().ShowTip(self, ns.ProfessionInfo.Name(self.prof.skill), self.prof.value .. " / " .. self.prof.max, th.gold) end
        end)
        b:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
        b:Hide()
        p.profs[i] = b
    end
    p.toMail = K.Button(right, 78, 20, "By Mail", th.gold, "The bot mails you what it got.", function() od.bank = false; Refresh() end)
    p.toMail:SetPoint("TOPRIGHT", right, "TOPRIGHT", -86, -66)
    p.toBank = K.Button(right, 82, 20, "Guild Bank", th.gold, "The bot puts it into the guild bank. If the bank does not take it, it is mailed.", function() od.bank = true; Refresh() end)
    p.toBank:SetPoint("LEFT", p.toMail, "RIGHT", 4, 0)
    p.toMail.isSegment, p.toBank.isSegment = true, true
    local tabW = math.floor((K.PANE_W - 12) / 4)
    p.tabPick = K.Button(right, tabW, 22, "Choose Item", th.gold, "Items by profession, and a search over all items. A click puts one into the order.",
        function() od.view = "pick"; if od.pick.res then Refresh() else RequestItems() end end)
    p.tabPick:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -92)
    p.tabRecipes = K.Button(right, tabW, 22, "Recipes", th.gold,
        "What the picked bot can make: craftable now, the materials and who of your bots has them, a plan, and Craft.", ShowRecipes)
    p.tabRecipes:SetPoint("LEFT", p.tabPick, "RIGHT", 4, 0)
    p.tabOrders = K.Button(right, tabW, 22, "Running Orders", th.gold, nil, function() od.view, od.rightOff = "orders", 0; Refresh() end)
    p.tabOrders:SetPoint("LEFT", p.tabRecipes, "RIGHT", 4, 0)
    p.tabLog = K.Button(right, K.PANE_W - 3 * tabW - 12, 22, "Order Log", th.gold, nil, function() od.view, od.rightOff = "log", 0; Refresh() end)
    p.tabLog:SetPoint("LEFT", p.tabOrders, "RIGHT", 4, 0)
    p.tabPick.isSegment, p.tabRecipes.isSegment, p.tabOrders.isSegment, p.tabLog.isSegment = true, true, true, true
    p.lines = {}
    local nRight = math.floor((K.FULL_H - BODY - 20) / ROW_H)
    for i = 1, nRight do
        local r = MakeRow(right, K.PANE_W)
        r:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -BODY - (i - 1) * ROW_H)
        r.name:SetWidth(K.PANE_W - 130)
        r.sub:SetWidth(K.PANE_W - 130)
        r.right:SetWidth(96)
        r.stop = K.Button(r, 72, 20, "Cancel", UI().AMBER, "Ends the order. A bot that left your group for it comes back.", function()
            if r.bot then Act("ORDER_CANCEL", { r.bot }, "The order is cancelled.") end
        end)
        r.stop:SetPoint("RIGHT", r, "RIGHT", -2, 0)
        p.lines[i] = r
    end
    right:EnableMouseWheel(true)
    right:SetScript("OnMouseWheel", function(_, d)
        if od.view == "pick" then return PickTurn(-d) end
        if od.view == "recipes" then return end   -- it scrolls its own lists
        od.rightOff = math.max(0, od.rightOff - d)
        Refresh()
    end)

    -- Choose Item: the professions as icons, made items or materials, a name to narrow it, the list in two columns
    local pane = CreateFrame("Frame", nil, right)
    pane:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -BODY)
    pane:SetSize(K.PANE_W, K.FULL_H - BODY - 20)
    pane:Hide()
    p.pane, p.skills = pane, {}
    local step = math.floor(K.PANE_W / #PICK_SKILLS)
    for i, skill in ipairs(PICK_SKILLS) do
        local b = K.Slot(pane, 28)
        b:SetPoint("TOPLEFT", pane, "TOPLEFT", (i - 1) * step, 0)
        b.skill = skill
        b.icon:SetTexture(skill == 0 and (I .. "INV_Misc_Spyglass_02") or ns.ProfessionInfo.Icon(skill))
        b.on = UI().Tex(b, "OVERLAY", th.gold)
        b.on:SetPoint("TOPLEFT", b, "BOTTOMLEFT", 0, -1)
        b.on:SetSize(28, 2)
        b:SetScript("OnEnter", function(self)
            self.hl:Show()
            if skill == 0 then UI().ShowTip(self, T("All items"), T("Finds any item by its name or a part of it."), th.gold)
            else UI().ShowTip(self, ns.ProfessionInfo.Name(skill), T("What this profession makes and the materials it needs."), th.gold) end
        end)
        b:SetScript("OnLeave", function(self) self.hl:Hide(); if GameTooltip then GameTooltip:Hide() end end)
        b:SetScript("OnClick", function() PickSkill(skill) end)
        p.skills[i] = b
    end
    -- the ranks: beginners' recipes first, the endgame last
    p.ranks = {}
    local rkw = math.floor((K.PANE_W - 16) / 5)
    for i = 1, 5 do
        local rank = i % 5   -- "All" comes last
        local b = K.Button(pane, rkw, 22, rank == 0 and "All" or RANKS[rank], th.gold, nil,
            function() od.pick.rank, od.pick.page, od.pick.res = rank, 1, nil; RequestItems() end)
        if rank > 0 then
            b.tipFn = function(self) UI().ShowTip(self, T(RANKS[rank]), T("Skill %d to %d"):format((rank - 1) * 75 + 1, rank * 75), self.color) end
        end
        b:SetPoint("TOPLEFT", pane, "TOPLEFT", (i - 1) * (rkw + 4), -36)
        b.isSegment, b.rank = true, rank
        p.ranks[rank] = b
    end
    p.find = Input(pane, K.PANE_W, 40, "Search item", function(t)
        local pk, text = od.pick, strtrim(t):gsub("|", "")
        if text == pk.text then return end
        pk.text, pk.page = text, 1
        pk.typed = (pk.typed or 0) + 1   -- asks once the typing stops
        local mine = pk.typed
        K.After(0.5, function() if pk.typed == mine then RequestItems() end end)
    end)
    p.find:SetPoint("TOPLEFT", pane, "TOPLEFT", 0, -62)
    p.hits = {}
    local cw = math.floor((K.PANE_W - 6) / 2)
    p.heads = {}
    for i, key in ipairs({ "Finished Items", "Materials" }) do
        local h = UI().NewText(pane, 10, th.gold)
        h:SetPoint("TOPLEFT", pane, "TOPLEFT", (i - 1) * (cw + 6) + 4, -91)
        h:SetWidth(cw - 8)
        h:SetJustifyH("LEFT")
        h:SetWordWrap(false)
        h.key = key
        p.heads[i] = h
    end
    od.pick.rows = math.min(15, math.floor((K.FULL_H - BODY - 20 - 106 - 26) / ROW_H))
    for i = 1, 2 * od.pick.rows do   -- odd: left column, even: right column
        local r = MakeRow(pane, cw)
        r:SetPoint("TOPLEFT", pane, "TOPLEFT", ((i - 1) % 2) * (cw + 6), -106 - math.floor((i - 1) / 2) * ROW_H)
        r.name:SetWidth(cw - 88)
        r.sub:SetWidth(cw - 34)
        r.right:ClearAllPoints()
        r.right:SetPoint("TOPRIGHT", r, "TOPRIGHT", -5, -3)
        r.right:SetWidth(52)
        r:SetScript("OnEnter", function(self)
            self.bg:SetAlpha(0.6)
            if not (self.it and GameTooltip) then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetHyperlink("item:" .. self.it.entry)
            GameTooltip:AddLine(T("Click: put it into the order."), 0.6, 0.8, 1)
            GameTooltip:Show()
        end)
        r:SetScript("OnClick", function(self) PickItem(self.it) end)
        p.hits[i] = r
    end
    p.prev = K.Button(pane, 40, 20, "<", UI().GREY, nil, function() PickTurn(-1) end)
    p.prev:SetPoint("BOTTOMLEFT", pane, "BOTTOMLEFT", 0, 2)
    p.next = K.Button(pane, 40, 20, ">", UI().GREY, nil, function() PickTurn(1) end)
    p.next:SetPoint("LEFT", p.prev, "RIGHT", 4, 0)
    p.found = UI().NewText(pane, 9, th.muted)
    p.found:SetPoint("LEFT", p.next, "RIGHT", 8, 0)
    p.found:SetWidth(K.PANE_W - 100)
    p.found:SetJustifyH("LEFT")
    p.found:SetWordWrap(false)

    -- Recipes: what the picked bot can make
    p.recipes = CreateFrame("Frame", nil, right)
    p.recipes:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -BODY)
    p.recipes:SetSize(K.PANE_W, K.FULL_H - BODY - 20)
    p.recipes:Hide()
    ns.Recipes.Build(p.recipes, K.PANE_W, K.FULL_H - BODY - 20, {
        count = function() return od.count end,
        pick = function(entry, name) PickItem({ entry = entry, name = name }) end,
    })

    p.msg = UI().NewText(right, 9, th.muted)
    p.msg:SetPoint("BOTTOMLEFT", right, "BOTTOMLEFT", 2, 4)
    p.msg:SetWidth(K.PANE_W - 4)
    p.msg:SetJustifyH("LEFT")
    p.msg:SetWordWrap(false)
    p.count.eb:SetText("20")

    K.LinkField(p.item.eb)   -- shift-click an item anywhere, or drag it here
end

---------------------------------------------------------------------------------------------------- refresh
local function Age(at)
    local now = GetServerTime and GetServerTime() or time()
    local s = math.max(0, now - at)
    if s < 60 then return T("just now") end
    if s < 3600 then return T("%d min ago"):format(math.floor(s / 60)) end
    if s < 86400 then return T("%d h ago"):format(math.floor(s / 3600)) end
    return T("%d days ago"):format(math.floor(s / 86400))
end

-- the Choose Item view: the picked profession, what the server answered, the page
local function RefreshPick(p)
    local th, pk = UI().THEME, od.pick
    for _, b in ipairs(p.skills) do b.on:SetShown(b.skill == pk.skill) end
    local two = TwoLists()
    local ranked = not NO_RANK[pk.skill]
    for i = 0, 4 do
        local b = p.ranks[i]
        b:SetShown(ranked)
        b.active = pk.rank == i
        UI().Paint(b)
    end
    local a, b = pk.res and pk.res[1], pk.res and pk.res[2]
    for i, h in ipairs(p.heads) do
        local list = pk.res and pk.res[i]
        h:SetShown(two)
        h:SetText(T(h.key) .. (list and " (" .. list.found .. ")" or ""))
    end
    local shown = 0
    for i, r in ipairs(p.hits) do
        local it
        if two then
            local list = i % 2 == 1 and a or i % 2 == 0 and b
            it = list and list.items[math.ceil(i / 2)] or nil
        else it = a and a.items[i] end
        if it then shown = shown + 1 end
        r.it = it
        r:SetShown(it ~= nil)
        if it then
            r.on = od.item == it.entry
            r.bg:SetAlpha(r.on and 1 or 0)
            r.icon:SetTexture(K.ItemIcon(it.entry))
            r.name:SetText(it.name)
            local c = K.QualityColor(it.quality) or th.text
            r.name:SetTextColor(c[1], c[2], c[3])
            local sub, sc = it.skill > 0 and (T(RankOf(it.skill)) .. " " .. it.skill) or "", th.muted
            r.right:SetText(it.level > 1 and T("Level %d"):format(it.level) or "")
            if two and i % 2 == 1 then
                local how = it.known and "this bot can make it" or it.trainer and "taught by a trainer" or "recipe has to be found"
                sub = (sub ~= "" and sub .. "  ·  " or "") .. T(how)
                if it.known then sc = th.ok end
            end
            r.sub:SetText(sub)
            r.sub:SetTextColor(sc[1], sc[2], sc[3])
        end
    end
    local text
    if pk.short then text = T("Type a name or a part of it.")
    elseif pk.busy then text = T("Asking the server...")
    elseif pk.fail then text = R.AnswerText(pk.fail)
    elseif pk.res then
        text = shown == 0 and T("Nothing found.") or T("%d items"):format((a and a.found or 0) + (b and b.found or 0))
        if pk.res.pages > 1 then text = pk.res.page .. " / " .. pk.res.pages .. "  ·  " .. text end
    end
    p.found:SetText(text or "")
    K.Enable(p.prev, pk.res ~= nil and pk.res.page > 1)
    K.Enable(p.next, pk.res ~= nil and pk.res.page < pk.res.pages)
end

function Refresh()
    local p = Frame()
    if not p or ns.Manager.section ~= "orders" or not p.lines then return end
    local th = UI().THEME
    local on = od.caps and od.caps.state == "ok"
    local rows = #p.bots
    od.leftOff = math.min(od.leftOff, math.max(0, #od.bots - rows))
    local pickedBot
    for _, b in ipairs(od.bots) do if b.id == od.picked then pickedBot = b end end
    if not pickedBot then od.picked = nil end
    for i, r in ipairs(p.bots) do
        local b = od.bots[i + od.leftOff]
        r:SetShown(b ~= nil)
        if b then
            r.bot, r.on = b.id, b.id == od.picked
            K.SetClassTex(r.icon, b.class)
            r.name:SetText(b.name)
            local c = K.ClassColor(b.class) or th.text
            r.name:SetTextColor(c[1] or c.r, c[2] or c.g, c[3] or c.b)
            r.sub:SetText(T(b.group and "your group" or b.own and "your bot" or "your guild"))
            local parts = {}
            for _, pr in ipairs(b.profs or {}) do parts[#parts + 1] = ns.ProfessionInfo.Name(pr.skill) .. " " .. pr.value end
            r.tip = { b.name, #parts > 0 and table.concat(parts, "\n") or T("no profession") }
            r.right:SetText(T("Level %d"):format(b.level))
            r.bg:SetAlpha(r.on and 1 or 0)
        end
    end
    local note
    if not od.caps then note = T("Asking the server...")
    elseif od.caps.state == "off" then note = T("Guild orders are off on this realm.")
    elseif not on then note = R.AnswerText(od.caps.state)
    elseif od.fail then note = R.AnswerText(od.fail)
    elseif #od.bots == 0 then note = T("No bot of your guild or group is online.")
    else note = T("Pick a bot, then the item.") end
    p.leftNote:SetText(note)
    p.guild:SetText(on and (od.caps.guild ~= "" and T("Your guild: %s"):format(od.caps.guild) or T("You are not in a guild.")) or "")
    K.Enable(p.recruit, on and od.caps.invite and (od.recruit or "") ~= "")
    K.Enable(p.send, on)   -- a click says what is still missing
    local item = od.item and ItemName(od.item) or (od.itemText ~= "" and (od.itemText .. " (" .. T("the bot looks this name up") .. ")")) or T("no item yet")
    p.forText:SetText((pickedBot and pickedBot.name or T("no bot picked")) .. "  ·  " .. item ..
        (on and "  ·  " .. T("at most %d"):format(od.caps.max) or ""))

    for i, b in ipairs(p.profs) do
        local prof = pickedBot and pickedBot.profs and pickedBot.profs[i]
        b.prof = prof
        b:SetShown(prof ~= nil)
        if prof then b.icon:SetTexture(ns.ProfessionInfo.Icon(prof.skill)); b.text:SetText(prof.value) end
    end
    local bank = od.caps and od.caps.bank and true or false
    p.toMail.active, p.toBank.active = not (od.bank and bank), od.bank and bank
    UI().Paint(p.toMail)
    K.Enable(p.toBank, bank and od.caps.guild ~= "")
    UI().Paint(p.toBank)

    if od.view == "pick" and od.caps and not od.caps.items then od.view = "orders" end   -- a server without the lists
    if od.caps and not on and od.view ~= "recipes" and #od.bots > 0 then od.view = "recipes" end   -- no orders here: the recipes still work
    local recipes = od.view == "recipes"
    local was = p.recipes:IsShown()
    p.recipes:SetShown(recipes)
    if recipes then if was then ns.Recipes.Refresh() else ns.Recipes.SetBot(od.picked) end end
    p.tabRecipes.active = recipes
    UI().Paint(p.tabRecipes)
    K.Enable(p.tabOrders, on)
    K.Enable(p.tabLog, on)
    local pick = od.view == "pick"
    p.pane:SetShown(pick)
    p.tabPick.active, p.tabOrders.active, p.tabLog.active = pick, od.view == "orders", od.view == "log"
    K.Enable(p.tabPick, on and od.caps.items)
    UI().Paint(p.tabPick)
    if pick then RefreshPick(p) end
    UI().Paint(p.tabOrders)
    UI().Paint(p.tabLog)
    local list = (pick or recipes) and {} or od.view == "log" and od.log or od.orders
    od.rightOff = math.min(od.rightOff, math.max(0, #list - #p.lines))
    for i, r in ipairs(p.lines) do
        local e = list[i + od.rightOff]
        r:SetShown(e ~= nil)
        if e then
            r.icon:SetTexture(e.item > 0 and K.ItemIcon(e.item) or (I .. "INV_Misc_GroupNeedMore"))
            local c = th.text
            if od.view == "log" then
                r.bot = nil
                r.name:SetText(e.name .. " " .. EventText(e.event, e.item, e.have, e.want))
                if BAD[e.event] then c = th.bad elseif e.event == "mailed" or e.event == "banked" or e.event == "returned" then c = th.ok end
                r.sub:SetText(e.detail ~= "" and (WHY[e.detail] and T(WHY[e.detail]) or e.detail) or "")
                r.right:SetText(Age(e.at))
                r.stop:Hide()
                r.tip = { e.name, r.name:GetText() .. (e.detail ~= "" and ("\n" .. r.sub:GetText()) or "") }
            else
                local running = e.state == "work" or e.state == "tomail" or e.state == "tobank" or e.state == "wait"
                r.bot = running and e.bot or nil
                r.name:SetText(e.name .. (e.item > 0 and (": " .. ItemName(e.item) .. " " .. e.have .. "/" .. e.want) or ""))
                local sub = T(STATE[e.state] or e.state)
                if e.zone ~= "" then sub = sub .. "  ·  " .. e.zone end
                if e.spots > 1 and e.state ~= "tomail" and e.state ~= "tobank" then sub = sub .. "  ·  " .. T("place %d of %d"):format(e.spot, e.spots) end
                if e.away then sub = sub .. "  ·  " .. T("away from the group") end
                if e.secs >= 60 then sub = sub .. "  ·  " .. T("%d min"):format(math.floor(e.secs / 60)) end
                r.sub:SetText(sub)
                r.right:SetText("")
                r.stop:SetShown(running)
                r.tip = { e.name, sub }
            end
            r.name:SetTextColor(c[1], c[2], c[3])
        end
    end
    local c = od.msgColor or th.muted
    local text = od.msg or (on and not pick and not recipes and #list == 0 and T(od.view == "log" and "Nothing has happened yet." or "No order is running.")) or ""
    p.msg:SetText(text)
    p.msg:SetTextColor(c[1], c[2], c[3])
end

ns.Orders = { state = od, Refresh = function() Refresh() end, Request = Request, ParseItem = ParseItem }

ns.Manager.AddSection("orders", { every = 15, build = Build, refresh = function() Refresh() end, request = Request },
    "Guild Orders", I .. "INV_Misc_Note_01",
    "Bots of your guild or group get items for you and mail them. With your bots' recipes, a log of what they do, and bots of other guilds taken into yours.")
