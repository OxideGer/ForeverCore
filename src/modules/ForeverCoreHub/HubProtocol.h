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

// ForeverCore Hub: how a server module talks to its tab in the client add-on (Addon/ForeverCoreHub). Header only, there is no
// library: a module includes this file, listens with PlayerScript::OnAddonMessageSent and answers for itself. See README.md.
//
//   client -> server   "<id> <module> <words...>"      a whisper to oneself; module "*" with the word "hello" asks who is there
//   server -> client   "<module>|<kind>|<id>|<body>"   id 0: not asked for, something has changed

#ifndef FOREVERCORE_HUB_PROTOCOL_H
#define FOREVERCORE_HUB_PROTOCOL_H

#include <algorithm>
#include <string>
#include <string_view>

namespace Hub
{
    inline constexpr char const* Prefix = "FCHUB";
    inline constexpr std::size_t MaxMessage = 255;

    struct Request
    {
        std::string Id;
        std::string Words;      // "hello", or what the tab wants from its module
    };

    // True if the message is for `module`. "* hello" is for every module.
    inline bool ParseRequest(std::string_view text, std::string_view module, Request& out)
    {
        auto const next = [&text]
        {
            std::size_t const end = std::min(text.find(' '), text.size());
            std::string_view const word = text.substr(0, end);
            text.remove_prefix(std::min(end + 1, text.size()));
            return word;
        };

        std::string_view const id = next();
        std::string_view const target = next();
        if (id.empty() || id.size() > 9 || id.find_first_not_of("0123456789") != std::string_view::npos || text.empty())
            return false;
        if (target != module && !(target == "*" && text == "hello"))
            return false;
        out.Id = id;
        out.Words = text;
        return true;
    }

    // The body may not hold the separator. A text that is too long is cut between two characters.
    inline std::string Answer(std::string_view module, std::string_view kind, std::string_view id, std::string_view body)
    {
        std::string out;
        out.append(module).append("|").append(kind).append("|").append(id).append("|");
        for (char c : body)
            out += c == '|' || c == '\n' || c == '\r' ? ' ' : c;
        if (out.size() > MaxMessage)
        {
            std::size_t end = MaxMessage;
            while (end && (static_cast<unsigned char>(out[end]) & 0xC0) == 0x80)
                --end;
            out.resize(end);
        }
        return out;
    }
}

#endif
