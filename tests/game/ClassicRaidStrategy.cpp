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

#include "../../src/modules/PlayerbotV2/Bot/Raid/RaidStrategy.h"

using namespace Playerbot::Raid::Strategy;

namespace
{
    constexpr uint32_t kOnyxia = 10184;

    Order Read(char const* line)
    {
        auto o = ParseOrder(line);
        REQUIRE(o.has_value());
        return *o;
    }

    // Two groups to two places below 90%, the healers' own place in phase 2, everyone on place 1 in phase 3.
    Strategy Sample()
    {
        Strategy s;
        for (char const* line : { "strategy Onyxia: place 1 at -50 -200 -88", "strategy Onyxia: place 2 at -10 -230 -87.5 radius 8",
                                  "strategy Onyxia: place 3 at -30 -215 -88", "strategy Onyxia: rule 1 group 1 below 90 go 1",
                                  "strategy Onyxia: rule 2 group 2 below 90 go to place 2", "strategy Onyxia: rule 3 healers phase 2 go 3",
                                  "strategy Onyxia: rule 4 everyone phase 3 go 1" })
            REQUIRE(Apply(s, Read(line), kOnyxia, 0, 0, 0) == "");
        return s;
    }

    Raider Dps(uint8_t group) { Raider r; r.group = group; r.ranged = true; return r; }
    Raider Healer(uint8_t group) { Raider r; r.group = group; r.healer = true; return r; }
}

TEST_CASE("Strategy lines are told from chat", "[ClassicRaidStrategy]")
{
    CHECK_FALSE(ParseOrder("tactics Onyxia: adds first").has_value());
    CHECK_FALSE(ParseOrder("my strategy: run").has_value());
    CHECK_FALSE(ParseOrder("").has_value());
    CHECK((Read("Strategy Onyxia").kind == Order::Kind::Show));
    CHECK(Read("Strategy Baron  Geddon: place 1 here").boss == "baron geddon");
    CHECK(Read("strategy: place 1 here").boss.empty());
    CHECK((Read("strategy Onyxia: dance").kind == Order::Kind::Bad));
}

TEST_CASE("Place orders", "[ClassicRaidStrategy]")
{
    Order o = Read("strategy Onyxia: place 3 here radius 6");
    CHECK((o.kind == Order::Kind::PlaceHere));
    CHECK(o.number == 3);
    CHECK(o.place.radius == 6.0f);
    o = Read("strategy Onyxia: place 2 at -50.5 -200 -88");
    CHECK((o.kind == Order::Kind::PlaceAt));
    CHECK(o.place.x == -50.5f);
    CHECK((Read("strategy x: place 2 delete").kind == Order::Kind::PlaceDelete));
    for (char const* bad : { "strategy x: place 0 here", "strategy x: place 21 here", "strategy x: place 1", "strategy x: place 1 here radius 1",
                             "strategy x: place 1 here radius 31", "strategy x: place 1 at 1 2", "strategy x: place 1 at nan 2 3",
                             "strategy x: place 1 at 99999 2 3", "strategy x: place 1 here now", "strategy x: place 1 here'; DROP TABLE x" })
    {
        INFO(bad);
        CHECK((Read(bad).kind == Order::Kind::Bad));
        CHECK_FALSE(Read(bad).error.empty());
    }
}

TEST_CASE("Rule orders in any word order", "[ClassicRaidStrategy]")
{
    for (char const* line : { "strategy x: rule 1 group 1 below 90 go 1", "strategy x: rule 1 below 90%, group 1, go to place 1" })
    {
        Order const o = Read(line);
        INFO(line);
        CHECK((o.kind == Order::Kind::RuleSet));
        CHECK((o.rule.who == Target::Group));
        CHECK(o.rule.group == 1);
        CHECK((o.rule.trigger == Trigger::HealthBelow));
        CHECK(o.rule.value == 90);
        CHECK(o.rule.place == 1);
        CHECK(DescribeRule(o.rule) == "group 1, below 90%, go to place 1");
    }
    CHECK((Read("strategy x: rule 2 main tank go 4").rule.who == Target::MainTank));
    CHECK((Read("strategy x: rule 2 off tanks phase 2 go 4").rule.who == Target::OffTanks));
    CHECK((Read("strategy x: rule 2 off").kind == Order::Kind::RuleSwitch));
    CHECK((Read("strategy x: rule 2 delete").kind == Order::Kind::RuleDelete));
    for (char const* bad : { "strategy x: rule 1 group 9 go 1", "strategy x: rule 1 group 1", "strategy x: rule 1 go 1", "strategy x: rule 31 all go 1",
                             "strategy x: rule 1 healers tanks go 1", "strategy x: rule 1 all below 0 go 1", "strategy x: rule 1 all go",
                             "strategy x: rule 1 all go 1 go 2", "strategy x: rule 1 group" })
    {
        INFO(bad);
        CHECK((Read(bad).kind == Order::Kind::Bad));
    }
}

