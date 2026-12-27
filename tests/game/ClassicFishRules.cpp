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
#include <catch2/catch_approx.hpp>

#include "../../src/modules/PlayerbotV2/Bot/FishRules.h"
#include "../../src/modules/PlayerbotV2/Bot/SwapGuard.h"

#include <string>

using namespace Playerbot::V2::FishRules;

TEST_CASE("SwapGuard: the same swap is not sent twice on one picture of the bags", "[fishrules]")
{
    Playerbot::SwapGuard g;
    REQUIRE_FALSE(g.Settling(1000));
    REQUIRE(g.Take(255, 23, 15, 1000));
    REQUIRE(g.Settling(1000));
    REQUIRE_FALSE(g.Take(255, 23, 15, 1200));       // would put the weapon back
    REQUIRE(g.Take(255, 24, 16, 1300));             // another piece may go on meanwhile
    REQUIRE_FALSE(g.Settling(1300 + Playerbot::SwapGuard::kSettleMs));
    REQUIRE(g.Take(255, 24, 16, 1300 + Playerbot::SwapGuard::kSettleMs));
}

TEST_CASE("FishRules: the chance of a cast", "[fishrules]")
{
    std::vector<Row> const rows = { { 1, 60.f, 1 }, { 2, 0.f, 1 }, { 3, 0.f, 1 }, { 4, 5.f, 0 }, { 5, 0.f, 0 } };
    CHECK(CatchChance(rows, 1) == Catch::Approx(0.60f));
    CHECK(CatchChance(rows, 2) == Catch::Approx(0.20f));   // the two open rows share the other 40 %
    CHECK(CatchChance(rows, 4) == Catch::Approx(0.05f));
    CHECK(CatchChance(rows, 5) == Catch::Approx(0.f));     // outside a group 0 means never
    CHECK(CatchChance(rows, 9) == Catch::Approx(0.f));
    CHECK(CatchChance({}, 1) == Catch::Approx(0.f));
    CHECK(CatchChance({ { 1, 100.f, 1 }, { 2, 0.f, 1 } }, 2) == Catch::Approx(0.f));
}

TEST_CASE("FishRules: bots keep apart at the water", "[fishrules]")
{
    std::vector<Point> const taken = { { 0.f, 0.f }, { 10.f, 0.f } };
    CHECK_FALSE(FarEnough(taken, { 1.f, 1.f }));
    CHECK(FarEnough(taken, { 5.f, 0.f }));
    CHECK(FarEnough({}, { 0.f, 0.f }));
}

TEST_CASE("FishRules: fishing here ends", "[fishrules]")
{
    Party p;
    p.want = 20;
    p.fishing = 3;
    CHECK(Over(p) == nullptr);
    p.caught = 20;
    CHECK(std::string(Over(p)) == "done");
    p.want = 0;   // until told otherwise
    CHECK(Over(p) == nullptr);
    p.player_moved = kLeaveYards + 1.f;
    CHECK(std::string(Over(p)) == "away");
    p.player_moved = 0.f;
    p.same_map = false;
    CHECK(std::string(Over(p)) == "away");
    p.same_map = true;
    p.fishing = 0;
    CHECK(std::string(Over(p)) == "nobots");
    p.fishing = 1;
    p.since_catch_ms = kIdleEndMs;
    CHECK(std::string(Over(p)) == "nothing");
}

TEST_CASE("FishRules: one bot stops", "[fishrules]")
{
    Angler a;
    a.start_ms = 1000;
    CHECK(Stops(a) == nullptr);
    a.order_ms = 900;    // told before it began
    CHECK(Stops(a) == nullptr);
    a.order_ms = 1100;   // "follow" afterwards
    CHECK(std::string(Stops(a)) == "order");
    a.order_ms = 0;
    a.free_slots = 0;
    CHECK(std::string(Stops(a)) == "bags");
    a.in_party = false;
    CHECK(std::string(Stops(a)) == "left");
    a.here = false;
    CHECK(std::string(Stops(a)) == "gone");
}
