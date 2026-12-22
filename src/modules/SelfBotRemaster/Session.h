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

// One player's self bot: the settings, and what a tick decides with them. World thread only.
#pragma once

#include "Game/OwnRotation.h"
#include "Rules/BuildProfile.h"
#include "Rules/Commands.h"
#include "Rules/Steering.h"

#include "ObjectGuid.h"
#include <unordered_map>

class Player;

namespace SelfBot
{
    struct Session
    {
        Settings settings;
        bool active = false;
        std::string_view goal = "idle";

        uint32 nextTickMs = 0;
        Hands hands;                            // who steers right now
        uint32 nextUpkeepMs = 0;
        uint32 nextComfortMs = 0;               // potion, food
        ObjectGuid pull;                        // the one enemy a pull was asked for
        uint32 pullUntilMs = 0;
        ObjectGuid opened;                      // corpse or quest giver opened for this selection
        std::unordered_map<uint32, uint32> refused;     // support spell -> not again before

        std::string rotationName;               // the player's own rotation, empty = none
        Rotation rotation;
        OwnRotation::Memory memory;
        Pieces pieces;                          // of the one the panel is sending
        void SetRotation(std::string name, Rotation own);

        void Start(uint32 now);
        void Stop();
    };

    struct Config
    {
        bool enabled = false;
        uint32 tickMs = 250;
        bool battlegrounds = false;
        bool drive = true;
    };

    // The tree the character plays, by its talents and an assigned spec.
    Build BuildOf(Player const* player);
    RoleChoice RoleOf(Player const* player, Settings const& settings, Build const& build);

    // The player's own rotation: 0 none, 1 plays, 2 is for another tree than the one played.
    int OwnRotationState(Player const* player, Session const& session);

    // One decision. The caller made sure the player is in the world.
    void Decide(Player* player, Session& session, Config const& config, uint32 now);

    // Asks for one attack on the selected enemy; false when the panel's conditions for it do not hold.
    bool RequestPull(Player* player, Session& session, uint32 now);

    // "group=raid members=10 ..." for the group page.
    std::string GroupText(Player const* player, Session const& session);
}
