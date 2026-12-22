-- ForeverCore Selfbot Panel — core: settings, languages, the self bot's switches, talking to the server.
-- Credits: Tempritscher
--
-- TBM selfpanel and .bot self share one authoritative settings model.
local ADDON, ns = ...
local version = GetBuildInfo and GetBuildInfo()
ns.forever = type(version) == "string" and (version:match("^1%.60%.%d+$") or version:match("^1%.60%.%d+%.%d+$"))
if not ns.forever then return end

ns.VERSION     = "3.1.0"
ns.CREDITS     = "Tempritscher"
ns.DISCORD_URL = "https://discord.gg/XQQFeCHJJR"
ns.TORTOISE_DISCORD_URL = "https://discord.gg/EsDqre8zEW"
ns.DONATE_URL  = "https://www.paypal.com/paypalme/tempritscher"
ns.TITLE       = "ForeverCore Selfbot Panel"

local DEFAULTS = {
    scale = 0.9, locked = false, onTop = false, echo = false, shown = false, minimap = true, mmAngle = 225,
    page = "overview", pos = nil, lang = nil, confirmOff = true, confirmDelete = true, chatOnly = false, quickBar = true,
}

---------------------------------------------------------------------------------------------------- languages
-- code = WoW client locale, tr = translation table (Locales\*.lua). enUS / enGB are the English originals.
ns.LANGS = {
    { code = "enUS", name = "English (US)",   flag = "us" },
    { code = "enGB", name = "English (UK)",   flag = "gb" },
    { code = "deDE", name = "Deutsch",        flag = "de", tr = "deDE" },
    { code = "esES", name = "Español (ES)",   flag = "es", tr = "esES" },
    { code = "esMX", name = "Español (MX)",   flag = "mx", tr = "esMX" },
    { code = "frFR", name = "Français",       flag = "fr", tr = "frFR" },
    { code = "itIT", name = "Italiano",       flag = "it", tr = "itIT" },
    { code = "koKR", name = "한국어",          flag = "kr", tr = "koKR" },
    { code = "ptBR", name = "Português (BR)", flag = "br", tr = "ptBR" },
    { code = "ruRU", name = "Русский",        flag = "ru", tr = "ruRU" },
    { code = "zhCN", name = "简体中文",        flag = "cn", tr = "zhCN" },
    { code = "zhTW", name = "繁體中文",        flag = "tw", tr = "zhTW" },
}
ns.LANG_BY_CODE = {}
for _, l in ipairs(ns.LANGS) do ns.LANG_BY_CODE[l.code] = l end
ns.LANG_ALIASES = {
    en = "enUS", us = "enUS", gb = "enGB", uk = "enGB", de = "deDE", es = "esES", mx = "esMX", fr = "frFR",
    it = "itIT", ko = "koKR", kr = "koKR", pt = "ptBR", br = "ptBR", ru = "ruRU", cn = "zhCN", zh = "zhCN", tw = "zhTW",
}
ns.lang = "enUS"

function ns.T(s)
    local l = ns.LANG_BY_CODE[ns.lang]
    local loc = TFSP_LOCALES
    local tbl = l and l.tr and loc and (loc[l.tr] or (l.tr == "esMX" and loc.esES))
    return (tbl and tbl[s]) or s
end
local T = ns.T

---------------------------------------------------------------------------------------------------- tiny event bus
local listeners = {}
function ns.On(ev, fn)
    listeners[ev] = listeners[ev] or {}
    table.insert(listeners[ev], fn)
end
function ns.Fire(ev, ...)
    for _, fn in ipairs(listeners[ev] or {}) do
        local ok, err = pcall(fn, ...)
        if not ok then geterrorhandler()(err) end
    end
end

---------------------------------------------------------------------------------------------------- helpers
function ns.Trim(s) return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")) end

function ns.Print(msg)
    if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage("|cff66d9a8Selfbot Panel:|r " .. tostring(msg)) end
end
function ns.PrintT(key, ...)
    if select("#", ...) > 0 then ns.Print(T(key):format(...)) else ns.Print(T(key)) end
