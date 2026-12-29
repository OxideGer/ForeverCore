#include "tc_catch2.h"

#include "../../src/server/game/Spells/ClassicDiminish.h"

using ClassicDiminish::GroupOf;

TEST_CASE("Polymorph, Sap, Gouge and Freezing Trap share one category", "[ClassicDiminish]")
{
    CHECK(GroupOf(118, 16) == DIMINISHING_INCAPACITATE);
    CHECK(GroupOf(118, 16) == GroupOf(6770, 16));
}

TEST_CASE("Kidney Shot and stuns off a chance on hit stand apart from controlled stuns", "[ClassicDiminish]")
{
    CHECK(GroupOf(1833, 4) == DIMINISHING_STUN);
    CHECK(GroupOf(408, 128) == DIMINISHING_KIDNEY_SHOT);
    CHECK(GroupOf(12355, 512) == DIMINISHING_TRIGGER_STUN);
}

TEST_CASE("Roots off a chance on hit diminish with each other, whether the data has their type or not", "[ClassicDiminish]")
{
    CHECK(GroupOf(19306, 1024) == DIMINISHING_TRIGGER_ROOT);
    CHECK(GroupOf(12494, 0) == DIMINISHING_TRIGGER_ROOT);
    CHECK(GroupOf(339, 1) == DIMINISHING_ROOT);
}

TEST_CASE("A spell with no type has no diminishing returns", "[ClassicDiminish]")
{
    CHECK(GroupOf(2094, 0) == DIMINISHING_NONE);
    CHECK(GroupOf(1725, 256) == DIMINISHING_NONE);
}
