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
#include "Formulas.h"

// Bots.XP.DisableGroupPenalty (KillRewarder): a member's kill XP share = group rate(count) * own level / level sum. Disabled, count and
// level sum are the whole party in range; enabled, Trinity::XP::GroupShareWithoutBots counts the real players plus the member itself.
namespace
{
    struct Member
    {
        uint8 Level;
        bool Bot;
    };

    // share of `self` in a 5 man party (not a raid), with or without the option
    float Share(std::initializer_list<Member> party, Member self, bool disablePenalty)
    {
        uint32 count = 0, sumLevel = 0, botCount = 0, botSumLevel = 0;
        for (Member const& m : party)
        {
            ++count;
            sumLevel += m.Level;
            if (m.Bot)
            {
                ++botCount;
                botSumLevel += m.Level;
            }
        }
        if (disablePenalty && botCount)
        {
            Trinity::XP::GroupShareBase const base = Trinity::XP::GroupShareWithoutBots(count, sumLevel, botCount, botSumLevel, self.Bot,
                self.Level);
            count = base.Count;
            sumLevel = base.SumLevel;
        }
        return Trinity::XP::xp_in_group_rate(count, false) * float(self.Level) / float(sumLevel);
    }

    constexpr Member P{ 20, false };
    constexpr Member B{ 20, true };
}

TEST_CASE("Bot group XP penalty: disabled keeps the party split", "[BotGroupXpPenalty]")
{
    // solo-sized and real-player parties: the option changes nothing
    REQUIRE(Share({ P, P, P, P, P }, P, false) == Catch::Approx(1.4f / 5));
    REQUIRE(Share({ P, P, P, P, P }, P, true) == Catch::Approx(1.4f / 5));
    // bots count like any member while it is off
    REQUIRE(Share({ P, B }, P, false) == Catch::Approx(1.1f / 2));
    REQUIRE(Share({ P, B, B, B, B }, P, false) == Catch::Approx(1.4f / 5));
    REQUIRE(Share({ P, P, B, B, B }, B, false) == Catch::Approx(1.4f / 5));
}

TEST_CASE("Bot group XP penalty: enabled leaves the bots out", "[BotGroupXpPenalty]")
{
    // 1 player + 1 bot, 1 player + 4 bots: solo XP for the player
    REQUIRE(Share({ P, B }, P, true) == Catch::Approx(1.0f));
    REQUIRE(Share({ P, B, B }, P, true) == Catch::Approx(1.0f));
    REQUIRE(Share({ P, B, B, B, B }, P, true) == Catch::Approx(1.0f));
    // mixed: the players split as a party of players only
    REQUIRE(Share({ P, P, B }, P, true) == Catch::Approx(Share({ P, P }, P, false)));
    REQUIRE(Share({ P, P, P, B, B }, P, true) == Catch::Approx(Share({ P, P, P }, P, false)));
    // a bot gets what it would as the only bot among the players
    REQUIRE(Share({ P, B, B, B, B }, B, true) == Catch::Approx(Share({ P, B }, B, false)));
    REQUIRE(Share({ P, P, P, B, B }, B, true) == Catch::Approx(Share({ P, P, P, B }, B, false)));
}

TEST_CASE("Bot group XP penalty: levels stay in the split", "[BotGroupXpPenalty]")
{
    Member const low{ 10, false }, high{ 30, false }, highBot{ 60, true };
    // a high bot no longer takes the share of the level sum, the real players split by their own levels
    REQUIRE(Share({ low, high, highBot }, low, true) == Catch::Approx(1.1f * 10 / 40));
    REQUIRE(Share({ low, high, highBot }, high, true) == Catch::Approx(1.1f * 30 / 40));
}

TEST_CASE("Bot group XP penalty: no real player in range", "[BotGroupXpPenalty]")
{
    // bots only: each counted as alone
    Trinity::XP::GroupShareBase base = Trinity::XP::GroupShareWithoutBots(3, 60, 3, 60, true, 20);
    REQUIRE(base.Count == 1);
    REQUIRE(base.SumLevel == 20);
    // a real player outside the count (dead, not the killer) among bots: no division by zero
    base = Trinity::XP::GroupShareWithoutBots(2, 40, 2, 40, false, 20);
    REQUIRE(base.Count == 1);
    REQUIRE(base.SumLevel == 20);
}
