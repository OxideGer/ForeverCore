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

#ifndef BattlegroundTeamSize_h__
#define BattlegroundTeamSize_h__

#include "Define.h"
#include <algorithm>

// The team sizes a battleground is played with: its own size (BattlemasterList) and the Battleground.*.PlayersPerTeam settings.
namespace BattlegroundTeamSize
{
    // The setting only raises the battleground's own size; 0 = not set.
    constexpr uint16 ResolveMax(uint16 ownMax, uint32 configuredMax)
    {
        return uint16(std::max<uint32>(ownMax, configuredMax));
    }

    // 0 = not set: the battleground's own minimum. A setting above the team size is cut to it, otherwise the match could never start.
    constexpr uint16 ResolveMin(uint16 ownMin, uint32 configuredMin, uint16 maxPerTeam)
    {
        return configuredMin ? uint16(std::min<uint32>(configuredMin, maxPerTeam)) : ownMin;
    }
}

#endif // BattlegroundTeamSize_h__
