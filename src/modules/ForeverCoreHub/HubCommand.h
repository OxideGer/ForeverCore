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

// ForeverCore Hub: runs a chat command for a tab and keeps its answer, so that the window can show it. Only for modules, the tests
// include HubProtocol.h alone.

#ifndef FOREVERCORE_HUB_COMMAND_H
#define FOREVERCORE_HUB_COMMAND_H

#include "Chat.h"
#include "HubProtocol.h"
#include "Player.h"
#include <string>
#include <string_view>

namespace Hub
{
    class Collector : public ChatHandler
    {
    public:
        explicit Collector(WorldSession* session) : ChatHandler(session) { }
        using ChatHandler::SendSysMessage;
        void SendSysMessage(std::string_view line, bool /*escapeCharacters*/) override
        {
            if (!Text.empty())
                Text += ' ';
            Text += line;
        }
        std::string Text;
    };

    inline void Tell(Player* player, std::string_view module, std::string_view kind, std::string_view id, std::string_view body)
    {
        player->WhisperAddon(Answer(module, kind, id, body), Prefix, false, player);
    }

    // The same way as the typed command, with its permissions and checks. The answer is "done" or "refused" with the command's text.
    // The caller decides which commands a tab may run.
    inline void RunCommand(Player* player, std::string_view module, std::string_view id, std::string_view command)
    {
        Collector collector(player->GetSession());
        bool const known = collector.ParseCommands(std::string(".").append(command));
        Tell(player, module, known && !collector.HasSentErrorMessage() ? "done" : "refused", id, collector.Text);
    }
}

#endif
