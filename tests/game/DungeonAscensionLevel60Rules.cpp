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

#include "tc_catch2.h"

#include "../../src/modules/DungeonAscensionLevel60/Level60Rules.h"
#include <set>

using namespace Ascension;

TEST_CASE("DungeonAscensionLevel60: levels by rank", "[dungeonascension]")
{
    CHECK(LevelsFor(Rank::Normal).Min == 58);
    CHECK(LevelsFor(Rank::Normal).Max == 60);
    CHECK(LevelsFor(Rank::Elite).Min == 60);
    CHECK(LevelsFor(Rank::Elite).Max == 61);
    CHECK(LevelsFor(Rank::Boss).Min == 62);
    CHECK(LevelsFor(Rank::Boss).Max == 62);
}

TEST_CASE("DungeonAscensionLevel60: low dungeons are made up for, level 60 dungeons stay", "[dungeonascension]")
{
    CHECK(DamageCorrection(18, Rank::Elite, 1.8f) == Catch::Approx(2.4f));
    CHECK(DamageCorrection(36, Rank::Elite, 1.8f) == Catch::Approx(2.4f));
    CHECK(DamageCorrection(45, Rank::Elite, 1.8f) == Catch::Approx(1.7f));
    CHECK(DamageCorrection(60, Rank::Elite, 1.8f) == Catch::Approx(1.0f));
    CHECK(DamageCorrection(63, Rank::Elite, 1.8f) == Catch::Approx(1.0f));
    CHECK(HealthCorrection(20, Rank::Boss, 5.0f) == Catch::Approx(1.6f));
    CHECK(HealthCorrection(43, Rank::Boss, 5.0f) == Catch::Approx(1.45f));
    CHECK(HealthCorrection(20, Rank::Elite, 5.0f) == Catch::Approx(1.0f));

    // never above what is usual at 60, and never weaker than the creature was built
    CHECK(DamageCorrection(21, Rank::Boss, 8.1f) == Catch::Approx(1.0f));
    CHECK(DamageCorrection(40, Rank::Boss, 5.0f) == Catch::Approx(1.3f));
    CHECK(HealthCorrection(24, Rank::Boss, 10.0f) == Catch::Approx(1.05f));

    for (uint8_t level = 1; level < 63; ++level)
        for (float multiplier : { 0.0f, 0.5f, 1.8f, 4.0f, 10.0f })
            for (Rank rank : { Rank::Normal, Rank::Elite, Rank::Boss })
            {
                CHECK(DamageCorrection(level, rank, multiplier) >= DamageCorrection(level + 1, rank, multiplier));
                CHECK(HealthCorrection(level, rank, multiplier) >= HealthCorrection(level + 1, rank, multiplier));
                CHECK(DamageCorrection(level, rank, multiplier) >= 1.0f);
                CHECK(HealthCorrection(level, rank, multiplier) >= 1.0f);
            }
}

TEST_CASE("DungeonAscensionLevel60: every item in two dungeons, every dungeon a fair share", "[dungeonascension]")
{
    for (uint32_t dungeonCount = 2; dungeonCount <= 30; ++dungeonCount)
    {
        std::vector<uint32_t> items;
        std::vector<uint32_t> dungeons;
        for (uint32_t i = 0; i < 300; ++i)
            items.push_back(1000 + i);
        for (uint32_t i = 0; i < dungeonCount; ++i)
            dungeons.push_back(30 + i);

        auto const lists = DealItems(items, dungeons);
        CHECK(lists.size() == dungeonCount);
        CHECK(lists == DealItems(items, dungeons));

        std::map<uint32_t, uint32_t> copies;
        std::size_t least = items.size();
        std::size_t most = 0;
        for (auto const& [dungeon, list] : lists)
        {
            least = std::min(least, list.size());
            most = std::max(most, list.size());
            CHECK(std::set<uint32_t>(list.begin(), list.end()).size() == list.size());
            for (uint32_t item : list)
                ++copies[item];
        }
        CHECK(copies.size() == items.size());
        CHECK(std::all_of(copies.begin(), copies.end(), [](auto const& copy) { return copy.second == 2; }));
        CHECK(most <= least * 2);
    }

    CHECK(DealItems({ 1, 2 }, {}).empty());
    CHECK(DealItems({ 1, 2 }, { 36 }).at(36).size() == 2);
}
