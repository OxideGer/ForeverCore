-- ForeverCore Selfbot Panel — own rotations: the text they are written in, the library, sharing, sending one to the server.
--
-- A rotation is "1;<class>;<tree>;<fill>;<line>;<line>...", a line "<spell>@<on>,<fact><op><number>,...". The server's
-- Rules/Rotation.h describes it. Shared, it reads "FCR1:<name>:<rotation>:<checksum>". It is data: nothing here is ever run as code.

local _, ns = ...
if not ns.forever then return end
local T = ns.T

local R = { MAX = 20, MAX_LINES = 24, MAX_CONDITIONS = 4, MAX_TEXT = 1400 }
ns.Rotations = R

-- kind: number (unit), flag (yes or no), spell. The codes are the server's.
R.FACTS = {
    { code = "tl", kind = "number", label = "Time left on the target", unit = " s", start = 2, tip = "Seconds your spell of this line still runs on the target. 0 when it is not there." },
    { code = "th", kind = "number", label = "Target health", unit = " %", start = 20 },
    { code = "hp", kind = "number", label = "Your health", unit = " %", start = 50 },
    { code = "fh", kind = "number", label = "Health of the most hurt", unit = " %", start = 60, tip = "Whoever of your group needs a heal the most, you included." },
    { code = "mp", kind = "number", label = "Your mana", unit = " %", start = 30 },
    { code = "ra", kind = "number", label = "Rage", unit = "", start = 30, op = ">" },
    { code = "en", kind = "number", label = "Energy", unit = "", start = 40, op = ">" },
    { code = "cp", kind = "number", label = "Combo points", unit = "", start = 5, op = ">" },
    { code = "bl", kind = "number", label = "Time left on yourself", unit = " s", start = 2, tip = "Seconds the buff of this line still runs on you. 0 when it is not there." },
    { code = "st", kind = "number", label = "Stacks on the target", unit = "", start = 5, tip = "Stacks of this line's spell, whoever cast them." },
    { code = "ne", kind = "number", label = "Enemies at the target", unit = "", start = 3, op = ">", tip = "Fighting enemies within 8 yards of the target, itself included." },
    { code = "nc", kind = "number", label = "Enemies close to you", unit = "", start = 3, op = ">", tip = "Fighting enemies within 8 yards of you." },
    { code = "ds", kind = "number", label = "Distance to the target", unit = " yd", start = 8 },
    { code = "mv", kind = "flag", label = "You are moving" },
    { code = "bo", kind = "flag", label = "Target is a boss" },
    { code = "ca", kind = "flag", label = "Target is casting" },
    { code = "ag", kind = "flag", label = "Target attacks you" },
    { code = "bh", kind = "flag", label = "You are behind the target" },
    { code = "gr", kind = "flag", label = "You are in a group" },
    { code = "cb", kind = "flag", label = "You are in combat" },
    { code = "pe", kind = "flag", label = "Your pet is alive" },
    { code = "bu", kind = "spell", label = "You have the effect" },
    { code = "nb", kind = "spell", label = "You lack the effect" },
    { code = "td", kind = "spell", label = "Target has the effect" },
    { code = "tn", kind = "spell", label = "Target lacks the effect" },
}
R.FACT = {}
for _, f in ipairs(R.FACTS) do R.FACT[f.code] = f end

R.ON = {
    { key = "t", label = "Target", tip = "Cast on the enemy the self bot fights." },
    { key = "s", label = "Yourself", tip = "Cast on yourself: buffs, forms, cooldowns, area spells around you." },
    { key = "h", label = "Most hurt", tip = "Cast on whoever of your group needs a heal the most, you included." },
}

