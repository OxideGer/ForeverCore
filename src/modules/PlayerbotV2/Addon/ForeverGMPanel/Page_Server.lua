-- ForeverGM Panel — page "Server": information, tickets, announcements, restart / shutdown, reloads.
-- World events have their own page (Page_Events.lua).

local ADDON, ns = ...
local C = ns.C
local T = function(s) return ns.T(s) end
local I = "Interface\\Icons\\"

local DELAYS = {
    { value = 1, sec = 60,   key = "in 1 minute" },
    { value = 2, sec = 300,  key = "in 5 minutes" },
    { value = 3, sec = 900,  key = "in 15 minutes" },
    { value = 4, sec = 1800, key = "in 30 minutes" },
}

ns.AddPage({
    key = "server", icon = I .. "INV_Misc_Gear_01", label = "Server",
    tip = "Server information, tickets, announcements and restart.",
    build = function(f)
        local LW = 344
        local tw, th = math.floor((LW - 8) / 2), 30
        local y = 0
        local h1 = ns.Heading(f, "INFORMATION", C.teal, LW)
        h1:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local _, ih = ns.TileGrid(f, 0, y, 2, tw, th, 6, {
            { icon = I .. "INV_Misc_Gear_02",        key = "Server Info",  cmd = ".server info",   tip = "Version, uptime and players online (answer in chat)." },
            { icon = I .. "INV_Scroll_03",           key = "Message of the Day", cmd = ".server motd", tip = "Shows the message of the day." },
            { icon = I .. "INV_Crown_01",            key = "GMs Online",   cmd = ".gm ingame",     tip = "Lists the GMs who are in the game." },
            { icon = I .. "INV_Misc_Book_09",        key = "Save All",     cmd = ".saveall",       tip = "Saves every character that is online." },
            { icon = I .. "INV_Misc_Bomb_04",        key = "Bug Tickets",  cmd = ".ticket bug list", tip = "Open bug reports of the players." },
            { icon = I .. "INV_Misc_Note_06",        key = "Complaints",   cmd = ".ticket complaint list", tip = "Open complaints of the players." },
            { icon = I .. "INV_Misc_Note_02",        key = "Suggestions",  cmd = ".ticket suggestion list", tip = "Open suggestions of the players." },
            { icon = I .. "INV_Misc_PocketWatch_01", key = "Server Time",  cmd = ".time",          tip = "Shows the game time of the server." },
        }, C.teal)
        y = y - ih - 14

        local h2 = ns.Heading(f, "ANNOUNCEMENT", C.amber, LW)
        h2:SetPoint("TOPLEFT", 0, y)
        y = y - 22
        local msg = ns.Input(f, LW, 26, "Your message to the players")
        msg:SetPoint("TOPLEFT", 0, y)
        y = y - 32
        local function Need(cmd)
            return function(q)
                local m = msg:Value()
                if m == "" then if not q then ns.PrintT("Type the message first.") end; return nil end
                return cmd .. " " .. m
            end
        end
        ns.TileGrid(f, 0, y, 2, tw, th, 6, {
            { icon = I .. "Ability_Warrior_BattleShout", key = "Announce",  cmd = Need(".announce"),   tip = "Every player sees the message in the chat." },
            { icon = I .. "Spell_Holy_PrayerOfHealing",  key = "On Screen", cmd = Need(".notify"),     tip = "The message appears in the middle of every player's screen." },
            { icon = I .. "INV_Crown_01",                key = "To GMs",    cmd = Need(".gmannounce"), tip = "Only the GMs who are online see it in the chat." },
            { icon = I .. "INV_Crown_02",                key = "GMs on Screen", cmd = Need(".gmnotify"), tip = "Only the GMs who are online see it on screen." },
        }, C.amber)

        -- right column ---------------------------------------------------------------------------------
        local X, W = LW + 12, ns.PAGE_W - LW - 12
        y = 0
        local h4 = ns.Heading(f, "RESTART & SHUTDOWN", C.bad, W)
        h4:SetPoint("TOPLEFT", X, y)
        y = y - 22
        local dd = ns.Dropdown(f, W, 26, DELAYS, function() return ns.DB.delay end, function(v) ns.DB.delay = v end)
        dd:SetPoint("TOPLEFT", X, y)
        dd.tipTitle, dd.tipText = "Delay", "Players get a countdown during this time."
        y = y - 32
        local function Sec() for _, d in ipairs(DELAYS) do if d.value == ns.DB.delay then return d.sec end end return 300 end
        local hw = math.floor((W - 6) / 2)
        local rs = ns.Button(f, hw, 30, "Restart", "danger", I .. "Spell_Nature_TimeStop")
        rs:SetPoint("TOPLEFT", X, y)
        rs.tipTitle, rs.tipText = "Restart", "Restarts the server after the delay. You confirm it first."
        ns.MarkAsk(rs)
        rs.tipCmd = function() return ".server restart " .. Sec() end
        rs.onClick = function() ns.Run(".server restart " .. Sec(), { danger = true, text = T("Every player is disconnected when the countdown ends.") }) end
        local sd = ns.Button(f, hw, 30, "Shut Down", "danger", I .. "Spell_Shadow_DeathScream")
        sd:SetPoint("LEFT", rs, "RIGHT", 6, 0)
        sd.tipTitle, sd.tipText = "Shut Down", "Shuts the server down after the delay. You confirm it first."
        ns.MarkAsk(sd)
        sd.tipCmd = function() return ".server shutdown " .. Sec() end
        sd.onClick = function() ns.Run(".server shutdown " .. Sec(), { danger = true, text = T("The server stays off until someone starts it again.") }) end
        y = y - 36
        local cancel = ns.Button(f, W, 26, "Cancel Restart / Shutdown", "normal")
        cancel:SetPoint("TOPLEFT", X, y)
        cancel.tipTitle, cancel.tipText, cancel.tipCmd = "Cancel Restart / Shutdown", "Stops a countdown that is running.", ".server shutdown cancel"
        cancel.onClick = function() ns.Run(".server shutdown cancel") end
        y = y - 40

        local h3 = ns.Heading(f, "RELOAD", C.violet, W)
        h3:SetPoint("TOPLEFT", X, y)
        y = y - 22
        ns.TileGrid(f, X, y, 2, tw, th, 6, {
            { icon = I .. "INV_Misc_Gear_01",  key = "Reload Config",   cmd = ".reload config", tip = "Reads worldserver.conf again without a restart.", opts = { danger = true } },
            { icon = I .. "Spell_Arcane_TeleportStormWind", key = "Reload Locations", cmd = ".reload game_tele", tip = "Reads the teleport locations (game_tele) again." },
        }, C.violet)
    end,
})
