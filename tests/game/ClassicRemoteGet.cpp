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

#include "../../src/modules/PlayerbotV2/Api/RemoteGetRules.h"

#include <numeric>

using namespace Playerbot::V2::RemoteGet;

TEST_CASE("RemoteGet: the wanted items are read strictly", "[remoteget]")
{
    auto const w = ParseWants("2589:20,2592,2589:5");
    REQUIRE(w.has_value());
    REQUIRE(w->size() == 2);
    CHECK(((*w)[0] == Want{ 2589, 20 }));
    CHECK(((*w)[1] == Want{ 2592, 0 }));
    CHECK(ParseWants("")->empty());
    CHECK_FALSE(ParseWants("abc").has_value());
    CHECK_FALSE(ParseWants("0:5").has_value());
    CHECK_FALSE(ParseWants("2589:").has_value());
    CHECK_FALSE(ParseWants("2589:-1").has_value());
    CHECK_FALSE(ParseWants("2589:100001").has_value());
    CHECK_FALSE(ParseWants("99999999999").has_value());
}

TEST_CASE("RemoteGet: trade or mail, nothing else", "[remoteget]")
{
    CHECK((ParseMode("trade") == Mode::Trade));
    CHECK((ParseMode("mail") == Mode::Mail));
    CHECK((ParseMode("bank") == Mode::Bank));
    CHECK_FALSE(ParseMode("").has_value());
    CHECK_FALSE(ParseMode("Mail").has_value());
}

TEST_CASE("RemoteGet: a bot keeps what its quests need", "[remoteget]")
{
    CHECK(Givable(20, 20, 0) == 20);
    CHECK(Givable(20, 20, 8) == 12);
    CHECK(Givable(5, 5, 8) == 0);
    CHECK(Givable(20, 5, 8) == 5);   // the rest is soulbound
}

TEST_CASE("RemoteGet: whole stacks go first and at most one is split", "[remoteget]")
{
    CHECK((PickStacks(25, { 20, 5, 20 }) == std::vector<std::uint32_t>{ 20, 5, 0 }));
    CHECK((PickStacks(7, { 20, 10 }) == std::vector<std::uint32_t>{ 0, 7 }));
    CHECK((PickStacks(45, { 20, 5, 20 }) == std::vector<std::uint32_t>{ 20, 5, 20 }));
    CHECK((PickStacks(0, { 20 }) == std::vector<std::uint32_t>{ 0 }));
    std::vector<std::uint32_t> const stacks{ 20, 13, 7, 7, 1 };
    std::uint32_t const total = std::accumulate(stacks.begin(), stacks.end(), 0u);
    for (std::uint32_t take = 0; take <= total; ++take)
    {
        std::vector<std::uint32_t> const got = PickStacks(take, stacks);
        CHECK(std::accumulate(got.begin(), got.end(), 0u) == take);
        std::size_t split = 0;
        for (std::size_t i = 0; i < stacks.size(); ++i)
        {
            CHECK(got[i] <= stacks[i]);
            split += got[i] && got[i] < stacks[i] ? 1 : 0;
        }
        CHECK(split <= 1);
    }
}

TEST_CASE("Raid Inventory: what is never deleted", "[remoteget]")
{
    CHECK(std::string_view(KeptFromDelete({})).empty());
    CHECK(std::string_view(KeptFromDelete({ .in_trade = true })) == "trade");
    CHECK(std::string_view(KeptFromDelete({ .full_bag = true })) == "container");
    CHECK(std::string_view(KeptFromDelete({ .indestructible = true })) == "nodestroy");
    CHECK(std::string_view(KeptFromDelete({ .quest_uses = true })) == "need");
    CHECK(std::string_view(KeptFromDelete({ .hearthstone = true })) == "keep");
    CHECK(std::string_view(KeptFromDelete({ .busy = true })) == "reserved");
    CHECK(std::string_view(KeptFromDelete({ .upgrade = true })) == "upgrade");
    // the reason that cannot change by waiting comes first
    CHECK(std::string_view(KeptFromDelete({ .indestructible = true, .busy = true, .upgrade = true })) == "nodestroy");
}
