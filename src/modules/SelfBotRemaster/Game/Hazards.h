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

// Hostile, damaging ground effects around a player, as circles for Rules/Avoidance.h.
#pragma once

#include "../Rules/Avoidance.h"

class Player;

namespace SelfBot
{
    // Dynamic objects, area triggers, trigger creatures pulsing damage and traps within `range`, on the player's level.
    std::vector<Circle> HazardsNear(Player const* player, float range);
}
