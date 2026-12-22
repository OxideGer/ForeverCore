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

// Dungeon Ascension, level 60: the numbers, without anything of the core, so the unit tests can run them
// (tests/game/DungeonAscensionLevel60Rules.cpp).

#ifndef DUNGEON_ASCENSION_LEVEL60_RULES_H
#define DUNGEON_ASCENSION_LEVEL60_RULES_H

#include <algorithm>
#include <cstdint>
#include <cstddef>
#include <map>
#include <vector>

namespace Ascension
{
    enum class Rank : uint8_t { Normal, Elite, Boss };

    struct LevelRange
    {
        uint8_t Min;
        uint8_t Max;
    };

    inline constexpr LevelRange LevelsFor(Rank rank)
    {
        switch (rank)
        {
            case Rank::Boss:    return { 62, 62 };
            case Rank::Elite:   return { 60, 61 };
            default:            return { 58, 60 };
        }
    }

    struct CurvePoint
    {
        uint8_t Level;
        float Factor;
    };

    // Straight lines between the points, which must be in rising order of level
    template<std::size_t N>
    constexpr float Interpolate(CurvePoint const (&points)[N], uint8_t level)
    {
        if (level <= points[0].Level)
            return points[0].Factor;
        for (std::size_t i = 1; i < N; ++i)
            if (level <= points[i].Level)
            {
                auto const& [fromLevel, from] = points[i - 1];
                auto const& [toLevel, to] = points[i];
                return from + (to - from) * float(level - fromLevel) / float(toLevel - fromLevel);
            }
        return points[N - 1].Factor;
    }

    // The core computes health and hits for the new level, but with the creature's own multipliers, and those are lower in low dungeons:
    // the elites of the Deadmines have damage x1.8, those of Stratholme x4.3. Without this an enemy from a low dungeon would be far
    // weaker at 60 than one that was made for 60. From the averages of 18 dungeons in creature_classic_stats (22 December 2026).
    inline constexpr CurvePoint DamageCorrectionPoints[] = { { 36, 2.4f }, { 45, 1.7f }, { 54, 1.2f }, { 60, 1.0f } };
    inline constexpr CurvePoint BossHealthCorrectionPoints[] = { { 36, 1.6f }, { 50, 1.3f }, { 60, 1.0f } };

    // The averages of creatures that were made for 58 and above. The correction leads up to them and not further: some low creatures
    // are built as strong as those already (Verdan the Everliving has damage x8.1).
    constexpr float UsualDamage(Rank rank) { return rank == Rank::Boss ? 6.5f : rank == Rank::Elite ? 4.7f : 2.4f; }
    inline constexpr float UsualBossHealth = 10.5f;

    // `multiplier` is the creature's own one, as creature_classic_stats has it
    constexpr float DamageCorrection(uint8_t ownLevel, Rank rank, float multiplier)
    {
        return std::min(Interpolate(DamageCorrectionPoints, ownLevel), std::max(1.0f, UsualDamage(rank) / std::max(multiplier, 0.01f)));
    }

    constexpr float HealthCorrection(uint8_t ownLevel, Rank rank, float multiplier)
    {
        if (rank != Rank::Boss)
            return 1.0f;
        return std::min(Interpolate(BossHealthCorrectionPoints, ownLevel), std::max(1.0f, UsualBossHealth / std::max(multiplier, 0.01f)));
    }

    // Deals the items to the dungeons: each one to two dungeons, neighbours in the list (sorted by slot) to different ones, so every
    // dungeon gets a bit of everything and a list of its own. The same input always gives the same lists.
    inline std::map<uint32_t, std::vector<uint32_t>> DealItems(std::vector<uint32_t> const& items, std::vector<uint32_t> const& dungeons)
    {
        std::map<uint32_t, std::vector<uint32_t>> lists;
        std::size_t const count = dungeons.size();
        if (!count)
            return lists;
        for (std::size_t i = 0; i < items.size(); ++i)
        {
            lists[dungeons[i % count]].push_back(items[i]);
            if (count > 1)
                lists[dungeons[(i + count / 2 + (i / count) % ((count + 1) / 2)) % count]].push_back(items[i]);
        }
        for (auto& [dungeon, list] : lists)
        {
            std::sort(list.begin(), list.end());
            list.erase(std::unique(list.begin(), list.end()), list.end());
        }
        return lists;
    }
}

#endif
