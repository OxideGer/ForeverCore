-- TortoiseForever Selfbot Panel — page "Lazy Key": one key that plays your own character, one spell per press
-- (".bot lazy [dps|tank|heal]", TortoiseBotsForever). The server picks the next spell of your rotation and casts it.
-- The client will not let an add-on pick spells in a fight, so every key here clicks a secure button whose macro text is
-- the chat command: it runs as your own line, in combat too. The page makes character macros of the same lines and binds
-- keys straight to the buttons; both only out of combat (the client locks macros and bindings in a fight).

local ADDON, ns = ...
if not ns.forever then return end
local C = ns.C
local T = function(s) return ns.T(s) end
local I = "Interface\\Icons\\"

-- role = the role this key needs (ns.RoleAllowed), nil = every class
local KEYS = {
    { key = "auto", button = "TFSPLazyAuto", macro = "TB Lazy Key",  cmd = ".bot lazy",      role = nil,
      icon = I .. "Spell_Nature_Lightning", accent = C.gold,
      title = "Lazy Key (your spec)", tip = "Plays the role of your spec: tank spec tanks, healer spec heals, the rest deals damage." },
    { key = "dps",  button = "TFSPLazyDps",  macro = "TB Lazy DPS",  cmd = ".bot lazy dps",  role = "dps",
      icon = I .. "Ability_Rogue_Eviscerate", accent = C.amber,
      title = "Lazy Key: Damage", tip = "Damage rotation whatever your spec: procs and executes, cooldowns, dots, combo points, the filler." },
    { key = "tank", button = "TFSPLazyTank", macro = "TB Lazy Tank", cmd = ".bot lazy tank", role = "tank",
      icon = I .. "Ability_Warrior_DefensiveStance", accent = C.blue,
      title = "Lazy Key: Tank", tip = "Tank rotation whatever your spec: stance or form, taunt when your target hits someone else, threat." },
    { key = "heal", button = "TFSPLazyHeal", macro = "TB Lazy Heal", cmd = ".bot lazy heal", role = "healer",
      icon = I .. "Spell_Holy_FlashHeal", accent = C.green,
      title = "Lazy Key: Heal", tip = "Heals the most hurt group member in 40 yards (you too); with nobody hurt it fights." },
}
ns.LAZY_KEYS = KEYS

---------------------------------------------------------------------------------------------------- the secure buttons
-- made when the file loads (before any fight), bound in Bindings.xml as "CLICK <name>:LeftButton"
for _, k in ipairs(KEYS) do
    local ok, b = pcall(CreateFrame, "Button", k.button, UIParent, "SecureActionButtonTemplate")
    if ok and b then
        b:RegisterForClicks("AnyUp", "AnyDown")
        b:SetAttribute("type", "macro")
        b:SetAttribute("macrotext", k.cmd)
    end
    k.binding = "CLICK " .. k.button .. ":LeftButton"
    _G["BINDING_NAME_" .. k.binding] = k.title
end
ns.On("READY", function()
    for _, k in ipairs(KEYS) do _G["BINDING_NAME_" .. k.binding] = T(k.title) end
end)
ns.On("LANG", function()
    for _, k in ipairs(KEYS) do _G["BINDING_NAME_" .. k.binding] = T(k.title) end
end)

local function InCombat() return InCombatLockdown and InCombatLockdown() end

local function Usable(k)
    if not k.role then return true end
    local _, token = UnitClass("player")
    if token == "WARLOCK" and k.role ~= "dps" then return false end   -- the warlock has one rotation; the role word does nothing
    return ns.RoleAllowed(k.role)
end

-- "F, SHIFT-2" in the client's key names, or nil
local function KeysText(k)
    if not GetBindingKey then return nil end
    local list = { GetBindingKey(k.binding) }
    if #list == 0 then return nil end
    for i, key in ipairs(list) do list[i] = (GetBindingText and GetBindingText(key)) or key end
    return table.concat(list, ", ")
end

local function SaveKeys()
    local set = GetCurrentBindingSet and GetCurrentBindingSet() or 2
    if SaveBindings then SaveBindings(set) end
end

---------------------------------------------------------------------------------------------------- macros
local MACRO_ICON = { auto = 136048, dps = 132292, tank = 132341, heal = 135907 }   -- the file ids of the row icons

