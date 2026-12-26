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

#include "../../src/modules/PlayerbotV2/Bot/WardrobeRules.h"

using namespace Playerbot::V2::Wardrobe;

TEST_CASE("Wardrobe: slots", "[wardrobe]")
{
    CHECK(FitsSlot(0, 1));
    CHECK(FitsSlot(4, 20));         // a robe is a chest
    CHECK(FitsSlot(16, 14));        // shield
    CHECK_FALSE(FitsSlot(16, 17));  // no two-hander in the off hand
    CHECK_FALSE(FitsSlot(0, 3));
    CHECK_FALSE(IsLookSlot(1));     // neck
    CHECK_FALSE(IsLookSlot(12));    // trinket
    for (std::uint8_t s : kSlots)
        CHECK(IsLookSlot(s));
}

TEST_CASE("Wardrobe: only what the class can wear", "[wardrobe]")
{
    Piece plate{ 4, 4, 5, -1 };
    CHECK(ClassMayWear(plate, 1, 4, 0));
    CHECK_FALSE(ClassMayWear(plate, 8, 1, 0));      // a mage in plate
    CHECK(ClassMayWear(Piece{ 4, 1, 5, -1 }, 1, 4, 0));    // a warrior in cloth
    CHECK(ClassMayWear(Piece{ 4, 1, 16, -1 }, 8, 1, 0));   // cloaks are for all
    CHECK(ClassMayWear(Piece{ 4, 6, 14, -1 }, 7, 3, 0));   // a shaman's shield
    CHECK_FALSE(ClassMayWear(Piece{ 4, 6, 14, -1 }, 5, 1, 0));
    CHECK(ClassMayWear(Piece{ 2, 15, 13, -1 }, 4, 2, 1u << 15));
    CHECK_FALSE(ClassMayWear(Piece{ 2, 8, 17, -1 }, 4, 2, 1u << 15));
    CHECK_FALSE(ClassMayWear(Piece{ 4, 1, 1, 1 << 7 }, 5, 1, 0));   // a mage-only hat on a priest
    CHECK_FALSE(ClassMayWear(plate, 0, 4, 0));
}

TEST_CASE("Wardrobe: the wire list is read strictly", "[wardrobe]")
{
    bool bad = false;
    auto const looks = ParseLooks("0:16866;4:0;0:22418", bad);
    CHECK_FALSE(bad);
    REQUIRE(looks.size() == 2);
    CHECK(looks[0] == std::pair<std::uint8_t, std::uint32_t>{ 4, 0 });
    CHECK(looks[1] == std::pair<std::uint8_t, std::uint32_t>{ 0, 22418 });
    for (char const* text : { "1:5", "0", "0:", ":5", "0:12x", "0:1234567890", "300:5" })
    {
        bad = false;
        CHECK(ParseLooks(text, bad).empty());
        CHECK(bad);
    }
}
