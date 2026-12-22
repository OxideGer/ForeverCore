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

#include "../../src/modules/DungeonAscensionLoot/AscensionLootRules.h"

using namespace Ascension;

namespace
{
    LootBalance const L;
    constexpr uint32_t Corpse = 18;
}

TEST_CASE("DungeonAscensionLoot: a boss leaves more for bigger groups and higher tiers", "[dungeonascension]")
{
    CHECK(L.IsValid());

    // the original loot for up to five on Casual
    for (uint32_t members = 0; members <= 5; ++members)
        CHECK(L.WantedItems(Tier::Casual, members) == 0);

    CHECK(L.WantedItems(Tier::Challenging, 5) == 2);    // raised by hand, and no rounding error in 5 x 0.4
    CHECK(L.WantedItems(Tier::Challenging, 6) == 3);
    CHECK(L.WantedItems(Tier::Challenging, 10) == 4);
    CHECK(L.WantedItems(Tier::Hard, 11) == 6);
    CHECK(L.WantedItems(Tier::Hard, 15) == 7);
    CHECK(L.WantedItems(Tier::Heroic, 16) == 8);
    CHECK(L.WantedItems(Tier::Heroic, 20) == 9);
    CHECK(L.WantedItems(Tier::VeryHard, 21) == 11);
    CHECK(L.WantedItems(Tier::VeryHard, 30) == 14);
    CHECK(L.WantedItems(Tier::Mythic, 31) == 15);
    CHECK(L.WantedItems(Tier::Mythic, 40) == Corpse);
}

TEST_CASE("DungeonAscensionLoot: never less with one more member or one tier up", "[dungeonascension]")
{
    for (std::size_t i = 1; i < TierCount; ++i)
        for (uint32_t members = 1; members <= 40; ++members)
        {
            CHECK(L.WantedItems(Tier(i), members + 1) >= L.WantedItems(Tier(i), members));
            CHECK(L.WantedItems(Tier(i), members) >= L.WantedItems(Tier(i - 1), members));
            CHECK(L.Tiers[i].TrashChance > L.Tiers[i - 1].TrashChance);
            CHECK(L.Tiers[i].BetterChance > L.Tiers[i - 1].BetterChance);
        }
}

TEST_CASE("DungeonAscensionLoot: the corpse is never overfilled and nothing is taken away", "[dungeonascension]")
{
    CHECK(ExtraItems(3, 1, 4, Corpse) == 2);
    CHECK(ExtraItems(2, 2, 5, Corpse) == 0);
    CHECK(ExtraItems(0, 1, 1, Corpse) == 0);
    CHECK(ExtraItems(18, 1, 4, Corpse) == 14);
    CHECK(ExtraItems(18, 1, 18, Corpse) == 0);
    CHECK(ExtraItems(18, 0, 25, Corpse) == 0);
}

TEST_CASE("DungeonAscensionLoot: copies only when nothing new is left", "[dungeonascension]")
{
    CHECK(MayAddCopy(0, 0));
    CHECK_FALSE(MayAddCopy(1, 0));
    CHECK_FALSE(MayAddCopy(1, 14));
    CHECK(MayAddCopy(1, 15));
    CHECK_FALSE(MayAddCopy(2, 15));
    CHECK(MayAddCopy(2, 30));
    CHECK_FALSE(MayAddCopy(3, 1000));
}

TEST_CASE("DungeonAscensionLoot: wrong settings are noticed", "[dungeonascension]")
{
    LootBalance balance;
    balance.ItemsPerMember = -1.0f;
    CHECK_FALSE(balance.IsValid());
    balance = LootBalance();
    balance.Tiers[3].TrashChance = 101.0f;
    CHECK_FALSE(balance.IsValid());
    balance = LootBalance();
    balance.Tiers[5].BetterChance = -1.0f;
    CHECK_FALSE(balance.IsValid());
}
