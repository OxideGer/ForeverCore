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

#include "ClassicCrowdControlBreak.h"

TEST_CASE("Damage breaks a root or fear by chance, by the target's level", "[ClassicCrowdControlBreak]")
{
    using namespace ClassicCrowdControlBreak;

    CHECK(CertainDamage(1) == 50);
    CHECK(CertainDamage(8) == 50);
    CHECK(CertainDamage(9) == 75);
    CHECK(CertainDamage(40) == 850);
    CHECK(CertainDamage(60) == 1350);

    CHECK(Chance(40, 85) == Catch::Approx(10.0f));
    CHECK(Chance(40, 850) == Catch::Approx(100.0f));
    CHECK(Chance(40, 5000) == Catch::Approx(100.0f));
    CHECK(Chance(60, 0) == Catch::Approx(0.0f));
}
