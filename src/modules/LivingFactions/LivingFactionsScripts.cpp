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
#include "../ForeverCoreHub/HubCommand.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "Language.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "WorldSession.h"

using namespace Trinity::ChatCommands;

class living_factions_world : public WorldScript
{
public:
    living_factions_world() : WorldScript("living_factions_world") { }

    void OnConfigLoad(bool /*reload*/) override { LivingFactions::Director::Get().LoadConfig(); }
    void OnUpdate(uint32 diff) override { LivingFactions::Director::Get().Update(diff); }
    void OnShutdown() override { LivingFactions::Director::Get().Shutdown(); }
};

class living_factions_player : public PlayerScript
{
public:
    living_factions_player() : PlayerScript("living_factions_player") { }

    void OnPVPKill(Player* killer, Player* killed) override { LivingFactions::Director::Get().OnKill(killer, killed); }
};

class living_factions_command : public CommandScript
{
public:
    living_factions_command() : CommandScript("living_factions_command") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        // the permission of .server info, which every player has: a permission of its own would need a database change
        static ChatCommandTable warTable =
        {
            { "join",  HandleJoin,   rbac::RBAC_PERM_JOIN_NORMAL_BG, Console::No },
            { "leave", HandleLeave,  rbac::RBAC_PERM_JOIN_NORMAL_BG, Console::No },
            { "start", HandleStart,  rbac::RBAC_PERM_JOIN_NORMAL_BG, Console::Yes },
            { "stop",  HandleStop,   rbac::RBAC_PERM_JOIN_NORMAL_BG, Console::Yes },
            { "",      HandleStatus, rbac::RBAC_PERM_JOIN_NORMAL_BG, Console::Yes },
        };
        static ChatCommandTable commandTable = { { "war", warTable } };
        return commandTable;
    }

    static bool HandleStatus(ChatHandler* handler)
    {
        for (std::string const& line : LivingFactions::Director::Get().Status(handler->GetSessionDbcLocale() == LOCALE_deDE))
            handler->SendSysMessage(line);
        return true;
    }

    static bool HandleJoin(ChatHandler* handler)
    {
        ObjectGuid const player = handler->GetSession()->GetPlayer()->GetGUID();
        LivingFactions::Director::Get().Post([player] { LivingFactions::Director::Get().Join(player); });
        return true;
    }

    static bool HandleLeave(ChatHandler* handler)
    {
        ObjectGuid const player = handler->GetSession()->GetPlayer()->GetGUID();
        LivingFactions::Director::Get().Post([player] { LivingFactions::Director::Get().Leave(player); });
        return true;
    }

    static bool HandleStart(ChatHandler* handler, Tail theatre)
    {
        if (!IsStaff(handler))
            return false;
        std::string const name(theatre);
        LivingFactions::Director::Get().Post([name] { LivingFactions::Director::Get().StartWarAt(name); });
        handler->SendSysMessage("Living Factions: the next war is called, see .war");
        return true;
    }

    static bool HandleStop(ChatHandler* handler)
    {
        if (!IsStaff(handler))
            return false;
        LivingFactions::Director::Get().Post([] { LivingFactions::Director::Get().StopAll(); });
        handler->SendSysMessage("Living Factions: every war, fight and group ends.");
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

// The tab in the add-on ForeverCore Hub: "hello", "state", "run join" and "run leave"
class living_factions_hub : public PlayerScript
{
public:
    living_factions_hub() : PlayerScript("living_factions_hub") { }

    void OnAddonMessageSent(Player* player, uint32 /*type*/, std::string const& prefix, std::string const& text, Player* receiver) override
    {
        Hub::Request request;
        if (receiver != player || prefix != Hub::Prefix || !Hub::ParseRequest(text, Module, request)
            || !player->GetSession()->HasPermission(rbac::RBAC_PERM_JOIN_NORMAL_BG) || LivingFactions::Director::Get().HubState(player).empty())
            return;

        if (request.Words == "hello")
            return Hub::Tell(player, Module, "hello", request.Id, "1");
        if (request.Words != "run join" && request.Words != "run leave")
            return SendState(player, request.Id);

        // joining and leaving happen in the next step of the director, their answer goes to the chat; the state comes right after them
        ObjectGuid const guid = player->GetGUID();
        LivingFactions::Director::Get().Post([guid, join = request.Words == "run join", id = request.Id]
        {
            if (join)
                LivingFactions::Director::Get().Join(guid);
            else
                LivingFactions::Director::Get().Leave(guid);
            if (Player* player = ObjectAccessor::FindConnectedPlayer(guid))
                SendState(player, id);
        });
    }

private:
    static constexpr std::string_view Module = "war";

    static void SendState(Player* player, std::string const& id)
    {
        Hub::Tell(player, Module, "bounty", id, LivingFactions::Director::Get().HubBounties());
        Hub::Tell(player, Module, "state", id, LivingFactions::Director::Get().HubState(player));
    }
};

void AddSC_living_factions()
{
    new living_factions_world();
    new living_factions_player();
    new living_factions_command();
    new living_factions_hub();
}
