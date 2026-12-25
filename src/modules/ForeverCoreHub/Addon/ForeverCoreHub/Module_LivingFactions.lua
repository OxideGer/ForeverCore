-- ForeverCore Hub — tab "Living Factions": the war, the towers, the bounties; joining and leaving. Server module LivingFactions.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C
local KEY = "war"

local COMMANDS = {
    { ".war", "Everyone", "Shows the war, the towers and the bounties in the chat." },
    { ".war join", "Everyone", "You fight along in the raid of your faction." },
    { ".war leave", "Everyone", "You leave the raid of the war." },
}
local PHASES = {
    recruit = { "Recruiting", C.info }, gather = { "Gathering", C.info }, march = { "On the march", C.warn },
    battle = { "Battle", C.bad }, aftermath = { "The war is over", C.muted }, done = { "The war is over", C.muted },
}
local REFUSED = {
    nowar = "There is no war to join right now.", level = "You need level %s.", group = "Leave your group first.", full = "The raid is full.",
}
local OWNER = { a = { "Alliance", C.info }, h = { "Horde", C.bad }, n = { "Nobody", C.muted } }
-- the client has the names of its areas in its own language, these are for the case that it does not answer
local AREAS = {
    [2263] = "Crown Guard Tower", [2271] = "Eastwall Tower", [2275] = "Northpass Tower", [2277] = "Plaguewood Tower",
    [1377] = "Silithus", [618] = "Winterspring", [46] = "Burning Steppes",
}

local st, bounties = {}, {}     -- what the server said last
local Paint

local function AreaName(id)
    id = tonumber(id) or 0
    local ok, name = pcall(function() return C_Map.GetAreaInfo(id) end)
    if ok and type(name) == "string" and not ns.IsSecret(name) and name ~= "" then return name end
    return AREAS[id] or "?"
end

local function Run(words)
    ns.Note()
    local ok, why = ns.Send(KEY, "run " .. words)
    if not ok then ns.Note(T(why), C.warn) end
end

local function Goal(side, areas)
    local goal = st["goal" .. side]
    if not goal then return nil end
    local name = ns.Paint(side == "a" and "info" or "bad", T(OWNER[side][1])) .. ": "
    if goal == "gather" then return name .. T("gathers its army") end
    if goal == "all" then return name .. T("holds every tower") end
    return name .. T("marches on %s"):format(AreaName(areas[tonumber(goal) or 0]))
end

