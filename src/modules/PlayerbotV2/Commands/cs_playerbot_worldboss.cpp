// .playerbot worldboss - GM diagnosis and test start of the world-boss response (Fleet/WorldBossResponder,
// docs/playerbot/WORLD_BOSS_RESPONSE.md). Its own command script: the table merges into `.playerbot` (ChatCommand.cpp
// LoadCommandsIntoMap), so cs_playerbot_v2.cpp stays untouched.
//
//   .playerbot worldboss status          boss name, entry, guid, map, phase, bots and roles per faction, running time, timeout, cooldown
//   .playerbot worldboss start [entry]   start an event for the selected creature (or a living spawn of that entry in the open world);
//                                        refused unless it is a living world boss on an open-world map with no event running
//   .playerbot worldboss stop            end every running event (Manual), release the bots, disband the event groups

#include "ScriptMgr.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "Creature.h"
#include "CreatureData.h"
#include "Map.h"
#include "MapManager.h"
#include "ObjectMgr.h"
#include "RBAC.h"
#include "StringFormat.h"

#include "Fleet/WorldBossResponder.h"

using namespace Trinity::ChatCommands;

namespace {

// A living creature of this entry on a loaded open-world map (the first one found).
Creature* FindLivingSpawn(uint32 entry)
{
    for (auto const& [spawn_id, data] : sObjectMgr->GetAllCreatureData())
    {
        if (data.id != entry)
            continue;
        Map* m = sMapMgr->FindMap(data.mapId, 0);
        if (!m)
            continue;
        auto range = m->GetCreatureBySpawnIdStore().equal_range(spawn_id);
        for (auto it = range.first; it != range.second; ++it)
            if (it->second && it->second->IsInWorld() && it->second->IsAlive())
                return it->second;
    }
    return nullptr;
}

} // namespace

class playerbot_v2_worldboss_commandscript : public CommandScript
{
public:
    playerbot_v2_worldboss_commandscript() : CommandScript("playerbot_v2_worldboss_commandscript") {}

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable worldbossTable =
        {
            { "status", HandleStatus, rbac::RBAC_PERM_COMMAND_GM, Console::Yes },
            { "start",  HandleStart,  rbac::RBAC_PERM_COMMAND_GM, Console::Yes },
            { "stop",   HandleStop,   rbac::RBAC_PERM_COMMAND_GM, Console::Yes },
        };
        static ChatCommandTable playerbotTable =
        {
            { "worldboss", worldbossTable },
        };
        static ChatCommandTable root =
        {
            { "playerbot", playerbotTable },
        };
        return root;
    }

    static bool HandleStatus(ChatHandler* handler)
    {
        for (std::string const& line : Playerbot::V2::Fleet::WorldBossResponder::Get().Status())
            handler->SendSysMessage(line);
        return true;
    }

    static bool HandleStart(ChatHandler* handler, Optional<uint32> entry)
    {
        Creature* c = nullptr;
        if (entry)
        {
            c = FindLivingSpawn(*entry);
            if (!c)
            {
                handler->SendSysMessage(Trinity::StringFormat("[world_boss] no living creature of entry {} on a loaded open-world map", *entry));
                return false;
            }
        }
        else
            c = handler->getSelectedCreature();
        if (!c)
        {
            handler->SendSysMessage("[world_boss] select the world boss, or give its creature entry: .playerbot worldboss start [entry]");
            return false;
        }
        std::string const why = Playerbot::V2::Fleet::WorldBossResponder::Get().Start(c);
        if (!why.empty())
        {
            handler->SendSysMessage(Trinity::StringFormat("[world_boss] not started for {} (entry {}): {}", c->GetName(), c->GetEntry(), why));
            return false;
        }
        handler->SendSysMessage(Trinity::StringFormat("[world_boss] started for {} (entry {}): the groups form at the next bus drain (up to 60 s), "
            "see .playerbot worldboss status", c->GetName(), c->GetEntry()));
        return true;
    }

    static bool HandleStop(ChatHandler* handler)
    {
        uint32 const n = Playerbot::V2::Fleet::WorldBossResponder::Get().StopAll();
        handler->SendSysMessage(Trinity::StringFormat("[world_boss] {} event(s) ended, bots released", n));
        return true;
    }
};

void AddSC_playerbot_v2_worldboss_commandscript()
{
    new playerbot_v2_worldboss_commandscript();
}
