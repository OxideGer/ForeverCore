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

#include "../../src/modules/PlayerbotV2/Bot/Raid/SelfPlay.h"

using namespace Playerbot::Raid;
using SelfPlay::Decide;
using SelfPlay::Phase;

namespace
{
    constexpr SelfPlayRule kBandalar{ 249790 };
}

TEST_CASE("Self-played boss: the adds first, the mark on him waits", "[playerbot][raid][selfplay]")
{
    // The first try of 30 Dec 2026: skull on him from the pull on.
    CHECK(Decide(kBandalar, 100.0f, 99, true, Phase::Adds) == Phase::Adds);
    CHECK(Decide(kBandalar, 47.0f, 35, true, Phase::Adds) == Phase::Adds);
    // Dry healers high up are no reason to leave the adds: the burn would outlast the raid.
    CHECK(Decide(kBandalar, 46.0f, 5, false, Phase::Adds) == Phase::Adds);
    CHECK(Decide(kBandalar, 35.1f, 0, true, Phase::Adds) == Phase::Adds);
}

TEST_CASE("Self-played boss: the burn", "[playerbot][raid][selfplay]")
{
    CHECK(Decide(kBandalar, 20.0f, 100, false, Phase::Adds) == Phase::Burn);
    CHECK(Decide(kBandalar, 20.1f, 21, false, Phase::Adds) == Phase::Adds);
    // From 35 percent on: dry healers, none left, or the leader's mark.
    CHECK(Decide(kBandalar, 35.0f, 20, false, Phase::Adds) == Phase::Burn);
    CHECK(Decide(kBandalar, 30.0f, 38, false, Phase::Adds) == Phase::Adds);
    CHECK(Decide(kBandalar, 30.0f, -1, false, Phase::Adds) == Phase::Burn);
    CHECK(Decide(kBandalar, 30.0f, 38, true, Phase::Adds) == Phase::Burn);
    // It stays a burn when the healers get mana back or he is healed.
    CHECK(Decide(kBandalar, 36.0f, 60, false, Phase::Burn) == Phase::Burn);
}

TEST_CASE("Self-played boss: what the tank waits for", "[playerbot][raid][selfplay]")
{
    SelfPlay::Readiness r;
    r.healerManaPct = 90;
    CHECK(SelfPlay::Ready(kBandalar, r));
    CHECK(SelfPlay::MissingText(kBandalar, r).empty());
    r.healerManaPct = -1;   // no healer with a mana bar: nothing to wait for
    CHECK(SelfPlay::Ready(kBandalar, r));

    r.healerManaPct = 56;
    r.dead = { "Caelindra" };
    r.away = { "A", "B", "C", "D", "E", "F", "G" };
    CHECK_FALSE(SelfPlay::Ready(kBandalar, r));
    CHECK(SelfPlay::MissingText(kBandalar, r) == "dead: Caelindra; not here: A, B, C, D, E and 2 more; healers at 56% mana (90% wanted)");
    r.dead.clear();
    r.away.clear();
    CHECK_FALSE(SelfPlay::Ready(kBandalar, r));
}
