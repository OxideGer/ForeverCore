/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// Rotations a player wrote: a list of lines "spell, on whom, conditions", tried from top to bottom. The same text is what the panel
// sends, what the database stores and what players share, so any program can write one:
//
//   1;<class>;<tree>;<fill>;<line>;<line>...      class = ChrClasses id, tree = 1-3 or 0 for every tree,
//                                                fill = 1: the standard rotation acts when no line fits
//   line = <spell>@<on>[,<fact><op><number>]...   on = t (the target), s (yourself), h (whoever needs a heal)
//   op   = < (below)  > (at least)  = (is)
//
//   "1;9;1;1;172@t,tl<2;980@t,tl<2,th>20;1454@s,mp<30,hp>50"
//
// Without a condition on it, a heal waits for somebody below 90%, and a buff, form or damage over time is not cast again while it runs.
// The text is data and nothing in it is ever run.
#pragma once

#include "Features.h"

#include <vector>

namespace SelfBot
{

// `flag` facts are 0 or 1; `spell` facts take a spell id and only know "=".
enum class Fact : uint8_t
{
    Health, Mana, Rage, Energy, Combo, TargetHealth, FriendHealth, AuraLeft, BuffLeft, Stacks, FoesAtTarget, FoesAtMe, Distance,
    Moving, Boss, Grouped, InCombat, TargetCasts, TargetOnMe, Behind, HasPet,
    IHave, ILack, TargetHas, TargetLacks
};
enum class FactKind : uint8_t { Number, Flag, Spell };
struct FactInfo { std::string_view code; Fact fact; FactKind kind; };

inline constexpr std::array<FactInfo, 25> kFacts =
{{
    { "hp", Fact::Health, FactKind::Number },       // your health in percent
    { "mp", Fact::Mana, FactKind::Number },         // your mana in percent
    { "ra", Fact::Rage, FactKind::Number },
    { "en", Fact::Energy, FactKind::Number },
    { "cp", Fact::Combo, FactKind::Number },
    { "th", Fact::TargetHealth, FactKind::Number },
    { "fh", Fact::FriendHealth, FactKind::Number }, // health of whoever needs the heal most
    { "tl", Fact::AuraLeft, FactKind::Number },     // seconds this line's spell of yours still runs on the target, 0 = it is not there
    { "bl", Fact::BuffLeft, FactKind::Number },     // the same on yourself
    { "st", Fact::Stacks, FactKind::Number },       // stacks of this line's spell on the target
    { "ne", Fact::FoesAtTarget, FactKind::Number }, // fighting enemies within 8 yards of the target, itself included
    { "nc", Fact::FoesAtMe, FactKind::Number },     // fighting enemies within 8 yards of you
    { "ds", Fact::Distance, FactKind::Number },     // yards to the target
    { "mv", Fact::Moving, FactKind::Flag },
    { "bo", Fact::Boss, FactKind::Flag },
    { "gr", Fact::Grouped, FactKind::Flag },
    { "cb", Fact::InCombat, FactKind::Flag },
    { "ca", Fact::TargetCasts, FactKind::Flag },
    { "ag", Fact::TargetOnMe, FactKind::Flag },
    { "bh", Fact::Behind, FactKind::Flag },
    { "pe", Fact::HasPet, FactKind::Flag },
    { "bu", Fact::IHave, FactKind::Spell },
    { "nb", Fact::ILack, FactKind::Spell },
    { "td", Fact::TargetHas, FactKind::Spell },
    { "tn", Fact::TargetLacks, FactKind::Spell },
}};

inline constexpr size_t kMaxLines = 24, kMaxConditions = 4, kMaxRotationText = 1400;

struct Condition { Fact fact = Fact::Health; char op = '<'; uint32_t number = 0; };
enum class On : uint8_t { Target, Self, Friend };
struct Line { uint32_t spell = 0; On on = On::Target; std::vector<Condition> conditions; };

struct Rotation
{
    uint8_t cls = 0;
    uint8_t tree = 0;
    bool fill = true;
    std::vector<Line> lines;

