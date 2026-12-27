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

#include "../../src/modules/PlayerbotV2/Bot/SelfCareRules.h"

using namespace Playerbot::V2::SelfCareRules;

TEST_CASE("SelfCareRules: healing supplies are shared", "[selfcare]")
{
    CHECK(Share(10, 1) == 0);            // it still has one
    CHECK(Share(kReserve, 0) == 0);      // the giver keeps its reserve
    CHECK(Share(kReserve + 1, 0) == 1);
    CHECK(Share(9, 0) == 3);
    CHECK(Share(100, 0) == kShareMost);
    for (std::uint32_t n = 0; n < 60; ++n)
        CHECK((Share(n, 0) == 0 || n - Share(n, 0) >= kReserve));
}

TEST_CASE("SelfCareRules: room at the enchanter", "[selfcare]")
{
    CHECK(Room(0) == 0);
    CHECK(Room(kDustSlots) == 0);
    CHECK(Room(kDustSlots + 1) == 1);
    CHECK(Room(20) == 20 - kDustSlots);
}

TEST_CASE("SelfCareRules: what goes to the enchanter", "[selfcare]")
{
    Piece p;
    p.quality = 2;
    p.gear = p.can_be = true;
    p.skill_needed = 25;
    CHECK(ToDisenchant(p, 25, 4, true));
    CHECK_FALSE(ToDisenchant(p, 24, 4, true));   // not skilled enough
    p.wanted = true;
    CHECK_FALSE(ToDisenchant(p, 300, 4, true));  // somebody would wear it
    p.wanted = false;
    p.bound = true;
    CHECK_FALSE(ToDisenchant(p, 300, 4, true));  // soulbound: it cannot change hands
    CHECK(ToDisenchant(p, 300, 4, false));       // the enchanter's own
    p.bound = false;
    for (std::uint32_t q : { 0u, 1u, 5u, 6u })
    {
        p.quality = q;
        CHECK_FALSE(ToDisenchant(p, 300, 4, true));
    }
    p.quality = 4;
    CHECK(ToDisenchant(p, 300, 4, true));
    CHECK_FALSE(ToDisenchant(p, 300, 3, true));  // Playerbot.Enchanter.MaxQuality
    p.quest = true;
    CHECK_FALSE(ToDisenchant(p, 300, 4, true));
}

TEST_CASE("SelfCareRules: old supplies", "[selfcare]")
{
    using Use = std::vector<Effect>;
    Use const minor{ { 10, 0, 0, 80 } }, healing{ { 10, 0, 0, 160 } }, mana{ { 30, 0, 0, 160 } };
    Use const rejuvenation{ { 10, 0, 0, 1500 }, { 30, 0, 0, 1500 } };
    CHECK(Better(healing, minor));
    CHECK_FALSE(Better(minor, healing));
    CHECK_FALSE(Better(minor, minor));
    CHECK_FALSE(Better(mana, minor));            // another power
    CHECK_FALSE(Better(rejuvenation, healing));  // another kind, whatever it heals
    CHECK_FALSE(Better(healing, {}));            // an item that does nothing we know of stays
    CHECK_FALSE(Better({}, {}));
    CHECK_FALSE(Better({ { 6, 29, 1, 25 } }, { { 6, 29, 0, 8 } }));    // agility against strength
    CHECK_FALSE(Better({ { 6, 29, 1, 25 }, { 6, 52, 0, 1 } }, { { 6, 29, 1, 15 }, { 6, 52, 0, 2 } }));   // more here, less there
    CHECK(SameKind(healing, minor));

    CHECK(OldToSell(10, 10) == 5);               // nothing better made yet: five stay
    CHECK(OldToSell(10, 13) == 8);
    CHECK(OldToSell(10, 15) == 10);              // five better ones: all old ones go
    CHECK(OldToSell(10, 60) == 10);
    CHECK(OldToSell(3, 3) == 0);
    CHECK(OldToSell(3, 0) == 0);                 // it cannot use any of them: nothing is certain, it keeps them
}
