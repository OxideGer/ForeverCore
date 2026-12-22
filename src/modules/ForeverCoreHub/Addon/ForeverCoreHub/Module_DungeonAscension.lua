-- ForeverCore Hub — tab "Dungeon Ascension": state, difficulty, extensions and commands of the server module DungeonAscension.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C
local KEY = "ascension"

local TIERS = { "Casual", "Challenging", "Hard", "Heroic", "Very Hard", "Mythic" }
-- needs = only when the server has this extension; gm = only shown to game masters
local COMMANDS = {
    { ".ascension", "Everyone", "Shows the difficulty of the dungeon in the chat." },
    { ".ascension <1-6>", "Group leader", "Sets the difficulty: a number from 1 to 6 or its name." },
    { ".ascension 60", "Group leader", "Switches the dungeon to level 60.", needs = "level60" },
    { ".ascension 60 off", "Group leader", "Switches the dungeon back to its normal level.", needs = "level60" },
    { ".ascension60 <map>", "Game master", "Lists the pre-raid items of a dungeon.", needs = "level60", gm = true },
    { ".ascensionloot <boss> <1-6> <members>", "Game master", "Shows what a boss would drop.", needs = "loot", gm = true },
    { ".ascensionmounts", "Game master", "Lists the mounts and their chances.", needs = "mount", gm = true },
}

local st, tiers = {}, { least = {}, health = {}, damage = {} }      -- what the server said last
local Paint

local function On(key) return st[key] == "1" end
local function Num(key) return tonumber(st[key]) or 0 end

-- why the player may not change anything now, or nil
local function Refusal()
    if not On("dungeon") then return "You have to be inside a dungeon." end
    if not On("leader") then return "Only the group leader can change the difficulty." end
    if On("gm") then return nil end
    if On("locked") then return "The first boss is dead. The difficulty is locked until the last boss dies." end
    if On("fighting") then return "Not during a fight." end
end

local function Run(words)
    ns.Note()
    local ok, why = ns.Send(KEY, "run " .. words)
    if not ok then ns.Note(T(why), C.warn) end
end

local function Stat(parent, x, label)
    ns.Text(parent, 11, C.muted, label, { fit = 92 }):SetPoint("TOPLEFT", x, -52)
    local value = ns.Text(parent, 16, C.text, nil, { fit = 92 })
    value:SetPoint("TOPLEFT", x, -68)
    return value
end

