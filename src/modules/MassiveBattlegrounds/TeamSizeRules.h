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

// Massive Battlegrounds: the rules, without anything of the core, so the unit tests can run them (tests/game/MassiveBattlegroundsRules.cpp).

#ifndef MASSIVE_BATTLEGROUNDS_RULES_H
#define MASSIVE_BATTLEGROUNDS_RULES_H

#include <algorithm>
#include <cstdint>

namespace MassiveBattlegrounds
{
    inline constexpr uint32_t MaxTeamSize = 40;     // the most a raid group holds

    // The setting only raises the battleground's own size; 0 = not set.
    constexpr uint16_t ResolveMax(uint16_t ownMax, uint32_t configuredMax)
    {
        return uint16_t(std::max<uint32_t>(ownMax, std::min(configuredMax, MaxTeamSize)));
    }

    // 0 = not set: the battleground's own minimum. A setting above the team size is cut to it, otherwise the match could never start.
    constexpr uint16_t ResolveMin(uint16_t ownMin, uint32_t configuredMin, uint16_t maxPerTeam)
    {
        return configuredMin ? uint16_t(std::min<uint32_t>(configuredMin, maxPerTeam)) : ownMin;
    }
}

#endif
