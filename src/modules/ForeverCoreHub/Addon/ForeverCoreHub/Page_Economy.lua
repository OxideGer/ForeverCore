-- ForeverCore Hub — tab "Economy": the server modules IngameShop and BlackMarket.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

local TOP = 42          -- the two buttons above
local GOLD = 10000

local function Say(kind, body)
    if kind == "done" then ns.Note(ns.Answer(body), C.ok) else ns.Note(ns.Answer(body), C.warn) end
end

local function Run(key, words)
    ns.Note()
    local ok, why = ns.Send(key, "run " .. words)
    if not ok then ns.Note(T(why), C.warn) end
end

-- the text for a module that has not said anything yet, or nil
local function Missing(def)
    return def.here == false and "Not on this server" or def.here == nil and "Asking the server ..." or nil
end

---------------------------------------------------------------------------------------------------- the shop
local EARN = {
    { "login", "for playing, once a day" }, { "playtime", "for every %s minutes in the game" }, { "level", "for a level" },
    { "maxlevel", "for the maximum level" }, { "dungeon", "for a dungeon boss" }, { "raid", "for a raid boss" },
    { "world", "for a world boss" }, { "achievement", "for an achievement" },
}
local REASONS = {
    ["voucher"] = "Voucher", ["gift sent"] = "Points given away", ["gift received"] = "Points received", ["gold market sale"] = "Gold Market sale",
    ["refund"] = "Refund", ["earned: daily login"] = "Daily login", ["earned: playtime"] = "Time played", ["earned: level"] = "New level",
    ["earned: maximum level"] = "Maximum level", ["earned: dungeon boss"] = "Dungeon boss", ["earned: raid boss"] = "Raid boss",
    ["earned: world boss"] = "World boss", ["earned: achievement"] = "Achievement",
}
local shop, earn, pointsName, history = {}, {}, nil, {}
local PaintShop
local shopDef

local function AskHistory() if shopDef.here then ns.Send("shop", "history") end end

