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

#include "../../src/modules/PlayerbotV2/Combat/LazyPress.h"

using namespace Playerbot::LazyPress;

TEST_CASE("A refused spell is left out until its time runs out, for that player only", "[ClassicLazyPress]")
{
    BlockStore s;
    s.Block(1, 78, 1000, 3000);
    CHECK(s.Blocked(1, 78, 1000));
    CHECK(s.Blocked(1, 78, 3999));
    CHECK_FALSE(s.Blocked(1, 78, 4000));
    CHECK_FALSE(s.Blocked(2, 78, 1000));                // another player
    CHECK_FALSE(s.Blocked(1, 772, 1000));               // another spell
}

TEST_CASE("A block for one unit holds for that unit only", "[ClassicLazyPress]")
{
    BlockStore s;
    s.Block(1, 116, 0, 10000, 555);                     // Frostbolt refused: the target is immune
    CHECK(s.Blocked(1, 116, 100, { 555 }));
    CHECK(s.Blocked(1, 116, 100, { 9, 555 }));          // still the healee or the target
    CHECK_FALSE(s.Blocked(1, 116, 100, { 777 }));       // another target: cast it again
    CHECK_FALSE(s.Blocked(1, 116, 100));

    int n = 0;
    s.Block(1, 133, 0, 3000);                           // a block for every unit
    s.ForEachBlocked(1, 100, { 777 }, [&](uint32_t key) { CHECK(key == 133); ++n; });
    CHECK(n == 1);
}

TEST_CASE("Blocks survive the wrap of the game clock and are swept when they run out", "[ClassicLazyPress]")
{
    BlockStore s;
    uint32_t const near_wrap = 0xFFFFF000u;
    s.Block(1, 78, near_wrap, 6000);                    // runs out past the wrap
    CHECK(s.Blocked(1, 78, near_wrap + 1000));
    CHECK(s.Blocked(1, 78, 0x00000100u));               // the clock wrapped, the block still holds
    CHECK_FALSE(s.Blocked(1, 78, 0x00002000u));         // and then runs out (it never sticks for 49 days)

    BlockStore t;
    t.Block(1, 78, 0, 3000);
    t.Block(2, 78, 0, 3000);
    CHECK(t.Players() == 2);
    t.Block(3, 78, BlockStore::kSweepMs, 3000);         // a minute on: the next block sweeps the stale players away
    CHECK(t.Players() == 1);
}

TEST_CASE("The player is told at most once every few seconds", "[ClassicLazyPress]")
{
    TellThrottle t(3000);
    CHECK(t.Allow(1, 10000));
    CHECK_FALSE(t.Allow(1, 11000));
    CHECK(t.Allow(2, 11000));                           // another player
    CHECK(t.Allow(1, 13000));
}

TEST_CASE("Before orders times across the wrap", "[ClassicLazyPress]")
{
    CHECK(Before(1, 2));
    CHECK_FALSE(Before(2, 2));
    CHECK(Before(0xFFFFFFF0u, 0x10u));
    CHECK_FALSE(Before(0x10u, 0xFFFFFFF0u));
}
