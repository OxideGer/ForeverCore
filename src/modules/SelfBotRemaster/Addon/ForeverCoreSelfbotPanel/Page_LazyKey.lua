-- ForeverCore Selfbot Panel — page "Lazy Key": one key that plays your own character, one spell per press
-- (".bot lazy [dps|tank|heal]", ForeverCore). The server picks the next spell of your rotation and casts it.
-- The client will not let an add-on pick spells in a fight, so every key here clicks a secure button whose macro text is
-- the chat command: it runs as your own line, in combat too. The page makes character macros of the same lines and binds
-- keys straight to the buttons; both only out of combat (the client locks macros and bindings in a fight).

local _, ns = ...
if not ns.forever then return end
local C = ns.C
local T = ns.T
local I = "Interface\\Icons\\"

-- role = the role this key needs (ns.RoleAllowed), nil = every class
local KEYS = {
    { key = "auto", button = "TFSPLazyAuto", macro = "TB Lazy Key",  cmd = ".bot lazy",      role = nil,
      icon = I .. "Spell_Nature_Lightning",
      title = "Lazy Key (your spec)", tip = "Plays the role of your spec: tank spec tanks, healer spec heals, the rest deals damage." },
    { key = "dps",  button = "TFSPLazyDps",  macro = "TB Lazy DPS",  cmd = ".bot lazy dps",  role = "dps",
      icon = I .. "Ability_Rogue_Eviscerate",
      title = "Lazy Key: Damage", tip = "Damage rotation whatever your spec: procs and executes, cooldowns, dots, combo points, the filler." },
    { key = "tank", button = "TFSPLazyTank", macro = "TB Lazy Tank", cmd = ".bot lazy tank", role = "tank",
      icon = I .. "Ability_Warrior_DefensiveStance",
      title = "Lazy Key: Tank", tip = "Tank rotation whatever your spec: stance or form, taunt when your target hits someone else, threat." },
    { key = "heal", button = "TFSPLazyHeal", macro = "TB Lazy Heal", cmd = ".bot lazy heal", role = "healer",
      icon = I .. "Spell_Holy_FlashHeal",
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
    key = "lazy", glyph = "bolt", label = "Lazy Key", tip = "One spell of your rotation per press, in combat too.",
    onShow = function() ns.Fire("LAZYKEYS") end,
    build = function(f)
        local W = ns.PAGE_W
        ns.Text(f, 12, C.muted, "Press the key, the server picks the next spell of your rotation and casts it on your target. Bind a key, or put the macro on an action bar.",
            { width = W - 4 }):SetPoint("TOPLEFT", 2, 0)

        local rows, ROW = {}, 74
        local capture
        for i, k in ipairs(KEYS) do
            local r = ns.Card(f, W, ROW)
            r:SetPoint("TOPLEFT", 0, -44 - (i - 1) * (ROW + 10))
            local icon = ns.Icon(r, k.icon, 38)
            icon.back:SetPoint("LEFT", 16, 0)
            local clear = ns.IconButton(r, "delete", 30, function() ns.LazyClearKeys(k) end, { "Clear Key", "Removes every key bound to this row." })
            clear:SetPoint("RIGHT", -14, 0)
            local bind = ns.Button(r, 116, 32, "Bind Key", function()
                if InCombat() then ns.PrintT("Not in combat: the game locks macros and key bindings during a fight."); return end
                capture:Start(k)
            end, { kind = "primary", tip = { "Bind Key", "Click, then press the key (Shift, Ctrl and Alt combinations and mouse buttons 3 to 5 work too). Esc cancels." } })
            bind:SetPoint("RIGHT", clear, "LEFT", -6, 0)
            local macro = ns.Button(r, 116, 32, "Make Macro", function() ns.LazyMacro(k) end,
                { tip = { "Make Macro", "Makes (or updates) a character macro with this command and puts it on your cursor: drop it on an action bar.", k.cmd } })
            macro:SetPoint("RIGHT", bind, "LEFT", -8, 0)
            local room = W - 72 - 306
            ns.Text(r, 14, C.text, k.title, { fit = room }):SetPoint("TOPLEFT", 70, -16)
            r.keys = ns.Text(r, 12, C.muted, nil, { fit = room })
            r.keys:SetPoint("TOPLEFT", 70, -39)
            r:EnableMouse(true)
            r:SetScript("OnEnter", function(self) ns.ShowTip(self, { k.title, k.tip, k.cmd }) end)
            r:SetScript("OnLeave", ns.HideTip)
            r.k, r.icon, r.buttons = k, icon, { macro, bind, clear }
            rows[i] = r
        end
        ns.Text(f, 11, C.faint, "- Making macros and binding keys works only out of combat; the keys themselves work in combat.\n- The keys are also under Options > Key Bindings > AddOns > ForeverCore Selfbot Panel.\n- With no enemy selected out of combat, the key keeps your buffs up. The warlock always plays its own rotation.\n- Roles your class cannot play are greyed out.",
            { width = W - 4 }):SetPoint("TOPLEFT", 2, -390)

        -- "press a key" over the page
        capture = CreateFrame("Button", nil, f)
        capture:SetAllPoints(f)
        capture:SetFrameLevel(f:GetFrameLevel() + 30)
        ns.Surface(capture, { C.window[1], C.window[2], C.window[3], 0.96 })
        capture.icon = ns.Icon(capture, KEYS[1].icon, 52)
        capture.icon.back:SetPoint("CENTER", 0, 50)
        capture.text = ns.Text(capture, 17, C.text, nil, { fit = W - 60, align = "CENTER" })
        capture.text:SetPoint("CENTER", 0, -6)
        ns.Text(capture, 12, C.muted, "Esc or right click cancels.", { fit = W - 60, align = "CENTER" }):SetPoint("CENTER", 0, -34)
        capture:RegisterForClicks("AnyUp")
        capture:Hide()
        function capture:Start(k)
            self.k = k
            ns.SetIcon(self.icon, k.icon)
            ns.SetFitted(self.text, T("Press the key for %s"):format(T(k.title)))
            self:Show()
            self:EnableKeyboard(true)
            if self.SetPropagateKeyboardInput then self:SetPropagateKeyboardInput(false) end
        end
        function capture:Stop()
            local k = self.k
            self.k = nil
            self:EnableKeyboard(false)
            self:Hide()
            return k
        end
        capture:SetScript("OnKeyDown", function(self, key)
            if MODS[key] then return end
            local k = self:Stop()
            if k and key ~= "ESCAPE" then TryBind(k, WithMods(key)) end
        end)
        capture:SetScript("OnMouseDown", function(self, button)
            if button == "RightButton" then self:Stop()
            elseif MOUSE[button] then
                local k = self:Stop()
                if k then TryBind(k, WithMods(MOUSE[button])) end
            end
        end)
        f:SetScript("OnHide", function() if capture.k then capture:Stop() end end)

        local function Paint()
            local fight = InCombat()
            for _, r in ipairs(rows) do
                local ok = Usable(r.k)
                r.icon:SetDesaturated(not ok)
                r:SetAlpha(ok and 1 or 0.45)
                for _, b in ipairs(r.buttons) do b:SetOff(not ok or fight) end
                local keys = ok and KeysText(r.k)
                ns.SetFitted(r.keys, not ok and T("Your class cannot play this role.") or keys and T("Key: %s"):format(ns.Paint("accent", keys)) or T("No key yet."))
            end
        end
        ns.On("LAZYKEYS", Paint)
        ns.On("LANG", Paint)
        local ev = CreateFrame("Frame", nil, f)
        for _, event in ipairs({ "UPDATE_BINDINGS", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED" }) do ev:RegisterEvent(event) end
        ev:SetScript("OnEvent", function(_, event)
            if event == "PLAYER_REGEN_DISABLED" and capture.k then capture:Stop() end
            Paint()
        end)
        Paint()
    end,
})