local CLASS_ID = { WARRIOR = 1, PALADIN = 2, HUNTER = 3, ROGUE = 4, PRIEST = 5, SHAMAN = 7, MAGE = 8, WARLOCK = 9, DRUID = 11 }
local TREES = {
    [1] = { "Arms", "Fury", "Protection" }, [2] = { "Holy", "Protection", "Retribution" }, [3] = { "Beast Mastery", "Marksmanship", "Survival" },
    [4] = { "Assassination", "Combat", "Subtlety" }, [5] = { "Discipline", "Holy", "Shadow" }, [7] = { "Elemental", "Enhancement", "Restoration" },
    [8] = { "Arcane", "Fire", "Frost" }, [9] = { "Affliction", "Demonology", "Destruction" }, [11] = { "Balance", "Feral", "Restoration" },
}
function R.Class()
    local _, class = UnitClass("player")
    return CLASS_ID[class] or 0
end
function R.TreeNames(cls) return TREES[cls or R.Class()] or { "?", "?", "?" } end

---------------------------------------------------------------------------------------------------- the text
local function Split(text, by)
    local out = {}
    for part in (text .. by):gmatch("([^" .. by .. "]*)" .. by) do out[#out + 1] = part end
    return out
end

local function Whole(text, max)
    local n = #text <= 7 and text:match("^%d+$") and tonumber(text)
    return n and n <= max and n or nil
end

local function ParseLine(text)
    local parts = Split(text, ",")
    local spell, on = parts[1]:match("^(%d+)@([tsh])$")
    spell = spell and Whole(spell, 9999999)
    if not spell or spell == 0 or #parts > R.MAX_CONDITIONS + 1 then return nil end
    local line = { spell = spell, on = on, conds = {} }
    for i = 2, #parts do
        local code, op, number = parts[i]:match("^(%l%l)([<>=])(%d+)$")
        local fact = code and R.FACT[code]
        if not fact or (op == "=") ~= (fact.kind ~= "number") then return nil end
        number = Whole(number, fact.kind == "number" and 1000 or fact.kind == "flag" and 1 or 9999999)
        if not number or (fact.kind == "spell" and number == 0) then return nil end
        line.conds[#line.conds + 1] = { code = code, op = op, n = number }
    end
    return line
end

-- { cls, tree, fill, lines = { { spell, on, conds = { { code, op, n } } } } }, or nil and the number of the wrong line. A rotation that is
-- still empty is fine here; the server wants at least one line.
function R.Parse(text)
    if type(text) ~= "string" or #text > R.MAX_TEXT then return nil end
    local parts = Split(text, ";")
    local cls, tree, fill = Whole(parts[2] or "", 13), Whole(parts[3] or "", 3), Whole(parts[4] or "", 1)
    if parts[1] ~= "1" or not cls or cls == 0 or not tree or not fill or #parts > R.MAX_LINES + 4 then return nil end
    local rot = { cls = cls, tree = tree, fill = fill == 1, lines = {} }
    for i = 5, #parts do
        local line = ParseLine(parts[i])
        if not line then return nil, i - 4 end
        rot.lines[i - 4] = line
    end
    return rot
end

function R.Write(rot)
    local out = { "1", rot.cls, rot.tree, rot.fill and 1 or 0 }
    for _, line in ipairs(rot.lines) do
        local text = line.spell .. "@" .. line.on
        for _, c in ipairs(line.conds) do text = text .. "," .. c.code .. c.op .. c.n end
        out[#out + 1] = text
    end
    return table.concat(out, ";")
end

---------------------------------------------------------------------------------------------------- sharing
local function Checksum(text)       -- Adler-32
    local a, b = 1, 0
    for i = 1, #text do a = (a + text:byte(i)) % 65521; b = (b + a) % 65521 end
    return ("%04x%04x"):format(b, a)
end

function R.Export(name, text)
    local core = name .. ":" .. text
    return "FCR1:" .. core .. ":" .. Checksum(core)
end

-- name, text, rotation; or nil and what is wrong. Text around it (a chat line, a code block) does not matter.
function R.Import(shared)
    shared = tostring(shared or "")
    local name, text, sum = shared:match("FCR1:([%w_%-]+):([%w;,@<>=]+):(%x%x%x%x%x%x%x%x)")
    if not name then return nil, "This is not a shared rotation. It starts with FCR1: and must be complete." end
    if Checksum(name .. ":" .. text) ~= sum then return nil, "The text was changed or cut off on its way. Copy it again, all of it." end
    local rot = R.Parse(text)
    name = ns.ValidProfileName(name)
    if not rot or not name or #rot.lines == 0 then return nil, "This rotation cannot be read by this version of the panel." end
    return name, text, rot
end

---------------------------------------------------------------------------------------------------- spells
function R.SpellInfo(id)
    local name, icon
    if C_Spell and C_Spell.GetSpellInfo then
        local info = C_Spell.GetSpellInfo(id)
        if info then name, icon = info.name, info.iconID end
    elseif GetSpellInfo then
        local n, _, i = GetSpellInfo(id)
        name, icon = n, i
    end
    if ns.IsSecret(name) then name = nil end
    return name or T("Spell %d"):format(id), icon or "Interface\\Icons\\INV_Misc_QuestionMark"
end

function R.Helpful(id)
    if C_Spell and C_Spell.IsSpellHelpful then
        local ok, helpful = pcall(C_Spell.IsSpellHelpful, id)
        return ok and helpful == true
    end
    return false
end

-- The active spells of the spell book, one entry per name (the highest rank): { key = id, label, icon }
function R.SpellBook()
    local byName, out = {}, {}
    local function Add(id, passive)
        if not id or passive then return end
        local name, icon = R.SpellInfo(id)
        local item = byName[name]
        if not item then item = { label = name }; byName[name] = item; out[#out + 1] = item end
        if not item.key or id > item.key then item.key, item.icon = id, icon end
    end
    if C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines then
        local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player or 0
        for tab = 1, C_SpellBook.GetNumSpellBookSkillLines() or 0 do
            local info = C_SpellBook.GetSpellBookSkillLineInfo(tab)
            local first = info and info.itemIndexOffset or 0
            for i = first + 1, first + (info and info.numSpellBookItems or 0) do
                local item = C_SpellBook.GetSpellBookItemInfo(i, bank)
                if item then Add(item.spellID, item.isPassive) end
            end
        end
    end
    table.sort(out, function(a, b) return a.label < b.label end)
    return out
end

---------------------------------------------------------------------------------------------------- words for a line
function R.ConditionText(c)
    local fact = R.FACT[c.code]
    if fact.kind == "number" then return T(fact.label) .. " " .. T(c.op == "<" and "below" or "at least") .. " " .. c.n .. fact.unit end
    if fact.kind == "flag" then return T(fact.label) .. ": " .. T(c.n == 1 and "yes" or "no") end
    return T(fact.label) .. ": " .. (R.SpellInfo(c.n))
end

function R.LineText(line)
    local out = {}
    for i, c in ipairs(line.conds) do out[i] = R.ConditionText(c) end
    local text = #out > 0 and table.concat(out, "  ·  ") or T("Whenever it is ready")
    if line.on ~= "t" then
        for _, on in ipairs(R.ON) do if on.key == line.on then text = T(on.label) .. "  ·  " .. text end end
    end
    return text
end

---------------------------------------------------------------------------------------------------- the library (saved variables, for all characters)
-- DB.rotations = { { name, text } }
function R.List()
    local out, cls = {}, R.Class()
    for _, item in ipairs(ns.DB.rotations) do
        local rot = R.Parse(item.text)
        if rot and rot.cls == cls then out[#out + 1] = item end
    end
    table.sort(out, function(a, b) return a.name < b.name end)
    return out
end

function R.Find(name)
    for i, item in ipairs(ns.DB.rotations) do
        local rot = item.name == name and R.Parse(item.text)
        if rot and rot.cls == R.Class() then return item, i end
    end
end

-- The ready-made ones of the class, the played tree first: { name, text, ready = true }, the same tables every time.
local ready
function R.Ready()
    if not ready then
        local _, class = UnitClass("player")
        ready = {}
        for i, e in ipairs(ns.Examples[class] or {}) do ready[i] = { name = e.name, text = e.text, ready = true, at = i, tree = R.Parse(e.text).tree } end
    end
    local mine = ns.build and tonumber(ns.build.tree) or 0
    table.sort(ready, function(a, b)
        local x, y = a.tree == mine, b.tree == mine
        if x ~= y then return x end
        return a.at < b.at
    end)
    return ready
end

function R.FindReady(name)
    for _, item in ipairs(R.Ready()) do if item.name == name then return item end end
end

function R.FreeName(name)
    if not R.Find(name) and not R.FindReady(name) then return name end
    for i = 2, 99 do
        local try = name:sub(1, 21) .. "-" .. i
        if not R.Find(try) and not R.FindReady(try) then return try end
    end
    return name
end

-- The new entry, or nil when the library is full.
function R.Add(name, text)
    if #R.List() >= R.MAX then ns.PrintT("You can keep up to %d rotations for a class.", R.MAX); return nil end
    local item = { name = R.FreeName(name), text = text }
    table.insert(ns.DB.rotations, item)
    ns.Fire("ROTATIONS")
    return item
end

function R.Remove(item)
    for i, other in ipairs(ns.DB.rotations) do if other == item then table.remove(ns.DB.rotations, i); break end end
    ns.Fire("ROTATIONS")
end

ns.On("READY", function()
    if type(ns.DB.rotations) ~= "table" then ns.DB.rotations = {} end
    for i = #ns.DB.rotations, 1, -1 do
        local item = ns.DB.rotations[i]
        if type(item) ~= "table" or not R.Parse(item.text) or not ns.ValidProfileName(item.name) then table.remove(ns.DB.rotations, i) end
    end
    if type(ns.DB.sentRotation) ~= "table" then ns.DB.sentRotation = {} end
end)

---------------------------------------------------------------------------------------------------- the server
-- R.active = what the server plays for this character: { name, lines, tree, fill, unknown, plays }, false = the standard rotation, nil = not asked
local function Me() return (UnitName("player") or "?") .. "-" .. (GetNormalizedRealmName and GetNormalizedRealmName() or "") end

local function Ask(fields, done)
    if ns.DB.chatOnly or ns.link == "chat" or not (ns.Net and ns.Net.Ready()) then
        ns.PrintT("Own rotations need the add-on channel; chat commands are not enough.")
        R.sending = nil
        ns.Fire("ROTATIONS")
        return
    end
    ns.Net.Request("SELF", fields, function(resp, why, kind, body)
        if not resp then
            R.sending = nil
            if why == "locked" then ns.SayLocked(); ns.Fire("ROTATIONS"); return end
            ns.PrintT("Not sent: %s", why == "timeout" and T("No answer from the server (timeout).") or tostring(why))
            ns.Fire("ROTATIONS")
            return
        end
        if kind == "rotation" and body:sub(1, 6) == "piece=" then done(); return end
        if kind == "rotation" then
            local kv = {}
            for k, v in body:gmatch("(%w+)=(%S+)") do kv[k] = v end
            R.active = kv.name and kv or false
            R.sending = nil
            if done then done() end
            ns.Fire("ROTATIONS")
            ns.QueryStatus(true)
        end
    end)
end

function R.Query() if ns.state.own then Ask({ "rotation", "show" }) end end
function R.Clear() Ask({ "rotation", "clear" }, function() ns.PrintT("The standard rotation plays again.") end) end

local PIECE = 170
function R.Send(item)
    local name, text = item.name, item.text
    local count = math.ceil(#text / PIECE)
    R.sending = name
    ns.Fire("ROTATIONS")
    local function Step(i)
        Ask({ "rotation", "put", i .. "/" .. count, name, text:sub((i - 1) * PIECE + 1, i * PIECE) }, function()
            if i < count then Step(i + 1); return end
            ns.DB.sentRotation[Me()] = text
            ns.PrintT("Your rotation %s plays now.", name)
        end)
    end
    Step(1)
end

-- Is this the one the server has, and was it changed here since?
function R.IsActive(item)
    if not (R.active and R.active.name == item.name) or (item.ready and R.Find(item.name)) then return false, false end
    return true, ns.DB.sentRotation[Me()] ~= item.text
end