end

function ns.StripCodes(s)
    s = tostring(s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    s = s:gsub("|H[^|]+|h%[([^%]]*)%]|h", "%1"):gsub("|h", "")
    return ns.Trim(s)
end

local function IsSecret(v) return issecretvalue ~= nil and issecretvalue(v) end
ns.IsSecret = IsSecret

---------------------------------------------------------------------------------------------------- supported server features
-- bit = the server's bit (never changes), key = the command word, needs = only works while that feature is on too.
local I = "Interface\\Icons\\"
ns.GROUPS = {
    { key = "general", label = "General",   icon = I .. "INV_Misc_Gear_01",            color = "teal",
      tip = "Auto attack, buffs, targeting, defence, interrupts and trinkets." },
    { key = "combat",  label = "Combat",    icon = I .. "Ability_DualWield",           color = "bad",
      tip = "Damage rotation, joining fights, area spells, cooldowns and threat." },
    { key = "tank",    label = "Tank",      icon = I .. "Ability_Warrior_DefensiveStance", color = "blue",
      tip = "Taunts and holding the mobs." },
    { key = "healer",  label = "Healer",    icon = I .. "Spell_Holy_FlashHeal",        color = "green",
      tip = "Heals, resurrection, dispels, mana." },
    { key = "dps",     label = "DPS & Pet", icon = I .. "Ability_Hunter_BeastTaming",  color = "amber",
      tip = "Pet control and damage over time." },
}

ns.FEATURES = {
    -- general
    { key = "autoattack",   bit = 64,         group = "general", icon = I .. "INV_Sword_04",                  label = "Auto Attack", needs = "combat",
      tip = "Starts the melee swing, Auto Shot and wand Shoot.",
      off = "No swing, Auto Shot or Shoot; spells go on." },
    { key = "autobuff",     bit = 16384,      group = "general", icon = I .. "Spell_Holy_WordFortitude",      label = "Buffs",
      tip = "Allows class buffs in the rotation.",
      off = "Skips class buffs." },
    { key = "targeting",    bit = 131072,     group = "general", icon = I .. "Ability_Hunter_SniperShot",     label = "Own Targets",
      tip = "Without a selection, assists against your current victim or attackers.",
      off = "Attacks only the target you selected (none selected: nothing); heals go on." },
    { key = "autodefense",  bit = 524288,     group = "general", icon = I .. "Ability_Warrior_ShieldWall",    label = "Defensives",
      tip = "Allows defensive abilities such as Evasion or Divine Shield.",
      off = "Uses no defensive cooldowns." },
    { key = "interrupt",    bit = 1048576,    group = "general", icon = I .. "Ability_Kick",                  label = "Interrupts",
      tip = "Interrupts and silences casting enemies.",
      off = "Does not interrupt." },
    { key = "trinkets", bit = 2147483648, group = "general", icon = I .. "INV_Jewelry_Talisman_01", label = "Trinkets",
      tip = "Uses equipped self-buff trinkets.",
      off = "Leaves trinkets to you." },
    { key = "move", bit = 8, group = "general", optin = true, icon = I .. "Ability_Rogue_Sprint", label = "Short Steps",
      tip = "Steps up to three yards toward your selected melee opponent when you are standing still.", off = "Manual control." },
    { key = "npc", bit = 16, group = "general", optin = true, icon = I .. "INV_Scroll_03", label = "Quest Window",
      tip = "Opens a selected nearby quest giver. You decide which quests to take or complete.", off = "Manual control." },
    { key = "loot", bit = 32, group = "general", optin = true, icon = I .. "INV_Misc_Bag_10", label = "Loot Window",
      tip = "Opens the selected nearby corpse for looting. You choose what to take.", off = "Manual control." },
    { key = "autopotion", bit = 32768, group = "general", optin = true, icon = I .. "INV_Potion_54", label = "Potions",
      tip = "Uses a carried healing or mana potion below 25% health or 12% mana in combat.", off = "Manual control." },
    { key = "autorecovery", bit = 65536, group = "general", optin = true, icon = I .. "INV_Drink_07", label = "Eat & Drink",
      tip = "Consumes ordinary food or water from your bags while standing still outside combat.", off = "Manual control." },
    { key = "facing", bit = 262144, group = "general", optin = true, icon = I .. "Ability_Tracking", label = "Facing",
      tip = "Faces your combat target when you are standing still.", off = "Manual control." },
    { key = "avoidance", bit = 1073741824, group = "general", optin = true, icon = I .. "Spell_Shadow_RainOfFire", label = "Avoid Rings", needs = "move",
      tip = "With Short Steps enabled, tries to leave nearby hostile ground rings within five yards.", off = "Manual control." },
    { key = "pull", bit = 4, group = "combat", optin = true, icon = I .. "Ability_Marksmanship", label = "Pull Once", needs = "combat",
      tip = "Immediately attacks your selected hostile creature in melee range. Solo only, outside instances.", off = "Manual control." },
    -- combat
    { key = "combat",       bit = 1,          group = "combat",  icon = I .. "Ability_DualWield",             label = "Combat Rotation",
      tip = "Runs the damage rotation.",
      off = "Attacks nothing and casts no harmful spell; heals and buffs go on." },
    { key = "engage",       bit = 128,        group = "combat",  icon = I .. "Ability_Warrior_Charge",        label = "Join Fights", needs = "combat",
      tip = "Assists against selected enemies already fighting you.",
      off = "Assists only against your current attack target." },
    { key = "aoe",          bit = 256,        group = "combat",  icon = I .. "Spell_Fire_SelfDestruct",       label = "Area Spells", needs = "combat",
      tip = "Uses spells that hit several enemies.",
      off = "Single-target spells only." },
    { key = "cooldowns",    bit = 2097152,    group = "combat",  icon = I .. "Ability_CriticalStrike",        label = "Cooldowns",
      tip = "Allows major offensive and healing cooldowns.",
      off = "Uses no big cooldowns." },
    { key = "threat",       bit = 67108864,   group = "combat",  icon = I .. "Ability_Rogue_Feint",           label = "Threat Control",
      tip = "Allows threat abilities such as Sunder Armor or Righteous Fury.",
      off = "Skips those threat abilities." },
    -- tank
    { key = "taunt",        bit = 512,        group = "tank",    icon = I .. "Spell_Nature_Reincarnation",    label = "Taunt", needs = "combat",
      tip = "Allows Taunt and Growl.",
      off = "No taunts; the rest of the tank rotation goes on." },
    { key = "aggro",        bit = 134217728,  group = "tank",    icon = I .. "Ability_Warrior_Sunder",        label = "Pick Up Mobs", needs = "targeting",
      tip = "With Join Fights enabled and no target selected, tanks can assist nearby group members already fighting the same enemies.",
      off = "Does not pick up loose mobs." },
    { key = "aoeaggro",     bit = 268435456,  group = "tank",    icon = I .. "Spell_Nature_ThunderClap",      label = "Area Threat",
      tip = "Allows area threat abilities such as Thunder Clap, Consecration and Swipe.",
      off = "Skips those area threat abilities as a tank." },
    -- healer
    { key = "heal",         bit = 2,          group = "healer",  icon = I .. "Spell_Holy_FlashHeal",          label = "Healing",
      tip = "Casts heals (on anyone, also itself).",
      off = "Casts no heal; a healer goes on to its damage spells." },
    { key = "healself",     bit = 4194304,    group = "healer",  icon = I .. "Spell_Holy_Heal02",             label = "Heal Myself", needs = "heal",
      tip = "Heals itself.",
      off = "Never heals itself." },
    { key = "healgroup",    bit = 8388608,    group = "healer",  icon = I .. "Spell_Holy_PrayerOfHealing02",  label = "Heal Party", needs = "heal",
      tip = "Heals the others in a party.",
      off = "Does not heal party members." },
    { key = "healraid",     bit = 16777216,   group = "healer",  icon = I .. "Spell_Nature_Tranquility",      label = "Heal Raid", needs = "heal",
      tip = "Heals the others in a raid group.",
      off = "Does not heal raid members." },
    { key = "manamanagement", bit = 33554432, group = "healer",  icon = I .. "Spell_Shadow_ManaBurn",         label = "Save Mana",
      tip = "Fits healing ranks to missing health and enables mana recovery spells.",
      off = "Uses the highest available healing rank." },
    { key = "resurrect",    bit = 1024,       group = "healer",  icon = I .. "Spell_Holy_Resurrection",       label = "Resurrect",
      tip = "Out of combat, select a dead group member and stand still to offer resurrection.",
      off = "Resurrects nobody." },
    { key = "dispel",       bit = 2048,       group = "healer",  icon = I .. "Spell_Holy_DispelMagic",        label = "Dispel",
      tip = "Removes harmful magic from friendly group members.",
      off = "Skips magic dispels." },
    { key = "cleanse",      bit = 4096,       group = "healer",  icon = I .. "Spell_Nature_NullifyPoison",    label = "Cure",
      tip = "Removes poisons, diseases or curses according to class.",
      off = "Skips cures." },
    -- dps & pet
    { key = "pet",          bit = 8192,       group = "dps",     icon = I .. "Ability_Hunter_BeastTaming",    label = "Pet",
      tip = "Allows pet assistance and pet-specific abilities.",
      off = "None of that; the pet's own AI still defends it." },
    { key = "dotmanagement", bit = 536870912, group = "dps",     icon = I .. "Spell_Shadow_ShadowWordPain",   label = "Damage over Time",
      tip = "Casts damage-over-time spells.",
      off = "No damage over time; direct damage goes on." },
}
ns.FEATURE_BY_KEY = {}
for _, f in ipairs(ns.FEATURES) do ns.FEATURE_BY_KEY[f.key] = f end
ns.ALL, ns.DEFAULT = 0, 0
for _, f in ipairs(ns.FEATURES) do
    ns.ALL = ns.ALL + f.bit
    if not f.optin then ns.DEFAULT = ns.DEFAULT + f.bit end
end
ns.COUNT = #ns.FEATURES

function ns.Has(mask, bit) return math.floor((mask or 0) / bit) % 2 == 1 end
function ns.With(mask, bit, on)
    local has = ns.Has(mask, bit)
    if on and not has then return mask + bit end
    if not on and has then return mask - bit end
    return mask
end
function ns.CountOn(mask)
    local n = 0
    for _, f in ipairs(ns.FEATURES) do if ns.Has(mask, f.bit) then n = n + 1 end end
    return n
end

ns.MODES = {
    { key = "auto",   label = "Auto",   preset = "solo",    icon = I .. "INV_Misc_Map_01",
      tip = "Standard features and selected group resurrection." },
    { key = "combat", label = "Combat", preset = "dungeon", icon = I .. "Ability_DualWield",
      tip = "Combat assistance without resurrection." },
    { key = "raid",   label = "Raid",   preset = "raid",    icon = I .. "INV_Misc_Head_Dragon_01",
      tip = "Combat assistance with manual targeting, taunts and area threat." },
    { key = "custom", label = "Custom", icon = I .. "INV_Misc_Wrench_01",
      tip = "Your own mix. Every single switch you change makes the mode Custom." },
}
ns.ROLES = {
    { key = "auto",   label = "Auto",   icon = I .. "Spell_Nature_WispSplode",          tip = "The role your talents give." },
    { key = "tank",   label = "Tank",   icon = I .. "Ability_Warrior_DefensiveStance",  tip = "Plays the tank rotation." },
    { key = "healer", label = "Healer", icon = I .. "Spell_Holy_HolyBolt",              tip = "Plays the healer rotation." },
    { key = "dps",    label = "DPS",    icon = I .. "Ability_Rogue_Eviscerate",         tip = "Plays the damage rotation." },
}
-- which roles each class can play (server: SelfControl::SetRole refuses the others)
local CLASS_ROLES = {
    WARRIOR = { tank = true, dps = true },  PALADIN = { tank = true, healer = true, dps = true },
    HUNTER  = { dps = true },  ROGUE = { dps = true },  MAGE = { dps = true },  WARLOCK = { dps = true },
    PRIEST  = { healer = true, dps = true }, SHAMAN = { healer = true, dps = true },
    DRUID   = { tank = true, healer = true, dps = true },
}
function ns.RoleAllowed(role)
    if role == "auto" then return true end
    local _, token = UnitClass("player")
    local t = token and CLASS_ROLES[token]
    if not t then return true end
    return t[role] and true or false
end

---------------------------------------------------------------------------------------------------- state the server reported
-- known: an answer arrived; attached: the bot logic drives you; keys: "client" = you hold the movement keys, "server" = the bot
ns.state = { known = false, attached = false, marked = false, features = ns.DEFAULT, keys = "client", role = "auto", mode = "auto",
    steer = "assist", style = "auto", tree = 0, goal = "idle" }
ns.link = "unknown"   -- "unknown" | "addon" (the add-on channel answers) | "chat" (chat commands only) | "busy"

local function ApplyPairs(get)
    local st, changed = ns.state, false
    local function set(k, v) if st[k] ~= v then st[k] = v; changed = true end end
    local a = get("attached");  if a then set("attached", a == "1") end
    local plan = get("plan")
    if plan then
        set("plan", plan == "1")
        if plan == "0" and ns.group then ns.group.focus, ns.group.rule = "-", "-" end
    end
    local m = get("marked");    if m then set("marked", m == "1") end
    local f = tonumber(get("features") or "");  if f then set("features", f) end
    local k = get("keys");      if k then set("keys", k) end
    local r = get("role");      if r then set("role", r) end
    local md = get("mode");     if md then set("mode", md) end
    -- SelfBot Remaster only; an older server leaves these out and the Playstyle page says so
    local steer = get("steer"); if steer then set("steer", steer); set("remaster", true) end
    local style = get("style"); if style then set("style", style) end
    local own = tonumber(get("own") or ""); if own then set("own", own) end    -- own rotation: 0 none, 1 plays, 2 for another tree
    local goal = get("goal");   if goal then set("goal", goal) end
    local tree = tonumber(get("tree") or ""); if tree then set("tree", tree) end
    if not st.known then st.known = true; changed = true end
    st.at = GetTime and GetTime() or 0
    if changed then ns.Fire("STATE") end
end

-- SELF_RESP fields: "attached=1", "marked=1", "features=...", ...
function ns.ApplyFields(fields)
    local kv = {}
    for _, f in ipairs(fields or {}) do
        local k, v = tostring(f):match("^(%w+)=(.*)$")
        if k then kv[k] = v end
    end
    ApplyPairs(function(k) return kv[k] end)
end

-- a chat status line: "... attached=1 marked=1 keys=client mode=custom role=auto features=4194295 move=off ..."
local function ApplyStatusLine(clean)
    local kv = {}
    for k, v in clean:gmatch("(%w+)=(%S+)") do kv[k] = v end
    if not (kv.features and kv.attached) then return false end
    ApplyPairs(function(k) return kv[k] end)
    return true
end

---------------------------------------------------------------------------------------------------- sending chat commands
ns.lastCmd = nil

local function OpenChat(text)
    if ChatFrame_OpenChat then ChatFrame_OpenChat(text); return true end
    if ChatFrameUtil and ChatFrameUtil.OpenChat then ChatFrameUtil.OpenChat(text); return true end
    return false
end

-- sends a chat command now (needs a click: SAY is protected outside user input). Returns true when sent or put into the chat box.
function ns.SendChat(cmd)
    cmd = ns.Trim(cmd)
    if cmd == "" then return false end
    if #cmd > 255 then ns.PrintT("The command is longer than 255 characters."); return false end
    ns.lastCmd = cmd
    if InCombatLockdown and InCombatLockdown() then
        if OpenChat(cmd) then ns.PrintT("In combat: press Enter to send %s", cmd)
        else ns.PrintT("In combat, please type it yourself: %s", cmd) end
        ns.Fire("SENT", cmd)
        return true
    end
    local send = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
    local ok = send and pcall(send, cmd, "SAY")
    if not ok and not OpenChat(cmd) then ns.PrintT("Could not send it, please type it yourself: %s", cmd) end
    if ns.DB.echo then ns.PrintT("Sent: %s", cmd) end
    ns.Fire("SENT", cmd)
    return true
end

---------------------------------------------------------------------------------------------------- the switches
-- Each change goes over the add-on channel (SELF ...) and the answer (SELF_RESP) updates the panel. When that channel does not
-- answer, the same change goes out as a chat command; its status line updates the panel.
local function UseChat()
    return ns.DB.chatOnly or ns.link == "chat" or not (ns.Net and ns.Net.Ready())
end

-- In a battleground and in a boss fight the client lets no add-on send. Said once in a while, not for every switch.
local saidLocked
function ns.SayLocked()
    if saidLocked and GetTime() - saidLocked < 10 then return end
    saidLocked = GetTime()
    ns.PrintT("The game blocks add-ons while a battleground or boss fight runs. Start and Stop still work on the quick bar, by key, or typed: %s", ".bot self off")
end

local ParseProfiles, ParseGroup, ParseBuild
local warnedChat = false
local function Request(fields, chatFallback, label)
    if label then ns.lastCmd = label; ns.Fire("SENT", label) end
    if UseChat() then
        if chatFallback then for _, c in ipairs(chatFallback()) do ns.SendChat(c) end end
        return
    end
    ns.Net.Request("SELF", fields, function(resp, why, kind, body)
        if resp then
            ns.link = "addon"
            if kind == "profiles" then ParseProfiles("Self-bot profiles: " .. body)
            elseif kind == "group" then ParseGroup(body)
            elseif kind == "build" then ParseBuild(body)
            else ns.ApplyFields(resp) end
            ns.Fire("LINK")
            return
        end
        if why == "locked" then ns.SayLocked(); return end
        if why == "timeout" or why == "no prefix" then
            if ns.link ~= "addon" then
                ns.link = "chat"
                ns.Fire("LINK")
                if not warnedChat then
                    warnedChat = true
                    ns.PrintT("The server does not answer on the add-on channel. The panel now uses chat commands; click the switch again.")
                end
            else
                ns.PrintT("No answer from the server (timeout).")
            end
        else
            ns.PrintT("Not sent: %s", tostring(why))
        end
    end)
end

local SELF = ".bot self"

function ns.QueryStatus(quiet)
    if UseChat() then
        if not quiet then ns.SendChat(SELF .. " status") end
        return
    end
    Request({ "status" })
end

function ns.SetActive(on)
    Request({ on and "on" or "off" }, function() return { SELF .. (on and " on" or " off") } end,
        SELF .. (on and " on" or " off"))
end

function ns.ToggleActive()
    if not ns.state.attached then ns.SetActive(true); return end
    if ns.DB.confirmOff and ns.Confirm then
        ns.Confirm({ title = T("Stop the self bot?"), text = T("The bot logic lets go of your character. You steer yourself again."),
            icon = ns.LOGO, okKey = "Stop", accept = function() ns.SetActive(false) end })
        return
    end
    ns.SetActive(false)
end

-- A change made from the current switches needs the server's real state first: without it the panel would send its guess
-- (all on) and switch back features you had turned off. On the add-on channel the panel asks, then makes the change.
local function WithState(fn)
    if ns.state.known then fn(); return end
    if UseChat() then ns.QueryStatus(false); return end
    ns.Net.Request("SELF", { "status" }, function(resp, why)
        if resp then ns.link = "addon"; ns.ApplyFields(resp); ns.Fire("LINK"); fn()
        elseif why == "locked" then ns.SayLocked()
        else ns.PrintT("No answer from the server (timeout).") end
    end)
end

-- Wait for server confirmation before painting any changes. Send a single mask, even over chat.
function ns.SetMask(newMask)
    newMask = math.max(0, math.min(ns.ALL, math.floor(newMask)))
    local cmd = SELF .. " set " .. tostring(newMask)
    Request({ "set", tostring(newMask) }, function() return { cmd } end, cmd)
end

function ns.SetFeature(key, on)
    if not ns.FEATURE_BY_KEY[key] then return end
    local value = on and "on" or "off"
    local cmd = SELF .. " " .. key .. " " .. value
    local function send() Request({ key, value }, function() return { cmd } end, cmd) end
    local f = ns.FEATURE_BY_KEY[key]
    if on and f.optin then
        if not ns.Confirm then return end
        ns.Confirm({title = T(f.label), text = T(f.tip) .. "\n" .. T("Session only. Disabled when you stop."),
            icon = f.icon, okKey = "Enable", accept = send})
    else send() end
end

function ns.ToggleFeature(key)
    local f = ns.FEATURE_BY_KEY[key]
    if not f then return end
    WithState(function()
        ns.SetFeature(key, not ns.Has(ns.state.features, f.bit))
    end)
end

function ns.SetGroup(group, on)
    WithState(function()
        local m = ns.state.features
        for _, f in ipairs(ns.FEATURES) do
            if f.group == group and (not on or not f.optin) then m = ns.With(m, f.bit, on) end
        end
        ns.SetMask(m)
    end)
end

function ns.SetMode(mode)
    Request({ "mode", mode }, function() return { SELF .. " mode " .. mode } end, SELF .. " mode " .. mode)
end

function ns.ToggleRaidPlan()
    WithState(function()
        local value = ns.state.plan and "off" or "on"
        local cmd = SELF .. " plan " .. value
        local function send() Request({ "plan", value }, function() return { cmd } end, cmd) end
        if value == "off" then send(); return end
        if ns.Confirm then
            ns.Confirm({title = T("Raid Plan"), text = T("Shares heal groups and interrupts among the self bots of your raid."),
                icon = I .. "Spell_Holy_PrayerOfHealing02", okKey = "Enable", accept = send})
        end
    end)
end

function ns.SetRole(role)
    if not ns.RoleAllowed(role) then ns.PrintT("Your class cannot play this role."); return end
    Request({ "role", role }, function() return { SELF .. " role " .. role } end, SELF .. " role " .. role)
end

function ns.SetSteer(steer)
    Request({ "steer", steer }, function() return { SELF .. " steer " .. steer } end, SELF .. " steer " .. steer)
end

function ns.SetStyle(style)
    Request({ "style", style }, function() return { SELF .. " style " .. style } end, SELF .. " style " .. style)
end

-- Which build the server recognised: "points=31/0/20 tree=1 spec=265 from=talents played=dps dots=1". Hidden channel only.
function ns.QueryBuild()
    if not UseChat() then Request({ "build" }) end
end

-- features that are on but do nothing because the one they need is off
function ns.Blocked(key, mask)
    local f = ns.FEATURE_BY_KEY[key]
    mask = mask or ns.state.features
    if not (f and f.needs and ns.Has(mask, f.bit)) then return nil end
    local need = ns.FEATURE_BY_KEY[f.needs]
    if need and not ns.Has(mask, need.bit) then return need end
    return nil
end

function ns.Warnings()
    local out = {}
    for _, f in ipairs(ns.FEATURES) do
        local need = ns.Blocked(f.key)
        if need then out[#out + 1] = T("%s is on but %s is off: it does nothing."):format(T(f.label), T(need.label)) end
    end
    return out
end

---------------------------------------------------------------------------------------------------- profiles and group status (chat commands)
ns.profiles = nil       -- list of names the server reported last (nil = not asked yet)
ns.group = nil          -- { group=, members=, ... } from ".bot self status raid"

local PROFILE_HEADS = { "Self-bot profiles:" }
local NONE_WORDS = { none = true }

function ns.ValidProfileName(n)
    n = ns.Trim(n):lower()
    if n == "" or n == "none" or #n > 24 or n:find("[^a-z0-9_%-]") then return nil end
    return n
end

function ns.ProfileCmd(action, name)
    local fields = { "profile", action }
    if action ~= "list" then
        name = ns.ValidProfileName(name)
        if not name then ns.PrintT("A profile name has 1 to 24 letters a-z, digits, _ or -."); return false end
        fields[3] = name
    end
    local cmd = SELF .. " " .. table.concat(fields, " ")
    Request(fields, function() return { cmd } end, cmd)
    return true
end

function ns.GroupStatus()
    local cmd = SELF .. " status raid"
    Request({ "status", "raid" }, function() return { cmd } end, cmd)
end

ParseProfiles = function(clean)
    for _, head in ipairs(PROFILE_HEADS) do
        if clean:sub(1, #head) == head then
            local rest = ns.Trim(clean:sub(#head + 1))
            local list = {}
            for w in rest:gmatch("%S+") do
                if not NONE_WORDS[w:lower()] and ns.ValidProfileName(w) then list[#list + 1] = w end
            end
            table.sort(list)
            ns.profiles = list
            ns.DB.profiles = list
            ns.Fire("PROFILES")
            return true
        end
    end
    return false
end

ParseGroup = function(clean)
    if not clean:find("group=", 1, true) or clean:find("features=", 1, true) then return false end
    local kv = {}
    for k, v in clean:gmatch("(%w+)=(%S+)") do kv[k] = v end
    if not kv.group then return false end
    ns.group = kv
    if kv.mode then ns.state.mode = kv.mode end
    if kv.role then ns.state.role = kv.role end
    if kv.plan then ns.state.plan = kv.plan == "1" end
    ns.Fire("GROUP")
    ns.Fire("STATE")
    return true
end

ParseBuild = function(body)
    local kv = {}
    for k, v in body:gmatch("(%w+)=(%S+)") do kv[k] = v end
    ns.build = kv
    ns.Fire("BUILD")
end

---------------------------------------------------------------------------------------------------- loading
local ev = CreateFrame("Frame")
ev:RegisterEvent("ADDON_LOADED")
ev:SetScript("OnEvent", function(self, event, a1, a2)
    if event == "ADDON_LOADED" then
        if a1 ~= ADDON then return end
        self:UnregisterEvent("ADDON_LOADED")
        if type(TortoiseForeverSelfbotPanelDB) ~= "table" then TortoiseForeverSelfbotPanelDB = {} end
        local DB = TortoiseForeverSelfbotPanelDB
        for k, v in pairs(DEFAULTS) do if DB[k] == nil then DB[k] = v end end
        if type(DB.scale) ~= "number" or DB.scale < 0.6 or DB.scale > 1.5 then DB.scale = 0.9 end
        if type(DB.profiles) ~= "table" then DB.profiles = nil end
        if not ns.LANG_BY_CODE[DB.lang] then
            local loc = GetLocale and GetLocale() or ""
            DB.lang = ns.LANG_BY_CODE[loc] and loc or "enUS"
        end
        ns.DB = DB
        ns.lang = DB.lang
        ns.profiles = DB.profiles
        for _, e in ipairs({ "CHAT_MSG_SYSTEM", "PLAYER_ENTERING_WORLD", "PLAYER_LOGOUT" }) do pcall(self.RegisterEvent, self, e) end
        ns.Fire("READY")
        ns.PrintT("v%s ready: /tfsb opens the panel, /tfsb on and /tfsb off switch the self bot.", ns.VERSION)
    elseif event == "CHAT_MSG_SYSTEM" then
        if type(a1) ~= "string" or IsSecret(a1) then return end
        local clean = ns.StripCodes(a1)
        if clean:find("attached=", 1, true) then ApplyStatusLine(clean)
        elseif not ParseProfiles(clean) then ParseGroup(clean) end
    elseif event == "PLAYER_ENTERING_WORLD" then
        -- the self bot ends at logout; after a login or a loading screen ask quietly (add-on channel only, no chat)
        if C_Timer and C_Timer.After then
            C_Timer.After((a1 or a2) and 9 or 2, function() if not UseChat() then ns.QueryStatus(true) end end)
        end
    end
end)
