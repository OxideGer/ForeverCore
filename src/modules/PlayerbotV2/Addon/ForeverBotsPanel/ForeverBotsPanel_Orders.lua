-- ForeverBots Panel: guild orders (ORDER_* of the server module PlayerbotV2, Session/GuildOrderDesk and Fleet/GuildOrders).
--
-- "Bring me 20 Copper Ore": a bot of your guild or your group gathers, hunts or makes the item and mails it to you. A bot of your group
-- leaves it for the order and comes back when the order is over or when it dies. Left: the bots that would take an order. Right: a new
-- order, the running ones and the log of what happened, and a bot of another guild taken into yours.

local ADDON, ns = ...
local K = ns.Manager and ns.Manager.Kit
if not (K and ns.Remote and ns.Manager.AddSection) then return end
local R = ns.Remote
local T, I = K.T, K.I
for _, m in ipairs({ "ORDER_CAPS_RESP", "ORDER_LIST_RESP", "ORDER_LOG_RESP", "ORDER_NEW_RESP", "ORDER_CANCEL_RESP", "ORDER_RECRUIT_RESP" }) do
    ns.Net.ANSWERS[m] = true
end

local ROW_H, LIST_TOP = 26, 48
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
    pickup = "takes a part from the mailbox", tomail = "has everything and goes to a mailbox",
    lost = "did not get back to you", refused = "does not take the order", joined = "joined your guild",
}
local WHY = { bags = "had it in its bags", craft = "makes it itself", mail = "the mail failed", nobox = "could not get to a mailbox", map = "had to leave the continent",
              source = "found no more of it", stuck = "got stuck making it", time = "took too long",
              unknown = "does not know this item", bound = "soulbound", owned = "belongs to another player",
              not_guild = "only takes orders from its guild or group", in_group = "is busy with its group", busy = "already works for someone else" }
local STATE = { work = "working", mail = "mailing", tomail = "on the way to the mailbox", wait = "waits: bot or you offline", back = "on its way back" }
local BAD = { died = true, failed = true, lost = true, refused = true }

