-- Copyright (C) 2026 Tempritscher (OxideGer)
-- Licensed under GPL-2.0. Keep this notice, mark your changes and share your source code under the same license.

--[[
ForeverBots Panel: the remote management's requests (ForeverBots Remote, server module PlayerbotV2 Session/AddonRemote*,
RemoteCamp, RemoteSupply, RemotePrep). The wire format is the server's (see its headers); this file only asks, gathers the
pages of a long answer and turns the records into tables. The pages that show them are ForeverBotsPanel_Inventory.lua and
ForeverBotsPanel_Camp.lua.

Every action carries a token: the server does one token once, so a resent click never runs twice. A long answer comes in
pages (<page>|<pages>); FetchPaged asks for them one after the other, a little apart (the server lets two requests a second
through per account).
]]

local ADDON, ns = ...
local R = {}
ns.Remote = R

local function T(s) return ns.T and ns.T(s) or s end
local function After(sec, fn) if C_Timer and C_Timer.After then C_Timer.After(sec, fn) else fn() end end

-- the answers the server sends for these requests (anything else under PBC is not taken by Net)
for _, m in ipairs({ "INV_RESP", "INV_ACT_RESP", "EQUIP_RESP", "EQUIP_CMP_RESP", "PROF_RESP", "MAT_RESP", "CRAFT_PLAN_RESP",
                     "CRAFT_ORDER_RESP", "CAMP_RESP", "CAMP_ACT_RESP", "SUPPLY_RESP", "SUPPLY_RUN_RESP", "SUPPLY_CANCEL_RESP",
                     "PREP_RESP", "PREP_RUN_RESP", "PREP_CANCEL_RESP", "GROUP_CAPS_RESP", "GROUP_INV_RESP", "GROUP_PLAN_RESP",
                     "GROUP_RUN_RESP", "GROUP_STATUS_RESP", "GROUP_CANCEL_RESP", "GROUP_LOOT_RESP",
                     "GROUP_FISH_RESP" }) do
    ns.Net.ANSWERS[m] = true
end

R.MAX_PAGES = 20         -- never more pages than this for one answer
R.PAGE_GAP = 0.6         -- seconds between the pages of one answer

---------------------------------------------------------------------------------------------------- answers
-- RemoteInventoryRules.h Answer: the first field of every *_ACT_RESP and the state of a refused request
R.ANSWER = {
    ok = "Done.",
    dup = "Already done (the same request came twice).",
    busy = "Too many requests: wait a moment.",
    off = "The server has the remote management turned off.",
    auth = "That is not one of your bots.",
    offline = "The bot is not logged in as a bot.",
    bad = "The server did not understand the request.",
    changed = "The item has moved or changed: the view is refreshed.",
    state = "The bot is busy (combat, dead, on a flight, trading or casting).",
    banker = "The bank needs a banker next to the bot.",
    refused = "The game refused it (no room, wrong slot, cannot use it ...).",
    bound = "Soulbound or quest item: it cannot be traded.",
    far = "Too far away for a trade.",
    target = "The other bot must be online and in your group.",
    timeout = "No answer from the server.",
    toomany = "Too many different items: at most 32 at once.",
    empty = "Nothing to do.",
    nogroup = "You are not in a group with your bots.",
    expired = "The preview is too old: make a new one.",
    used = "This preview has already run.",
    unknown = "The server does not know this preview any more.",
    noaction = "The server does not offer this action.",
    full = "Too many orders at once: wait until one is done.",
    combat = "Someone in the group is still fighting.",
    nothing = "No corpse near you has anything for your bots.",
    noname = "There is no character of that name.",
    faction = "That character belongs to the other faction.",
    tooffline = "That player is not online.",
    notmine = "That bot is not yours or not in your group.",
    nobanktab = "Your guild has no bank tab yet. The guild master buys the first one at a guild vault.",
    noguild = "You are not in a guild.",
    noenchanter = "This bot cannot do that.",
    nospare = "Your bots carry nothing to take apart: every green or better item is still useful to someone, soulbound, or needs more Enchanting skill.",
    notnear = "For a trade the player must be in your group or near you. Mail works everywhere.",
}
function R.AnswerText(code, detail)
    local key = R.ANSWER[code or ""]
    local text = key and T(key)
    if not text then   -- a reason a single order can have as well
        local reason = ns.GroupReason and ns.GroupReason(code)
        text = reason and reason ~= tostring(code or "") and reason or (T("The server answered: %s")):format(tostring(code))
    end
    if code == "far" and detail and detail ~= "" then text = text .. " (" .. T("%d yd"):format(tonumber(detail) or 0) .. ")" end
    return text
end
function R.IsOk(code) return code == "ok" end

---------------------------------------------------------------------------------------------------- tokens
local tokenN = 0
function R.Token()
    tokenN = tokenN + 1
    local now = GetServerTime and GetServerTime() or (time and time()) or 0
    return string.format("%x%x", now % 0x1000000, tokenN)
end

