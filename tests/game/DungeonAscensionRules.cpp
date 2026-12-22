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

#include "../../src/modules/DungeonAscension/AscensionRules.h"

using namespace Ascension;

namespace
{
    Balance const B;
    constexpr uint64_t Late = 1000 + 60000;  // the grace time of a run started at 1000 is over
}

TEST_CASE("DungeonAscension: the group size sets the lowest tier", "[dungeonascension]")
{
    CHECK(B.IsValid());
    CHECK(B.MinimumTier(0) == Tier::Casual);
    CHECK(B.MinimumTier(1) == Tier::Casual);
    CHECK(B.MinimumTier(5) == Tier::Casual);
    CHECK(B.MinimumTier(6) == Tier::Challenging);
    CHECK(B.MinimumTier(10) == Tier::Challenging);
    CHECK(B.MinimumTier(11) == Tier::Hard);
    CHECK(B.MinimumTier(16) == Tier::Heroic);
    CHECK(B.MinimumTier(20) == Tier::Heroic);
    CHECK(B.MinimumTier(21) == Tier::VeryHard);
    CHECK(B.MinimumTier(30) == Tier::VeryHard);
    CHECK(B.MinimumTier(31) == Tier::Mythic);
    CHECK(B.MinimumTier(40) == Tier::Mythic);
}

TEST_CASE("DungeonAscension: enemies grow with tier and group, but stay beatable", "[dungeonascension]")
{
    CHECK(B.For(Tier::Casual, 1) == B.For(Tier::Casual, 5));
    CHECK(B.For(Tier::Casual, 5).Health == Catch::Approx(1.25f));
    CHECK(B.For(Tier::Mythic, 40).Health == Catch::Approx(29.03f).margin(0.05));
    CHECK(B.For(Tier::Mythic, 40).Damage == Catch::Approx(3.69f).margin(0.02));

    for (uint32_t members = 1; members <= 40; ++members)
        for (std::size_t t = 0; t < TierCount; ++t)
        {
            Factors const f = B.For(Tier(t), members);
            // health per member, against a normal enemy for five: how much longer the fight takes
            CHECK(f.Health / (std::max(members, 5u) / 5.0f) <= 5.51f);
            if (t)
            {
                CHECK(f.Health > B.For(Tier(t - 1), members).Health);
                CHECK(f.Damage > B.For(Tier(t - 1), members).Damage);
            }
            if (members > 5)
                CHECK(f.Health > B.For(Tier(t), members - 1).Health);
        }

    Balance extreme;
    extreme.Tiers[5].Health = 1000.0f;
    extreme.Tiers[5].Damage = 1000.0f;
    CHECK(extreme.For(Tier::Mythic, 40).Health == 40.0f);
    CHECK(extreme.For(Tier::Mythic, 40).Damage == 6.0f);
}

TEST_CASE("DungeonAscension: a broken configuration is noticed", "[dungeonascension]")
{
    Balance b;
    b.Tiers[2].MinMembers = 6;
    CHECK_FALSE(b.IsValid());
    b = Balance();
    b.Tiers[0].MinMembers = 2;
    CHECK_FALSE(b.IsValid());
    b = Balance();
    b.Tiers[3].Health = 0.0f;
    CHECK_FALSE(b.IsValid());
    b = Balance();
    b.HealthExponent = 1.5f;
    CHECK_FALSE(b.IsValid());
}

TEST_CASE("DungeonAscension: the tier can be raised but not lowered below the minimum", "[dungeonascension]")
{
    Run run;
    CHECK(run.Update(B, 5, 5, 0) == Event::None);
    CHECK(run.GetTier() == Tier::Casual);
    CHECK(run.Update(B, 6, 6, 0) == Event::TierRaised);
    CHECK(run.GetTier() == Tier::Challenging);
    CHECK(run.Choose(B, Tier::Casual) == ChoiceResult::BelowMinimum);
    CHECK(run.Choose(B, Tier::Mythic) == ChoiceResult::Ok);
    CHECK(run.Choose(B, Tier::Hard) == ChoiceResult::Ok);
    CHECK(run.Update(B, 6, 6, 0) == Event::None);
    CHECK(run.GetTier() == Tier::Hard);
    CHECK(run.Update(B, 5, 5, 0) == Event::None);   // one leaves: the choice stays
    CHECK(run.GetTier() == Tier::Hard);
}

TEST_CASE("DungeonAscension: a run locks the tier and a wipe or the last boss frees it", "[dungeonascension]")
{
    Run run;
    run.Update(B, 6, 6, 0);
    run.Choose(B, Tier::Heroic);
    CHECK(run.Engage(1000) == Event::Started);
    CHECK(run.Engage(1500) == Event::None);
    CHECK(run.Choose(B, Tier::Mythic) == ChoiceResult::RunActive);
    CHECK(run.Update(B, 6, 1, Late) == Event::None);    // one survivor is not a wipe
    CHECK(run.IsActive());
    CHECK(run.Update(B, 6, 0, Late) == Event::Wiped);
    CHECK_FALSE(run.IsActive());
    CHECK(run.GetTier() == Tier::Challenging);
    CHECK(run.Choose(B, Tier::VeryHard) == ChoiceResult::Ok);
    run.Engage(Late);
    CHECK(run.Finish(B) == Event::Finished);
    CHECK(run.Finish(B) == Event::None);
    CHECK(run.GetTier() == Tier::Challenging);

    // everyone left: the next group starts fresh, without a wipe message
    run.Choose(B, Tier::Mythic);
    run.Engage(Late);
    CHECK(run.Update(B, 0, 0, Late) == Event::None);
    CHECK_FALSE(run.IsActive());
    CHECK(run.GetTier() == Tier::Casual);
}

TEST_CASE("DungeonAscension: late members never get a fight made for fewer", "[dungeonascension]")
{
    Run run;
    run.Update(B, 5, 5, 0);
    run.Engage(1000);

    // the grace time: companions still loading in are let in and raise the tier
    CHECK(run.CanEnter(B, 5, true, 2000));
    CHECK(run.Update(B, 7, 7, 2000) == Event::TierRaised);
    CHECK(run.GetTier() == Tier::Challenging);

    // afterwards: up to the size of the tier, not during a boss fight, and the enemies follow
    Factors const before = run.GetFactors(B);
    CHECK_FALSE(run.CanEnter(B, 7, true, Late));
    CHECK(run.CanEnter(B, 7, false, Late));
    CHECK_FALSE(run.CanEnter(B, 10, false, Late));
    CHECK(run.Update(B, 10, 10, Late) == Event::None);
    CHECK(run.GetFactors(B).Health > before.Health);

    // who died or lost the connection comes back, also during a boss fight; the enemies do not get weaker meanwhile
    Factors const full = run.GetFactors(B);
    run.Update(B, 4, 4, Late);
    CHECK(run.GetFactors(B) == full);
    CHECK(run.CanEnter(B, 9, true, Late));

    // five on Mythic may call more, but the enemies grow with them
    Run mythic;
    mythic.Update(B, 5, 5, 0);
    mythic.Choose(B, Tier::Mythic);
    mythic.Engage(1000);
    CHECK(mythic.CanEnter(B, 39, false, Late));
    mythic.Update(B, 40, 40, Late);
    CHECK(mythic.GetFactors(B) == B.For(Tier::Mythic, 40));
}
