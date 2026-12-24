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
    CHECK(run.Update(B, 5, 5) == Event::None);
    CHECK(run.GetTier() == Tier::Casual);
    CHECK(run.Update(B, 6, 6) == Event::TierRaised);
    CHECK(run.GetTier() == Tier::Challenging);
    CHECK(run.Choose(B, Tier::Casual, false, false) == ChoiceResult::BelowMinimum);
    CHECK(run.Choose(B, Tier::Casual, false, true) == ChoiceResult::BelowMinimum);
    CHECK(run.Choose(B, Tier::Mythic, false, false) == ChoiceResult::Ok);
    CHECK(run.Choose(B, Tier::Hard, false, false) == ChoiceResult::Ok);
    CHECK(run.Update(B, 6, 6) == Event::None);
    CHECK(run.GetTier() == Tier::Hard);
    CHECK(run.Update(B, 5, 5) == Event::None);   // one leaves: the choice stays
    CHECK(run.GetTier() == Tier::Hard);
}

TEST_CASE("DungeonAscension: the first boss locks the tier, not the first fight", "[dungeonascension]")
{
    Run run;
    run.Update(B, 6, 6);
    run.Engage(1000);
    CHECK(run.IsActive());
    CHECK_FALSE(run.IsLocked());
    CHECK(run.Choose(B, Tier::Heroic, true, false) == ChoiceResult::Fighting);
    CHECK(run.Choose(B, Tier::Heroic, false, false) == ChoiceResult::Ok);
    CHECK(run.Update(B, 21, 21) == Event::TierRaised);      // the group size still raises it, long after the first fight
    CHECK(run.GetTier() == Tier::VeryHard);
    CHECK(run.Update(B, 6, 6) == Event::None);              // and it does not sink in the middle of a run
    CHECK(run.GetTier() == Tier::VeryHard);

    CHECK(run.BossKilled() == Event::Locked);
    CHECK(run.BossKilled() == Event::None);
    CHECK(run.IsLocked());
    CHECK(run.Choose(B, Tier::Mythic, false, false) == ChoiceResult::Locked);
    CHECK(run.Update(B, 40, 40) == Event::None);
    CHECK(run.GetTier() == Tier::VeryHard);
}

TEST_CASE("DungeonAscension: a game master changes a locked tier", "[dungeonascension]")
{
    Run run;
    run.Update(B, 5, 5);
    run.Engage(1000);
    run.BossKilled();
    CHECK(run.Choose(B, Tier::Hard, false, false) == ChoiceResult::Locked);
    CHECK(run.Choose(B, Tier::Hard, true, true) == ChoiceResult::Ok);
    CHECK(run.GetTier() == Tier::Hard);
    CHECK(run.IsLocked());
    CHECK(run.Update(B, 5, 5) == Event::None);
    CHECK(run.GetTier() == Tier::Hard);
}

TEST_CASE("DungeonAscension: a wipe keeps choice and lock, the last boss frees both", "[dungeonascension]")
{
    Run run;
    run.Update(B, 6, 6);
    run.Choose(B, Tier::Heroic, false, false);
    run.Engage(1000);
    CHECK(run.Update(B, 6, 1) == Event::None);  // one survivor is not a wipe
    CHECK(run.IsActive());
    CHECK(run.Update(B, 6, 0) == Event::None);
    CHECK_FALSE(run.IsActive());
    CHECK(run.GetTier() == Tier::Heroic);
    run.Update(B, 0, 0);                        // all release their spirits and are outside for a moment
    run.Update(B, 6, 6);
    CHECK(run.GetTier() == Tier::Heroic);
    CHECK(run.Choose(B, Tier::Hard, false, false) == ChoiceResult::Ok);

    run.Engage(2000);
    run.BossKilled();
    run.Update(B, 6, 0);
    run.Update(B, 0, 0);
    CHECK(run.IsLocked());
    CHECK(run.GetTier() == Tier::Hard);
    CHECK(run.Choose(B, Tier::Mythic, false, false) == ChoiceResult::Locked);

    run.Update(B, 6, 6);
    CHECK(run.Finish(B) == Event::None);        // nobody has fought since the wipe
    run.Engage(3000);
    CHECK(run.Finish(B) == Event::Finished);
    CHECK(run.Finish(B) == Event::None);
    CHECK_FALSE(run.IsLocked());
    CHECK(run.GetTier() == Tier::Challenging);
}

TEST_CASE("DungeonAscension: nobody joins a boss fight or a locked tier made for fewer", "[dungeonascension]")
{
    Run run;
    run.Update(B, 5, 5);
    CHECK(run.CanEnter(B, 5, false, 0));
    run.Engage(1000);

    // the grace time: companions still loading in are let in
    CHECK(run.CanEnter(B, 5, true, 2000));
    CHECK(run.Update(B, 7, 7) == Event::TierRaised);

    // afterwards not during a boss fight; between the fights the tier rises with everyone who comes
    Factors const before = run.GetFactors(B);
    CHECK_FALSE(run.CanEnter(B, 7, true, Late));
    CHECK(run.CanEnter(B, 7, false, Late));
    CHECK(run.CanEnter(B, 10, false, Late));
    run.Update(B, 9, 9);
    CHECK(run.GetFactors(B).Health > before.Health);

    // who died or lost the connection comes back, also during a boss fight; the enemies do not get weaker meanwhile
    Factors const full = run.GetFactors(B);
    run.Update(B, 4, 4);
    CHECK(run.GetFactors(B) == full);
    CHECK(run.CanEnter(B, 8, true, Late));

    // locked: only as many as the tier allows, also right after a wipe
    run.BossKilled();
    CHECK(run.CanEnter(B, 9, false, Late));
    run.Update(B, 10, 10);
    CHECK_FALSE(run.CanEnter(B, 10, false, Late));
    run.Update(B, 10, 0);
    CHECK_FALSE(run.CanEnter(B, 10, false, Late));
    run.Update(B, 0, 0);
    CHECK(run.CanEnter(B, 9, false, Late));
    CHECK_FALSE(run.CanEnter(B, 10, false, Late));

    // five on Mythic may call more, and the enemies grow with them
    Run mythic;
    mythic.Update(B, 5, 5);
    mythic.Choose(B, Tier::Mythic, false, false);
    mythic.Engage(1000);
    mythic.BossKilled();
    CHECK(mythic.CanEnter(B, 39, false, Late));
    mythic.Update(B, 40, 40);
    CHECK(mythic.GetFactors(B) == B.For(Tier::Mythic, 40));
}

TEST_CASE("DungeonAscension: the configured size only raises what an instance lets in", "[dungeonascension]")
{
    CHECK(PlayerCapacity(true, 5, 40) == 40);
    CHECK(PlayerCapacity(true, 5, 10) == 10);
    CHECK(PlayerCapacity(true, 5, 0) == 5);         // 0: the map's own count
    CHECK(PlayerCapacity(true, 40, 20) == 40);      // never lowered
    CHECK(PlayerCapacity(true, 5, 100) == MaxGroupSize);
    CHECK(MinGroupSize == 5);
    CHECK(MaxGroupSize == 40);
    for (uint32_t members = 0; members < MinGroupSize; ++members)
        CHECK(Balance().For(Tier::Casual, members) == Balance().For(Tier::Casual, MinGroupSize));
    CHECK(PlayerCapacity(false, 5, 40) == 5);       // switched off: nothing changes
}