---------------------------------------------------------------------------------------------------- pages
-- FetchPaged(mtype, makeFields(page), layout, cb): layout = { stateAt, ok = { [state] = true }, pageAt, after }.
-- The answer is <head fields ... (the state among them)>|<page>|<pages>|<`after` fields>|<records>.
-- cb({ head, after, recs, pages }) or cb(nil, reason, fields) for a refusal / no answer.
function R.FetchPaged(mtype, makeFields, layout, cb)
    local recs, head, after = {}, nil, nil
    local function ask(page)
        ns.Net.Request(mtype, makeFields(page), function(f, why)
            if not f then return cb(nil, why or "timeout") end
            local state = layout.stateAt and f[layout.stateAt]
            if layout.ok and not layout.ok[state or ""] then return cb(nil, state or "bad", f) end
            local pg, pages = tonumber(f[layout.pageAt]), tonumber(f[layout.pageAt + 1])
            if not (pg and pages) then return cb(nil, "bad", f) end
            local nAfter = layout.after or 0
            if not head then
                head, after = {}, {}
                for i = 1, layout.pageAt - 1 do head[i] = f[i] end
                for i = 1, nAfter do after[i] = f[layout.pageAt + 1 + i] end
            end
            for i = layout.pageAt + 2 + nAfter, #f do
                if f[i] ~= "" then recs[#recs + 1] = f[i] end
            end
            if pg < pages and pg < R.MAX_PAGES then
                After(R.PAGE_GAP, function() ask(pg + 1) end)
            else
                cb({ head = head, after = after, recs = recs, pages = pages })
            end
        end)
    end
    ask(1)
end

local function Split(rec) return { strsplit(",", rec) } end
R.Split = Split
local function N(v) return tonumber(v) end

---------------------------------------------------------------------------------------------------- inventory (phase 2)
-- Wire containers: 0 backpack, 1-4 bags, 100 worn, 200 bank, 201-208 bank bags, 300 key ring.
R.WORN, R.BANK, R.BANK_LAST, R.KEYRING = 100, 200, 208, 300
R.AREA_BAGS, R.AREA_BANK, R.AREA_KEYS = 1, 2, 4

-- INV_REQ <bot>|<areas>|<page>  ->  { bot, state = live|saved, copper, free, alt, containers = { [c] = {entry, slots, free} },
--                                     items = { {container, slot, guid, entry, count, quality, ilvl, ench, bonus, dur, flags} } }
function R.Inventory(bot, areas, cb)
    R.FetchPaged("INV_REQ", function(page) return { tostring(bot), tostring(areas), tostring(page) } end,
        { stateAt = 2, ok = { live = true, saved = true }, pageAt = 3, after = 3 },
        function(res, why)
            if not res then return cb(nil, why) end
            local inv = { bot = N(res.head[1]), state = res.head[2], copper = N(res.after[1]) or 0, free = N(res.after[2]) or 0,
                          alt = res.after[3] == "1", containers = {}, items = {} }
            for _, rec in ipairs(res.recs) do
                local f = Split(rec)
                if f[1] == "C" then
                    local c = N(f[2])
                    if c then inv.containers[c] = { entry = N(f[3]) or 0, slots = N(f[4]) or 0, free = N(f[5]) or 0 } end
                elseif f[1] == "I" then
                    local it = { container = N(f[2]), slot = N(f[3]), guid = f[4], entry = N(f[5]), count = N(f[6]) or 1,
                                 quality = N(f[7]) or 1, ilvl = N(f[8]), ench = N(f[9]) or 0, bonus = (f[10] or ""):gsub(":", ","),
                                 dur = N(f[11]), flags = N(f[12]) or 0 }
                    it.bound = it.flags % 2 == 1
                    it.tradable = math.floor(it.flags / 2) % 2 == 1
                    if it.container and it.slot and it.entry then inv.items[#inv.items + 1] = it end
                end
            end
            cb(inv)
        end)
end

-- INV_ACT <bot>|<token>|<op>|<item guid>|<container>|<slot>|<count>|<args...>  ->  cb(answer, detail)
function R.Act(bot, op, item, args, cb)
    local fields = { tostring(bot), R.Token(), op, tostring(item.guid), tostring(item.container), tostring(item.slot),
                     tostring(item.count or 1) }
    for _, a in ipairs(args or {}) do fields[#fields + 1] = tostring(a) end
    ns.Net.Request("INV_ACT", fields, function(f, why)
        if not f then return cb and cb("timeout", why) end
        if cb then cb(f[3], f[4]) end
    end)
end

---------------------------------------------------------------------------------------------------- equipment (phase 3)
-- EQUIP_CMP <bot>|<holder (0 = you)>|<item guid>  ->  cb({ verdict, slot, wornEntry, wornIlvl, candIlvl, wornScore, candScore, reason })
function R.Compare(bot, holder, guid, cb)
    ns.Net.Request("EQUIP_CMP", { tostring(bot), tostring(holder or 0), tostring(guid) }, function(f, why)
        if not f then return cb(nil, why or "timeout") end
        local verdict = f[3]
        if not (verdict == "upgrade" or verdict == "side" or verdict == "down" or verdict == "later" or verdict == "unusable") then
            return cb(nil, verdict or "bad")
        end
        cb({ item = f[2], verdict = verdict, slot = N(f[4]), wornEntry = N(f[5]), wornIlvl = N(f[6]), candIlvl = N(f[7]),
             wornScore = N(f[8]), candScore = N(f[9]), reason = f[10] or "" })
    end)
end

-- EQUIP_REQ <page>  ->  { bots = { {bot, name, class, level, avg, minDur, alt, worn = { [slot] = {guid, entry, ilvl, quality, ench, dur} }} } }
function R.Equipment(cb)
    R.FetchPaged("EQUIP_REQ", function(page) return { tostring(page) } end,
        { stateAt = 1, ok = { ok = true }, pageAt = 2, after = 0 },
        function(res, why)
            if not res then return cb(nil, why) end
            local out, byId = { bots = {} }, {}
            for _, rec in ipairs(res.recs) do
                local f = Split(rec)
                if f[1] == "B" then
                    local b = { bot = N(f[2]), name = f[3], class = R.ClassToken(f[4]), level = N(f[5]) or 0, avg = N(f[6]) or 0,
                                minDur = N(f[7]) or 100, alt = f[8] == "1", worn = {} }
                    out.bots[#out.bots + 1] = b
                    byId[b.bot or 0] = b
                    if b.bot and b.name then R.names[b.bot] = b.name end
                elseif f[1] == "E" then
                    local b = byId[N(f[2]) or 0]
                    local slot = N(f[3])
                    if b and slot then
                        b.worn[slot] = { guid = f[4], entry = N(f[5]), ilvl = N(f[6]) or 0, quality = N(f[7]) or 1,
                                         ench = N(f[8]) or 0, dur = N(f[9]) or 100 }
                    end
                end
            end
            cb(out)
        end)
end

-- The server sends the class as its number (ChrClasses id); the window's helpers take the token, as the roster sends it.
local CLASS_TOKEN = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "DEATHKNIGHT", "SHAMAN", "MAGE", "WARLOCK", "MONK",
                      "DRUID", "DEMONHUNTER", "EVOKER" }
-- Bot names by id: the camp records carry only ids. Filled by every answer that names a bot; then the roster.
R.names = {}
function R.BotName(id)
    if not id then return "?" end
    if R.names[id] then return R.names[id] end
    for _, b in ipairs(ns.Manager and ns.Manager.bots or {}) do if b.id == id then return b.name end end
    return "#" .. tostring(id)
end

function R.ClassToken(v)
    local n = N(v)
    if n then return CLASS_TOKEN[n] end
    return v
end

---------------------------------------------------------------------------------------------------- professions (phase 4)
-- PROF_REQ <bot (0 = all online)>|<page>  ->  { bots = { {bot, name, class, level, alt, profs = { {skill, value, max} }} },
--   recipes = { {spell, skill, item, yield, color, casts, reagents = { {item, per, carried} }, tools = { {kind, id, has} },
--   focus, binds} } }   (recipes only for one bot)
function R.Professions(bot, cb)
    R.FetchPaged("PROF_REQ", function(page) return { tostring(bot or 0), tostring(page) } end,
        { stateAt = 1, ok = { ok = true }, pageAt = 3, after = 0 },
        function(res, why)
            if not res then return cb(nil, why) end
            local out, byId = { bot = N(res.head[2]) or 0, bots = {}, recipes = {} }, {}
            for _, rec in ipairs(res.recs) do
                local f = Split(rec)
                if f[1] == "B" then
                    local b = { bot = N(f[2]), name = f[3], class = R.ClassToken(f[4]), level = N(f[5]) or 0, alt = f[6] == "1", profs = {} }
                    if b.bot then out.bots[#out.bots + 1] = b; byId[b.bot] = b; R.names[b.bot] = b.name end
                elseif f[1] == "P" then
                    local b = byId[N(f[2]) or 0]
                    if b then b.profs[#b.profs + 1] = { skill = N(f[3]) or 0, value = N(f[4]) or 0, max = N(f[5]) or 0 } end
                elseif f[1] == "R" then
                    local r = { spell = N(f[2]), skill = N(f[3]) or 0, item = N(f[4]), yield = N(f[5]) or 1, color = N(f[6]) or 0,
                                casts = N(f[7]) or 0, reagents = {}, tools = {}, focus = N(f[10]) or 0, binds = f[11] == "1" }
                    for part in (f[8] or ""):gmatch("[^;]+") do
                        local item, per, carried = part:match("^(%d+):(%d+):(%d+)$")
                        if item then r.reagents[#r.reagents + 1] = { item = N(item), per = N(per), carried = N(carried) } end
                    end
                    for part in (f[9] or ""):gmatch("[^;]+") do
                        local kind, id, has = part:match("^([ic])(%d+):(%d)$")
                        if kind then r.tools[#r.tools + 1] = { kind = kind, id = N(id), has = has == "1" } end
                    end
                    if r.spell and r.item then out.recipes[#out.recipes + 1] = r end
                end
            end
            cb(out)
        end)
end

-- MAT_FIND <entry>|<wanted>  ->  cb({ entry, wanted, unmet, holders = { {bot, bags, bank, give} }, takes = { {bot, count} } })
function R.MatFind(entry, wanted, cb)
    ns.Net.Request("MAT_FIND", { tostring(entry), tostring(wanted or 0) }, function(f, why)
        if not f then return cb(nil, why or "timeout") end
        if f[2] ~= "ok" then return cb(nil, f[2] or "bad") end
        local out = { entry = N(f[1]), wanted = N(f[3]) or 0, unmet = N(f[4]) or 0, holders = {}, takes = {} }
        for i = 5, #f do
            local r = Split(f[i])
            if r[1] == "H" then
                out.holders[#out.holders + 1] = { bot = N(r[2]), bags = N(r[3]) or 0, bank = N(r[4]) or 0, give = N(r[5]) or 0 }
            elseif r[1] == "A" then
                out.takes[#out.takes + 1] = { bot = N(r[2]), count = N(r[3]) or 0 }
            end
        end
        cb(out)
    end)
end

-- CRAFT_PLAN <bot>|<page>|<item>:<count>|... (up to 8)  ->  cb({ crafts = { {item, spell, count, casts, yield, toolsOk} },
--   norecipe = { item, ... }, mats = { {item, need, have, missing, unmet, takes = { {bot, count} }} } })
R.PLAN_MAX = 8
function R.CraftPlan(bot, items, cb)
    R.FetchPaged("CRAFT_PLAN", function(page)
            local fields = { tostring(bot), tostring(page) }
            for i, it in ipairs(items) do
                if i > R.PLAN_MAX then break end
                fields[#fields + 1] = tostring(it.item) .. ":" .. tostring(it.count or 1)
            end
            return fields
        end,
        { stateAt = 2, ok = { ok = true }, pageAt = 3, after = 0 },
        function(res, why)
            if not res then return cb(nil, why) end
            local out, byItem = { crafts = {}, norecipe = {}, mats = {} }, {}
            for _, rec in ipairs(res.recs) do
                local f = Split(rec)
                if f[1] == "R" then
                    out.crafts[#out.crafts + 1] = { item = N(f[2]), spell = N(f[3]), count = N(f[4]) or 1, casts = N(f[5]) or 1,
                                                    yield = N(f[6]) or 1, toolsOk = f[7] == "1" }
                elseif f[1] == "X" then
                    out.norecipe[#out.norecipe + 1] = N(f[2])
                elseif f[1] == "M" then
                    local m = { item = N(f[2]), need = N(f[3]) or 0, have = N(f[4]) or 0, missing = N(f[5]) or 0, unmet = N(f[6]) or 0,
                                takes = {} }
                    out.mats[#out.mats + 1] = m
                    byItem[m.item or 0] = m
                elseif f[1] == "A" then
                    local m = byItem[N(f[2]) or 0]
                    if m then m.takes[#m.takes + 1] = { bot = N(f[3]), count = N(f[4]) or 0 } end
                end
            end
            cb(out)
        end)
end

-- CRAFT_ORDER <bot>|<token>|<item>|<count>  ->  cb(answer, detail)   (ok = queued; refused = the bot whispered why)
function R.CraftOrder(bot, item, count, cb)
    ns.Net.Request("CRAFT_ORDER", { tostring(bot), R.Token(), tostring(item), tostring(count or 1) }, function(f, why)
        if not f then return cb and cb("timeout", why) end
        if cb then cb(f[3], f[4]) end
    end)
end

---------------------------------------------------------------------------------------------------- camp (phases 5-7)
local function Pairs(s, sep)   -- "a:b;c:d" -> { {a, b}, {c, d} } (numbers)
    local out = {}
    for part in (s or ""):gmatch("[^;]+") do
        local a, b = part:match("^(%d+):(%d+)$")
        if a then out[#out + 1] = { N(a), N(b) } end
    end
    return out
end
local function Tools(s)        -- "i123;c4" -> { {kind = "i", id = 123}, ... }
    local out = {}
    for part in (s or ""):gmatch("[^;]+") do
        local kind, id = part:match("^([ic])(%d+)$")
        if kind then out[#out + 1] = { kind = kind, id = N(id) } end
    end
    return out
end

-- CAMP_REQ <page>  ->  { fire = {entry, spell, limit, placed} or nil,
--   features = { {spell, object, kind (f r c), skill, replaces = {a, b}, realm, kits = {..}, reagents = {{item, count}}, tools,
--                 atFire, bots = { {bot, status, reason, missing = {{item, count}}, dist} }} } }
function R.Camp(cb)
    R.FetchPaged("CAMP_REQ", function(page) return { tostring(page) } end,
        { stateAt = 1, ok = { ok = true }, pageAt = 2, after = 0 },
        function(res, why)
            if not res then return cb(nil, why) end
            local out, bySpell = { fire = nil, features = {} }, {}
            for _, rec in ipairs(res.recs) do
                local f = Split(rec)
                if f[1] == "F" then
                    out.fire = { entry = N(f[2]) or 0, spell = N(f[3]) or 0, limit = N(f[4]) or 0, placed = N(f[5]) or 0 }
                elseif f[1] == "K" then
                    local a, b = (f[6] or ""):match("^(%d+):(%d+)$")
                    local k = { spell = N(f[2]), object = N(f[3]) or 0, kind = f[4] or "f", skill = N(f[5]) or 0,
                                replaces = { N(a) or 0, N(b) or 0 }, realm = f[7] == "1", kits = {}, reagents = Pairs(f[9]),
                                tools = Tools(f[10]), atFire = f[11] == "1", bots = {} }
                    for id in (f[8] or ""):gmatch("%d+") do k.kits[#k.kits + 1] = N(id) end
                    if k.spell then out.features[#out.features + 1] = k; bySpell[k.spell] = k end
                elseif f[1] == "S" then
                    local k = bySpell[N(f[2]) or 0]
                    if k then
                        k.bots[#k.bots + 1] = { bot = N(f[3]), status = f[4] or "error", reason = f[5] or "", missing = Pairs(f[6]),
                                                dist = N(f[7]) or 0 }
                    end
                end
            end
            cb(out)
        end)
end

-- CAMP_ACT <token>|place|cancel|<spell>|<bot (0 = the nearest ready one)>  ->  cb(answer, { spell, bot, status, reason })
function R.CampAct(verb, spell, bot, cb)
    ns.Net.Request("CAMP_ACT", { R.Token(), verb, tostring(spell), tostring(bot or 0) }, function(f, why)
        if not f then return cb and cb("timeout", {}) end
        if cb then cb(f[2], { spell = N(f[3]), bot = N(f[4]), status = f[5] or "", reason = f[6] or "" }) end
    end)
end

-- SUPPLY_PLAN <reserve>|<max copper>|<max stacks>|<spell>:<sets>|...  (one answer: the plan has no pages to ask for; every
-- request makes a new plan)  ->  { id, reserve, copper, stacks, features = { {spell, sets, placer} }, refused = { {spell, why} },
--   tools = { {spell, kind, id, has} }, lines = { {item, per, target, user, userHas, allHave, handed, buyBot, buyCount, copper,
--   missing, source, cut, vendor, yd, gives = { {bot, count} }} } }
R.SUPPLY_MAX = 16
function R.SupplyPlan(reserve, maxCopper, maxStacks, features, cb)
    local fields = { reserve and tostring(reserve) or "", maxCopper and tostring(maxCopper) or "", maxStacks and tostring(maxStacks) or "" }
    for i, ft in ipairs(features) do
        if i > R.SUPPLY_MAX then break end
        fields[#fields + 1] = tostring(ft.spell) .. ":" .. tostring(ft.sets or 1)
    end
    ns.Net.Request("SUPPLY_PLAN", fields, function(f, why)
        if not f then return cb(nil, why or "timeout") end
        if f[1] ~= "ok" then return cb(nil, f[1] or "bad") end
        local out = { id = N(f[2]) or 0, reserve = N(f[3]) or 1, copper = N(f[4]) or 0, stacks = N(f[5]) or 0, pages = N(f[7]) or 1,
                      features = {}, refused = {}, tools = {}, lines = {} }
        local byItem = {}
        for i = 8, #f do
            local r = Split(f[i])
            if r[1] == "P" then
                out.features[#out.features + 1] = { spell = N(r[2]), sets = N(r[3]) or 1, placer = N(r[4]) or 0 }
            elseif r[1] == "X" then
                out.refused[#out.refused + 1] = { spell = N(r[2]), why = r[3] or "" }
            elseif r[1] == "T" then
                local kind, id = (r[3] or ""):match("^([ic])(%d+)$")
                out.tools[#out.tools + 1] = { spell = N(r[2]), kind = kind, id = N(id), has = r[4] == "1" }
            elseif r[1] == "L" then
                local l = { item = N(r[2]), per = N(r[3]) or 0, target = N(r[4]) or 0, user = N(r[5]) or 0, userHas = N(r[6]) or 0,
                            allHave = N(r[7]) or 0, handed = N(r[8]) or 0, buyBot = N(r[9]) or 0, buyCount = N(r[10]) or 0,
                            copper = N(r[11]) or 0, missing = N(r[12]) or 0, source = r[13] or "n", cut = r[14] or "",
                            vendor = N(r[15]) or 0, yd = N(r[16]) or 0, gives = {} }
                out.lines[#out.lines + 1] = l
                byItem[l.item or 0] = l
            elseif r[1] == "G" then
                local l = byItem[N(r[2]) or 0]
                if l then l.gives[#l.gives + 1] = { bot = N(r[3]), count = N(r[4]) or 0 } end
            end
        end
        cb(out)
    end)
end

-- SUPPLY_RUN <token>|<plan id>|<gather 0/1>  ->  cb(answer, started, detail)
function R.SupplyRun(planId, gather, cb)
    ns.Net.Request("SUPPLY_RUN", { R.Token(), tostring(planId), gather and "1" or "0" }, function(f, why)
        if not f then return cb and cb("timeout", 0, "") end
        if cb then cb(f[2], N(f[3]) or 0, f[4] or "") end
    end)
end

-- SUPPLY_CANCEL / PREP_CANCEL <token>|<bot, 0 = all>  ->  cb(answer, stopped)
local function Cancel(mtype, bot, cb)
    ns.Net.Request(mtype, { R.Token(), tostring(bot or 0) }, function(f, why)
        if not f then return cb and cb("timeout", 0) end
        if cb then cb(f[2], N(f[3]) or 0) end
    end)
end
function R.SupplyCancel(bot, cb) Cancel("SUPPLY_CANCEL", bot, cb) end
function R.PrepCancel(bot, cb) Cancel("PREP_CANCEL", bot, cb) end

-- PREP_REQ <page>  ->  { status, camp = {fire, limit, placed, plan, planAge, planLines, toSupply, missing, planned, plannedPlaced},
--   planned = { {spell, atFire} }, bots = { {bot, marks = {..9}, dur, repair, free, copper, run, orders, campMissing, gold,
--   stock = { [kind] = {have, low, stock, item, buy, vendor, yd} }, repairAt = {vendor, yd}, tools = { {skill, item} }, jobs = {spell..}} } }
R.PREP_CHECKS = { "repair", "food", "drink", "healpot", "manapot", "bandage", "bagroom", "tools", "camp" }
function R.Prep(cb)
    R.FetchPaged("PREP_REQ", function(page) return { tostring(page) } end,
        { stateAt = 1, ok = { ok = true }, pageAt = 3, after = 0 },
        function(res, why)
            if not res then return cb(nil, why) end
            local out, byId = { status = res.head[2] or "?", camp = nil, planned = {}, bots = {} }, {}
            for _, rec in ipairs(res.recs) do
                local f = Split(rec)
                if f[1] == "C" then
                    out.camp = { fire = N(f[2]) or 0, limit = N(f[3]) or 0, placed = N(f[4]) or 0, plan = N(f[5]) or 0,
                                 planAge = N(f[6]) or 0, planLines = N(f[7]) or 0, toSupply = N(f[8]) or 0, missing = N(f[9]) or 0,
                                 planned = N(f[10]) or 0, plannedPlaced = N(f[11]) or 0 }
                elseif f[1] == "W" then
                    out.planned[#out.planned + 1] = { spell = N(f[2]), atFire = f[3] == "1" }
                elseif f[1] == "B" then
                    local b = { bot = N(f[2]), marks = {}, dur = N(f[4]) or 100, repair = N(f[5]) or 0, free = N(f[6]) or 0,
                                copper = N(f[7]) or 0, run = (f[8] ~= "-" and f[8]) or nil, orders = N(f[9]) or 0,
                                campMissing = N(f[10]) or 0, gold = f[11] == "gold", stock = {}, tools = {}, jobs = {} }
                    local m = f[3] or ""
                    for i = 1, #R.PREP_CHECKS do b.marks[i] = m:sub(i, i) ~= "" and m:sub(i, i) or "-" end
                    if b.bot then out.bots[#out.bots + 1] = b; byId[b.bot] = b end
                else
                    local b = byId[N(f[2]) or 0]
                    if b and f[1] == "H" then
                        b.stock[f[3] or "?"] = { have = N(f[4]) or 0, low = N(f[5]) or 0, stock = N(f[6]) or 0, item = N(f[7]) or 0,
                                                 buy = N(f[8]) or 0, vendor = N(f[9]) or 0, yd = N(f[10]) or 0 }
                    elseif b and f[1] == "R" then
                        b.repairAt = { vendor = N(f[3]) or 0, yd = N(f[4]) or 0 }
                    elseif b and f[1] == "T" then
                        b.tools[#b.tools + 1] = { skill = N(f[3]) or 0, item = N(f[4]) or 0 }
                    elseif b and f[1] == "J" then
                        b.jobs[#b.jobs + 1] = N(f[3])
                    end
                end
            end
            cb(out)
        end)
end

-- PREP_RUN <token>|<bot, 0 = all>|<supply 0/1>  ->  cb(answer, started, skipped = { {bot, why} })
function R.PrepRun(bot, supply, cb)
    ns.Net.Request("PREP_RUN", { R.Token(), tostring(bot or 0), supply and "1" or "0" }, function(f, why)
        if not f then return cb and cb("timeout", 0, {}) end
        local skipped = {}
        for part in (f[4] or ""):gmatch("[^;]+") do
            local id, w = part:match("^(%d+):(.+)$")
            if id then skipped[#skipped + 1] = { bot = N(id), why = w } end
        end
        if cb then cb(f[2], N(f[3]) or 0, skipped) end
    end)
end

---------------------------------------------------------------------------------------------------- All Bots (group orders)
-- GROUP_CAPS_REQ  ->  cb({ version, state, bots, actions = { [action] = true }, questLoot, maxIds }) or cb(nil, why)
R.GROUP_MAX_IDS = 32
R.caps = nil             -- the last GROUP_CAPS answer (the Inventory page shows Sell only when SELL_ONE is offered)
local capsAsking = false
function R.EnsureCaps(cb)
    if R.caps or capsAsking then return end
    capsAsking = true
    R.GroupCaps(function(c) capsAsking = false; if cb then cb(c) end end)
end
function R.GroupCaps(cb)
    ns.Net.Request("GROUP_CAPS_REQ", {}, function(f, why)
        if not f then return cb(nil, why or "timeout") end
        local caps = { version = N(f[1]) or 0, state = f[2] or "bad", bots = N(f[3]) or 0, actions = {}, questLoot = f[5] == "1",
                       maxIds = N(f[6]) or R.GROUP_MAX_IDS }
        for a in (f[4] or ""):gmatch("[^,]+") do caps.actions[a] = true end
        R.caps = caps
        cb(caps)
    end)
end

-- GROUP_INV_REQ <page>  ->  { bots = { {bot, name, class, level, free} }, items = { {entry, quality, ilvl, total, holders, sellable,
--   reasons = { r = true }, perBot = { {bot, count, sellable} }} } }
function R.GroupInventory(cb)
    R.FetchPaged("GROUP_INV_REQ", function(page) return { tostring(page) } end,
        { stateAt = 1, ok = { ok = true }, pageAt = 2, after = 1 },
        function(res, why)
            if not res then return cb(nil, why) end
            local out = { bots = {}, items = {}, count = N(res.after[1]) or 0 }
            for _, rec in ipairs(res.recs) do
                local f = Split(rec)
                if f[1] == "B" then
                    out.bots[#out.bots + 1] = { bot = N(f[2]), name = f[3], class = R.ClassToken(f[4]), level = N(f[5]) or 0,
                                                free = N(f[6]) or 0 }
                    if N(f[2]) and f[3] then R.names[N(f[2])] = f[3] end
                elseif f[1] == "I" then
                    local it = { entry = N(f[2]), quality = N(f[3]) or 1, ilvl = N(f[4]) or 0, total = N(f[5]) or 0,
                                 holders = N(f[6]) or 0, sellable = N(f[7]) or 0, givable = N(f[10]) or 0,
                                 reasons = {}, perBot = {} }
                    for r in (f[8] or ""):gmatch("[^:]+") do it.reasons[r] = true end
                    for b, c, sl in (f[9] or ""):gmatch("(%d+):(%d+):(%d+)") do
                        it.perBot[#it.perBot + 1] = { bot = N(b), count = N(c), sellable = N(sl) }
                    end
                    if it.entry then out.items[#out.items + 1] = it end
                end
            end
            cb(out)
        end)
end

-- GROUP_PLAN <request id>|<action>|<page>|<args...>  ->  { request, action, id, validMs, bots, lines = { {line, bot, item, entry,
--   count, stack, container, slot, target, value, flags, run, reason, variant} } }. The same request id reads the same plan.
local planN = 0
function R.GroupPlan(action, args, cb)
    planN = planN + 1
    local request = R.Token() .. tostring(planN)
    R.FetchPaged("GROUP_PLAN", function(page)
        local f = { request, action, tostring(page) }
        for _, a in ipairs(args or {}) do f[#f + 1] = tostring(a) end
        return f
    end, { stateAt = 2, ok = { ok = true }, pageAt = 7, after = 0 },
        function(res, why)
            if not res then return cb(nil, why) end
            local out = { request = res.head[1], action = res.head[3], id = N(res.head[4]) or 0, validMs = N(res.head[5]) or 0,
                          bots = N(res.head[6]) or 0, lines = {} }
            for _, rec in ipairs(res.recs) do
                local f = Split(rec)
                if f[1] == "L" then
                    out.lines[#out.lines + 1] = { line = N(f[2]), bot = N(f[3]), item = f[4], entry = N(f[5]), count = N(f[6]) or 0,
                        stack = N(f[7]) or 0, container = N(f[8]), slot = N(f[9]), target = N(f[10]) or 0, value = N(f[11]) or 0,
                        flags = N(f[12]) or 0, run = f[13] == "1", reason = f[14] or "", variant = f[15] or "" }
                end
            end
            cb(out)
        end)
end

-- GROUP_RUN <token>|<plan id>  ->  cb(answer, tasks)
function R.GroupRun(planId, cb)
    ns.Net.Request("GROUP_RUN", { R.Token(), tostring(planId) }, function(f, why)
        if not f then return cb and cb("timeout", 0) end
        if cb then cb(f[2], N(f[4]) or 0) end
    end)
end

-- GROUP_STATUS <plan id, 0 = latest>|<page>  ->  { id, action, job, tasks = { {task, bot, partner, state, entry, planned, done,
--   copper, reason} } }
function R.GroupStatus(planId, cb)
    R.FetchPaged("GROUP_STATUS", function(page) return { tostring(planId or 0), tostring(page) } end,
        { stateAt = 1, ok = { ok = true }, pageAt = 5, after = 0 },
        function(res, why)
            if not res then return cb(nil, why) end
            local out = { id = N(res.head[2]) or 0, action = res.head[3], job = res.head[4], tasks = {} }
            for _, rec in ipairs(res.recs) do
                local f = Split(rec)
                if f[1] == "T" then
                    out.tasks[#out.tasks + 1] = { task = N(f[2]), bot = N(f[3]), partner = N(f[4]) or 0, state = f[5] or "?",
                        entry = N(f[6]) or 0, planned = N(f[7]) or 0, done = N(f[8]) or 0, copper = N(f[9]) or 0, reason = f[10] or "" }
                end
            end
            cb(out)
        end)
end

-- GROUP_CANCEL <token>|<plan id, 0 = all yours>  ->  cb(answer, stopped)
function R.GroupCancel(planId, cb)
    ns.Net.Request("GROUP_CANCEL", { R.Token(), tostring(planId or 0) }, function(f, why)
        if not f then return cb and cb("timeout", 0) end
        if cb then cb(f[2], N(f[3]) or 0) end
    end)
end

-- GROUP_LOOT <token>|<once/on/off/state>  ->  cb(answer, { on, running, corpses }). R.goLoot is the last known state.
R.goLoot = { on = false, running = 0, corpses = 0 }
function R.GroupLoot(what, cb)
    ns.Net.Request("GROUP_LOOT", { R.Token(), what }, function(f, why)
        if not f then return cb and cb(why or "timeout", R.goLoot) end
        R.goLoot = { on = f[3] == "1", running = N(f[4]) or 0, corpses = N(f[5]) or 0 }
        if cb then cb(f[2], R.goLoot) end
    end)
end
-- the buttons of the panel, the mini bar and /fbp goloot: says in the chat what came of it
function R.GoLoot(what)
    if not (ns.Net and ns.Net.Ready()) then return end
    -- the server knows whether it is on (it stays on over a /reload)
    if what == "toggle" then return R.GroupLoot("state", function(_, st) R.GoLoot(st.on and "off" or "on") end) end
    R.GroupLoot(what, function(answer, st)
        local text
        if answer ~= "ok" and not (answer == "nothing" and st.on) then text = R.LOOT_ANSWER[answer] and T(R.LOOT_ANSWER[answer]) or R.AnswerText(answer)
        elseif what == "on" then text = T("Go Loot stays on: your bots loot every corpse around you until you log out.")
        elseif what == "off" then text = T("Go Loot is off.")
        else text = T("Your bots go looting: %d on their way."):format(st.running) end
        if ns.Print then ns.Print(text) end
    end)
end
R.LOOT_ANSWER = { off = "Go Loot is not enabled on this realm." }

-- GROUP_FISH <token>|<on/off/state>|<how many, 0 = until told>  ->  <token>|<answer>|<on 0/1>|<bots>|<caught>|<wanted>
R.FISH_ANSWER = { off = "Fish Here is not enabled on this realm.", nowater = "There is no water to fish in near you.",
                  nopole = "None of your bots has a fishing pole. Prepare for Adventure can buy them.", noskill = "None of your bots can fish.",
                  combat = "Someone in the group is still fighting." }
R.FISH_OVER = { done = "Fishing is over: %d caught.", away = "You walked away, the bots stop fishing: %d caught.",
                nobots = "No bot is fishing any more: %d caught.", nothing = "Nothing bites here any more: %d caught.", stopped = "The bots stop fishing: %d caught." }
function R.Fish(what, count)
    if not (ns.Net and ns.Net.Ready()) then return end
    ns.Net.Request("GROUP_FISH", { R.Token(), what, tostring(math.max(0, math.min(1000, math.floor(count or 0)))) }, function(f, why)
        local answer = f and f[2] or why or "timeout"
        local bots, caught = f and N(f[4]) or 0, f and N(f[5]) or 0
        local text
        if answer ~= "ok" then text = R.FISH_ANSWER[answer] and T(R.FISH_ANSWER[answer]) or R.AnswerText(answer)
        elseif what == "off" then text = T("The bots stop fishing.")
        elseif (count or 0) > 0 then text = T("%d bots fish here until %d are caught. Walk away or call them to end it."):format(bots, count)
        else text = T("%d bots fish here. Walk away or call them to end it."):format(bots) end
        if ns.Print then ns.Print(text) end
    end)
end
-- asks how many; the last answer is offered again
if StaticPopupDialogs then
    local function Box(d) return d.editBox or d.EditBox or (d.GetEditBox and d:GetEditBox()) end
    local function Go(d) R.fishCount = N(Box(d):GetText()) or 0; R.Fish("on", R.fishCount) end
    StaticPopupDialogs.FBPANEL_FISH = {
        text = "%s", button1 = ACCEPT or "OK", button2 = CANCEL or "Cancel", hasEditBox = true, maxLetters = 4, timeout = 0, whileDead = false, hideOnEscape = true,
        OnShow = function(d) local e = Box(d); e:SetNumeric(true); e:SetText(tostring(R.fishCount or 20)); e:HighlightText() end,
        OnAccept = function(d) Go(d) end,
        EditBoxOnEnterPressed = function(e) local d = e:GetParent(); Go(d); d:Hide() end,
        EditBoxOnEscapePressed = function(e) e:GetParent():Hide() end,
    }
end
function R.AskFish() StaticPopup_Show("FBPANEL_FISH", T("How many fish shall your bots catch here? 0 = until you walk away.")) end

---------------------------------------------------------------------------------------------------- progress pushes
-- EVENT_PUSH info|<bot>|camp|supply|prep|<step>: kept for the camp pages; true = handled here.
R.events = {}
R.onEvent = nil          -- set by the camp pages: fn(event) after one came in
local PUSH = { fish = true, enchant = true, camp = true, supply = true, prep = true, group = true, order = true }
R.onGroupEvent = nil     -- set by the All Bots section: fn(event) for the group orders' progress
function R.OnPush(fields)
    local kind = fields and fields[3]
    if not PUSH[kind or ""] then return false end
    local e = { severity = fields[1], bot = N(fields[2]), kind = kind, step = fields[4] or "", at = GetTime and GetTime() or 0 }
    if kind == "fish" then   -- "Fish Here" is over
        local over, caught = e.step:match("^(%a+):(%d+)")
        if over and R.FISH_OVER[over] and ns.Print then ns.Print(T(R.FISH_OVER[over]):format(N(caught) or 0)) end
        return true
    end
    if kind == "enchant" then   -- ForeverBotsPanel_Enchant.lua
        if R.onEnchantEvent then pcall(R.onEnchantEvent, e) end
        return true
    end
    if kind == "order" then   -- a new line of the guild orders' log (ForeverBotsPanel_Orders.lua)
        if R.onOrderEvent then pcall(R.onOrderEvent, e) end
        return true
    end
    if kind == "group" then   -- the group orders' progress: not in the camp pages' list
        if R.onGroupEvent then pcall(R.onGroupEvent, e) end
        return true
    end
    table.insert(R.events, 1, e)
    while #R.events > 40 do table.remove(R.events) end
    if R.onEvent then pcall(R.onEvent, e) end
    return true
end