TEST_CASE("Use and clear", "[ClassicRaidStrategy]")
{
    CHECK(Read("strategy x: use 5").number == 5);
    CHECK((Read("strategy x: use none").kind == Order::Kind::Use));
    CHECK(Read("strategy x: use none").number == 0);
    CHECK((Read("strategy x: use 6").kind == Order::Kind::Bad));
    CHECK((Read("strategy x: use 0").kind == Order::Kind::Bad));
    Strategy s = Sample();
    CHECK(Apply(s, Read("strategy x: clear"), kOnyxia, 0, 0, 0) == "");
    CHECK(s.Empty());
}

TEST_CASE("Onyxia's phases follow her health", "[ClassicRaidStrategy]")
{
    CHECK(PhaseAt(kOnyxia, 100.0f) == 1);
    CHECK(PhaseAt(kOnyxia, 65.1f) == 1);
    CHECK(PhaseAt(kOnyxia, 65.0f) == 2);
    CHECK(PhaseAt(kOnyxia, 40.0f) == 3);
    CHECK(PhaseAt(kOnyxia, 1.0f) == 3);
    CHECK(PhaseAt(12118, 1.0f) == 1);     // Lucifron: no table, one phase
}

TEST_CASE("Orders that cannot work are refused with the reason", "[ClassicRaidStrategy]")
{
    Strategy s = Sample();
    CHECK(Apply(s, Read("strategy x: rule 9 all phase 4 go 1"), kOnyxia, 0, 0, 0) == "This boss has 3 phases.");
    CHECK(Apply(s, Read("strategy x: rule 9 all phase 1 below 65 go 1"), kOnyxia, 0, 0, 0) == "Phase 1 ends at 65% health: pick a higher percent.");
    CHECK(Apply(s, Read("strategy x: rule 9 all phase 1 below 66 go 1"), kOnyxia, 0, 0, 0) == "");
    CHECK(Apply(s, Read("strategy x: rule 9 all go 7"), kOnyxia, 0, 0, 0) == "There is no place 7 yet.");
    CHECK(Apply(s, Read("strategy x: place 2 delete"), kOnyxia, 0, 0, 0) == "Rule 2 still uses place 2.");
    CHECK(Apply(s, Read("strategy x: rule 2 delete"), kOnyxia, 0, 0, 0) == "");
    CHECK(Apply(s, Read("strategy x: place 2 delete"), kOnyxia, 0, 0, 0) == "");
    CHECK(Apply(s, Read("strategy x: rule 20 off"), kOnyxia, 0, 0, 0) == "There is no rule 20.");
}

TEST_CASE("A place taken again keeps its radius", "[ClassicRaidStrategy]")
{
    Strategy s = Sample();
    CHECK(Apply(s, Read("strategy x: place 2 here"), kOnyxia, 5, 6, 7) == "");
    CHECK(s.places[2].x == 5.0f);
    CHECK(s.places[2].radius == 8.0f);
    CHECK(Apply(s, Read("strategy x: place 2 radius 4"), kOnyxia, 0, 0, 0) == "");
    CHECK(s.places[2].x == 5.0f);
    CHECK(s.places[2].radius == 4.0f);
}

