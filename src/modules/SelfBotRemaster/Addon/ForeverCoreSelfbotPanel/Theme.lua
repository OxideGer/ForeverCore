-- ForeverCore Selfbot Panel — the look: colours, fonts, translated texts, rounded surfaces, symbols.

local ADDON, ns = ...
if not ns.forever then return end
local T = ns.T

---------------------------------------------------------------------------------------------------- colours
local function RGB(hex, a)
    return { tonumber(hex:sub(1, 2), 16) / 255, tonumber(hex:sub(3, 4), 16) / 255, tonumber(hex:sub(5, 6), 16) / 255, a or 1 }
end
-- One accent (jade) for "on" and "chosen"; amber and red only where something needs attention.
ns.HEX = { text = "e9ecf1", muted = "949dad", faint = "667081", accent = "4bcb9b", ok = "4bcb9b", warn = "eaa843", bad = "e5636a", info = "7db8f5" }
local C = {
    window = RGB("12151b"), rail = RGB("0d0f14"), card = RGB("1a1e26"), raised = RGB("252b36"), hover = RGB("2f3643"),
    line = RGB("2a303b"), track = RGB("3a4250"), well = RGB("0c0e12"), accentDim = RGB("1c3a31"), onAccent = RGB("08150f"), black = RGB("000000"),
}
for name, hex in pairs(ns.HEX) do C[name] = RGB(hex) end
ns.C = C
ns.LOGO = "Interface\\Icons\\INV_Misc_Head_ClockworkGnome_01"
function ns.Paint(name, text) return "|cff" .. ns.HEX[name] .. text .. "|r" end

---------------------------------------------------------------------------------------------------- fonts and translated texts
local FONTS = {
    ruRU = { "Fonts\\FRIZQT___CYR.TTF", "Fonts\\ARIALN.TTF" },
    koKR = { "Fonts\\2002.TTF", "Fonts\\K_Damage.TTF", "Fonts\\ARIALN.TTF" },
    zhCN = { "Fonts\\ARKai_T.ttf", "Fonts\\ARHei.ttf", "Fonts\\ARKai_C.ttf" },
    zhTW = { "Fonts\\bLEI00D.ttf", "Fonts\\bKAI00M.ttf", "Fonts\\bHEI00M.ttf" },
}
local texts = {}

local function ApplyFont(fs, size)
    local code = fs.lang or ns.lang
    local own = STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
    if FONTS[code] and not (GetLocale and GetLocale() == code) then
        for _, path in ipairs(FONTS[code]) do
            if fs:SetFont(path, size, "") ~= false then return end
        end
    end
    if fs:SetFont(own, size, "") == false then fs:SetFont("Fonts\\FRIZQT__.TTF", size, "") end
end

local function Refit(fs)
    local size = fs.size
    ApplyFont(fs, size)
    while fs.fit and size > 9 and fs:GetStringWidth() > fs.fit do
        size = size - 1
        ApplyFont(fs, size)
    end
end

-- key = English text, translated now and on every language change
function ns.SetLabel(fs, key, ...)
    fs.key, fs.args = key, select("#", ...) > 0 and { ... } or nil
    fs:SetText(key and (fs.args and T(key):format(unpack(fs.args)) or T(key)) or "")
    if fs.fit then Refit(fs) end
end

