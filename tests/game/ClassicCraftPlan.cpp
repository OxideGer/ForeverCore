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

#include "../../src/modules/PlayerbotV2/Bot/CraftPlan.h"
#include "../../src/modules/PlayerbotV2/Bot/ProfessionTraining.h"

#include <map>
#include <set>

using namespace Playerbot::V2::CraftPlan;
namespace pt = Playerbot::V2::ProfessionTraining;

namespace {

enum Items : std::uint32_t { COPPER_ORE = 1, TIN_ORE, COPPER_BAR, TIN_BAR, BRONZE_BAR, FLUX, HAMMER, SWORD, HILT, LEATHER, RING_A, RING_B };

struct Realm
{
    std::map<std::uint32_t, std::uint32_t> bags;
    std::map<std::uint32_t, std::vector<Recipe>> book;
    std::set<std::pair<std::uint32_t, Source>> sources;
    std::uint32_t auction_stock = 1000;

    Realm()
    {
        book[COPPER_BAR] = { { 101, COPPER_BAR, 1, { { COPPER_ORE, 1 } } } };
        book[TIN_BAR]    = { { 102, TIN_BAR, 1, { { TIN_ORE, 1 } } } };
        book[BRONZE_BAR] = { { 103, BRONZE_BAR, 2, { { COPPER_BAR, 1 }, { TIN_BAR, 1 } } } };
        book[HILT]       = { { 104, HILT, 1, { { COPPER_BAR, 2 }, { HAMMER, 1, true } } } };
        book[SWORD]      = { { 105, SWORD, 1, { { HILT, 1 }, { BRONZE_BAR, 5 }, { FLUX, 2 }, { HAMMER, 1, true } } } };
        sources = { { COPPER_ORE, Source::Gather }, { TIN_ORE, Source::Gather }, { FLUX, Source::Vendor } };
        bags[HAMMER] = 1;
    }

    Plan Ask(std::uint32_t item, std::uint32_t count)
    {
        World w;
        w.have = [this](std::uint32_t i) { auto it = bags.find(i); return it == bags.end() ? 0u : it->second; };
        w.recipes = [this](std::uint32_t i) { auto it = book.find(i); return it == book.end() ? nullptr : &it->second; };
        w.can = [this](std::uint32_t i, std::uint32_t n, Source s) { return sources.count({ i, s }) && (s != Source::Auction || n <= auction_stock); };
        return Make(w, item, count);
    }
};

std::uint32_t CountOf(Plan const& p, std::uint32_t item, Source s)
{
    std::uint32_t n = 0;
    for (Step const& x : p.steps)
        if (x.item == item && x.source == s)
            n += x.count;
    return n;
}

} // namespace

TEST_CASE("CraftPlan: parts are gathered and made before the item", "[craftplan]")
{
    Realm r;
    Plan const p = r.Ask(SWORD, 1);
    REQUIRE(p.ok);
    // 2 bars for the hilt, 3 for 6 bronze
    CHECK(CountOf(p, COPPER_ORE, Source::Gather) == 5);
    CHECK(CountOf(p, TIN_ORE, Source::Gather) == 3);
    CHECK(CountOf(p, FLUX, Source::Vendor) == 2);
    CHECK(CountOf(p, BRONZE_BAR, Source::Craft) == 6);
    CHECK(p.steps.back().item == SWORD);
    CHECK(p.steps.back().spell == 105);
    // worked front to back, every recipe finds its parts
    std::map<std::uint32_t, std::uint32_t> bags = r.bags;
    for (Step const& s : p.steps)
    {
        if (s.source == Source::Craft)
        {
            Recipe const& rec = r.book[s.item].front();
            for (Part const& part : rec.parts)
            {
                std::uint32_t const need = part.tool ? part.count : part.count * (s.count / rec.yield);
                REQUIRE(bags[part.item] >= need);
                if (!part.tool)
                    bags[part.item] -= need;
            }
        }
        bags[s.item] += s.count;
    }
    CHECK(bags[SWORD] == 1);
}

TEST_CASE("CraftPlan: what the bot carries is used first", "[craftplan]")
{
    Realm r;
    r.bags[BRONZE_BAR] = 5;
    r.bags[COPPER_BAR] = 1;
    r.bags[FLUX] = 10;
    Plan const p = r.Ask(SWORD, 1);
    REQUIRE(p.ok);
    CHECK(CountOf(p, COPPER_ORE, Source::Gather) == 1);
    CHECK(CountOf(p, TIN_ORE, Source::Gather) == 0);
    CHECK(CountOf(p, FLUX, Source::Vendor) == 0);
    CHECK(CountOf(p, BRONZE_BAR, Source::Craft) == 0);
}

TEST_CASE("CraftPlan: a missing tool is bought once", "[craftplan]")
{
    Realm r;
    r.bags.erase(HAMMER);
    CHECK_FALSE(r.Ask(SWORD, 3).ok);
    r.sources.insert({ HAMMER, Source::Vendor });
    Plan const p = r.Ask(SWORD, 3);
    REQUIRE(p.ok);
    CHECK(CountOf(p, HAMMER, Source::Vendor) == 1);
}

