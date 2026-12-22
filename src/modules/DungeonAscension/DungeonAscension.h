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

// Dungeon Ascension: what extensions (and other modules) may use. An extension links to dungeon-ascension and is built only
// together with it.

#ifndef DUNGEON_ASCENSION_H
#define DUNGEON_ASCENSION_H

#include "AscensionRules.h"
#include "Define.h"
#include "Optional.h"
#include <map>
#include <string>
#include <string_view>
#include <vector>

class ChatHandler;
class Creature;
class Map;
class Player;
struct CreatureRates;
struct LootItem;

namespace Ascension
{
    struct RunInfo
    {
        Tier Difficulty = Tier::Casual;
        uint32 Members = 0;
        bool Active = false;    // between the first fight and the last boss or a wipe
        bool Locked = false;    // the first boss is dead: the difficulty stays until the last boss dies
    };

    // The state of this dungeon copy. Empty while the module is switched off, and for maps it does not manage (raids, the open
    // world). Safe from any map thread. When a last boss dies the run is still active while its loot is made.
    Optional<RunInfo> GetRunInfo(Map const* map);

    // Pets, guardians and summons of a player: the module and its extensions leave them alone.
    bool BelongsToPlayer(Creature const* creature);

    // Whether the enemy still gives experience to the highest member inside. Rewards depend on it, or a level 60 would farm low dungeons.
    bool IsWorthwhile(Creature const* creature);

    // What an extension may change. Everything but HandleOption can be called from the map threads.
    class Extension
    {
    public:
        virtual ~Extension() = default;

        // The rates the base module gives a creature for tier and group size
        virtual void ModifyRates(Creature const* /*creature*/, CreatureRates& /*rates*/) const { }

        // The entry of an item that bosses in this dungeon copy leave in place of their own equipment, or 0
        virtual uint32 DrawEquipment(Map const* /*map*/) const { return 0; }

        // More lines for ".ascension" and for who enters
        virtual void Describe(Player const* /*player*/, Map const* /*map*/, std::vector<std::string>& /*lines*/) const { }

        // " key=value" for the state the add-on ForeverCore Hub shows, in a dungeon or not
        virtual void AppendHubState(Map const* /*map*/, std::string& /*state*/) const { }

        // A last boss died and the run is complete: once per run, from the map thread. `run` is the state before the end.
        virtual void OnRunFinished(Creature* /*boss*/, RunInfo const& /*run*/) { }

        // ".ascension <args>" from the group leader (or a solo player or GM) inside a dungeon, and only while the difficulty may be
        // changed: not in a fight and not after the first boss. Empty: not an option of this extension.
        virtual Optional<bool> HandleOption(ChatHandler* /*handler*/, Player* /*player*/, Map* /*map*/, std::string_view /*args*/) { return {}; }
    };

    // Only while the scripts are loaded (from an AddSC_ function). The extension must live as long as the server.
    void RegisterExtension(Extension* extension);

    // The first extension's answer, or 0
    uint32 DrawEquipment(Map const* map);

    // Bosses, found by their loot (BossFinder.cpp)
    struct LootTableInfo
    {
        bool Boss = false;          // the table gives equipment on at least half of all kills
        uint32 MaxItemLevel = 0;    // of that equipment
    };

    // Equipment: weapons and armor from green to epic that do not belong to a quest
    bool IsEquipment(LootItem const& item);

    LootTableInfo GetLootTableInfo(uint32 lootId);

    // The loot ids of the bosses that are spawned in each dungeon, by map id. Bosses that only a script summons are missing. The first
    // call searches them and takes a moment: make it from WorldScript::OnStartup.
    std::map<uint32, std::vector<uint32>> const& GetBossTables();
}

#endif
