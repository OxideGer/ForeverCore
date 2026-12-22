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

#include "../../src/modules/DungeonAscensionMounts/MountRules.h"
#include <map>

using namespace Ascension;

TEST_CASE("DungeonAscensionMounts: chances by tier", "[dungeonascension]")
{
    MountChances chances;
    CHECK(chances.IsValid());
    CHECK(chances.For(Tier::Casual) == 0.0f);
    CHECK(chances.For(Tier::Hard) == 0.0f);
    CHECK(chances.For(Tier::Heroic) == Catch::Approx(0.5f));
    CHECK(chances.For(Tier::VeryHard) == Catch::Approx(1.0f));
    CHECK(chances.For(Tier::Mythic) == Catch::Approx(2.0f));
    chances.Percent[5] = 101.0f;
    CHECK(!chances.IsValid());
    chances.Percent[5] = -1.0f;
    CHECK(!chances.IsValid());
}

TEST_CASE("DungeonAscensionMounts: the draw", "[dungeonascension]")
{
    uint32_t seed = 1;
    auto const random = [&seed](uint32_t max) { seed = seed * 1103515245u + 12345u; return ((seed >> 16) & 0x7fff) % (max + 1); };

    CHECK(!DrawMount({}, random));
    CHECK(!DrawMount({ {}, {} }, random));

    // player 1 has every mount already; the number of mounts a player can win does not change the chance to be drawn
    std::vector<std::vector<uint32_t>> const usable = { { 10 }, {}, { 20, 21, 22, 23 } };
    std::map<std::size_t, int> wins;
    std::map<uint32_t, int> items;
    for (int i = 0; i < 20000; ++i)
    {
        auto const draw = DrawMount(usable, random);
        REQUIRE(draw.has_value());
        ++wins[draw->first];
        ++items[draw->second];
    }
    CHECK(wins.count(1) == 0);
    CHECK(wins[0] > 9500);
    CHECK(wins[2] > 9500);
    CHECK(items.size() == 5);
    for (uint32_t item = 20; item < 24; ++item)
        CHECK(items[item] > 2200);
}