TEST_CASE("Which rule holds", "[ClassicRaidStrategy]")
{
    Strategy s = Sample();
    CHECK(RuleFor(s, kOnyxia, 90.0f, Dps(1)) == 0);        // below, not at
    CHECK(RuleFor(s, kOnyxia, 89.9f, Dps(1)) == 1);
    CHECK(RuleFor(s, kOnyxia, 89.9f, Dps(2)) == 2);
    CHECK(RuleFor(s, kOnyxia, 89.9f, Dps(3)) == 0);
    CHECK(RuleFor(s, kOnyxia, 50.0f, Healer(3)) == 3);
    CHECK(RuleFor(s, kOnyxia, 50.0f, Healer(1)) == 1);     // the group is narrower than the role
    CHECK(RuleFor(s, kOnyxia, 30.0f, Healer(3)) == 4);
    s.rules[1].enabled = false;
    CHECK(RuleFor(s, kOnyxia, 80.0f, Dps(1)) == 0);
    // Equals: the later rule.
    s.rules[5] = s.rules[2];
    CHECK(RuleFor(s, kOnyxia, 80.0f, Dps(2)) == 5);
    // A rule whose place is gone does not count.
    s.rules[5].place = 19;
    CHECK(RuleFor(s, kOnyxia, 80.0f, Dps(2)) == 2);
}

TEST_CASE("Seats of a place are apart and inside it", "[ClassicRaidStrategy]")
{
    for (float radius : { 5.0f, 8.0f, 12.0f })
    {
        uint32_t const fits = uint32_t(radius / kSpotSpacing * radius / kSpotSpacing) + 1;
        for (uint32_t a = 0; a < 40; ++a)
        {
            float ax, ay;
            SeatOffset(a, radius, ax, ay);
            CHECK(std::hypot(ax, ay) <= radius + 0.01f);
            for (uint32_t b = 0; b < a && a < fits; ++b)
            {
                float bx, by;
                SeatOffset(b, radius, bx, by);
                INFO("radius " << radius << " seats " << a << " and " << b);
                CHECK(std::hypot(ax - bx, ay - by) >= 2.0f);
            }
        }
    }
}

TEST_CASE("RaidStrategy: a walk goes round an attack, not through it", "[ClassicRaidStrategy]")
{
    // An enemy at the origin with a cone 30 y long and 45 degrees to each side, down the negative x axis.
    auto const cone = [](float x, float y) { return x < 0.0f && std::hypot(x, y) < 30.0f && std::fabs(y) < -x; };
    CHECK(Playerbot::Raid::Strategy::WayClear(-20.0f, 25.0f, 20.0f, 25.0f, cone));
    CHECK_FALSE(Playerbot::Raid::Strategy::WayClear(-15.0f, 20.0f, -15.0f, -20.0f, cone));
    // Starting inside it, the way out counts as clear, and staying in does not.
    CHECK(Playerbot::Raid::Strategy::WayClear(-15.0f, 0.0f, 20.0f, 0.0f, cone));
    CHECK_FALSE(Playerbot::Raid::Strategy::WayClear(-15.0f, 0.0f, -20.0f, 0.0f, cone));

    auto const ways = Playerbot::Raid::Strategy::WaysRound(-15.0f, 20.0f, -15.0f, -20.0f, cone);
    REQUIRE_FALSE(ways.empty());
    CHECK(Playerbot::Raid::Strategy::WayClear(-15.0f, 20.0f, ways[0].first, ways[0].second, cone));
    CHECK(Playerbot::Raid::Strategy::WayClear(ways[0].first, ways[0].second, -15.0f, -20.0f, cone));
    auto const everywhere = [](float, float) { return true; };
    CHECK(Playerbot::Raid::Strategy::WaysRound(-15.0f, 20.0f, -15.0f, -20.0f, everywhere).empty());
}

TEST_CASE("RaidStrategy: a healer finishes healing a hurt tank before a longer walk", "[ClassicRaidStrategy]")
{
    WalkQuestion q;
    q.yardsOff = 20.0f;
    CHECK(WalksNow(q));
    q.targetInReach = true;            // a damage dealer goes, target or not
    CHECK(WalksNow(q));
    q = {};
    q.yardsOff = 20.0f;
    q.healer = true;
    CHECK(WalksNow(q));
    q.hurtTankInReach = true;
    CHECK_FALSE(WalksNow(q));
    q.yardsOff = kShortWalkYd;         // a short walk is made at once
    CHECK(WalksNow(q));
}