function ns.LazyMacro(k)
    if InCombat() then ns.PrintT("Not in combat: the game locks macros and key bindings during a fight."); return end
    if not (CreateMacro and GetMacroIndexByName) then ns.PrintT("This client cannot make macros from an add-on."); return end
    local index = GetMacroIndexByName(k.macro) or 0
    local icon = MACRO_ICON[k.key] or 134400
    if index > 0 then
        if not GetMacroBody or GetMacroBody(index) ~= k.cmd then
            ns.PrintT("A different macro already uses the name %s.", k.macro)
            return
        end
        local ok = pcall(EditMacro, index, k.macro, icon, k.cmd)
        if not ok then ok = pcall(EditMacro, index, k.macro, nil, k.cmd) end
        if not ok then ns.PrintT("Could not make the macro: %s", k.macro); return end
        ns.PrintT("Macro %s updated. It is on your cursor: drop it on an action bar.", k.macro)
    else
        local _, numChar = GetNumMacros()
        local maxChar = MAX_CHARACTER_MACROS or 18
        if (numChar or 0) >= maxChar then
            ns.PrintT("Your character macros are full (%d). Delete one under Esc > Macros.", maxChar)
            return
        end
        local ok, idx = pcall(CreateMacro, k.macro, icon, k.cmd, true)
        if not ok or not idx then ok, idx = pcall(CreateMacro, k.macro, 134400, k.cmd, true) end
        if not ok or not idx then ns.PrintT("Could not make the macro: %s", tostring(idx)); return end
        index = idx
        ns.PrintT("Macro %s made. It is on your cursor: drop it on an action bar.", k.macro)
    end
    if PickupMacro and index and index > 0 then PickupMacro(index) end
end

---------------------------------------------------------------------------------------------------- key bindings
local MODS = { LSHIFT = true, RSHIFT = true, LCTRL = true, RCTRL = true, LALT = true, RALT = true, UNKNOWN = true,
               LMETA = true, RMETA = true }
local MOUSE = { MiddleButton = "BUTTON3", Button4 = "BUTTON4", Button5 = "BUTTON5" }

local function WithMods(key)
    local s = ""
    if IsAltKeyDown() then s = s .. "ALT-" end
    if IsControlKeyDown() then s = s .. "CTRL-" end
    if IsShiftKeyDown() then s = s .. "SHIFT-" end
    return s .. key
end

local function Bind(k, key)
    if InCombat() then ns.PrintT("Not in combat: the game locks macros and key bindings during a fight."); return end
    local ok = SetBindingClick and SetBindingClick(key, k.button, "LeftButton")
    if not ok then ns.PrintT("Could not bind %s.", key); return end
    SaveKeys()
    ns.PrintT("%s is now on %s.", T(k.title), (GetBindingText and GetBindingText(key)) or key)
    ns.Fire("LAZYKEYS")
end

local function TryBind(k, key)
    local old = GetBindingAction and GetBindingAction(key, true) or ""
    if old ~= "" and old ~= k.binding then
        local name = _G["BINDING_NAME_" .. old] or old
        ns.Confirm({ title = T("Replace key?"),
            text = T("%s is bound to %s. Put %s on it instead?"):format((GetBindingText and GetBindingText(key)) or key, name, T(k.title)),
            icon = k.icon, okKey = "Replace", accept = function() Bind(k, key) end })
    else
        Bind(k, key)
    end
end

function ns.LazyClearKeys(k)
    if InCombat() then ns.PrintT("Not in combat: the game locks macros and key bindings during a fight."); return end
    local list = { GetBindingKey(k.binding) }
    if #list == 0 then ns.PrintT("%s has no key.", T(k.title)); return end
    for _, key in ipairs(list) do SetBinding(key) end
    SaveKeys()
    ns.PrintT("Key of %s removed.", T(k.title))
    ns.Fire("LAZYKEYS")
end

