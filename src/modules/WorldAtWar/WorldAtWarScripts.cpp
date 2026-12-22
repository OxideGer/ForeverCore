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

#include "WarDirector.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "Language.h"
#include "Player.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "WorldSession.h"

using namespace Trinity::ChatCommands;

class world_at_war_world : public WorldScript
{
public:
    world_at_war_world() : WorldScript("world_at_war_world") { }

    void OnConfigLoad(bool /*reload*/) override { WorldAtWar::Director::Get().LoadConfig(); }
    void OnUpdate(uint32 diff) override { WorldAtWar::Director::Get().Update(diff); }
    void OnShutdown() override { WorldAtWar::Director::Get().Shutdown(); }
};

class world_at_war_player : public PlayerScript
{
public:
    world_at_war_player() : PlayerScript("world_at_war_player") { }

    void OnPVPKill(Player* killer, Player* killed) override { WorldAtWar::Director::Get().OnKill(killer, killed); }
};

class world_at_war_command : public CommandScript
{
public:
    world_at_war_command() : CommandScript("world_at_war_command") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        // the permission of .server info, which every player has: a permission of its own would need a database change
        static ChatCommandTable warTable =
        {
            { "join",  HandleJoin,   rbac::RBAC_PERM_COMMAND_SERVER_INFO, Console::No },
            { "leave", HandleLeave,  rbac::RBAC_PERM_COMMAND_SERVER_INFO, Console::No },
            { "start", HandleStart,  rbac::RBAC_PERM_COMMAND_SERVER_INFO, Console::Yes },
            { "stop",  HandleStop,   rbac::RBAC_PERM_COMMAND_SERVER_INFO, Console::Yes },
            { "",      HandleStatus, rbac::RBAC_PERM_COMMAND_SERVER_INFO, Console::Yes },
        };
        static ChatCommandTable commandTable = { { "war", warTable } };
        return commandTable;
    }

    static bool HandleStatus(ChatHandler* handler)
    {
        for (std::string const& line : WorldAtWar::Director::Get().Status(handler->GetSessionDbcLocale() == LOCALE_deDE))
            handler->SendSysMessage(line);
        return true;
    }

    static bool HandleJoin(ChatHandler* handler)
    {
        ObjectGuid const player = handler->GetSession()->GetPlayer()->GetGUID();
        WorldAtWar::Director::Get().Post([player] { WorldAtWar::Director::Get().Join(player); });
        return true;
    }

    static bool HandleLeave(ChatHandler* handler)
    {
        ObjectGuid const player = handler->GetSession()->GetPlayer()->GetGUID();
        WorldAtWar::Director::Get().Post([player] { WorldAtWar::Director::Get().Leave(player); });
        return true;
    }

    static bool HandleStart(ChatHandler* handler, Tail theatre)
    {
        if (!IsStaff(handler))
            return false;
        std::string const name(theatre);
        WorldAtWar::Director::Get().Post([name] { WorldAtWar::Director::Get().StartWarAt(name); });
        handler->SendSysMessage("World at War: the next war is called, see .war");
        return true;
    }

    static bool HandleStop(ChatHandler* handler)
    {
        if (!IsStaff(handler))
            return false;
        WorldAtWar::Director::Get().Post([] { WorldAtWar::Director::Get().StopAll(); });
        handler->SendSysMessage("World at War: every war, fight and group ends.");
        return true;
    }

private:
    static bool IsStaff(ChatHandler* handler)
    {
        if (!handler->GetSession() || handler->GetSession()->GetSecurity() >= SEC_GAMEMASTER)
            return true;
        handler->SendSysMessage(LANG_CMD_INVALID);
        handler->SetSentErrorMessage(true);
        return false;
    }
};

void AddSC_world_at_war()
{
    new world_at_war_world();
    new world_at_war_player();
    new world_at_war_command();
}
