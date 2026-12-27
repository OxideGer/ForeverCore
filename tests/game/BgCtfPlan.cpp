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

#include "../../src/modules/PlayerbotV2/Bot/Battleground/BgCtfPlan.h"

using namespace Playerbot::BgCtfPlan;

TEST_CASE("Capture the flag: every free bot gets exactly one job at any team size", "[battleground]")
{
    for (FlagState state : { FlagState::BothHome, FlagState::WeCarry, FlagState::TheyCarry, FlagState::BothOut })
        for (int bots = 0; bots <= 40; ++bots)
        {
            Split const s = SplitTeam(bots, state);
            CHECK(s.escort + s.hunt + s.home + s.middle == bots);
            CHECK(s.escort >= 0);
            CHECK(s.hunt >= 0);
            CHECK(s.home >= 0);
            CHECK(s.middle >= 0);
        }
}

TEST_CASE("Capture the flag: the team follows the flags", "[battleground]")
{
    CHECK(StateOf(false, false) == FlagState::BothHome);
    CHECK(StateOf(true, false) == FlagState::WeCarry);
    CHECK(StateOf(false, true) == FlagState::TheyCarry);
    CHECK(StateOf(true, true) == FlagState::BothOut);

    for (int bots : { 9, 14, 39 })
    {
        // our flag is gone: most of the team hunts, nobody guards an empty stand
        Split const gone = SplitTeam(bots, FlagState::TheyCarry);
        CHECK(gone.hunt * 2 > bots);
        CHECK(gone.home == 0);
        // we carry: the carrier has the largest group, nobody hunts
        Split const carry = SplitTeam(bots, FlagState::WeCarry);
        CHECK(carry.escort > carry.home);
        CHECK(carry.escort > carry.middle);
        CHECK(carry.hunt == 0);
        // both out: the carrier keeps company and somebody hunts
        Split const both = SplitTeam(bots, FlagState::BothOut);
        CHECK(both.escort >= 1);
        CHECK(both.hunt >= 1);
    }
    CHECK(SplitTeam(1, FlagState::TheyCarry).hunt == 1);
}

TEST_CASE("Capture the flag: the pickup runner is near, prefers stealth and keeps the job", "[battleground]")
{
    CHECK(RunnerCost(100.f, true, false) < RunnerCost(100.f, false, false));
    CHECK(RunnerCost(20.f, false, false) < RunnerCost(400.f, true, false));
    CHECK(RunnerCost(100.f, true, true) < RunnerCost(80.f, true, false));
}

TEST_CASE("Capture the flag: the raid gathers, goes in together and regroups after a wipe", "[battleground]")
{
    CHECK(Runners(10) == 2);
    CHECK(Runners(40) == 5);
    CHECK(!RaidGo(false, 6, 0, 0, 0));
    CHECK(!RaidGo(false, 6, 3, 3, 5000));               // still waiting for the others
    CHECK(RaidGo(false, 6, 4, 4, 5000));                // enough of them
    CHECK(RaidGo(false, 6, 1, 1, kRaidMaxWaitMs));      // nobody waits for good
    CHECK(!RaidGo(false, 1, 1, 1, 0));                  // never alone at once
    CHECK(RaidGo(true, 6, 0, 2, 0));                    // a third is left: goes on
    CHECK(!RaidGo(true, 6, 0, 1, 0));                   // one left: the next wave gathers
    CHECK(!RaidGo(true, 6, 0, 0, 0));                   // wiped: gather again
}
