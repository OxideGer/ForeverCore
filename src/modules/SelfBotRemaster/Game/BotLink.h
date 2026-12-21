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

// What PlayerbotV2 knows about a character, when that module is part of the build. Without it: nothing.
#pragma once

#include "Define.h"

class Player;

namespace SelfBot::BotLink
{
    // PlayerbotV2 drives this character right now (a companion, an alt bot, the older self bot).
    bool IsBot(Player const* player);

    // The spec stored for the character as companion or alt bot, 0 = none.
    uint32 AssignedSpec(Player const* player);
}
