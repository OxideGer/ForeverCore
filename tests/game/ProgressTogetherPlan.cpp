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
#include "../../src/modules/ProgressTogether/PrerequisitePlan.h"
#include <map>
#include <set>

using namespace ProgressTogether;
using Ids = std::vector<uint32_t>;

namespace
{
    struct World
    {
        std::map<uint32_t, QuestLinks> Links;
        std::set<uint32_t> Rewarded, Running, Complete, Leader, Unfit;

        PrerequisitePlan Plan(uint32_t quest) const
        {
            QuestFacts f;
            f.Links = [this](uint32_t id) { auto it = Links.find(id); return it != Links.end() ? it->second : QuestLinks(); };
            f.Rewarded = [this](uint32_t id) { return Rewarded.count(id) != 0; };
            f.Running = [this](uint32_t id) { return Running.count(id) != 0; };
            f.InLog = [this](uint32_t id) { return Running.count(id) || Complete.count(id); };
            f.LeaderRewarded = [this](uint32_t id) { return Leader.count(id) != 0; };
            f.Fits = [this](uint32_t id) { return Unfit.count(id) == 0; };
            return PlanPrerequisites(quest, f);
        }
    };
}

TEST_CASE("Progress Together finishes the chain before a quest, earliest first", "[ProgressTogether]")
{
    World w;
    w.Links[4] = { 3, { 3 }, {} };
    w.Links[3] = { 0, { 2 }, {} };
    w.Links[2] = { 1, { 1 }, {} };
    REQUIRE(w.Plan(4).Possible);
    REQUIRE(w.Plan(4).Finish == Ids{ 1, 2, 3 });

    w.Rewarded = { 1, 2 };
    REQUIRE(w.Plan(4).Finish == Ids{ 3 });
    w.Rewarded.insert(3);
    REQUIRE(w.Plan(4).Finish.empty());
    REQUIRE(w.Plan(1).Finish.empty());
}

TEST_CASE("Progress Together finishes one of several ways: the own one, else the leader's", "[ProgressTogether]")
{
    World w;
    w.Links[9] = { 0, { 1, 2, 3 }, {} };
    REQUIRE(w.Plan(9).Finish == Ids{ 1 });
    w.Leader = { 2 };
    REQUIRE(w.Plan(9).Finish == Ids{ 2 });
    w.Complete = { 3 };
    REQUIRE(w.Plan(9).Finish == Ids{ 3 });
    w.Rewarded = { 1 };
    REQUIRE(w.Plan(9).Finish.empty());

    World other;                                  // the leader's way belongs to another class
    other.Links[9] = { 0, { 1, 2 }, {} };
    other.Leader = { 1 };
    other.Unfit = { 1 };
    REQUIRE(other.Plan(9).Finish == Ids{ 2 });
}

TEST_CASE("Progress Together finishes quests that count only as a set", "[ProgressTogether]")
{
    World w;
    w.Links[9] = { 0, { 1, 2 }, {} };
    w.Links[1] = { 0, {}, { 2 } };
    w.Links[2] = { 0, {}, { 1 } };
    REQUIRE(w.Plan(9).Finish == Ids{ 1, 2 });
    w.Rewarded = { 1 };
    REQUIRE(w.Plan(9).Finish == Ids{ 2 });
}

TEST_CASE("Progress Together starts the running quest a side quest hangs on", "[ProgressTogether]")
{
    World w;
    w.Links[9] = { -5, {}, {} };
    w.Links[5] = { 4, { 4 }, {} };
    PrerequisitePlan const plan = w.Plan(9);
    REQUIRE(plan.Possible);
    REQUIRE(plan.Finish == Ids{ 4 });
    REQUIRE(plan.Start == Ids{ 5 });

    w.Running = { 5 };
    REQUIRE(w.Plan(9).Finish.empty());
    REQUIRE(w.Plan(9).Start.empty());

    w.Running.clear();
    w.Rewarded = { 5 };
    REQUIRE_FALSE(w.Plan(9).Possible);
}

TEST_CASE("Progress Together leaves a member out who could never have come here", "[ProgressTogether]")
{
    World w;
    w.Links[9] = { 2, { 2 }, {} };
    w.Links[2] = { 1, { 1 }, {} };
    w.Unfit = { 1 };
    REQUIRE_FALSE(w.Plan(9).Possible);
    REQUIRE(w.Plan(9).Finish.empty());

    World loop;                                   // broken data must not hang the server
    loop.Links[9] = { 8, { 8 }, {} };
    loop.Links[8] = { 9, { 9 }, {} };
    REQUIRE_FALSE(loop.Plan(9).Possible);
}
