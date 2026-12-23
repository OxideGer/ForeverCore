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

#include "BattlegroundTeamSize.h"

TEST_CASE("Battleground team size: the setting only raises the maximum", "[battleground][teamsize]")
{
    CHECK(BattlegroundTeamSize::ResolveMax(10, 0) == 10);    // not set
    CHECK(BattlegroundTeamSize::ResolveMax(10, 40) == 40);   // Warsong Gulch
    CHECK(BattlegroundTeamSize::ResolveMax(15, 40) == 40);   // Arathi Basin
    CHECK(BattlegroundTeamSize::ResolveMax(15, 5) == 15);    // never lowered
}

TEST_CASE("Battleground team size: the minimum never exceeds the team size", "[battleground][teamsize]")
{
    CHECK(BattlegroundTeamSize::ResolveMin(5, 0, 40) == 5);     // not set
    CHECK(BattlegroundTeamSize::ResolveMin(5, 20, 40) == 20);   // raised
    CHECK(BattlegroundTeamSize::ResolveMin(20, 10, 40) == 10);  // lowered
    CHECK(BattlegroundTeamSize::ResolveMin(5, 20, 10) == 10);   // above the team size: full teams
}
