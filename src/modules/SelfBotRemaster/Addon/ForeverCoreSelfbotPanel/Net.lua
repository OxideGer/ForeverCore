-- ForeverCore Selfbot Panel — the hidden add-on channel. One request at a time, the next ones wait: so no answer overtakes a change.
local _, ns = ...
if not ns.forever then return end
local Net = {}
ns.Net = Net
local errors = {
    ["bad-value"] = "The server does not know this setting.",
    ["role-unavailable"] = "Your class cannot play this role.",
    ["bot-active"] = "A bot already plays this character. Release it first.",
    ["pull-unavailable"] = "Pull requires an active solo character facing a nearby hostile creature outside an instance.",
    ["profile-name"] = "Use a different profile name.",
    ["profiles-unavailable"] = "Profile storage is unavailable on this server.",
    ["profile-missing"] = "Profile not found. Refresh the list.",
    ["profile-incompatible"] = "This profile is incompatible with your class.",
    ["profile-limit"] = "You can save up to eight profiles.",
    ["profile-busy"] = "Please wait briefly before editing another profile.",
    ["profile-save-failed"] = "Could not save your profile.",
    ["profile-delete-failed"] = "Could not delete your profile.",
    ["rotation-text"] = "The server could not read this rotation.",
    ["rotation-class"] = "This rotation was made for another class.",
    ["rotation-line"] = "Line %d of this rotation could not be read.",
    ["rotation-spell"] = "The spell in line %d is not allowed in a rotation.",
}
local function Reason(code)
    local base, line = code:match("^(rotation%-%a+)%-(%d+)$")
    if errors[base] then return ns.T(errors[base]):format(tonumber(line)) end
    return ns.T(errors[code] or code)
end
local sequence, pending, registered, waiting = 0, nil, false, {}
local prefix = "TBM"

function Net.Ready() return registered end
function Net.Busy() return pending ~= nil end

local function isSelf(sender)
    if type(sender) ~= "string" or ns.IsSecret(sender) then return false end
    local name = UnitName("player")
    if not name or ns.IsSecret(name) then return false end
    -- "Name", "Name-Realm" and, with a Forever surname, "Name Surname-Realm": the first name is enough, the request id does the rest.
    return sender:match("^[^%s%-]+") == name:match("^[^%s%-]+")
end

-- The answer is here, or will not come: send what waits.
local function Next()
    local ask = table.remove(waiting, 1)
    if ask then Net.Request("SELF", ask.fields, ask.callback) end
end

-- What the client says when it refuses a message: 11 = add-ons may not send now (a battleground or boss fight), 3 and 8 = too many.
local function WhyNotSent(ok, result)
    local asked, locked = pcall(function() return C_ChatInfo and C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown() end)
    if ok and result == 11 or asked and not ns.IsSecret(locked) and locked then return "locked" end
    if ok and (result == 3 or result == 8) then return ns.T("Too many messages at once. Try again in a moment.") end
    return "send failed (" .. (ok and tostring(result) or "error") .. ")"
end

function Net.Request(verb, fields, callback)
    if verb ~= "SELF" or not registered then callback(nil, "no prefix"); return false end
    if pending then
        if fields[1] == "off" then
            waiting = {}        -- stop comes first, whatever is on its way or waits
        else
            local words = table.concat(fields, " ")
            for _, ask in ipairs(waiting) do if table.concat(ask.fields, " ") == words then return true end end
            if #waiting >= 6 then callback(nil, ns.T("A request is already in progress.")); return false end
            waiting[#waiting + 1] = { fields = fields, callback = callback }
            return true
        end
    end
    sequence = sequence % 999999999 + 1
    local request = { id = tostring(sequence), callback = callback }
    local command = "selfpanel " .. request.id .. " " .. table.concat(fields, " ")
    local send = C_ChatInfo and C_ChatInfo.SendAddonMessage or SendAddonMessage
    local player = UnitName("player")
    if not send or not player or ns.IsSecret(player) or #command > 255 or command:find("[%c|]") then
        callback(nil, "invalid request")
        return false
    end
    pending = request
    local ok, result = pcall(send, prefix, command, "WHISPER", player)
    if not ok or not (result == nil or result == true or result == 0
        or (Enum and Enum.SendAddonMessageResult and result == Enum.SendAddonMessageResult.Success)) then
        pending = nil
        callback(nil, WhyNotSent(ok, result))
        return false
    end
    C_Timer.After(8, function()
        if pending ~= request then return end
        pending = nil
        ns.state.known = false
        ns.Fire("STATE")
        callback(nil, "timeout")
        waiting = {}
    end)
    return true
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("CHAT_MSG_ADDON")
frame:RegisterEvent("PLAYER_LEAVING_WORLD")
frame:SetScript("OnEvent", function(_, event, received, message, channel, sender)
    if event == "PLAYER_LEAVING_WORLD" then pending, waiting = nil, {}; ns.state.known = false; return end
    if not pending or ns.IsSecret(received) or received ~= prefix or ns.IsSecret(channel) or channel ~= "WHISPER"
        or not isSelf(sender) or type(message) ~= "string" or ns.IsSecret(message) then return end
    local id, kind, body = message:match("^TBM:SELF|(%d+)|(%w+)|([^|]+)$")
    if not id or id ~= pending.id then return end
    local callback = pending.callback
    pending = nil
    if kind == "error" then callback(nil, Reason(body)); Next(); return end
    if kind == "group" or kind == "profiles" or kind == "build" or kind == "rotation" then callback({}, nil, kind, body); Next(); return end
    if kind ~= "state" or not body:match("^attached=[01] ") or not body:match(" features=%d+$") then
        callback(nil, "invalid response")
        Next()
        return
    end
    local fields = {}
    for pair in body:gmatch("%S+") do fields[#fields + 1] = pair end
    callback(fields)
    Next()
end)

local register = C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix or RegisterAddonMessagePrefix
if register and C_Timer and C_Timer.After then
    local ok, result = pcall(register, prefix)
    registered = ok and result ~= false
end