---------------------------------------------------------------------------------------------------- the page
ns.AddPage({
    key = "lazy", icon = I .. "Spell_Nature_Lightning", label = "Lazy Key",
    tip = "One key that plays your character: one spell of your rotation per press, in combat too.",
    build = function(f)
        local W = ns.PAGE_W
        local y = 0

        local h1 = ns.Heading(f, "LAZY KEY", C.gold, W)
        h1:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local guide = ns.Text(f, 11, C.text,
            "Press the key, the server picks the next spell of your rotation and casts it on your target: one spell per press, in combat too. It works for every class.\n1. Pick a row below.  2. Bind Key: press the key you want, or Make Macro: drop the macro on an action bar.  3. Select an enemy and press it again and again.")
        guide:SetPoint("TOPLEFT", 0, y)
        guide:SetWidth(W)
        guide:SetJustifyV("TOP")
        if guide.SetSpacing then guide:SetSpacing(2) end
        y = y - 74

        local rows = {}
        local ROW_H, GAP, BW = 56, 5, 116
        local capture   -- the "press a key" layer, made below

        for i, k in ipairs(KEYS) do
            local r = ns.Card(f, W, ROW_H)
            r:SetPoint("TOPLEFT", 0, y - (i - 1) * (ROW_H + GAP))
            r.k = k
            local strip = ns.Tex(r, "ARTWORK", k.accent)
            strip:SetPoint("TOPLEFT", 1, -1)
            strip:SetPoint("BOTTOMLEFT", 1, 1)
            strip:SetWidth(3)
            r.icon = r:CreateTexture(nil, "ARTWORK")
            r.icon:SetSize(40, 40)
            r.icon:SetPoint("LEFT", 12, 0)
            ns.SetIcon(r.icon, k.icon)
            local textW = W - 62 - 3 * BW - 2 * 6 - 14
            r.title = ns.Text(r, 13, k.accent, k.title)
            r.title:SetPoint("TOPLEFT", 62, -7)
            if r.title.SetWordWrap then r.title:SetWordWrap(false) end
            ns.FitText(r.title, textW, 13)
            r.cmd = ns.Text(r, 10, { 0.62, 0.83, 1 })
            r.cmd:SetText(k.cmd)
            r.cmd:SetPoint("TOPLEFT", 62, -24)
            r.keys = ns.Text(r, 10, C.muted)
            r.keys:SetPoint("TOPLEFT", 62, -38)
            r.keys:SetWidth(textW)
            if r.keys.SetWordWrap then r.keys:SetWordWrap(false) end
            -- tooltip over the text part
            r:EnableMouse(true)
            r:SetScript("OnEnter", function(self)
                local why = not Usable(k) and T("Your class cannot play this role.") or nil
                ns.Tip(self, T(k.title), T(k.tip) .. (why and ("\n|cffe65454" .. why .. "|r") or ""), k.accent, T("Command: ") .. k.cmd)
            end)
            r:SetScript("OnLeave", ns.HideTip)

            local clear = ns.Button(r, BW, 26, "Clear Key", "normal", I .. "Spell_Shadow_SacrificialShield", k.accent)
            clear:SetPoint("RIGHT", r, "RIGHT", -10, 0)
            clear.tipTitle, clear.tipText = "Clear Key", "Removes every key bound to this row."
            clear.onClick = function() ns.LazyClearKeys(k) end
            local bind = ns.Button(r, BW, 26, "Bind Key", "primary", I .. "INV_Misc_Key_03", k.accent)
            bind:SetPoint("RIGHT", clear, "LEFT", -6, 0)
            bind.tipTitle, bind.tipText = "Bind Key", "Click, then press the key (Shift, Ctrl and Alt combinations and mouse buttons 3 to 5 work too). Esc cancels."
            bind.onClick = function()
                if InCombat() then ns.PrintT("Not in combat: the game locks macros and key bindings during a fight."); return end
                capture:Start(k)
            end
            local macro = ns.Button(r, BW, 26, "Make Macro", "normal", I .. "INV_Misc_Note_01", k.accent)
            macro:SetPoint("RIGHT", bind, "LEFT", -6, 0)
            macro.tipTitle, macro.tipText, macro.tipCmd = "Make Macro",
                "Makes (or updates) a character macro with this command and puts it on your cursor: drop it on an action bar.", k.cmd
            macro.onClick = function() ns.LazyMacro(k) end
            r.buttons = { macro, bind, clear }
            rows[i] = r
        end
        y = y - #KEYS * (ROW_H + GAP) - 6

        local h2 = ns.Heading(f, "GOOD TO KNOW", C.muted, W)
        h2:SetPoint("TOPLEFT", 0, y)
        y = y - 20
        local notes = ns.Text(f, 10, C.muted,
            "- Making macros and binding keys works only out of combat; the keys themselves work in combat.\n- The keys are also under Options > Key Bindings > AddOns > TortoiseForever Selfbot Panel.\n- With no enemy selected out of combat, the key keeps your buffs up. The warlock always plays its own rotation.\n- Roles your class cannot play are greyed out.")
        notes:SetPoint("TOPLEFT", 0, y)
        notes:SetWidth(W)
        notes:SetJustifyV("TOP")
        if notes.SetSpacing then notes:SetSpacing(2) end

        -- "press a key" layer over the page
        capture = CreateFrame("Button", nil, f)
        capture:SetAllPoints(f)
        capture:SetFrameLevel(f:GetFrameLevel() + 20)
        local shade = ns.Tex(capture, "BACKGROUND", { 0, 0, 0 }, 0.82)
        shade:SetAllPoints()
        capture.icon = capture:CreateTexture(nil, "ARTWORK")
        capture.icon:SetSize(48, 48)
        capture.icon:SetPoint("CENTER", 0, 40)
        capture.text = ns.Text(capture, 14, C.gold)
        capture.text:SetPoint("TOP", capture.icon, "BOTTOM", 0, -12)
        capture.text:SetJustifyH("CENTER")
        capture.sub = ns.Text(capture, 11, C.muted, "Esc or right click cancels.")
        capture.sub:SetPoint("TOP", capture.text, "BOTTOM", 0, -8)
        capture.sub:SetJustifyH("CENTER")
        capture:RegisterForClicks("AnyUp")
        capture:Hide()
        function capture:Start(k)
            self.k = k
            ns.SetIcon(self.icon, k.icon)
            self.text:SetText(T("Press the key for %s"):format(T(k.title)))
            self:Show()
            self:EnableKeyboard(true)
            if self.SetPropagateKeyboardInput then self:SetPropagateKeyboardInput(false) end
        end
        function capture:Stop()
            self:EnableKeyboard(false)
            self:Hide()
            self.k = nil
        end
        capture:SetScript("OnKeyDown", function(self, key)
            if MODS[key] then return end
            local k = self.k
            self:Stop()
            if key == "ESCAPE" or not k then return end
            TryBind(k, WithMods(key))
        end)
        capture:SetScript("OnMouseDown", function(self, button)
            if button == "RightButton" then self:Stop(); return end
            local key = MOUSE[button]
            if not key then return end
            local k = self.k
            self:Stop()
            if k then TryBind(k, WithMods(key)) end
        end)
        capture:SetScript("OnHide", function(self) if self.k then self:Stop() end end)
        f:SetScript("OnHide", function() if capture:IsShown() then capture:Stop() end end)

        local function Paint()
            for _, r in ipairs(rows) do
                local k = r.k
                local ok = Usable(k)
                r.icon:SetDesaturated(not ok)
                r:SetAlpha(ok and 1 or 0.55)
                local fight = InCombat()
                for _, b in ipairs(r.buttons) do b:SetDisabled(not ok or fight) end
                if not ok then
                    r.keys:SetText(T("Your class cannot play this role."))
                else
                    local keys = KeysText(k)
                    if keys then r.keys:SetText(T("Key: %s"):format("|cffecedf3" .. keys .. "|r"))
                    else r.keys:SetText(T("No key yet.")) end
                end
            end
        end
        ns.On("LAZYKEYS", Paint)
        ns.On("LANG", Paint)
        local ev = CreateFrame("Frame", nil, f)
        ev:RegisterEvent("UPDATE_BINDINGS")
        ev:RegisterEvent("PLAYER_REGEN_DISABLED")
        ev:RegisterEvent("PLAYER_REGEN_ENABLED")
        ev:SetScript("OnEvent", function(_, e)
            if e == "PLAYER_REGEN_DISABLED" and capture:IsShown() then capture:Stop() end
            Paint()
        end)
        Paint()
    end,
    onShow = function() ns.Fire("LAZYKEYS") end,
})
