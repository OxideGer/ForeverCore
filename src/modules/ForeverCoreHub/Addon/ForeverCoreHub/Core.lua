-- ForeverCore Hub — core: settings, languages, the list of server modules.
-- Credits: Tempritscher
--
-- One tab per server module. A new module is one file Module_<Name>.lua with ns.AddModule{ ... }, see the README of the server module.
local ADDON, ns = ...
local version = GetBuildInfo and GetBuildInfo()
ns.forever = type(version) == "string" and version:match("^1%.60%.%d+") ~= nil
if not ns.forever then return end

ns.VERSION = "1.0.0"
ns.CREDITS = "Tempritscher"
ns.TITLE   = "ForeverCore Hub"

local DEFAULTS = { scale = 0.9, locked = false, onTop = false, minimap = true, mmAngle = 160, page = "modules" }

---------------------------------------------------------------------------------------------------- languages
ns.LANGS = {
    { code = "enUS", name = "English (US)" },
    { code = "enGB", name = "English (UK)" },
    { code = "deDE", name = "Deutsch" },
    { code = "esES", name = "Español (ES)" },
    { code = "esMX", name = "Español (MX)" },
    { code = "frFR", name = "Français" },
    { code = "itIT", name = "Italiano" },
    { code = "koKR", name = "한국어" },
    { code = "ptBR", name = "Português (BR)" },
    { code = "ruRU", name = "Русский" },
    { code = "zhCN", name = "简体中文" },
    { code = "zhTW", name = "繁體中文" },
}
ns.LANG_BY_CODE = {}
for _, l in ipairs(ns.LANGS) do ns.LANG_BY_CODE[l.code] = l end
ns.lang = "enUS"

-- key = the English text
function ns.T(s)
    local tbl = FCHUB_LOCALES and FCHUB_LOCALES[ns.lang]
    return tbl and tbl[s] or s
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
function ns.IsSecret(v) return issecretvalue ~= nil and issecretvalue(v) end

function ns.Print(msg)
    if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage("|cff66d9a8ForeverCore Hub:|r " .. tostring(msg)) end
end
function ns.PrintT(key, ...)
    if select("#", ...) > 0 then ns.Print(T(key):format(...)) else ns.Print(T(key)) end
end

-- "a=1 b=x" -> { a = "1", b = "x" }
function ns.Fields(body)
    local out = {}
    for key, value in body:gmatch("(%w+)=(%S+)") do out[key] = value end
    return out
end

-- a command with blanks to fill in goes into the chat box, the player sends it
function ns.TypeCommand(text)
    local open = ChatFrameUtil and ChatFrameUtil.OpenChat or ChatFrame_OpenChat
    if open then open(text) else ns.Print(text) end
end

---------------------------------------------------------------------------------------------------- server modules
-- def = { key = the server's name for it, title, icon, label (English text: what it does), build(frame), onMessage(kind, body) }
-- def.here: true = the server has it, false = it has not, nil = not asked yet
ns.modules = {}
ns.unknown = {}     -- what the server has and this version does not know
local byKey = {}

function ns.AddModule(def)
    ns.modules[#ns.modules + 1] = def
    byKey[def.key] = def
    ns.AddPage({ key = def.key, icon = def.icon, title = def.title, tip = def.label, module = def, build = def.build,
        onShow = function() ns.AskState(def.key) end })
end

function ns.AskState(key)
    local def = byKey[key]
    if def and def.here then ns.Send(key, "state") end
end

function ns.AskModules()
    if not ns.Send("*", "hello") then return end
    C_Timer.After(5, function()
        for _, def in ipairs(ns.modules) do if not def.here then def.here = false end end
        ns.Fire("MODULES")
    end)
end

function ns.OnServer(key, kind, body)
    local def = byKey[key]
    if not def then
        if kind == "hello" and not tContains(ns.unknown, key) then
            ns.unknown[#ns.unknown + 1] = key
            ns.Fire("MODULES")
        end
        return
    end
    if not def.here then
        def.here = true
        ns.Fire("MODULES")
    end
    if kind == "hello" then ns.AskState(key) else def.onMessage(kind, body) end
end

---------------------------------------------------------------------------------------------------- loading
local ev = CreateFrame("Frame")
ev:RegisterEvent("ADDON_LOADED")
ev:SetScript("OnEvent", function(self, event, name)
    if event == "ADDON_LOADED" then
        if name ~= ADDON then return end
        self:UnregisterEvent("ADDON_LOADED")
        if type(ForeverCoreHubDB) ~= "table" then ForeverCoreHubDB = {} end
        local DB = ForeverCoreHubDB
        for k, v in pairs(DEFAULTS) do if DB[k] == nil then DB[k] = v end end
        if type(DB.scale) ~= "number" or DB.scale < 0.6 or DB.scale > 1.5 then DB.scale = DEFAULTS.scale end
        if not ns.LANG_BY_CODE[DB.lang] then
            local loc = GetLocale and GetLocale() or ""
            DB.lang = ns.LANG_BY_CODE[loc] and loc or "enUS"
        end
        ns.DB = DB
        ns.lang = DB.lang
        self:RegisterEvent("PLAYER_ENTERING_WORLD")
        ns.Fire("READY")
    else
        -- after a login or a loading screen: the server may have changed, or the dungeon
        C_Timer.After(3, ns.AskModules)
    end
end)