local function BuildShop(f, W, H)
    local card = ns.Card(f, W, 80)
    card:SetPoint("TOPLEFT")
    local name = ns.Text(card, 12, C.muted, nil, { fit = 280 })
    name:SetPoint("TOPLEFT", 18, -14)
    local points = ns.Text(card, 24, C.accent, nil, { fit = 280 })
    points:SetPoint("TOPLEFT", 18, -34)
    local today = ns.Text(card, 12, C.text, nil, { fit = 300, align = "RIGHT" })
    today:SetPoint("TOPRIGHT", -18, -20)
    ns.Text(card, 11, C.muted, "You spend them in the game's Store window.", { fit = 300, align = "RIGHT" }):SetPoint("TOPRIGHT", -18, -46)

    local half = (W - 24) / 2
    local caption = ns.Caption(f, "How to earn points", 2, -94)
    local lines = {}
    for i = 1, #EARN + 1 do
        local amount = ns.Text(f, 12, C.accent, nil, { fit = 40 })
        amount:SetPoint("TOPLEFT", 2, -114 - (i - 1) * 17)
        local text = ns.Text(f, 12, C.text, nil, { fit = half - 46 })
        text:SetPoint("TOPLEFT", 46, -114 - (i - 1) * 17)
        lines[i] = { amount, text }
    end

    local right = CreateFrame("Frame", nil, f)
    right:SetSize(half, 170)
    right:SetPoint("TOPRIGHT", 0, -94)
    local voucher = CreateFrame("Frame", nil, right)
    voucher:SetSize(half, 56)
    voucher:SetPoint("TOPLEFT")
    ns.Caption(voucher, "Voucher", 2, 0)
    local code = ns.Field(voucher, half - 118, 30, "Code")
    code.box:SetPoint("TOPLEFT", 0, -20)
    code:SetMaxLetters(40)
    local function Redeem()
        local text = strtrim(code:GetText())
        if text == "" then return end
        Run("shop", "redeem " .. text:gsub("%s", ""))
        code:SetText("")
    end
    code.onEnter = Redeem
    ns.Button(voucher, 110, 30, "Redeem", Redeem, { kind = "primary", tip = { "Redeem", nil, ".shop redeem <code>" } }):SetPoint("TOPRIGHT", 0, -20)

    local gift = CreateFrame("Frame", nil, right)
    gift:SetSize(half, 56)
    gift:SetPoint("TOPLEFT", 0, -66)
    ns.Caption(gift, "Give points away", 2, 0)
    local who = ns.Field(gift, half - 200, 30, "Character")
    who.box:SetPoint("TOPLEFT", 0, -20)
    who:SetMaxLetters(24)
    local much = ns.Field(gift, 74, 30, "Points")
    much.box:SetPoint("TOPRIGHT", -118, -20)
    much:SetNumeric(true)
    much:SetMaxLetters(6)
    ns.SureButton(gift, 110, 30, "Give", function()
        local target, amount = strtrim(who:GetText()), tonumber(much:GetText()) or 0
        if target == "" or amount < 1 then return end
        Run("shop", "gift " .. target .. " " .. amount)
        much:SetText("")
    end, { tip = function()
        local most = tonumber(shop.giftmax) or 0
        return T("Give points away"), most > 0 and T("You can give away %s points a day"):format(most) or nil, ".shop gift <character> <points>"
    end }):SetPoint("TOPRIGHT", 0, -20)

    ns.Caption(f, "History", 2, -274)
    local scroll = ns.Scroll(f, W, H - 294)
    scroll:SetPoint("TOPLEFT", 0, -294)
    local empty = ns.Text(scroll.child, 12, C.muted, nil, { fit = 400 })
    empty:SetPoint("TOPLEFT", 2, -4)
    local rows = {}
    for i = 1, 10 do
        local r = CreateFrame("Frame", nil, scroll.child)
        r:SetSize(W - 12, 24)
        r:SetPoint("TOPLEFT", 0, -(i - 1) * 26)
        ns.Surface(r, C.card, nil, 5)
        r.time = ns.Text(r, 11, C.muted, nil, { fit = 120 })
        r.time:SetPoint("LEFT", 12, 0)
        r.reason = ns.Text(r, 12, C.text, nil, { fit = 330 })
        r.reason:SetPoint("LEFT", 146, 0)
        r.points = ns.Text(r, 12, C.text, nil, { fit = 100, align = "RIGHT" })
        r.points:SetPoint("RIGHT", -12, 0)
        rows[i] = r
    end

    function PaintShop()
        local missing = Missing(shopDef)
        if missing then ns.SetLabel(name, missing) else ns.SetLabel(name, nil); ns.SetFitted(name, pointsName or T("Points")) end
        ns.SetFitted(points, not missing and shop.points or "–")
        local cap, on = tonumber(shop.cap) or 0, earn.on == "1"
        if missing or not on then ns.SetLabel(today, nil)
        elseif cap > 0 then ns.SetLabel(today, "Earned today: %s of %s", shop.today or "0", cap)
        else ns.SetLabel(today, "Earned today: %s", shop.today or "0") end

        local n = 0
        local function Line(amount, key, ...)
            n = n + 1
            ns.SetFitted(lines[n][1], amount)
            ns.SetLabel(lines[n][2], key, ...)
        end
        if on and not missing then
            for _, e in ipairs(EARN) do
                local amount = tonumber(earn[e[1]]) or 0
                if amount > 0 then
                    if e[1] == "playtime" then Line("+" .. amount, e[2], earn.minutes or "60") else Line("+" .. amount, e[2]) end
                end
            end
            if (tonumber(shop.minlevel) or 1) > 1 then Line("", "From level %s on.", shop.minlevel) end
        end
        for i = n + 1, #lines do ns.SetFitted(lines[i][1], ""); ns.SetLabel(lines[i][2], nil) end
        caption:SetShown(n > 0)
        voucher:SetShown(not missing and shop.vouchers == "1")
        gift:SetShown(not missing and shop.gifts == "1")
        gift:SetPoint("TOPLEFT", 0, shop.vouchers == "1" and -66 or 0)

        for i, r in ipairs(rows) do
            local h = history[i]
            r:SetShown(h ~= nil)
            if h then
                ns.SetFitted(r.time, h.time)
                ns.SetFitted(r.reason, h.reason:match("^product %d+$") and T("Purchase") or T(REASONS[h.reason] or h.reason))
                ns.SetFitted(r.points, h.points > 0 and "+" .. h.points or tostring(h.points))
                ns.SetTextColor(r.points, h.points > 0 and C.ok or C.text)
            end
        end
        ns.SetLabel(empty, not missing and #history == 0 and "Nothing yet." or nil)
        scroll:SetContent(#history * 26)
    end
    PaintShop()
end

shopDef = {
    key = "shop", page = "economy", title = "Trade Prince's Treasures", icon = "Interface\\Icons\\INV_Misc_Coin_02", poll = false,
    label = "The in-game shop: your points, vouchers and history.",
    onMessage = function(kind, body)
        if kind == "name" then pointsName = body
        elseif kind == "earn" then earn = ns.Fields(body)
        elseif kind == "history" then
            local number, points, time, reason = body:match("^(%d+);(-?%d+);([^;]*);(.*)$")
            number = tonumber(number) or 0
            if number <= 1 then history = {} end
            if number > 0 then history[number] = { points = tonumber(points) or 0, time = time, reason = reason } end
            if PaintShop then PaintShop() end
        elseif kind == "state" then
            shop = ns.Fields(body)
            if PaintShop then PaintShop() end
        elseif kind == "done" or kind == "refused" then
            Say(kind, body)
            -- the server writes the points a moment later
            if kind == "done" then C_Timer.After(1, function() ns.AskState("shop"); AskHistory() end) end
        end
    end,
}

---------------------------------------------------------------------------------------------------- the Black Market
local market, why, lots, coming = {}, nil, {}, {}
local PaintMarket
local marketDef

local function Lasts(seconds)
    local minutes = math.floor((tonumber(seconds) or 0) / 60)
    if minutes < 60 then return T("%s min"):format(minutes) end
    return T("%s h %s min"):format(math.floor(minutes / 60), minutes % 60)
end

local function ItemOf(id)
    local info = C_Item and C_Item.GetItemInfo or GetItemInfo
    local name, _, quality, _, _, _, _, _, _, icon
    if info then name, _, quality, _, _, _, _, _, _, icon = info(id) end     -- nil until the client has the item, see GET_ITEM_INFO_RECEIVED
    if not icon and C_Item and C_Item.GetItemIconByID then icon = C_Item.GetItemIconByID(id) end
    local color = quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality]
    return name or "#" .. id, icon or "Interface\\Icons\\INV_Misc_QuestionMark", color and { color.r, color.g, color.b } or C.text
end

local function BuildMarket(f, W, H)
    local card = ns.Card(f, W, 44)
    card:SetPoint("TOPLEFT")
    local state = ns.Text(card, 13, C.text, nil, { fit = 400 })
    state:SetPoint("LEFT", 18, 0)
    local delivery = ns.Text(card, 12, C.muted, nil, { fit = 190, align = "RIGHT" })
    delivery:SetPoint("RIGHT", -18, 0)
    local scroll = ns.Scroll(f, W, H - 54)
    scroll:SetPoint("TOPLEFT", 0, -54)
    local rows, free = {}, {}      -- one row for each auction, so that what is typed stays with it

    local function NewRow()
        local r = CreateFrame("Frame", nil, scroll.child)
        r:SetSize(W - 12, 52)
        ns.Surface(r, C.card)
        local item = CreateFrame("Button", nil, r)
        item:SetSize(330, 52)
        item:SetPoint("LEFT")
        item:SetScript("OnEnter", function(self)
            if not GameTooltip then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            pcall(GameTooltip.SetHyperlink, GameTooltip, "item:" .. r.lot.item)
            GameTooltip:Show()
        end)
        item:SetScript("OnLeave", ns.HideTip)
        r.icon = ns.Icon(item, "Interface\\Icons\\INV_Misc_QuestionMark", 32)
        r.icon.back:SetPoint("LEFT", 9, 0)
        r.name = ns.Text(item, 13, C.text, nil, { fit = 275 })
        r.name:SetPoint("TOPLEFT", 54, -10)
        r.sub = ns.Text(item, 11, C.muted, nil, { fit = 275 })
        r.sub:SetPoint("TOPLEFT", 54, -29)
        ns.Text(r, 11, C.muted, "Lowest bid", { fit = 88, align = "RIGHT" }):SetPoint("TOPRIGHT", -196, -10)
        r.price = ns.Text(r, 12, C.warn, nil, { fit = 88, align = "RIGHT" })
        r.price:SetPoint("TOPRIGHT", -196, -27)
        r.gold = ns.Field(r, 82, 30)
        r.gold.box:SetPoint("RIGHT", -106, 0)
        r.gold:SetNumeric(true)
        r.gold:SetMaxLetters(7)
        r.bid = ns.SureButton(r, 88, 30, "Bid", function()
            local gold = tonumber(r.gold:GetText()) or 0
            if gold < r.least then ns.Note(ns.Answer("that bid is too low, or above the limit"), C.warn); return end
            r.gold:ClearFocus()
            Run("blackmarket", "bid " .. r.lot.id .. " " .. gold)
        end, { tip = { "Bid", "The amount in gold. If someone outbids you, it comes back by mail.", ".blackmarket bid" } })
        r.bid:SetPoint("RIGHT", -10, 0)
        return r
    end

    function PaintMarket()
        local missing = Missing(marketDef)
        local trade = not missing and market.trade == "1"
        if missing then ns.SetLabel(state, missing)
        elseif trade and #lots == 0 then ns.SetLabel(state, "Nothing for sale right now.")
        elseif trade then ns.SetLabel(state, "%s auctions", #lots)
        else ns.SetLabel(state, nil); ns.SetFitted(state, why and ns.Answer(why) or "") end
        ns.SetTextColor(state, trade and C.text or C.warn)
        if not missing and market.delivery then ns.SetLabel(delivery, "New goods in %s", Lasts(market.delivery)) else ns.SetLabel(delivery, nil) end

        local seen = {}
        for i, lot in ipairs(trade and lots or {}) do
            local r = rows[lot.id]
            if not r then
                r = table.remove(free) or NewRow()
                r.gold:SetText("")
                rows[lot.id] = r
            end
            seen[lot.id] = true
            r.lot = lot
            r.least = math.max(1, math.ceil((tonumber(lot.next) or 0) / GOLD))
            r:ClearAllPoints()
            r:SetPoint("TOPLEFT", 0, -(i - 1) * 56)
            r:Show()
            local name, icon, color = ItemOf(tonumber(lot.item) or 0)
            ns.SetIcon(r.icon, icon)
            ns.SetFitted(r.name, (tonumber(lot.count) or 1) > 1 and name .. " x" .. lot.count or name)
            ns.SetTextColor(r.name, color)
            local leads = lot.lead == "1"
            local sub = T("Bids: %s"):format(lot.bids or "0") .. "  ·  " .. T("%s left"):format(Lasts(lot.left))
            ns.SetFitted(r.sub, leads and sub .. "  ·  " .. ns.Paint("ok", T("You lead")) or sub)
            ns.SetFitted(r.price, r.least .. " |TInterface\\MoneyFrame\\UI-GoldIcon:0|t")
            if not r.gold:HasFocus() and (tonumber(r.gold:GetText()) or 0) < r.least then r.gold:SetText(tostring(r.least)) end
            r.bid:SetOff(leads)
        end
        for id, r in pairs(rows) do
            if not seen[id] then
                r.gold:ClearFocus()
                r:Hide()
                rows[id] = nil
                free[#free + 1] = r
            end
        end
        scroll:SetContent(trade and #lots * 56 or 0)
    end

    local loaded = CreateFrame("Frame")
    loaded:RegisterEvent("GET_ITEM_INFO_RECEIVED")
    loaded:SetScript("OnEvent", function(_, _, id)
        if not f:IsVisible() then return end
        for _, lot in ipairs(lots) do if tonumber(lot.item) == id then PaintMarket(); return end end
    end)
    PaintMarket()
end

marketDef = {
    key = "blackmarket", page = "economy", title = "Booty Bay Backroom", icon = "Interface\\Icons\\INV_Misc_Bag_10", poll = 15,
    label = "The Black Market: bid on rare goods next to an auctioneer.",
    onMessage = function(kind, body)
        if kind == "state" then market, why, coming = ns.Fields(body), nil, {}
        elseif kind == "lot" then coming[#coming + 1] = ns.Fields(body)
        elseif kind == "why" or kind == "end" then
            why, lots = kind == "why" and body or nil, coming
            table.sort(lots, function(a, b)
                local x, y = tonumber(a.left) or 0, tonumber(b.left) or 0
                if x ~= y then return x < y end
                return a.id < b.id
            end)
            if PaintMarket then PaintMarket() end
        elseif kind == "done" or kind == "refused" then Say(kind, body) end
    end,
}

---------------------------------------------------------------------------------------------------- the tab
ns.AddPage({
    key = "economy", icon = "Interface\\Icons\\INV_Misc_Coin_01", label = "Economy", tip = "The in-game shop and the Black Market.",
    modules = { shopDef, marketDef },
    onShow = AskHistory,
    build = function(f)
        local W, views, buttons = ns.PAGE_W, {}, {}
        local function Show(key)
            for k, view in pairs(views) do
                view:SetShown(k == key)
                buttons[k]:SetKind(k == key and "primary" or "normal")
            end
            ns.DB.economy = key
            ns.Note()
        end
        for i, v in ipairs({ { "shop", "Shop", BuildShop }, { "blackmarket", "Black Market", BuildMarket } }) do
            local view = CreateFrame("Frame", nil, f)
            view:SetSize(W, ns.PAGE_H - TOP)
            view:SetPoint("TOPLEFT", 0, -TOP)
            views[v[1]] = view
            buttons[v[1]] = ns.Button(f, 150, 30, v[2], function()
                Show(v[1])
                ns.AskState(v[1])
            end, { size = 13 })
            buttons[v[1]]:SetPoint("TOPLEFT", (i - 1) * 158, 0)
            v[3](view, W, ns.PAGE_H - TOP)
        end
        local function Paint() PaintShop(); PaintMarket() end
        ns.On("MODULES", Paint)
        ns.On("LANG", Paint)
        Show(views[ns.DB.economy or ""] and ns.DB.economy or "shop")
    end,
})
ns.AddModule(shopDef)
ns.AddModule(marketDef)
