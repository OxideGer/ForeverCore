-- TortoiseBotsForever only. One acknowledged request at a time prevents stale mask writes.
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
}
local sequence, pending, registered = 0, nil, false
local prefix = "TBM"

function Net.Ready() return registered end

local function isSelf(sender)
    if type(sender) ~= "string" or ns.IsSecret(sender) then return false end
    local name = UnitName("player")
    if not name or ns.IsSecret(name) then return false end
    -- "Name", "Name-Realm" and, with a Forever surname, "Name Surname-Realm": the first name is enough, the request id does the rest.
    return sender:match("^[^%s%-]+") == name:match("^[^%s%-]+")
end

function Net.Request(verb, fields, callback)
    if verb ~= "SELF" or not registered then callback(nil, "no prefix"); return false end
    -- Stop takes precedence even while the preceding acknowledgement is in transit.
    if pending and fields[1] ~= "off" then callback(nil, ns.T("A request is already in progress.")); return false end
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
        callback(nil, "send failed")
        return false
    end
    C_Timer.After(8, function()
        if pending ~= request then return end
        pending = nil
        ns.state.known = false
        ns.Fire("STATE")
        callback(nil, "timeout")
    end)
    return true
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("CHAT_MSG_ADDON")
frame:RegisterEvent("PLAYER_LEAVING_WORLD")
frame:SetScript("OnEvent", function(_, event, received, message, channel, sender)
    if event == "PLAYER_LEAVING_WORLD" then pending = nil; ns.state.known = false; return end
    if not pending or ns.IsSecret(received) or received ~= prefix or ns.IsSecret(channel) or channel ~= "WHISPER"
        or not isSelf(sender) or type(message) ~= "string" or ns.IsSecret(message) then return end
    local id, kind, body = message:match("^TBM:SELF|(%d+)|(%w+)|([^|]+)$")
    if not id or id ~= pending.id then return end
    local callback = pending.callback
    pending = nil
    if kind == "error" then callback(nil, ns.T(errors[body] or body)); return end
    if kind == "group" or kind == "profiles" or kind == "build" then callback({}, nil, kind, body); return end
    if kind ~= "state" or not body:match("^attached=[01] ") or not body:match(" features=%d+$") then
        callback(nil, "invalid response")
        return
    end
    local fields = {}
    for pair in body:gmatch("%S+") do fields[#fields + 1] = pair end
    callback(fields)
end)

local register = C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix or RegisterAddonMessagePrefix
if register and C_Timer and C_Timer.After then
    local ok, result = pcall(register, prefix)
    registered = ok and result ~= false
end