local od = { caps = nil, bots = {}, orders = {}, log = {}, fail = nil, picked = nil, item = nil, itemText = "", count = 20, leftOff = 0, rightOff = 0,
             view = "orders" }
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
local function RequestList()
    if od.asking then return end
    od.asking = true
    R.FetchPaged("ORDER_LIST_REQ", function(page) return { tostring(page) } end, { stateAt = 1, ok = { ok = true }, pageAt = 2, after = 0 },
        function(res, why)
            od.asking, od.fail = false, not res and why or nil
            if res then
                od.bots, od.orders = {}, {}
                for _, rec in ipairs(res.recs) do
                    local f = R.Split(rec)
                    if N(f[2]) and f[3] then R.names[N(f[2])] = f[3] end
                    if f[1] == "C" then
                        od.bots[#od.bots + 1] = { id = N(f[2]), name = f[3], class = R.ClassToken(f[4]), level = N(f[5]) or 0, guild = f[6] == "1",
                                                  group = f[7] == "1" }
                    elseif f[1] == "O" then
                        od.orders[#od.orders + 1] = { bot = N(f[2]), name = f[3], item = N(f[4]) or 0, have = N(f[5]) or 0, want = N(f[6]) or 0,
                            state = f[7], away = f[8] == "1", spot = N(f[9]) or 0, spots = N(f[10]) or 0, secs = N(f[11]) or 0,
                            zone = table.concat(f, ",", 12) }
                    end
                end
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
        od.caps = f and { state = f[2], max = N(f[3]) or 100, guild = f[4] or "", invite = f[5] == "1" } or { state = why or "timeout", max = 100, guild = "" }
        Refresh()
    end)
    RequestList()
    K.After(0.4, function() RequestLog() end)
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
local lastAsk, TELL = 0, { left = true, died = true, mailed = true, failed = true, returned = true, lost = true, refused = true }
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
        r:SetScript("OnClick", function(self) od.picked = self.bot; Refresh() end)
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
    p.item = Input(right, K.PANE_W - 74 - 124 - 8, 400, "Item: shift-click, drag or name", function(t) od.itemText = t; od.item = ParseItem(t) end)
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
            if not od.item and name == "" then Say(T("Name an item first: shift-click one, drag it here or type its name."), UI().THEME.bad); Refresh(); return end
            local args = { od.picked, od.item or 0, math.max(1, od.count) }
            if not od.item then args[4] = name end   -- the bot looks the name up
            Act("ORDER_NEW", args, "The bot has your order: it whispers you what it does.")
        end)
    p.send:SetPoint("LEFT", p.count, "RIGHT", 4, 0)
    p.forText = UI().NewText(right, 9, th.muted)
    p.forText:SetPoint("TOPLEFT", right, "TOPLEFT", 2, -49)
    p.forText:SetWidth(K.PANE_W - 4)
    p.forText:SetJustifyH("LEFT")
    p.forText:SetWordWrap(false)
    local half = math.floor((K.PANE_W - 4) / 2)
    p.tabOrders = K.Button(right, half, 22, "Running Orders", th.gold, nil, function() od.view, od.rightOff = "orders", 0; Refresh() end)
    p.tabOrders:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -66)
    p.tabLog = K.Button(right, K.PANE_W - half - 4, 22, "Order Log", th.gold, nil, function() od.view, od.rightOff = "log", 0; Refresh() end)
    p.tabLog:SetPoint("LEFT", p.tabOrders, "RIGHT", 4, 0)
    p.tabOrders.isSegment, p.tabLog.isSegment = true, true
    p.lines = {}
    local nRight = math.floor((K.FULL_H - 94 - 20) / ROW_H)
    for i = 1, nRight do
        local r = MakeRow(right, K.PANE_W)
        r:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -94 - (i - 1) * ROW_H)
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
    right:SetScript("OnMouseWheel", function(_, d) od.rightOff = math.max(0, od.rightOff - d); Refresh() end)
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
            r.sub:SetText((b.group and T("your group")) or T("your guild"))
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

    p.tabOrders.active, p.tabLog.active = od.view == "orders", od.view == "log"
    UI().Paint(p.tabOrders)
    UI().Paint(p.tabLog)
    local list = od.view == "log" and od.log or od.orders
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
                if BAD[e.event] then c = th.bad elseif e.event == "mailed" or e.event == "returned" then c = th.ok end
                r.sub:SetText(e.detail ~= "" and (WHY[e.detail] and T(WHY[e.detail]) or e.detail) or "")
                r.right:SetText(Age(e.at))
                r.stop:Hide()
                r.tip = { e.name, r.name:GetText() .. (e.detail ~= "" and ("\n" .. r.sub:GetText()) or "") }
            else
                local running = e.state == "work" or e.state == "tomail" or e.state == "wait"
                r.bot = running and e.bot or nil
                r.name:SetText(e.name .. (e.item > 0 and (": " .. ItemName(e.item) .. " " .. e.have .. "/" .. e.want) or ""))
                local sub = T(STATE[e.state] or e.state)
                if e.zone ~= "" then sub = sub .. "  ·  " .. e.zone end
                if e.spots > 1 and e.state ~= "tomail" then sub = sub .. "  ·  " .. T("place %d of %d"):format(e.spot, e.spots) end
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
    local text = od.msg or (on and #list == 0 and T(od.view == "log" and "Nothing has happened yet." or "No order is running.")) or ""
    p.msg:SetText(text)
    p.msg:SetTextColor(c[1], c[2], c[3])
end

ns.Orders = { state = od, Refresh = function() Refresh() end, Request = Request, ParseItem = ParseItem }

ns.Manager.AddSection("orders", { every = 15, build = Build, refresh = function() Refresh() end, request = Request },
    "Guild Orders", I .. "INV_Misc_Note_01",
    "Bots of your guild or group get items for you and mail them. With a log of what they do, and bots of other guilds taken into yours.")