local function Build(f)
    local W = ns.PAGE_W

    -- the war
    local card = ns.Card(f, W, 98)
    card:SetPoint("TOPLEFT")
    local where = ns.Text(card, 16, C.text, nil, { fit = 400 })
    where:SetPoint("TOPLEFT", 18, -16)
    local phase = ns.Text(card, 13, C.muted, nil, { fit = 180, align = "RIGHT" })
    phase:SetPoint("TOPRIGHT", -18, -18)
    local function Stat(x, label, color)
        ns.Text(card, 11, C.muted, label, { fit = 140 }):SetPoint("TOPLEFT", x, -52)
        local value = ns.Text(card, 16, color, nil, { fit = 140 })
        value:SetPoint("TOPLEFT", x, -68)
        return value
    end
    local alliance, horde = Stat(18, "Alliance", C.info), Stat(172, "Horde", C.bad)
    local groups, fights = Stat(326, "Groups on the road", C.text), Stat(480, "Fights", C.text)

    local join = ns.Button(f, 210, 36, "Join the war", function() Run(st.joined == "1" and "leave" or "join") end, { kind = "primary", size = 13, tip = function()
        if st.joined == "1" then return T("Leave the war"), T("You leave the raid of the war."), ".war leave" end
        return T("Join the war"), T("You fight along in the raid of your faction.") .. "\n" .. ns.Paint("warn", T("This switches your PvP flag on.")), ".war join"
    end })
    join:SetPoint("TOPLEFT", 0, -108)
    local hint = ns.Text(f, 12, C.muted, nil, { fit = W - 230 })
    hint:SetPoint("LEFT", join, "RIGHT", 16, 0)

    -- the towers
    ns.Caption(f, "Towers of the Eastern Plaguelands", 2, -158)
    local towers, w = {}, (W - 3 * 8) / 4
    for i = 1, 4 do
        local t = ns.Card(f, w, 62)
        t:SetPoint("TOPLEFT", (i - 1) * (w + 8), -178)
        t.name = ns.Text(t, 12, C.text, nil, { fit = w - 24 })
        t.name:SetPoint("TOPLEFT", 12, -11)
        t.owner = ns.Text(t, 12, C.muted, nil, { fit = w - 24 })
        t.owner:SetPoint("TOPLEFT", 12, -29)
        -- the bar fills to the right for the Alliance and to the left for the Horde
        t.track = ns.Line(t, C.track)
        t.track:SetPoint("BOTTOMLEFT", 12, 9)
        t.track:SetPoint("BOTTOMRIGHT", -12, 9)
        t.track:SetHeight(3)
        t.bar = t:CreateTexture(nil, "OVERLAY")
        t.bar:SetHeight(3)
        towers[i] = t
    end
    local goals = ns.Text(f, 12, C.text, nil, { fit = W - 4 })
    goals:SetPoint("TOPLEFT", 2, -250)

    ns.Caption(f, "Bounties", 2, -276)
    local wanted = ns.Text(f, 12, C.text, nil, { fit = W - 4 })
    wanted:SetPoint("TOPLEFT", 2, -295)

    ns.Caption(f, "Commands", 2, -324)
    ns.CommandList(f, W, ns.PAGE_H - 346, COMMANDS):SetPoint("TOPLEFT", 0, -346)

    function Paint()
        local here, areas = ns.war.here, ns.List(st.areas)
        local now = here and PHASES[st.war or ""]
        if now then ns.SetLabel(where, nil); ns.SetFitted(where, AreaName(st.area))
        else ns.SetLabel(where, here == false and "Not on this server" or here == nil and "Asking the server ..." or "No war right now") end
        ns.SetLabel(phase, now and now[1] or nil)
        ns.SetTextColor(phase, now and now[2] or C.muted)
        ns.SetFitted(alliance, now and st.alliance or "–")
        ns.SetFitted(horde, now and st.horde or "–")
        ns.SetFitted(groups, st.five and tostring((tonumber(st.five) or 0) + (tonumber(st.ten) or 0)) or "–")
        ns.SetFitted(fights, st.fights or "–")

        local joined = here and st.joined == "1"
        ns.SetLabel(join.label, joined and "Leave the war" or "Join the war")
        join:SetKind(joined and "danger" or "primary")
        join:SetOff(not here or not joined and st.join ~= "ok")
        local refused = here and not joined and REFUSED[st.join or ""]
        if joined then ns.SetLabel(hint, "You fight for your faction.")
        elseif refused and st.join == "level" then ns.SetLabel(hint, refused, st.need or "?")
        elseif refused then ns.SetLabel(hint, refused)
        else ns.SetLabel(hint, here and st.join and "This switches your PvP flag on." or nil) end

        local owners, bars = ns.List(st.towers), ns.List(st.bars)
        for i, t in ipairs(towers) do
            ns.SetFitted(t.name, areas[i] and AreaName(areas[i]) or "–")
            local owner = areas[i] and (OWNER[owners[i]] or OWNER.n)
            ns.SetLabel(t.owner, owner and owner[1] or nil)
            ns.SetTextColor(t.owner, owner and owner[2] or C.muted)
            local bar = math.max(-100, math.min(100, tonumber(bars[i]) or 0))
            local side, room = bar < 0 and OWNER.h or OWNER.a, w - 24
            t.bar:SetShown(bar ~= 0)
            t.bar:SetColorTexture(side[2][1], side[2][2], side[2][3], 1)
            t.bar:SetWidth(math.max(1, room * math.abs(bar) / 100))
            t.bar:ClearAllPoints()
            t.bar:SetPoint(bar < 0 and "BOTTOMRIGHT" or "BOTTOMLEFT", bar < 0 and -12 or 12, 9)
        end
        local a, h = Goal("a", areas), Goal("h", areas)
        ns.SetFitted(goals, a and h and a .. "     " .. h or a or h or "")

        local heads = {}
        for _, b in ipairs(bounties) do
            heads[#heads + 1] = ns.Paint(b.side == "h" and "bad" or "info", b.name) .. " (" .. T("%s kills"):format(b.kills) .. ")"
        end
        if #heads > 0 then ns.SetLabel(wanted, nil); ns.SetFitted(wanted, table.concat(heads, ", ")) else ns.SetLabel(wanted, "No price on any head.") end
    end
    ns.On("MODULES", Paint)
    ns.On("LANG", Paint)
    Paint()
end

ns.war = {
    key = KEY, title = "Living Factions", icon = "Interface\\Icons\\INV_BannerPVP_02",
    label = "Alliance and Horde wage war on their own. Join in.",
    build = Build,
    onMessage = function(kind, body)
        if kind == "bounty" then
            bounties = {}
            for name, kills, side in body:gmatch("([^:,]+):(%d+):(%a)") do bounties[#bounties + 1] = { name = name, kills = kills, side = side } end
        elseif kind == "state" then
            st = ns.Fields(body)
            if Paint then Paint() end
        end
    end,
}
ns.AddModule(ns.war)
