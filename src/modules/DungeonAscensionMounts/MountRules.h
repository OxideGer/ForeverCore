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

// Dungeon Ascension, mounts: the rules without the server, so tests/game can check them.

#ifndef DUNGEON_ASCENSION_MOUNT_RULES_H
#define DUNGEON_ASCENSION_MOUNT_RULES_H

#include "../DungeonAscension/AscensionRules.h"
#include <array>
#include <cstddef>
#include <cstdint>
#include <optional>
#include <utility>
#include <vector>

namespace Ascension
{
    // Percent for a finished run, by tier. For the whole group: a bigger group does not find more mounts.
    struct MountChances
    {
        std::array<float, TierCount> Percent = { 0.0f, 0.0f, 0.0f, 0.5f, 1.0f, 2.0f };

        float For(Tier tier) const { return Percent[std::size_t(tier)]; }

        bool IsValid() const
        {
            for (float percent : Percent)
                if (!(percent >= 0.0f && percent <= 100.0f))
                    return false;
            return true;
        }
    };

    // Draws the winner and the mount. `usable` has the mounts each player can use and does not own yet; who has none left does not
    // take part, everybody else has the same chance. `random(max)` returns a number from 0 to max.
    // Returns the index of the player and the item, or nothing.
    template<typename Random>
    std::optional<std::pair<std::size_t, uint32_t>> DrawMount(std::vector<std::vector<uint32_t>> const& usable, Random&& random)
    {
        std::vector<std::size_t> players;
        for (std::size_t i = 0; i < usable.size(); ++i)
            if (!usable[i].empty())
                players.push_back(i);
        if (players.empty())
            return {};
        std::size_t const winner = players[random(uint32_t(players.size() - 1))];
        return std::pair(winner, usable[winner][random(uint32_t(usable[winner].size() - 1))]);
    }
}

#endif
