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

// Moves a player's character. Short segments: while one runs the server ignores the player's movement keys, so between two of them
// the player can take over.
#pragma once

#include "../Rules/Avoidance.h"

class Player;

namespace SelfBot::Mover
{
    // The module's own walk is running.
    bool Walking(Player const* player);

    // The player holds a movement key (or falls, jumps).
    bool PlayerMoves(Player const* player);

    // Nothing stops the character from walking (root, stun, vehicle, transport, water).
    bool CanWalk(Player const* player);

    // One segment of at most `length` yards on the walk to the spot; it ends `stopShort` yards before it. False when the navmesh has
    // no full path there, or only a long way round.
    bool StepTo(Player* player, float x, float y, float z, float length, float stopShort = 0.0f);

    // Ends the module's own walk at once: the keys belong to the player again. A charge, fear or knock-back goes on.
    void Halt(Player* player);

    // The same for a spot of the avoidance rules: the ground height is looked up.
    bool StepOut(Player* player, Spot spot, float length);
}
