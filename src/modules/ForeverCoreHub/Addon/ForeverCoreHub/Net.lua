-- ForeverCore Hub — the hidden add-on channel. The player whispers to themself, the server module answers the same way:
--   to the server     "<id> <module> <words>"
--   from the server   "<module>|<kind>|<id>|<body>"      id 0: something has changed
local _, ns = ...
if not ns.forever then return end
local PREFIX = "FCHUB"
local sequence, registered = 0, false

-- nil when it was sent, else a text for the player
local function WhyNotSent(ok, result)
    if ok and (result == nil or result == true or result == 0) then return nil end
    if ok and result == 11 then return "The game does not let add-ons send during this fight. Use the chat command." end
    if ok and (result == 3 or result == 8) then return "Too many messages at once. Try again in a moment." end
    return "The message could not be sent. Use the chat command."
end

-- returns true, or false and an English text
function ns.Send(module, words)
    local send = C_ChatInfo and C_ChatInfo.SendAddonMessage or SendAddonMessage
    local player = UnitName("player")
    if not registered or not send or not player or ns.IsSecret(player) then return false, WhyNotSent(false) end
    sequence = sequence % 999999999 + 1
    local why = WhyNotSent(pcall(send, PREFIX, sequence .. " " .. module .. " " .. words, "WHISPER", player))
    return why == nil, why
end

-- the sender is Name, Name-Realm or, with a Forever surname, Name Surname-Realm
local function IsSelf(sender)
    local name = UnitName("player")
    if type(sender) ~= "string" or ns.IsSecret(sender) or not name or ns.IsSecret(name) then return false end
    return sender:match("^[^%s%-]+") == name:match("^[^%s%-]+")
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("CHAT_MSG_ADDON")
frame:SetScript("OnEvent", function(_, _, prefix, message, channel, sender)
    if ns.IsSecret(prefix) or prefix ~= PREFIX or ns.IsSecret(channel) or channel ~= "WHISPER" or not IsSelf(sender)
        or type(message) ~= "string" or ns.IsSecret(message) then return end
    local module, kind, body = message:match("^(%w+)|(%w+)|%d+|(.*)$")     -- one's own request comes back too: it does not match
    if module then ns.OnServer(module, kind, body) end
end)

local register = C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix or RegisterAddonMessagePrefix
if register then
    local ok, result = pcall(register, PREFIX)
    registered = ok and result ~= false
end
