-- ForeverCore Selfbot Panel — the window: rail with character, start button and pages on the left, the open page on the right.

local ADDON, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

local W, H, RAIL, HEAD, FOOT, PAD = 960, 620, 208, 74, 34, 26
ns.PAGE_W = W - RAIL - 2 * PAD      -- 700
ns.PAGE_H = H - HEAD - FOOT - 8     -- 504

ns.pages = {}
local byKey, win, body, head = {}, nil, nil, {}

-- def = { key, glyph, label, tip, build(frame), onShow() }
function ns.AddPage(def)
    ns.pages[#ns.pages + 1] = def
    byKey[def.key] = def
end
-- names of the pages of version 2, still found in saved settings and in /tfsb <page>
local OLD = { general = "abilities", combat = "abilities", tank = "abilities", healer = "abilities", dps = "abilities", playstyle = "overview" }

---------------------------------------------------------------------------------------------------- texts about the state
local GOALS = {
    idle = "Waiting for a fight", waiting = "Paused", avoiding = "Leaving danger", potion = "Drinking a potion", rescue = "Healing itself",
    curing = "Dispelling", closing = "Walking to the target", fighting = "Fighting", healing = "Healing", resurrecting = "Resurrecting",
    opening = "Opening a window", resting = "Eating or drinking",
}
function ns.GoalText()
    local st = ns.state
    if not st.known then return "?" end
    return T(st.attached and (GOALS[st.goal] or "Active") or "You play")
end

local function LabelOf(list, key)
    for _, item in ipairs(list) do if item.key == key then return T(item.label) end end
    return tostring(key or "?")
end
function ns.ModeName(key) return LabelOf(ns.MODES, key) end
function ns.RoleName(key) return LabelOf(ns.ROLES, key) end

-- English names; the client's own where the tree still has the same name in it
local SPECS = {
    [71] = "Arms", [72] = "Fury", [73] = "Protection", [65] = "Holy", [66] = "Protection", [70] = "Retribution",
    [253] = "Beast Mastery", [254] = "Marksmanship", [255] = "Survival", [259] = "Assassination", [260] = "Combat", [261] = "Subtlety",
    [256] = "Discipline", [257] = "Holy", [258] = "Shadow", [262] = "Elemental", [263] = "Enhancement", [264] = "Restoration",
    [62] = "Arcane", [63] = "Fire", [64] = "Frost", [265] = "Affliction", [266] = "Demonology", [267] = "Destruction",
    [102] = "Balance", [103] = "Feral", [104] = "Feral", [105] = "Restoration",
}
function ns.SpecName(id)
    id = tonumber(id) or 0
    if GetSpecializationInfoByID and id ~= 260 and id ~= 103 and id ~= 104 then
        local ok, _, name = pcall(GetSpecializationInfoByID, id)
        if ok and type(name) == "string" and name ~= "" and ns.lang == (GetLocale and GetLocale()) then return name end
    end
    return T(id == 260 and "Combat" or SPECS[id] or "?")
end

---------------------------------------------------------------------------------------------------- window state
function ns.SetScale(v)
    ns.DB.scale = math.max(0.6, math.min(1.5, math.floor(v * 20 + 0.5) / 20))
    if win then win:SetScale(ns.DB.scale) end
    ns.Fire("SETTINGS")
end
function ns.ApplyStrata() if win then win:SetFrameStrata(ns.DB.onTop and "DIALOG" or "HIGH") end end
local function SavePos()
    local pt, _, rpt, x, y = win:GetPoint(1)
    if pt then ns.DB.pos = { pt = pt, rpt = rpt, x = math.floor(x + 0.5), y = math.floor(y + 0.5) } end
end
function ns.ResetPos()
    if not win then return end
    win:ClearAllPoints()
    win:SetPoint("CENTER", 0, 30)
    SavePos()
    ns.PrintT("Position reset to the middle of the screen.")
end

function ns.ShowPage(key)
    local def = byKey[key] or byKey[OLD[key] or ""] or ns.pages[1]
    if not def.frame then
        def.frame = CreateFrame("Frame", nil, body)
        def.frame:SetPoint("TOPLEFT", PAD, 0)
        def.frame:SetSize(ns.PAGE_W, ns.PAGE_H)
        def.build(def.frame)
    end
    for _, d in ipairs(ns.pages) do
        if d.frame then d.frame:SetShown(d == def) end
        d.nav.chosen = d == def
        d.nav:Look()
    end
    ns.SetLabel(head.title, def.label)
    ns.SetLabel(head.tip, def.tip)
    ns.DB.page = def.key
    if ns.ShowGroup and OLD[key] == "abilities" then ns.ShowGroup(key) end
    if def.onShow then def.onShow() end
end

function ns.Toggle(show)
    if not win then return end
    if show == nil then show = not win:IsShown() end
    win:SetShown(show)
    if show then
        ns.ShowPage(ns.DB.page)
        ns.QueryStatus(true)
    end
end

---------------------------------------------------------------------------------------------------- the rail
local function BuildRail()
    local rail = CreateFrame("Frame", nil, win)
    rail:SetPoint("TOPLEFT", 1, -1)
    rail:SetPoint("BOTTOMLEFT", 1, 1)
    rail:SetWidth(RAIL)
    ns.Surface(rail, C.rail, nil, 9)
    local w = RAIL - 24

    local logo = ns.Icon(rail, ns.LOGO, 26)
    logo.back:SetPoint("TOPLEFT", 14, -16)
    local name = ns.Text(rail, 14, C.text, nil, { fit = w - 38 })
    name:SetText("Selfbot Panel")
    name:SetPoint("TOPLEFT", 50, -16)
    local version = ns.Text(rail, 10, C.faint, nil, { fit = w - 38 })
    version:SetText("ForeverCore  " .. ns.VERSION)
    version:SetPoint("TOPLEFT", 50, -33)

    -- the character, what it does, and the one button that matters
    local me = ns.Card(rail, w, 122)
    me:SetPoint("TOPLEFT", 12, -60)
    local face = me:CreateTexture(nil, "ARTWORK")
    face:SetSize(38, 38)
    face:SetPoint("TOPLEFT", 12, -12)
    local who = ns.Text(me, 14, C.text, nil, { fit = w - 72 })
    who:SetPoint("TOPLEFT", 60, -13)
    local doing = ns.Text(me, 11, C.muted, nil, { fit = w - 72 })
    doing:SetPoint("TOPLEFT", 60, -33)
    local power = ns.Button(me, w - 24, 38, "Start", function() ns.ToggleActive() end, { kind = "primary", glyph = "power", size = 14, tip = function()
        local on = ns.state.attached
        return T(on and "Stop Self Bot" or "Start Self Bot"),
            T(on and "The bot logic lets go of your character. You steer yourself again."
                or "Combat assistance starts with your selected settings. Sensitive actions require individual confirmation."),
            ".bot self " .. (on and "off" or "on")
    end })
    power:SetPoint("BOTTOMLEFT", 12, 12)
    local function Paint()
        local st = ns.state
        local _, class = UnitClass("player")
        local cc = RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
        who:SetTextColor(cc and cc.r or 1, cc and cc.g or 1, cc and cc.b or 1)
        ns.SetFitted(who, UnitName("player") or "?")
        ns.SetFitted(doing, ns.GoalText())
        ns.SetTextColor(doing, st.known and st.attached and C.accent or C.muted)
        power:SetKind(st.attached and "danger" or "primary")
        ns.SetLabel(power.label, st.attached and "Stop" or "Start")
    end
    local function Face() if SetPortraitTexture then SetPortraitTexture(face, "player") end end
    win:HookScript("OnShow", Face)
    Face()
    ns.On("STATE", Paint)
    Paint()

    for i, def in ipairs(ns.pages) do
        local b = CreateFrame("Button", nil, rail)
        b:SetSize(w, 38)
        b:SetPoint("TOPLEFT", 12, -198 - (i - 1) * 42)
        ns.Surface(b, C.raised)
        b.glyph = ns.Glyph(b, def.glyph, 18)
        b.glyph:SetPoint("LEFT", 12, 0)
        b.label = ns.Text(b, 13, C.text, def.label, { fit = w - 52 })
        b.label:SetPoint("LEFT", 40, 0)
        function b:Look()
            self.fill:SetColor(self.chosen and C.accentDim or C.raised, (self.chosen or self.over) and 1 or 0)
            local c = self.chosen and C.accent or self.over and C.text or C.muted
            self.glyph:SetVertexColor(c[1], c[2], c[3])
            ns.SetTextColor(self.label, self.chosen and C.text or c)
        end
        def.nav = ns.Clickable(b, function() ns.ShowPage(def.key) end)
    end

    local chat = ns.IconButton(rail, "chat", 28, function() ns.ShowDiscord() end,
        { "Discord", "Join the project Discord. A window opens with the invite link to copy." })
    chat:SetPoint("BOTTOMLEFT", 12, 10)
    local cup = ns.IconButton(rail, "cup", 28, function() ns.ShowDonate() end,
        { "Buy Me a Coffee", "My add-ons stay free. If you like the panel, you can support it via PayPal. A window opens with the link to copy." })
    cup:SetPoint("LEFT", chat, "RIGHT", 4, 0)
    local credit = ns.Text(rail, 10, C.faint, nil, { fit = w - 72, align = "RIGHT" })
    credit:SetText(ns.CREDITS)
    credit:SetPoint("BOTTOMRIGHT", -14, 19)
end

---------------------------------------------------------------------------------------------------- the page side
local function BuildBody()
    local side = CreateFrame("Frame", nil, win)
    side:SetPoint("TOPLEFT", RAIL, 0)
    side:SetPoint("BOTTOMRIGHT")

    head.title = ns.Text(side, 21, C.text, nil, { fit = 460 })
    head.title:SetPoint("TOPLEFT", PAD, -18)
    head.tip = ns.Text(side, 12, C.muted, nil, { fit = 560 })
    head.tip:SetPoint("TOPLEFT", PAD, -45)

    local close = ns.IconButton(side, "close", 28, function() win:Hide() end, { "Close", "Closes the panel (Esc). /tfsb opens it again." })
    close:SetPoint("TOPRIGHT", -14, -14)
    local lock = ns.IconButton(side, "lock", 28, function() ns.DB.locked = not ns.DB.locked; ns.Fire("SETTINGS") end,
        { "Lock", "Locks or unlocks the window position." })
    lock:SetPoint("RIGHT", close, "LEFT", -4, 0)
    ns.On("SETTINGS", function() ns.SetGlyph(lock.glyph, ns.DB.locked and "lock" or "unlock") end)
    ns.SetGlyph(lock.glyph, ns.DB.locked and "lock" or "unlock")
    local refresh = ns.IconButton(side, "refresh", 28, function() ns.QueryStatus() end,
        { "Refresh", "Asks the server for the self bot's state now." })
    refresh:SetPoint("RIGHT", lock, "LEFT", -4, 0)

    body = CreateFrame("Frame", nil, side)
    body:SetPoint("TOPLEFT", 0, -HEAD)
    body:SetPoint("BOTTOMRIGHT", 0, FOOT)

    local foot = CreateFrame("Frame", nil, side)
    foot:SetPoint("BOTTOMLEFT", PAD, 0)
    foot:SetPoint("BOTTOMRIGHT", -PAD, 0)
    foot:SetHeight(FOOT)
    local rule = ns.Line(foot)
    rule:SetPoint("TOPLEFT")
    rule:SetPoint("TOPRIGHT")
    local last = ns.Text(foot, 11, C.faint, nil, { fit = 420 })
    last:SetPoint("LEFT")
    local link = ns.Text(foot, 11, C.faint, nil, { fit = 250, align = "RIGHT" })
    link:SetPoint("RIGHT")
    local hit = CreateFrame("Frame", nil, foot)
    hit:SetAllPoints(link)
    hit:EnableMouse(true)
    hit:SetScript("OnEnter", function(self)
        ns.ShowTip(self, { "Connection", "Add-on channel: the switches go to the server hidden and work in combat too. Chat commands: the server did not answer on the add-on channel (or you chose chat commands in the settings); every switch sends the normal .bot self command." })
    end)
    hit:SetScript("OnLeave", ns.HideTip)
    local function Paint()
        ns.SetFitted(last, ns.lastCmd and T("Last change: ") .. ns.Paint("muted", ns.lastCmd) or T("Ready. Hover any switch to see what it does."))
        local how = ns.DB.chatOnly and "chat" or ns.link
        ns.SetFitted(link, how == "addon" and ns.Paint("ok", T("Add-on channel")) or how == "chat" and ns.Paint("warn", T("Chat commands"))
            or T("Connecting ..."))
    end
    for _, event in ipairs({ "SENT", "LINK", "LANG", "SETTINGS" }) do ns.On(event, Paint) end
    Paint()
end

---------------------------------------------------------------------------------------------------- build
ns.On("READY", function()
    win = CreateFrame("Frame", "TortoiseForeverSelfbotPanelFrame", UIParent)
    win:SetSize(W, H)
    win:SetClampedToScreen(true)
    win:SetMovable(true)
    win:EnableMouse(true)
    win:SetToplevel(true)
    win:Hide()
    ns.Shadow(win)
    ns.Surface(win, C.window, C.line, 10)
    ns.ApplyStrata()
    win:SetScale(ns.DB.scale)
    local p = ns.DB.pos
    if p and p.pt then win:SetPoint(p.pt, UIParent, p.rpt or p.pt, p.x or 0, p.y or 0) else win:SetPoint("CENTER", 0, 30) end
    win:RegisterForDrag("LeftButton")
    win:SetScript("OnDragStart", function() if not ns.DB.locked then win:StartMoving() end end)
    win:SetScript("OnDragStop", function() win:StopMovingOrSizing(); SavePos() end)
    win:SetScript("OnShow", function() ns.DB.shown = true end)
    win:SetScript("OnHide", function() ns.DB.shown = false end)
    -- while the window is open and the self bot runs, keep "what it does" fresh (hidden channel only)
    local waited = 0
    win:SetScript("OnUpdate", function(_, elapsed)
        waited = waited + elapsed
        if waited < (ns.state.attached and 4 or 15) then return end
        waited = 0
        if not (ns.Net and ns.Net.Busy()) then ns.QueryStatus(true) end
    end)
    if UISpecialFrames then table.insert(UISpecialFrames, "TortoiseForeverSelfbotPanelFrame") end
    BuildRail()
    BuildBody()
    if ns.DB.shown then ns.Toggle(true) end
end)

-- key bindings (Bindings.xml) and macros
function TortoiseForeverSelfbotPanel_Toggle() ns.Toggle() end
function TortoiseForeverSelfbotPanel_ToggleBot() ns.ToggleActive() end
