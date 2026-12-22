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

// Dungeon Ascension, extra loot: the numbers, without anything of the core, so the unit tests can run them
// (tests/game/DungeonAscensionLootRules.cpp).

#ifndef DUNGEON_ASCENSION_LOOT_RULES_H
#define DUNGEON_ASCENSION_LOOT_RULES_H

#include "../DungeonAscension/AscensionRules.h"
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>

namespace Ascension
{
    struct LootTierValues
    {
        uint32_t BonusItems;    // on top of the items for the group size
        float TrashChance;      // percent: an ordinary enemy's table is rolled a second time
        float BetterChance;     // percent: an extra item is the better one of two
    };

    struct LootBalance
    {
        std::array<LootTierValues, TierCount> Tiers =
        {{
            { 0,  0.0f,  0.0f },
            { 0, 15.0f, 10.0f },
            { 1, 30.0f, 20.0f },
            { 1, 45.0f, 30.0f },
            { 2, 60.0f, 45.0f },
            { 2, 80.0f, 60.0f }
        }};
        float ItemsPerMember = 0.4f;

        bool IsValid() const
        {
            auto const percent = [](float value) { return value >= 0.0f && value <= 100.0f; };
            return ItemsPerMember >= 0.0f && ItemsPerMember <= 1.0f && std::all_of(Tiers.begin(), Tiers.end(),
                [&](LootTierValues const& tier) { return percent(tier.TrashChance) && percent(tier.BetterChance); });
        }

        LootTierValues const& For(Tier tier) const { return Tiers[std::size_t(tier)]; }

        // How many pieces of equipment a boss should leave. 0 on Casual: the original loot stays as it is.
        uint32_t WantedItems(Tier tier, uint32_t members) const
        {
            if (tier == Tier::Casual)
                return 0;
            // 0.4 has no exact float: without the small step back, 5 x 0.4 could round up to 3
            return uint32_t(std::ceil(std::max(0.0f, members * ItemsPerMember - 0.001f))) + For(tier).BonusItems;
        }
    };

    // How many pieces are added: up to the wanted number, never above what a corpse can hold, and never fewer than dropped anyway.
    inline uint32_t ExtraItems(uint32_t wanted, uint32_t equipment, uint32_t allItems, uint32_t corpseLimit)
    {
        uint32_t const missing = wanted > equipment ? wanted - equipment : 0;
        uint32_t const room = corpseLimit > allItems ? corpseLimit - allItems : 0;
        return std::min(missing, room);
    }

    // May one more copy of an item drop? First every item once; only when the tables give nothing new, a second and a third time.
    inline bool MayAddCopy(uint32_t copies, uint32_t failedRolls)
    {
        if (!copies)
            return true;
        return copies < 3 && failedRolls >= copies * 15;
    }
}

#endif
