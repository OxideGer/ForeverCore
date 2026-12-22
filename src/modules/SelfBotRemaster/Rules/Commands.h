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

// SelfBot Remaster: what the words of a request ask for, and the texts sent back. The add-on channel, `.bot self` and `.selfbot`
// all go through Read(), so a switch means the same wherever it is pressed.
#pragma once

#include "Features.h"
#include "Rotation.h"

#include <vector>

namespace SelfBot {

enum class Ask : uint8_t
{
    NotOurs,        // not a word of this module (the caller may hand it on)
    State,          // settings changed or asked for: answer with the state
    Start, Stop, Pull, Group, Build, Help,
    ProfileList, ProfileSave, ProfileLoad, ProfileDelete,
    RotationShow, RotationClear, RotationPut,       // put: `text` is the name; the words hold the piece
    Error           // `text` is the error code
};

struct Reading { Ask ask = Ask::NotOurs; std::string text; };

inline std::vector<std::string> Words(std::string_view line)
{
    std::vector<std::string> out;
    std::string word;
    for (char c : line)
    {
        if (c == ' ' || c == '\t')
        {
            if (!word.empty()) out.push_back(std::move(word));
            word.clear();
        }
        else
            word += (c >= 'A' && c <= 'Z') ? char(c - 'A' + 'a') : c;
    }
    if (!word.empty()) out.push_back(std::move(word));
    return out;
}

// Reads the words and applies a change of settings to `s`. A refused word leaves `s` as it was.
inline Reading Read(std::vector<std::string> const& w, uint8_t cls, Settings& s)
{
    auto const arg = [&](size_t i) -> std::string_view { return i < w.size() ? std::string_view(w[i]) : std::string_view(); };
    auto const bad = [](char const* code) { return Reading{ Ask::Error, code }; };
    std::string_view const verb = arg(0);

    if (verb.empty() || verb == "status")
        return { arg(1) == "raid" || arg(1) == "group" ? Ask::Group : Ask::State, {} };
    if (verb == "on")    return { Ask::Start, {} };
    if (verb == "off")   return { Ask::Stop, {} };
    if (verb == "help")  return { Ask::Help, {} };
    if (verb == "build") return { Ask::Build, {} };
    if (verb == "set")
    {
        uint32_t mask = 0;
        if (!ParseNumber(arg(1), mask)) return bad("bad-value");
        // A single press may not start a fight: Pull goes through its own switch.
        s.SetFeatures(mask & ~uint32_t(Pull));
        return { Ask::State, {} };
    }
    if (verb == "mode")
    {
        int const i = IndexOf(kModeNames, arg(1));
        if (i < 0) return bad("bad-value");
        s.SetMode(Mode(i));
        return { Ask::State, {} };
    }
    if (verb == "preset")
    {
        if (arg(1) == "solo") s.SetMode(Mode::Auto);
        else if (arg(1) == "dungeon") s.SetMode(Mode::Combat);
        else if (arg(1) == "raid") s.SetMode(Mode::Raid);
        else return bad("bad-value");
        return { Ask::State, {} };
    }
    if (verb == "role")
    {
        int const i = IndexOf(kRoleNames, arg(1));
        if (i < 0) return bad("bad-value");
        if (!RoleAllowed(cls, RoleChoice(i))) return bad("role-unavailable");
        s.role = RoleChoice(i);
        return { Ask::State, {} };
    }
    if (verb == "steer")
    {
        int const i = IndexOf(kSteerNames, arg(1));
        if (i < 0) return bad("bad-value");
        s.steer = Steer(i);
        return { Ask::State, {} };
    }
    if (verb == "style")
    {
        int const i = IndexOf(kStyleNames, arg(1));
        if (i < 0) return bad("bad-value");
        s.style = Style(i);
        return { Ask::State, {} };
    }
    if (verb == "profile")
    {
        if (arg(1).empty() || arg(1) == "list") return { Ask::ProfileList, {} };
        Ask const ask = arg(1) == "save" ? Ask::ProfileSave : arg(1) == "load" ? Ask::ProfileLoad : arg(1) == "delete" ? Ask::ProfileDelete : Ask::Error;
        if (ask == Ask::Error) return bad("bad-value");
        if (!ValidProfileName(arg(2))) return bad("profile-name");
        return { ask, std::string(arg(2)) };
    }

    if (verb == "rotation")
    {
        if (arg(1).empty() || arg(1) == "show") return { Ask::RotationShow, {} };
        if (arg(1) == "clear") return { Ask::RotationClear, {} };
        // rotation put <n>/<count> <name> <piece>
        if (arg(1) != "put" || arg(4).empty()) return bad("bad-value");
        if (!ValidProfileName(arg(3))) return bad("profile-name");
        return { Ask::RotationPut, std::string(arg(3)) };
    }

    bool const on = arg(1) == "on", off = arg(1) == "off";
    if (verb == "plan")
    {
        if (!on && !off) return bad("bad-value");
        s.plan = on;
        return { Ask::State, {} };
    }
    if (uint32_t const bit = FeatureBit(verb))
    {
        if (!on && !off) return bad("bad-value");
        if (bit == Pull) return { on ? Ask::Pull : Ask::State, {} };
        s.SetFeatures(on ? s.features | bit : s.features & ~bit);
        return { Ask::State, {} };
    }
    return {};
}

struct Status
{
    bool attached = false;
    std::string_view goal = "idle";     // what the session is doing, one word
    int tree = 0;                       // talent tree played, 0 = unknown
    int own = 0;                        // the player's own rotation: 0 none, 1 plays, 2 is for another tree
};

// The state body. `features` stays last: the old TortoiseForever panel looks for it at the end.
inline std::string StateText(Settings const& s, Status const& st)
{
    std::string out = st.attached ? "attached=1" : "attached=0";
    out += " marked=0 keys=client mode=";
    out += kModeNames[size_t(s.mode)];
    out += " role=";
    out += kRoleNames[size_t(s.role)];
    out += s.plan ? " plan=1" : " plan=0";
    out += " steer=";
    out += kSteerNames[size_t(s.steer)];
    out += " style=";
    out += kStyleNames[size_t(s.style)];
    out += " tree=" + std::to_string(st.tree);
    out += " own=" + std::to_string(st.own);
    out += " goal=";
    out += st.goal;
    out += " features=" + std::to_string(s.features);
    return out;
}

struct PanelRequest { std::string id; std::vector<std::string> words; };

// "selfpanel <id> <words...>". False when it is not such a request (or the id is not a plain number).
inline bool ParsePanelRequest(std::string_view text, PanelRequest& out)
{
    std::vector<std::string> w = Words(text);
    uint32_t id = 0;
    if (w.size() < 2 || w[0] != "selfpanel" || w[1].size() > 9 || !ParseNumber(std::string_view(w[1]), id)) return false;
    out.id = w[1];
    out.words.assign(w.begin() + 2, w.end());
    return true;
}

// The answer on the add-on channel. The body may not hold the separator, and a message ends at 255 bytes.
inline std::string PanelAnswer(std::string_view id, std::string_view kind, std::string_view body)
{
    std::string out = "TBM:SELF|";
    out.append(id).append("|").append(kind).append("|");
    for (char c : body)
        out += c == '|' || c == '\n' || c == '\r' ? ' ' : c;
    if (out.size() > 255) out.resize(255);
    return out;
}

} // namespace SelfBot
