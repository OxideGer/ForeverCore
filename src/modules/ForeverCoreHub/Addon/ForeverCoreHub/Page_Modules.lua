-- ForeverCore Hub — tab "Modules": which modules this server has.

local _, ns = ...
if not ns.forever then return end
local T, C = ns.T, ns.C

ns.AddPage({
    key = "modules", glyph = "overview", label = "Modules", tip = "The modules of this server. Every module has its own tab.",
    build = function(f)
        local W = ns.PAGE_W
        local rows = {}
        for i, def in ipairs(ns.modules) do
            local b = CreateFrame("Button", nil, f)
            b:SetSize(W, 64)
            b:SetPoint("TOPLEFT", 0, -(i - 1) * 72)
            ns.Surface(b, C.card, C.line)
            b.icon = ns.Icon(b, def.icon, 36)
            b.icon.back:SetPoint("LEFT", 13, 0)
            local title = ns.Text(b, 14, C.text, nil, { fit = 330 })
            title:SetText(def.title)
            title:SetPoint("TOPLEFT", 64, -14)
            ns.Text(b, 12, C.muted, def.label, { fit = 380 }):SetPoint("TOPLEFT", 64, -35)
            b.state = ns.Text(b, 12, C.muted, nil, { fit = 170, align = "RIGHT" })
            b.state:SetPoint("RIGHT", -16, 0)
            function b:Look()
                self.fill:SetColor(self.over and C.raised or C.card)
                self.icon:SetDesaturated(def.here ~= true)
                ns.SetLabel(self.state, def.here and "On this server" or def.here == false and "Not on this server" or "Asking the server ...")
                ns.SetTextColor(self.state, def.here and C.ok or C.muted)
            end
            rows[i] = ns.Clickable(b, function() ns.ShowPage(def.page or def.key) end)
        end
        local more = ns.Text(f, 12, C.muted, nil, { width = W })
        more:SetPoint("TOPLEFT", 2, -#rows * 72 - 6)
        local function Paint()
            for _, b in ipairs(rows) do b:Look() end
            if #ns.unknown > 0 then ns.SetLabel(more, "This server has modules that need a newer version of the add-on: %s", table.concat(ns.unknown, ", "))
            else ns.SetLabel(more, "More modules are added step by step.") end
        end
        ns.On("MODULES", Paint)
        Paint()
    end,
})
