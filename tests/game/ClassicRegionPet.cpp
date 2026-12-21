#include "tc_catch2.h"
#include "../../src/modules/PlayerbotV2/Bot/World/RegionPet.h"

using namespace Playerbot::V2::World;

TEST_CASE("RegionPet: the wished family, else the best", "[regionpet]")
{
    std::vector<RegionBeast> const elwynn{ { 113, 5, 2000 }, { 118, 1, 2000 }, { 822, 4, 2000 }, { 30, 3, 2000 } };
    CHECK(PickRegionPet(elwynn, 4, 22, 0) == 822u);   // the bear
    CHECK(PickRegionPet(elwynn, 0, 22, 0) == 30u);    // the spider hits hardest
    CHECK(PickRegionPet(elwynn, 2, 22, 0) == 30u);    // no cat here
    CHECK(PickRegionPet({}, 4, 22, 0) == 0u);
}

TEST_CASE("RegionPet: the faster of two equals, then the lower entry", "[regionpet]")
{
    CHECK(PickRegionPet({ { 10, 2, 2000 }, { 11, 2, 1500 } }, 0, 30, 0) == 11u);
    CHECK(PickRegionPet({ { 12, 2, 2000 }, { 11, 2, 2000 } }, 0, 30, 0) == 11u);
}

TEST_CASE("RegionPet: any beast from 60 on", "[regionpet]")
{
    std::vector<RegionBeast> const b{ { 1, 5, 2000 }, { 2, 2, 2000 }, { 3, 4, 2000 } };
    CHECK(PickRegionPet(b, 2, 59, 0) == 2u);
    CHECK(PickRegionPet(b, 2, 60, 0) == 1u);
    CHECK(PickRegionPet(b, 2, 60, 5) == 3u);
}

TEST_CASE("RegionPet: the config list", "[regionpet]")
{
    auto const m = ParseRegionFamilies("12:4, 40:1,x:3,7,,10: 3 ");
    CHECK(m.size() == 3u);
    CHECK(m.at(12) == 4u);
    CHECK(m.at(40) == 1u);
    CHECK(m.at(10) == 3u);
    CHECK(ParseRegionFamilies("").empty());
}