TEST_CASE("CraftPlan: the auction house is the last resort", "[craftplan]")
{
    Realm r;
    for (std::uint32_t const i : { SWORD, HILT, BRONZE_BAR, COPPER_BAR, TIN_BAR, COPPER_ORE, TIN_ORE, FLUX })
        r.sources.insert({ i, Source::Auction });
    SECTION("never when the plan works without it")
    {
        Plan const p = r.Ask(SWORD, 1);
        REQUIRE(p.ok);
        for (Step const& s : p.steps)
            CHECK(s.source != Source::Auction);
    }
    SECTION("only for the part nothing else gives")
    {
        r.sources.erase({ TIN_ORE, Source::Gather });
        Plan const p = r.Ask(SWORD, 1);
        REQUIRE(p.ok);
        CHECK(CountOf(p, TIN_ORE, Source::Auction) == 3);
        CHECK(CountOf(p, SWORD, Source::Auction) == 0);
        CHECK(CountOf(p, COPPER_ORE, Source::Gather) == 5);
        // bought after everything else is fetched
        CHECK(p.steps[2].source == Source::Auction);
    }
    SECTION("the item itself when its recipe is unknown")
    {
        r.book.erase(SWORD);
        Plan const p = r.Ask(SWORD, 1);
        REQUIRE(p.ok);
        CHECK(p.steps.size() == 1);
        CHECK(p.steps[0].source == Source::Auction);
    }
    SECTION("not when too few are listed")
    {
        r.sources = { { TIN_ORE, Source::Auction }, { COPPER_ORE, Source::Gather }, { FLUX, Source::Vendor } };
        r.auction_stock = 2;
        Plan const p = r.Ask(SWORD, 1);
        CHECK_FALSE(p.ok);
        CHECK(p.missing == std::vector<std::uint32_t>{ TIN_ORE });
    }
}

TEST_CASE("CraftPlan: no plan names what is missing, circles end", "[craftplan]")
{
    Realm r;
    r.sources.erase({ FLUX, Source::Vendor });
    r.sources.erase({ TIN_ORE, Source::Gather });
    Plan const p = r.Ask(SWORD, 1);
    CHECK_FALSE(p.ok);
    CHECK(p.steps.empty());
    CHECK(p.missing.size() == 2);

    r.book[RING_A] = { { 1, RING_A, 1, { { RING_B, 1 } } } };
    r.book[RING_B] = { { 2, RING_B, 1, { { RING_A, 1 } } } };
    CHECK_FALSE(r.Ask(RING_A, 1).ok);
    CHECK_FALSE(r.Ask(LEATHER, 1).ok);
    CHECK_FALSE(r.Ask(SWORD, 0).ok);
}

TEST_CASE("ProfessionTraining: the next rank at the cap", "[craftplan]")
{
    CHECK(pt::DueRank(75, 75, 10) == 2);
    CHECK(pt::DueRank(74, 75, 60) == 0);
    CHECK(pt::DueRank(75, 75, 9) == 0);
    CHECK(pt::DueRank(150, 150, 20) == 3);
    CHECK(pt::DueRank(225, 225, 34) == 0);
    CHECK(pt::DueRank(225, 225, 35) == 4);
    CHECK(pt::DueRank(300, 300, 60) == 0);   // Artisan is the last one
    CHECK(pt::DueRank(0, 0, 60) == 0);       // does not have the profession
    pt::Profession const* smith = pt::Find(164);
    REQUIRE(smith);
    CHECK(pt::RankOf(*smith, 3538) == 3);
    CHECK(pt::RankOf(*smith, 1) == 0);
    CHECK(pt::Find(755) == nullptr);
}

TEST_CASE("CraftPlan: the guild bank before the road, fish before the kitchen", "[craftplan]")
{
    Realm r;
    r.sources.insert({ COPPER_BAR, Source::Bank });
    r.sources.insert({ COPPER_BAR, Source::Vendor });
    Plan p = r.Ask(COPPER_BAR, 5);
    CHECK(CountOf(p, COPPER_BAR, Source::Bank) == 5);
    CHECK(CountOf(p, COPPER_ORE, Source::Gather) == 0);

    r.sources.insert({ COPPER_BAR, Source::Mail });
    CHECK(CountOf(r.Ask(COPPER_BAR, 5), COPPER_BAR, Source::Mail) == 5);   // what is its own comes first

    enum : std::uint32_t { RAW = 50, COOKED };
    r.book[COOKED] = { { 150, COOKED, 1, { { RAW, 1 } } } };
    r.sources.insert({ RAW, Source::Fish });
    p = r.Ask(COOKED, 3);
    CHECK(CountOf(p, RAW, Source::Fish) == 3);
    CHECK(CountOf(p, COOKED, Source::Craft) == 3);
    REQUIRE(!p.steps.empty());
    CHECK(p.steps.front().source == Source::Fish);
}

TEST_CASE("ProfessionTraining: the bandages' own line is First Aid", "[craftplan]")
{
    CHECK(pt::MainLine(2942) == 129);
    CHECK(pt::MainLine(129) == 129);
    CHECK(pt::MainLine(197) == 197);
    CHECK(pt::Find(pt::MainLine(2942)) != nullptr);
    for (std::size_t i = 1; i < std::size(pt::kBandages); ++i)
        CHECK(pt::kBandages[i].skill > pt::kBandages[i - 1].skill);
}
