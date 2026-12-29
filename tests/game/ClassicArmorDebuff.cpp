#include "tc_catch2.h"

#include "../../src/server/game/Spells/ClassicArmorDebuff.h"

using ClassicArmorDebuff::Landing;
using ClassicArmorDebuff::OnLanding;

TEST_CASE("Faerie Fire and Curse of Recklessness take the place of a weapon's armor debuff and keep it off", "[ClassicArmorDebuff]")
{
    CHECK(OnLanding(9907, 17315, false) == Landing::Replaces);
    CHECK(OnLanding(770, 16928, true) == Landing::Replaces);      // rank 1 (175) against three stacks (495)
    CHECK(OnLanding(11717, 17315, false) == Landing::Replaces);
    CHECK(OnLanding(17315, 9907, true) == Landing::Refused);
    CHECK(OnLanding(16928, 11717, true) == Landing::Refused);
    CHECK(OnLanding(16928, 1265899, true) == Landing::Refused);
}

TEST_CASE("Faerie Fire and Curse of Recklessness stay beside each other", "[ClassicArmorDebuff]")
{
    CHECK(OnLanding(9907, 11717, false) == Landing::NoRule);
    CHECK(OnLanding(11717, 9907, false) == Landing::NoRule);
}

TEST_CASE("Dust Cloud gives way to an equal Faerie Fire but lands beside it", "[ClassicArmorDebuff]")
{
    CHECK(OnLanding(9907, 1265899, false) == Landing::Replaces);
    CHECK(OnLanding(770, 1265899, true) == Landing::NoRule);
    CHECK(OnLanding(1265899, 9907, false) == Landing::NoRule);
}

TEST_CASE("Only the druid's Faerie Fire removes the Dazzling Longsword's", "[ClassicArmorDebuff]")
{
    CHECK(OnLanding(9907, 13752, false) == Landing::Replaces);
    CHECK(OnLanding(11717, 13752, false) == Landing::NoRule);
    CHECK(OnLanding(13752, 9907, true) == Landing::NoRule);
}

TEST_CASE("Expose Armor wins over Sunder Armor at any amount, weapon debuffs stay beside Sunder Armor", "[ClassicArmorDebuff]")
{
    CHECK(OnLanding(8647, 7386, true) == Landing::Replaces);
    CHECK(OnLanding(7386, 8647, false) == Landing::Refused);
    CHECK(OnLanding(17315, 7386, true) == Landing::NoRule);
    CHECK(OnLanding(7386, 17315, false) == Landing::NoRule);
}
