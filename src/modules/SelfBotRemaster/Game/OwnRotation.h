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

// Plays a rotation the player wrote (Rules/Rotation.h). Every cast goes through the same checks as the standard rotation's.
#pragma once

#include "../Rules/Rotation.h"

#include "Define.h"
#include <functional>
#include <unordered_map>

class Player;
class Unit;

namespace SelfBot::OwnRotation
{
    // May a line hold this spell? No passives, and nothing that teleports, crafts, kills the caster and the like: a shared rotation
    // must not be able to play a trick on whoever imports it.
    bool SpellAllowed(uint32 spell);

    // Lines whose spell the player does not know (yet): they are skipped.
    uint32 UnknownLines(Player const* player, Rotation const& rotation);

    struct Orders
    {
        Unit* target = nullptr;                             // whom to fight, nullptr = nobody
        uint32 features = 0;
        bool tank = false;
        bool face = false;
        bool fitHealRank = false;
        bool startMelee = false;                            // this build fights in melee
        int32 interruptLastMs = 0;                          // interrupt only in the last ms of a cast, 0 = at once
        std::function<bool(Player const*)> mayHeal;
    };

    // What is remembered between two ticks. Emptied with every new rotation.
    struct Memory
    {
        std::unordered_map<uint32, uint32> needs;           // spell -> the switches it needs
        std::unordered_map<uint32, uint32> refused;         // spell -> not again before
    };

    // True when a line acted, or something is being cast.
    bool Play(Player* player, Rotation const& rotation, Memory& memory, Orders const& orders, uint32 now);
}
