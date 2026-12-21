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

#include "BotLink.h"
#include "Player.h"

#ifdef SELFBOT_WITH_PLAYERBOT_V2
#include "Bot/BotRegistry.h"
#include "Fleet/OwnerRegistry.h"
#include "Services.h"
#endif

namespace SelfBot::BotLink
{
#ifdef SELFBOT_WITH_PLAYERBOT_V2
bool IsBot(Player const* player)
{
    return Playerbot::Services::Initialized() && Playerbot::Services::Registry().ai(player->GetGUID().GetCounter()) != nullptr;
}

uint32 AssignedSpec(Player const* player)
{
    return Playerbot::Services::Initialized() ? Playerbot::Services::Owners().StoredSpec(player->GetGUID().GetCounter()) : 0;
}
#else
bool IsBot(Player const* /*player*/) { return false; }
uint32 AssignedSpec(Player const* /*player*/) { return 0; }
#endif
}