    bool PlaysTree(int played) const { return !lines.empty() && (!tree || tree == played); }
};

inline bool ParseLine(std::string_view text, Line& out)
{
    out = {};
    size_t part = 0;
    while (true)
    {
        size_t const cut = text.find(',');
        std::string_view const word = text.substr(0, cut);
        if (part == 0)
        {
            size_t const at = word.find('@');
            if (at == std::string_view::npos || at + 2 != word.size() || !ParseNumber(word.substr(0, at), out.spell) || !out.spell || out.spell > 9999999) return false;
            char const on = word[at + 1];
            if (on != 't' && on != 's' && on != 'h') return false;
            out.on = on == 't' ? On::Target : on == 's' ? On::Self : On::Friend;
        }
        else
        {
            if (part > kMaxConditions || word.size() < 4) return false;
            FactInfo const* info = nullptr;
            for (FactInfo const& f : kFacts) if (f.code == word.substr(0, 2)) info = &f;
            Condition c;
            if (!info || !ParseNumber(word.substr(3), c.number)) return false;
            c.fact = info->fact;
            c.op = word[2];
            if (info->kind == FactKind::Number ? (c.op != '<' && c.op != '>') || c.number > 1000
                : c.op != '=' || (info->kind == FactKind::Flag ? c.number > 1 : !c.number || c.number > 9999999)) return false;
            out.conditions.push_back(c);
        }
        ++part;
        if (cut == std::string_view::npos) return true;
        text.remove_prefix(cut + 1);
    }
}

// 0 = read; otherwise what is wrong: -1 the head or the size, n = line n. `out` is only written when everything is right.
inline int ParseRotation(std::string_view text, Rotation& out)
{
    if (text.size() > kMaxRotationText) return -1;
    Rotation r;
    std::array<uint32_t, 4> head = {};
    for (uint32_t& v : head)
    {
        size_t const cut = text.find(';');
        if (cut == std::string_view::npos || !ParseNumber(text.substr(0, cut), v)) return -1;
        text.remove_prefix(cut + 1);
    }
    if (head[0] != 1 || !head[1] || head[1] > 13 || head[2] > 3 || head[3] > 1) return -1;
    r.cls = uint8_t(head[1]);
    r.tree = uint8_t(head[2]);
    r.fill = head[3] != 0;
    while (true)
    {
        size_t const cut = text.find(';');
        Line line;
        if (!ParseLine(text.substr(0, cut), line)) return int(r.lines.size()) + 1;
        r.lines.push_back(std::move(line));
        if (cut == std::string_view::npos) break;
        if (r.lines.size() == kMaxLines) return -1;
        text.remove_prefix(cut + 1);
    }
    out = std::move(r);
    return 0;
}

inline std::string RotationText(Rotation const& r)
{
    std::string out = "1;" + std::to_string(r.cls) + ";" + std::to_string(r.tree) + (r.fill ? ";1" : ";0");
    for (Line const& line : r.lines)
    {
        out += ";" + std::to_string(line.spell) + (line.on == On::Target ? "@t" : line.on == On::Self ? "@s" : "@h");
        for (Condition const& c : line.conditions)
        {
            out += ',';
            out += kFacts[size_t(c.fact)].code;
            out += c.op;
            out += std::to_string(c.number);
        }
    }
    return out;
}

// Do all conditions of the line hold? `value(fact, number)` gives the fact's number, for the spell facts whether it is so.
template <class F>
bool Holds(Line const& line, F&& value)
{
    for (Condition const& c : line.conditions)
    {
        int64_t const is = value(c.fact, c.number);
        if (kFacts[size_t(c.fact)].kind == FactKind::Spell ? !is : c.op == '<' ? is >= int64_t(c.number) : c.op == '>' ? is < int64_t(c.number)
            : is != int64_t(c.number)) return false;
    }
    return true;
}

// The panel sends a rotation in numbered pieces ("2/5"), because a message ends at 255 bytes.
struct Pieces
{
    std::string name, text;
    uint32_t next = 1, count = 0;

    // False when the piece does not follow the last one. Done() after the last piece.
    bool Add(std::string_view number, std::string_view of, std::string_view piece)
    {
        size_t const slash = number.find('/');
        uint32_t i = 0, n = 0;
        bool const good = slash != std::string_view::npos && ParseNumber(number.substr(0, slash), i) && ParseNumber(number.substr(slash + 1), n)
            && i >= 1 && i <= n && n <= 10 && !piece.empty();
        if (good && i == 1) *this = Pieces{ std::string(of), {}, 1, n };
        if (!good || i != next || n != count || of != name || text.size() + piece.size() > kMaxRotationText)
        {
            *this = {};
            return false;
        }
        text += piece;
        ++next;
        return true;
    }
    bool Done() const { return count && next == count + 1; }
};

} // namespace SelfBot
