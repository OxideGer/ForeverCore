-- ForeverCore Selfbot Panel — page "My Rotation": the library on the left, the lines of the open rotation on the right.

local _, ns = ...
if not ns.forever then return end
local T, C, R = ns.T, ns.C, ns.Rotations

local LIST_W, ROW_H = 196, 46

local function Deep(line)
    local copy = { spell = line.spell, on = line.on, conds = {} }
    for i, c in ipairs(line.conds) do copy.conds[i] = { code = c.code, op = c.op, n = c.n } end
    return copy
end

---------------------------------------------------------------------------------------------------- the window for one line
local edit
local function PickSpell(accept)
    ns.Pick({ title = T("Choose a spell"), items = R.SpellBook(), number = true, accept = accept })
end

local function PickFact(accept)
    local items = {}
    for i, f in ipairs(R.FACTS) do items[i] = { key = f.code, label = T(f.label), tip = f.tip and T(f.tip) } end
    ns.Pick({ title = T("Choose a condition"), items = items, accept = accept })
end

local function BuildEdit()
    edit = ns.DialogWindow("TortoiseForeverSelfbotPanelLine", 520, 424, 100)
    edit.icon = ns.Icon(edit, ns.LOGO, 36)
    edit.icon.back:SetPoint("TOPLEFT", 22, -54)
    edit.spell = ns.Text(edit, 14, C.text, nil, { fit = 290 })
    edit.spell:SetPoint("TOPLEFT", 72, -56)
    edit.id = ns.Text(edit, 11, C.faint, nil, { fit = 290 })
    edit.id:SetPoint("TOPLEFT", 72, -76)
    local change = ns.Button(edit, 120, 30, "Change", function()
        PickSpell(function(id) edit.line.spell = id; edit.Paint() end)
    end, { tip = { "Change", "Pick another spell from your spell book, or type its ID." } })
    change:SetPoint("TOPRIGHT", -22, -58)

    ns.Text(edit, 12, C.muted, "Cast on", { fit = 110 }):SetPoint("TOPLEFT", 22, -116)
    edit.on = ns.Segments(edit, 360, 34, R.ON, function(key) edit.line.on = key; edit.Paint() end)
    edit.on:SetPoint("TOPRIGHT", -22, -106)

    ns.Text(edit, 12, C.muted, "Only when all of this is true", { fit = 470 }):SetPoint("TOPLEFT", 22, -156)
    edit.rows = {}
    for i = 1, R.MAX_CONDITIONS do
        local r = CreateFrame("Frame", nil, edit)
        r:SetSize(476, 34)
        r:SetPoint("TOPLEFT", 22, -176 - (i - 1) * 40)
        r.fact = ns.Button(r, 206, 32, nil, function()
            PickFact(function(code)
                local f = R.FACT[code]
                local function Set(n) edit.line.conds[i] = { code = code, op = f.kind == "number" and (f.op or "<") or "=", n = n }; edit.Paint() end
                if f.kind == "spell" then PickSpell(Set) else Set(f.start or 1) end
            end)
        end)
        r.fact:SetPoint("LEFT")
        r.op = ns.Button(r, 96, 32, nil, function()
            local c = edit.line.conds[i]
            c.op = c.op == "<" and ">" or "<"
            edit.Paint()
        end, { tip = { "Comparison", "Click to switch between below and at least." } })
        r.op:SetPoint("LEFT", 212, 0)
        r.number = ns.Field(r, 72, 32, "0")
        r.number:SetMaxLetters(4)
        r.number.box:SetPoint("LEFT", 314, 0)
        r.number.onText = function(text)
            local c, n = edit.line and edit.line.conds[i], tonumber(text:match("^%d+$") or "")
            if c and R.FACT[c.code].kind == "number" and n then c.n = math.min(1000, n) end
        end
        r.unit = ns.Text(r, 12, C.muted, nil, { fit = 40 })
        r.unit:SetPoint("LEFT", 394, 0)
        r.choice = ns.Button(r, 224, 32, nil, function()
            local c = edit.line.conds[i]
            if R.FACT[c.code].kind == "flag" then c.n = 1 - c.n; edit.Paint()
            else PickSpell(function(id) c.n = id; edit.Paint() end) end
        end)
        r.choice:SetPoint("LEFT", 212, 0)
        r.del = ns.IconButton(r, "delete", 28, function() table.remove(edit.line.conds, i); edit.Paint() end, { "Remove", "Removes this condition." })
        r.del:SetPoint("RIGHT")
        edit.rows[i] = r
    end
    edit.hint = ns.Text(edit, 11, C.faint, nil, { width = 476 })
    edit.hint:SetPoint("TOPLEFT", 22, -340)

    edit.ok = ns.Button(edit, 130, 32, "Done", function()
        local accept, line = edit.accept, edit.line
        edit:Hide()
        accept(line)
    end, { kind = "primary" })
    edit.ok:SetPoint("BOTTOMRIGHT", -22, 18)
    local no = ns.Button(edit, 110, 32, "Cancel", function() edit:Hide() end)
    no:SetPoint("RIGHT", edit.ok, "LEFT", -8, 0)

    function edit.Paint()
        local line = edit.line
        local name, icon = R.SpellInfo(line.spell)
        ns.SetFitted(edit.spell, name)
        ns.SetFitted(edit.id, T("Spell ID %d, always your highest rank"):format(line.spell))
        ns.SetIcon(edit.icon, icon)
        edit.on:SetValue(line.on)
        local tip
        for i, r in ipairs(edit.rows) do
            local c = line.conds[i]
            local fact = c and R.FACT[c.code]
            local number = fact ~= nil and fact.kind == "number"
            r:SetShown(i <= #line.conds + 1)
            r.del:SetShown(c ~= nil)
            r.op:SetShown(number)
            r.number.box:SetShown(number)
            r.unit:SetShown(number)
            r.choice:SetShown(fact ~= nil and not number)
            ns.SetLabel(r.fact.label, fact and fact.label or "Add a condition")
            if number then
                ns.SetLabel(r.op.label, c.op == "<" and "below" or "at least")
                if r.number:GetText() ~= tostring(c.n) then r.number:SetText(tostring(c.n)) end
                ns.SetFitted(r.unit, fact.unit)
            elseif fact and fact.kind == "flag" then ns.SetLabel(r.choice.label, c.n == 1 and "yes" or "no")
            elseif fact then r.choice.label.key = nil; ns.SetFitted(r.choice.label, (R.SpellInfo(c.n))) end
            if fact and fact.tip then tip = fact.tip end
        end
        edit.hint:SetText(T(tip or (line.on == "h" and "Without a condition on health, a heal waits until somebody is below 90 %."
            or line.on == "s" and "Without a condition, a buff or form is only cast when it is not up."
            or "Without a condition, a damage over time is only cast again when it has run out.")))
    end
end

local function EditLine(line, title, accept)
    if not edit then BuildEdit() end
    edit.line, edit.accept = Deep(line), accept
    ns.SetFitted(edit.title, T(title))
    edit:SetScale(ns.DB.scale)
    edit:Show()
    edit.Paint()
end

---------------------------------------------------------------------------------------------------- sharing windows
local share
local function Share(item)
    if not share then
        share = ns.DialogWindow("TortoiseForeverSelfbotPanelShare", 480, 200)
        ns.Text(share, 12, C.muted, "Copy this text with Ctrl+C and post it, for example on Discord. Whoever pastes it under Import gets this rotation.", { width = 436 }):SetPoint("TOPLEFT", 22, -52)
        share.field = ns.Field(share, 436, 34)
        share.field:SetMaxLetters(0)
        share.field.box:SetPoint("TOPLEFT", 22, -98)
        share.field.onText = function(text) if text ~= share.text then share.field:SetText(share.text); share.field:HighlightText() end end
        share.field:HookScript("OnEditFocusGained", function(self) self:HighlightText() end)
        local close = ns.Button(share, 110, 32, "Close", function() share:Hide() end)
        close:SetPoint("BOTTOMRIGHT", -22, 18)
    end
    share.text = R.Export(item.name, item.text)
    ns.SetFitted(share.title, T("Share %s"):format(item.name))
    share:SetScale(ns.DB.scale)
    share:Show()
    share.field:SetText(share.text)
    share.field:SetFocus()
    share.field:HighlightText()
end

local import
local function Import(accept)
    if not import then
        import = ns.DialogWindow("TortoiseForeverSelfbotPanelImport", 520, 440)
        ns.SetLabel(import.title, "Import a rotation")
        import.field = ns.Field(import, 476, 34, "Paste the shared text here (Ctrl+V)")
        import.field:SetMaxLetters(0)
        import.field.box:SetPoint("TOPLEFT", 22, -54)
        import.info = ns.Text(import, 12, C.muted, nil, { width = 476 })
        import.info:SetPoint("TOPLEFT", 22, -102)
        import.scroll = ns.Scroll(import, 476, 226)
        import.scroll:SetPoint("TOPLEFT", 22, -146)
        import.lines = ns.Text(import.scroll.child, 12, C.text, nil, { width = 452 })
        import.lines:SetPoint("TOPLEFT")
        import.ok = ns.Button(import, 130, 32, "Import", function()
            local item = R.Add(import.name, import.text)
            import:Hide()
            if item then import.accept(item) end
        end, { kind = "primary" })
        import.ok:SetPoint("BOTTOMRIGHT", -22, 18)
        local no = ns.Button(import, 110, 32, "Cancel", function() import:Hide() end)
        no:SetPoint("RIGHT", import.ok, "LEFT", -8, 0)
        -- Every line is shown before anything is kept.
        import.field.onText = function(shared)
            local name, text, rot = R.Import(shared)
            local wrong = not name and text or rot.cls ~= R.Class() and "This rotation was made for another class." or nil
            import.name, import.text = name, text
            import.ok:SetOff(wrong ~= nil)
            local out = {}
            if not wrong then
                for i, line in ipairs(rot.lines) do out[i] = i .. ".  " .. (R.SpellInfo(line.spell)) .. "\n" .. ns.Paint("muted", R.LineText(line)) end
                import.info:SetText(ns.Paint("text", name) .. "  ·  " .. (rot.tree == 0 and T("All talent trees") or T(R.TreeNames()[rot.tree])) .. "  ·  "
                    .. T("%d lines"):format(#rot.lines))
            elseif shared == "" then import.info:SetText(T("You see every line here before it is added to your rotations."))
            else import.info:SetText(ns.Paint("bad", T(wrong))) end
            import.lines:SetText(table.concat(out, "\n"))
            import.scroll:SetContent(#out > 0 and import.lines:GetStringHeight() or 0)
            import.scroll:Top()
        end
    end
    import.accept = accept
    import:SetScale(ns.DB.scale)
    import:Show()
    import.field:SetText("")
    import.field.onText("")
    import.field:SetFocus()
end
ns.ImportRotation = Import

---------------------------------------------------------------------------------------------------- the page
ns.AddPage({
    key = "rotation", glyph = "rotation", label = "My Rotation", tip = "Write your own priority list, play it and share it.",
    onShow = function() R.Query() end,
    build = function(f)
        local W, H = ns.PAGE_W, ns.PAGE_H
        local open, rot                             -- the library entry on the right, and what its text says
        local Paint

        -- A ready-made one stays as it is: the first change goes into a copy in the library.
        local function Own(name)
            if not open.ready then return true end
            local copy = R.Add(name or open.name, open.text)
            if not copy then return false end
            open, ns.DB.openRotation = copy, copy.name
            return true
        end
        local function Keep()
            local text = R.Write(rot)
            if Own() then open.text = text else rot = R.Parse(open.text) end
            ns.Fire("ROTATIONS")
        end
        local function Open(item) open, rot = item, item and R.Parse(item.text) or nil; ns.DB.openRotation = item and item.name; Paint() end

        -- the library ------------------------------------------------------------------------------
        local left = ns.Card(f, LIST_W, H - 8)
        left:SetPoint("TOPLEFT")
        ns.Text(left, 13, C.text, "Your rotations", { fit = LIST_W - 28 }):SetPoint("TOPLEFT", 14, -14)
        local list = ns.Scroll(left, LIST_W - 16, H - 144)
        list:SetPoint("TOPLEFT", 8, -42)
        local none = ns.Text(list.child, 11, C.muted, "None yet. Play a ready-made one from below, start a new one or import one.", { width = LIST_W - 44 })
        none:SetPoint("TOPLEFT", 6, -4)
        local head = ns.Text(list.child, 13, C.text, "Ready-made", { fit = LIST_W - 44 })
        local new = ns.Button(left, LIST_W - 20, 32, "New", function()
            local tree = ns.build and tonumber(ns.build.tree) or 0
            local item = R.Add("rotation", R.Write({ cls = R.Class(), tree = tree <= 3 and tree or 0, fill = true, lines = {} }))
            if item then Open(item) end
        end, { glyph = "plus", tip = { "New", "Starts an empty rotation for your talent tree." } })
        new:SetPoint("BOTTOMLEFT", 10, 48)
        local import_ = ns.Button(left, LIST_W - 20, 32, "Import", function() Import(Open) end,
            { glyph = "profiles", tip = { "Import", "Adds a rotation that somebody shared as a text." } })
        import_:SetPoint("BOTTOMLEFT", 10, 10)
        local entries = {}
        local function Entry(i)
            local b = CreateFrame("Button", nil, list.child)
            b:SetSize(LIST_W - 30, 40)
            ns.Surface(b, C.raised, nil, 6)
            b.name = ns.Text(b, 12, C.text, nil, { fit = LIST_W - 50 })
            b.name:SetPoint("TOPLEFT", 10, -6)
            b.sub = ns.Text(b, 10, C.muted, nil, { fit = LIST_W - 50 })
            b.sub:SetPoint("TOPLEFT", 10, -23)
            function b:Look() self.fill:SetColor(self.chosen and C.accentDim or C.raised, (self.chosen or self.over) and 1 or 0.3) end
            entries[i] = ns.Clickable(b, function(self) Open(self.item) end, function(self)
                return self.item.name, self.item.ready and T("Ready to play. Your first change makes a copy, this one stays as it is.") or nil
            end)
            return b
        end

        -- the open rotation ------------------------------------------------------------------------
        local x, w = LIST_W + 12, W - LIST_W - 12
        local side = CreateFrame("Frame", nil, f)
        side:SetPoint("TOPLEFT", x, 0)
        side:SetSize(w, H - 8)
        local name = ns.Field(side, 190, 34, "a-z, 0-9, _ and -, up to 24")
        name:SetMaxLetters(24)
        name.box:SetPoint("TOPLEFT")
        local function Rename()
            local to = ns.ValidProfileName(name:GetText())
            if open and open.ready and to and to ~= open.name then
                Own(to)
                rot = R.Parse(open.text)
                ns.Fire("ROTATIONS")
            elseif open and to and to ~= open.name then
                open.name = "?"                     -- not in its own way
                open.name = R.FreeName(to)
                ns.DB.openRotation = open.name
                ns.Fire("ROTATIONS")
            elseif open then name:SetText(open.name) end
        end
        name.onEnter = Rename
        name:HookScript("OnEditFocusLost", Rename)
        local trees = { { key = 0, label = "All", tip = "Plays with every talent tree." } }
        for i, tree in ipairs(R.TreeNames()) do trees[i + 1] = { key = i, label = tree, tip = "Plays only while the self bot plays this talent tree." } end
        local tree = ns.Segments(side, w - 198, 34, trees, function(key) rot.tree = key; Keep() end)
        tree:SetPoint("TOPRIGHT")

        local scroll = ns.Scroll(side, w, H - 8 - 44 - 92)
        scroll:SetPoint("TOPLEFT", 0, -44)
        local rows = {}
        local function Move(i, by)
            local to = i + by
            if rot.lines[to] then rot.lines[i], rot.lines[to] = rot.lines[to], rot.lines[i]; Keep() end
        end
        local function Row(i)
            local r = CreateFrame("Button", nil, scroll.child)
            r:SetSize(w - 12, ROW_H - 4)
            r:SetPoint("TOPLEFT", 0, -(i - 1) * ROW_H)
            ns.Surface(r, C.card, C.line, 6)
            r.at = ns.Text(r, 11, C.faint, nil, { fit = 18, align = "CENTER" })
            r.at:SetPoint("LEFT", 6, 0)
            r.icon = ns.Icon(r, ns.LOGO, 26)
            r.icon.back:SetPoint("LEFT", 28, 0)
            r.title = ns.Text(r, 13, C.text, nil, { fit = w - 170 })
            r.title:SetPoint("TOPLEFT", 66, -6)
            r.sub = ns.Text(r, 10, C.muted, nil, { fit = w - 164 })
            r.sub:SetPoint("TOPLEFT", 66, -23)
            function r:Look() self.fill:SetColor(self.over and C.raised or C.card) end
            ns.Clickable(r, function() EditLine(rot.lines[i], "Edit line", function(line) rot.lines[i] = line; Keep() end) end,
                function(self) return self.full, self.text .. "\n" .. ns.Paint("faint", T("Click to edit.")) end)
            local del = ns.IconButton(r, "delete", 26, function() table.remove(rot.lines, i); Keep() end, { "Remove", "Removes this line." })
            del:SetPoint("RIGHT", -6, 0)
            r.later = ns.IconButton(r, "down", 26, function() Move(i, 1) end, { "Down", "Tried later." })
            r.later:SetPoint("RIGHT", del, "LEFT", -1, 0)
            r.earlier = ns.IconButton(r, "up", 26, function() Move(i, -1) end, { "Up", "Tried earlier." })
            r.earlier:SetPoint("RIGHT", r.later, "LEFT", -1, 0)
            rows[i] = r
            return r
        end
        local add = ns.Button(scroll.child, w - 12, 36, "Add a spell", function()
            PickSpell(function(id)
                local line = { spell = id, on = R.Helpful(id) and "s" or "t", conds = {} }
                EditLine(line, "New line", function(done) rot.lines[#rot.lines + 1] = done; Keep() end)
            end)
        end, { glyph = "plus" })

        local fill = ns.SwitchCard(side, w, "Fill the gaps", { h = 44, text = "When no line fits, the standard rotation picks the spell.",
            tip = { "Fill the gaps", "On: when no line fits, the standard rotation picks the spell, buffs and heals included. Off: only your lines are cast in a fight." },
            onClick = function() rot.fill = not rot.fill; Keep() end })
        fill:SetPoint("BOTTOMLEFT", 0, 42)
        local play = ns.Button(side, 196, 34, "Play this rotation", function()
            if R.IsActive(open) and not select(2, R.IsActive(open)) then R.Clear() else R.Send(open) end
        end, { kind = "primary", glyph = "bolt", tip = { "Play this rotation", "Sends it to the server. The self bot plays it in every fight, until you stop it; it is kept for this character." } })
        play:SetPoint("BOTTOMLEFT")
        local send = ns.Button(side, 130, 34, "Share", function() Share(open) end, { glyph = "share", tip = { "Share", "Shows the rotation as a text to copy." } })
        send:SetPoint("LEFT", play, "RIGHT", 8, 0)
        local drop = ns.IconButton(side, "delete", 34, function()
            local item = open
            ns.Confirm({ title = T("Delete rotation?"), text = T("The rotation %s is removed from your library."):format(item.name), danger = true, okKey = "Delete",
                accept = function() R.Remove(item) end })
        end, { "Delete", "Removes the rotation from your library. If it is playing, the server keeps it until you stop it." })
        drop:SetPoint("BOTTOMRIGHT")

        -- nothing open: what this is ---------------------------------------------------------------
        local intro = ns.Card(f, w, H - 8)
        intro:SetPoint("TOPLEFT", x, 0)
        local mark = ns.Glyph(intro, "rotation", 44, C.accent)
        mark:SetPoint("TOP", 0, -70)
        ns.Text(intro, 16, C.text, "Your own rotation", { fit = w - 60, align = "CENTER" }):SetPoint("TOP", 0, -130)
        ns.Text(intro, 12, C.muted, "A rotation is a list of spells with conditions. The self bot goes through it from top to bottom and casts the first one that fits. Your switches still apply, and the server checks every cast.",
            { width = w - 120, align = "CENTER" }):SetPoint("TOP", 0, -162)
        local stop = ns.Button(intro, 260, 34, "Play the standard rotation", function() R.Clear() end)
        stop:SetPoint("TOP", 0, -270)
        local playing = ns.Text(intro, 12, C.accent, nil, { width = w - 120, align = "CENTER" })
        playing:SetPoint("TOP", 0, -240)

        function Paint()
            local items = R.List()
            local still = false
            local own = #items
            for _, item in ipairs(R.Ready()) do items[#items + 1] = item end
            for _, item in ipairs(items) do still = still or item == open end
            if not still then
                open = R.Find(ns.DB.openRotation or "") or R.FindReady(ns.DB.openRotation or "") or (own > 0 and items[1] or nil)
                rot = open and R.Parse(open.text) or nil
            end
            none:SetShown(own == 0)
            local y = own == 0 and none:GetStringHeight() + 14 or 0
            for i, item in ipairs(items) do
                if i == own + 1 then
                    head:SetPoint("TOPLEFT", 6, -y - 8)
                    y = y + 32
                end
                local b = entries[i] or Entry(i)
                b:SetPoint("TOPLEFT", 0, -y)
                y = y + 43
                local active, changed = R.IsActive(item)
                local r = R.Parse(item.text)
                b.item, b.chosen = item, item == open
                ns.SetFitted(b.name, item.name)
                ns.SetFitted(b.sub, (active and ns.Paint(changed and "warn" or "accent", T(changed and "Changed" or "Plays now")) .. "  ·  " or "")
                    .. (r.tree == 0 and T("All") or T(R.TreeNames()[r.tree])) .. "  ·  " .. #r.lines)
                b:Show()
                b:Look()
            end
            for i = #items + 1, #entries do entries[i]:Hide() end
            head:SetShown(#items > own)
            list:SetContent(y)
            local other = R.active and not R.Find(R.active.name) and not R.FindReady(R.active.name)
            playing:SetText(other and T("The server plays your rotation %s, which is not in this library."):format(R.active.name) or "")
            stop:SetShown(other and true or false)
            side:SetShown(open ~= nil)
            intro:SetShown(open == nil)
            if not open then return end
            drop:SetShown(not open.ready)

            if name:GetText() ~= open.name and not (name.HasFocus and name:HasFocus()) then name:SetText(open.name) end
            tree:SetValue(rot.tree)
            for i, line in ipairs(rot.lines) do
                local r = rows[i] or Row(i)
                local label, icon = R.SpellInfo(line.spell)
                r.full, r.text = label, R.LineText(line)
                ns.SetFitted(r.at, tostring(i))
                ns.SetIcon(r.icon, icon)
                ns.SetFitted(r.title, label)
                ns.SetFitted(r.sub, r.text)
                r.earlier:SetOff(i == 1)
                r.later:SetOff(i == #rot.lines)
                r:Show()
            end
            for i = #rot.lines + 1, #rows do rows[i]:Hide() end
            add:ClearAllPoints()
            add:SetPoint("TOPLEFT", 0, -#rot.lines * ROW_H)
            add:SetShown(#rot.lines < R.MAX_LINES)
            scroll:SetContent(#rot.lines * ROW_H + (#rot.lines < R.MAX_LINES and 40 or 0))
            fill.switch:SetOn(rot.fill)
            local active, changed = R.IsActive(open)
            play:SetKind(active and not changed and "danger" or "primary")
            ns.SetLabel(play.label, R.sending and "Sending ..." or not active and "Play this rotation" or changed and "Send the changes" or "Stop playing it")
            play:SetOff(R.sending ~= nil or #rot.lines == 0)
            send:SetOff(#rot.lines == 0)
        end
        ns.On("ROTATIONS", Paint)
        ns.On("LANG", Paint)
        Paint()
    end,
})
