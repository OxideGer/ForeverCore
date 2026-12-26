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

#include "../../src/modules/PlayerbotV2/Bot/GoLootRules.h"

#include <set>

using namespace Playerbot::V2::GoLootRules;

TEST_CASE("GoLoot: every bot gets a corpse of its own", "[goloot]")
{
    std::vector<Runner> const bots{ { 1, { 0, 0, 0 } }, { 2, { 1, 0, 0 } }, { 3, { 2, 0, 0 } } };
    std::vector<std::uint64_t> const all{ 1, 2, 3 };
    std::vector<Body> const bodies{ { 10, { 5, 0, 0 }, all }, { 11, { 6, 0, 0 }, all }, { 12, { 20, 0, 0 }, all }, { 13, { 30, 0, 0 }, all } };
    auto const pairs = Assign(bots, bodies);
    REQUIRE(pairs.size() == 3);
    std::set<std::uint64_t> b, c;
    for (auto const& [bot, corpse] : pairs)
    {
        b.insert(bot);
        c.insert(corpse);
    }
    CHECK(b.size() == 3);
    CHECK(c == std::set<std::uint64_t>{ 10, 11, 12 });
    CHECK(pairs.front() == std::pair<std::uint64_t, std::uint64_t>{ 3, 10 });   // the closest pair first
}

TEST_CASE("GoLoot: only what the bot may take, only in reach", "[goloot]")
{
    std::vector<Runner> const bots{ { 1, { 0, 0, 0 } }, { 2, { 0, 0, 0 } } };
    CHECK(Assign(bots, std::vector<Body>{ { 10, { 5, 0, 0 }, { 2 } } }) ==
          std::vector<std::pair<std::uint64_t, std::uint64_t>>{ { 2, 10 } });
    CHECK(Assign(bots, std::vector<Body>{ { 10, { 5, 0, 0 }, {} } }).empty());
    CHECK(Assign(bots, std::vector<Body>{ { 10, { kBotReachYd + 1, 0, 0 }, { 1, 2 } } }).empty());
    CHECK(Assign({}, std::vector<Body>{ { 10, { 5, 0, 0 }, { 1 } } }).empty());
}

TEST_CASE("GoLoot: once ends, on stays", "[goloot]")
{
    CHECK(Over(false, 0, 0, 0));
    CHECK_FALSE(Over(false, 1000, 1, 0));
    CHECK_FALSE(Over(false, 1000, 0, 2));
    CHECK(Over(false, kOnceMs, 3, 3));
    CHECK_FALSE(Over(true, kOnceMs * 10, 0, 0));
}