local function Build(f)
    local W = ns.PAGE_W

    -- the state
    local card = ns.Card(f, W, 98)
    card:SetPoint("TOPLEFT")
    local where = ns.Text(card, 16, C.text, nil, { fit = 370 })
    where:SetPoint("TOPLEFT", 18, -16)
    local lock = ns.Text(card, 12, C.muted, nil, { fit = 200, align = "RIGHT" })
    lock:SetPoint("TOPRIGHT", -18, -19)
    local tier = ns.Text(card, 16, C.accent, nil, { fit = 170 })
    ns.Text(card, 11, C.muted, "Difficulty", { fit = 170 }):SetPoint("TOPLEFT", 18, -52)
    tier:SetPoint("TOPLEFT", 18, -68)
    local members, health, damage = Stat(card, 210, "Members"), Stat(card, 320, "Enemy health"), Stat(card, 430, "Enemy damage")
    local mount = Stat(card, 540, "Mount chance")

    -- the difficulties
    local buttons, w = {}, (W - 5 * 8) / 6
    for i, name in ipairs(TIERS) do
        local b = CreateFrame("Button", nil, f)
        b:SetSize(w, 70)
        b:SetPoint("TOPLEFT", (i - 1) * (w + 8), -108)
        ns.Surface(b, C.card, C.line)
        b.label = ns.Text(b, 13, C.text, name, { fit = w - 12, align = "CENTER" })
        b.label:SetPoint("TOP", 0, -13)
        b.least = ns.Text(b, 11, C.muted, nil, { fit = w - 12, align = "CENTER" })
        b.least:SetPoint("TOP", 0, -33)
        b.power = ns.Text(b, 11, C.muted, nil, { fit = w - 12, align = "CENTER" })
        b.power:SetPoint("TOP", 0, -49)
        function b:Look()
            self.fill:SetColor(self.chosen and C.accentDim or self.over and not self.off and C.raised or C.card)
            self.edge:SetColor(self.chosen and C.accent or C.line)
            ns.SetTextColor(self.label, self.chosen and C.accent or C.text)
            self:SetAlpha(self.off and not self.chosen and 0.45 or 1)
        end
        buttons[i] = ns.Clickable(b, function() if not b.chosen then Run(tostring(i)) end end, function()
            local text = T("Enemies have x%s health and x%s damage."):format(tiers.health[i] or "?", tiers.damage[i] or "?")
            local why = Refusal() or i < Num("lowest") and "Your group is too big for this difficulty."
            if why then text = text .. "\n" .. ns.Paint("warn", T(why)) end
            return T(name), text, ".ascension " .. i
        end)
    end

    -- the extensions the server has
    local level60 = ns.SwitchCard(f, (W - 8) / 2, "Level 60 mode", { icon = "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01",
        text = "All enemies around level 60", onClick = function() Run(On("level60") and "60 off" or "60") end, tip = function()
            local text = T("All enemies are around level 60 and bosses drop pre-raid equipment. Every member must be level %s."):format(st.level60min or "60")
            local why = Refusal()
            if why then text = text .. "\n" .. ns.Paint("warn", T(why)) end
            return T("Level 60 mode"), text, ".ascension 60"
        end })
    level60:SetPoint("TOPLEFT", 0, -188)
    local loot = ns.Card(f, (W - 8) / 2, 50)
    loot:SetPoint("TOPRIGHT", 0, -188)
    ns.Icon(loot, "Interface\\Icons\\INV_Misc_Bag_10", 28).back:SetPoint("LEFT", 10, 0)
    ns.Text(loot, 13, C.text, "Extra loot", { fit = 250 }):SetPoint("TOPLEFT", 50, -9)
    ns.Text(loot, 11, C.muted, "Bigger groups and higher tiers: more loot", { fit = 256 }):SetPoint("TOPLEFT", 50, -28)

    -- the commands
    local caption = ns.Caption(f, "Commands", 2, -250)
    local scroll = ns.Scroll(f, W, ns.PAGE_H - 272)
    scroll:SetPoint("TOPLEFT", 0, -272)
    local rows = {}
    for i, cmd in ipairs(COMMANDS) do
        local r = CreateFrame("Button", nil, scroll.child)
        r:SetSize(W - 12, 40)
        ns.Surface(r, C.card)
        local name = ns.Text(r, 13, C.info, nil, { fit = 400 })
        name:SetText(cmd[1])
        name:SetPoint("TOPLEFT", 14, -6)
        ns.Text(r, 11, C.muted, cmd[3], { fit = 460 }):SetPoint("TOPLEFT", 14, -23)
        ns.Text(r, 11, C.muted, cmd[2], { fit = 120, align = "RIGHT" }):SetPoint("RIGHT", -14, 0)
        function r:Look() self.fill:SetColor(self.over and C.raised or C.card) end
        rows[i] = ns.Clickable(r, function() ns.TypeCommand((cmd[1]:gsub("<.*$", ""))) end, function()
            return cmd[1], T("Click: puts the command into the chat box.")
        end)
    end

    function Paint()
        local inside, here = On("dungeon"), ns.ascension.here
        local name = inside and GetInstanceInfo and GetInstanceInfo()
        if type(name) == "string" and not ns.IsSecret(name) and name ~= "" then ns.SetLabel(where, nil); ns.SetFitted(where, name)
        else ns.SetLabel(where, here == false and "Not on this server" or here == nil and "Asking the server ..." or inside and "In a dungeon" or "Not in a dungeon") end

        local now = inside and Num("tier") or Num("lowest")
        ns.SetLabel(tier, TIERS[now])
        ns.SetFitted(members, st.members or "–")
        ns.SetFitted(health, tiers.health[now] and "x" .. tiers.health[now] or "–")
        ns.SetFitted(damage, tiers.damage[now] and "x" .. tiers.damage[now] or "–")
        ns.SetFitted(mount, inside and Num("mount") > 0 and ("%g %%"):format(Num("mount")) or "–")

        if not inside then ns.SetLabel(lock, st.members and "Lowest difficulty for your group" or nil); ns.SetTextColor(lock, C.muted)
        elseif On("locked") then ns.SetLabel(lock, "Locked until the last boss"); ns.SetTextColor(lock, C.bad)
        elseif On("fighting") then ns.SetLabel(lock, "In combat"); ns.SetTextColor(lock, C.warn)
        else ns.SetLabel(lock, "Open until the first boss dies"); ns.SetTextColor(lock, C.ok) end

        local refused = Refusal() ~= nil
        for i, b in ipairs(buttons) do
            b.chosen = inside and i == now
            local least = tonumber(tiers.least[i]) or 0
            if least > 1 then ns.SetLabel(b.least, "from %d members", least) else ns.SetLabel(b.least, "any group") end
            ns.SetFitted(b.power, tiers.health[i] and "x" .. tiers.health[i] .. " / x" .. tiers.damage[i] or "")
            b:SetOff(refused or i < Num("lowest"))
        end

        level60:SetShown(st.level60 ~= nil)
        level60.switch:SetOn(On("level60"))
        level60:SetOff(refused)
        loot:SetShown(st.loot ~= nil)
        local extensions = st.level60 or st.loot
        local top = extensions and -250 or -192
        caption:SetPoint("TOPLEFT", 2, top)
        scroll:SetPoint("TOPLEFT", 0, top - 22)
        local n = 0
        for i, r in ipairs(rows) do
            local cmd = COMMANDS[i]
            local shown = (not cmd.needs or st[cmd.needs] ~= nil) and (not cmd.gm or On("gm"))
            r:SetShown(shown)
            if shown then
                r:ClearAllPoints()
                r:SetPoint("TOPLEFT", 0, -n * 44)
                n = n + 1
            end
        end
        scroll:SetContent(n * 44)
    end
    ns.On("MODULES", Paint)
    ns.On("LANG", Paint)
    Paint()
end

local function List(text)
    local out = {}
    for part in (text or ""):gmatch("[^,]+") do out[#out + 1] = part end
    return out
end

ns.ascension = {
    key = KEY, title = "Dungeon Ascension", icon = "Interface\\Icons\\INV_Misc_Key_14",
    label = "Six difficulties for dungeons, by the size of the group.",
    build = Build,
    onMessage = function(kind, body)
        if kind == "tiers" then
            local fields = ns.Fields(body)
            tiers = { least = List(fields.least), health = List(fields.health), damage = List(fields.damage) }
        elseif kind == "state" then
            st = ns.Fields(body)
            if Paint then Paint() end
        elseif kind == "refused" then
            ns.Note(body, C.warn)
        end
    end,
}
ns.AddModule(ns.ascension)