-- opts: width (wraps), fit (one line, shrinks to this width), lang (font of a fixed language), align, parentLayer
function ns.Text(parent, size, color, key, opts)
    opts = opts or {}
    local fs = parent:CreateFontString(nil, "OVERLAY")
    fs.size, fs.fit, fs.lang = size, opts.fit, opts.lang
    ApplyFont(fs, size)
    color = color or C.text
    fs:SetTextColor(color[1], color[2], color[3])
    fs:SetJustifyH(opts.align or "LEFT")
    if opts.fit then fs:SetWidth(opts.fit); fs:SetWordWrap(false)
    elseif opts.width then fs:SetWidth(opts.width); fs:SetJustifyV("TOP"); fs:SetSpacing(2) end
    texts[#texts + 1] = fs
    if key then ns.SetLabel(fs, key) end
    return fs
end

function ns.SetFitted(fs, text)
    fs:SetText(text)
    if fs.fit then Refit(fs) end
end

function ns.SetTextColor(fs, c) fs:SetTextColor(c[1], c[2], c[3]) end

function ns.SetLang(code, quiet)
    if not ns.LANG_BY_CODE[code] then return end
    ns.lang, ns.DB.lang = code, code
    for _, fs in ipairs(texts) do
        ApplyFont(fs, fs.size)
        if fs.key then ns.SetLabel(fs, fs.key, unpack(fs.args or {})) elseif fs.fit then Refit(fs) end
    end
    ns.Fire("LANG")
    ns.Fire("STATE")
    ns.Fire("SETTINGS")
    if not quiet then ns.PrintT("Language: %s", ns.LANG_BY_CODE[code].name) end
end

---------------------------------------------------------------------------------------------------- rounded surfaces
local ART = "Interface\\AddOns\\" .. ADDON .. "\\Art\\"
local EDGE = 24 / 64        -- the corner's share of round.tga and shadow.tga

-- Nine parts of one texture: the corners keep their size, the rest stretches. inset < 0 draws outside the frame.
local function Nine(frame, file, color, radius, inset, level)
    local set = { parts = {} }
    local function part(l, r, t, b)
        local tex = frame:CreateTexture(nil, "BACKGROUND", nil, level)
        tex:SetTexture(ART .. file)
        tex:SetTexCoord(l, r, t, b)
        if tex.SetSnapToPixelGrid then tex:SetSnapToPixelGrid(false); tex:SetTexelSnappingBias(0) end     -- no gaps between the parts
        set.parts[#set.parts + 1] = tex
        return tex
    end
    local a, z = EDGE, 1 - EDGE
    local tl, tr, bl, br = part(0, a, 0, a), part(z, 1, 0, a), part(0, a, z, 1), part(z, 1, z, 1)
    for _, corner in ipairs({ tl, tr, bl, br }) do corner:SetSize(radius, radius) end
    tl:SetPoint("TOPLEFT", inset, -inset)
    tr:SetPoint("TOPRIGHT", -inset, -inset)
    bl:SetPoint("BOTTOMLEFT", inset, inset)
    br:SetPoint("BOTTOMRIGHT", -inset, inset)
    local function between(tex, from, fromPoint, to, toPoint)
        tex:SetPoint("TOPLEFT", from, fromPoint)
        tex:SetPoint("BOTTOMRIGHT", to, toPoint)
    end
    between(part(a, z, 0, a), tl, "TOPRIGHT", tr, "BOTTOMLEFT")
    between(part(a, z, z, 1), bl, "TOPRIGHT", br, "BOTTOMLEFT")
    between(part(0, a, a, z), tl, "BOTTOMLEFT", bl, "TOPRIGHT")
    between(part(z, 1, a, z), tr, "BOTTOMLEFT", br, "TOPRIGHT")
    between(part(a, z, a, z), tl, "BOTTOMRIGHT", br, "TOPLEFT")
    function set:SetColor(c, alpha)
        for _, tex in ipairs(self.parts) do tex:SetVertexColor(c[1], c[2], c[3], alpha or c[4] or 1) end
    end
    set:SetColor(color)
    return set
end

-- frame.fill, and frame.edge when a line colour is given
function ns.Surface(frame, fill, line, radius)
    radius = radius or 7
    if line then
        frame.edge = Nine(frame, "round", line, radius, 0, 0)
        frame.fill = Nine(frame, "round", fill, radius - 1, 1, 1)
    else
        frame.fill = Nine(frame, "round", fill, radius, 0, 1)
    end
    return frame
end

-- one picture as a whole (disc, pill)
function ns.Shape(parent, file, w, h, layer)
    local tex = parent:CreateTexture(nil, layer or "ARTWORK")
    tex:SetTexture(ART .. file)
    tex:SetTexCoord(0, 1, 0, 1)
    tex:SetSize(w, h)
    return tex
end

function ns.Shadow(frame) return Nine(frame, "shadow", { 0, 0, 0, 0.75 }, 26, -18, -8) end

function ns.Card(parent, w, h)
    local card = CreateFrame("Frame", nil, parent)
    card:SetSize(w, h)
    return ns.Surface(card, C.card, C.line)
end

function ns.Line(parent, color)
    local tex = parent:CreateTexture(nil, "ARTWORK")
    color = color or C.line
    tex:SetColorTexture(color[1], color[2], color[3], 1)
    tex:SetHeight(1)
    return tex
end

---------------------------------------------------------------------------------------------------- symbols and spell icons
local GLYPH = {}
for i, name in ipairs({ "overview", "abilities", "profiles", "group", "key", "settings", "power", "close",
                        "lock", "unlock", "refresh", "search", "delete", "chat", "cup", "bolt",
                        "rotation", "plus", "up", "down", "edit", "share" }) do GLYPH[name] = i - 1 end

function ns.SetGlyph(tex, name)
    local col, row = GLYPH[name] % 4, math.floor(GLYPH[name] / 4)
    tex:SetTexCoord(col / 4, (col + 1) / 4, row / 8, (row + 1) / 8)
end

function ns.Glyph(parent, name, size, color)
    local tex = parent:CreateTexture(nil, "ARTWORK")
    tex:SetTexture(ART .. "icons")
    ns.SetGlyph(tex, name)
    tex:SetSize(size, size)
    color = color or C.muted
    tex:SetVertexColor(color[1], color[2], color[3])
    return tex
end

function ns.SetIcon(tex, path)
    if tex:SetTexture(path) == false then tex:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark") end
    tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
end

function ns.Icon(parent, path, size)
    local back = parent:CreateTexture(nil, "BORDER")
    back:SetColorTexture(0, 0, 0, 1)
    back:SetSize(size + 2, size + 2)
    local tex = parent:CreateTexture(nil, "ARTWORK")
    tex:SetSize(size, size)
    tex:SetPoint("CENTER", back)
    ns.SetIcon(tex, path)
    tex.back = back
    return tex
end
