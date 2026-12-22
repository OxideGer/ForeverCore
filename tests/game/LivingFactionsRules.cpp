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

#include "../../src/modules/LivingFactions/WarRules.h"

using namespace LivingFactions;

TEST_CASE("The group plan never uses more bots than there are", "[LivingFactions]")
{
    Sizes const sizes;
    for (u32 bots = 0; bots <= 1500; ++bots)
        for (u32 biggest : { 1u, 5u, 10u, 25u, 40u })
        {
            GroupPlan const p = PlanGroups(bots, Shares{}, sizes, biggest);
            REQUIRE(p.Solo + p.Party * 5 + p.Raid10 * 10 + p.Raid25 * 22 + p.Raid40 * 36 == bots);
            REQUIRE(p.Solo <= bots);
            REQUIRE(p.Raid25 % 2 == 0);
            REQUIRE(p.Raid40 % 2 == 0);
            if (biggest < 36) REQUIRE(p.Raid40 == 0);
            if (biggest < 22) REQUIRE(p.Raid25 == 0);
            if (biggest < 5) REQUIRE(p.Solo == bots);
        }
}

TEST_CASE("The group plan of the concept", "[LivingFactions]")
{
    GroupPlan const small = PlanGroups(100, Shares{}, Sizes{}, 40);
    CHECK(small.Solo == 40); CHECK(small.Party == 6); CHECK(small.Raid10 == 3); CHECK(small.Raid25 == 0); CHECK(small.Raid40 == 0);
    GroupPlan const medium = PlanGroups(300, Shares{}, Sizes{}, 40);
    CHECK(medium.Solo == 121); CHECK(medium.Party == 15); CHECK(medium.Raid10 == 6); CHECK(medium.Raid25 == 2); CHECK(medium.Raid40 == 0);
    GroupPlan const large = PlanGroups(600, Shares{}, Sizes{}, 40);
    CHECK(large.Solo == 244); CHECK(large.Party == 30); CHECK(large.Raid10 == 9); CHECK(large.Raid25 == 2); CHECK(large.Raid40 == 2);
    CHECK(WarSize(small, Sizes{}, 40) == 10);
    CHECK(WarSize(medium, Sizes{}, 40) == 22);
    CHECK(WarSize(large, Sizes{}, 40) == 36);
    CHECK(WarSize(large, Sizes{}, 20) == 20);
    CHECK(WarSize(GroupPlan{}, Sizes{}, 40) == 0);
}

TEST_CASE("The load guard rises at once and falls slowly", "[LivingFactions]")
{
    CHECK(LoadGuard::Rate(80, 100, 0, 150) == Load::Green);
    CHECK(LoadGuard::Rate(85, 100, 0, 150) == Load::Yellow);
    CHECK(LoadGuard::Rate(10, 100, 143, 150) == Load::Orange);
    CHECK(LoadGuard::Rate(106, 100, 0, 150) == Load::Red);
    CHECK(LoadGuard::Rate(9999, 0, 9999, 0) == Load::Green);    // no limits set

    LoadGuard guard;
    CHECK(guard.Update(Load::Red, 1000, 60000) == Load::Red);
    CHECK(guard.Update(Load::Green, 2000, 60000) == Load::Red);
    CHECK(guard.Update(Load::Green, 61999, 60000) == Load::Red);
    CHECK(guard.Update(Load::Green, 62000, 60000) == Load::Orange);
    CHECK(guard.Update(Load::Green, 100000, 60000) == Load::Orange);
    CHECK(guard.Update(Load::Orange, 110000, 60000) == Load::Orange);   // the wait starts over
    CHECK(guard.Update(Load::Green, 122000, 60000) == Load::Orange);
    CHECK(guard.Update(Load::Green, 182000, 60000) == Load::Yellow);
    CHECK(guard.Update(Load::Green, 242000, 60000) == Load::Green);
}

TEST_CASE("Outnumbered groups call for help or run", "[LivingFactions]")
{
    CHECK(Judge({ 5, 40, 100 }, { 5, 40, 100 }) == Stance::Attack);
    CHECK(Judge({ 5, 40, 100 }, { 8, 40, 100 }) == Stance::CallHelp);
    CHECK(Judge({ 5, 40, 100 }, { 20, 40, 100 }) == Stance::Retreat);
    CHECK(Judge({ 5, 40, 20 }, { 5, 40, 100 }) == Stance::Retreat);
    CHECK(Judge({ 1, 40, 100 }, {}) == Stance::Attack);
    CHECK(EscalationSize(0, 20000, 10) == 1);
    CHECK(EscalationSize(20000, 20000, 10) == 5);
    CHECK(EscalationSize(40000, 20000, 10) == 10);
    CHECK(EscalationSize(900000, 20000, 5) == 5);
}

TEST_CASE("A war runs through its phases", "[LivingFactions]")
{
    WarTimes const t;
    WarClock war(0);
    WarFacts f;
    f.Total = f.Alive = { 20, 20 };
    CHECK(war.Step(f, t, 1000) == Phase::Recruit);
    CHECK(war.Step(f, t, 90000) == Phase::Gather);
    f.Ready = { 16, 15 };
    CHECK(war.Step(f, t, 91000) == Phase::Gather);
    f.Ready = { 16, 16 };
    CHECK(war.Step(f, t, 92000) == Phase::March);
    f.Ready = {};
    CHECK(war.Step(f, t, 93000) == Phase::March);
    f.Contact = true;
    CHECK(war.Step(f, t, 94000) == Phase::Battle);
    f.Alive = { 6, 12 };
    CHECK(war.Step(f, t, 95000) == Phase::Battle);
    f.Alive = { 5, 12 };
    CHECK(war.Step(f, t, 96000) == Phase::Aftermath);
    CHECK(war.Winner == Side::Horde);
    CHECK(war.Step(f, t, 141000) == Phase::Done);
}

TEST_CASE("A war without enough fighters or under load ends", "[LivingFactions]")
{
    WarTimes const t;
    WarFacts f;
    f.Total = { 20, 4 };
    WarClock few(0);
    CHECK(few.Step(f, t, 90000) == Phase::Done);

    f.Total = f.Alive = { 20, 20 };
    f.Abort = true;
    WarClock stopped(0);
    CHECK(stopped.Step(f, t, 10) == Phase::Done);

    f.Abort = false;
    WarClock timeout(0);
    timeout.Step(f, t, 90000);
    timeout.Step(f, t, 150000);
    timeout.Step(f, t, 390000);
    REQUIRE(timeout.Now() == Phase::Battle);
    f.Alive = { 15, 14 };
    CHECK(timeout.Step(f, t, 390000 + 1200000) == Phase::Aftermath);
    CHECK(timeout.Winner == Side::Alliance);
}

TEST_CASE("A tower changes hands through neutral", "[LivingFactions]")
{
    Tower tower;
    CHECK_FALSE(tower.Step(5, 5, 100));
    CHECK_FALSE(tower.Step(10, 0, 19));
    CHECK(tower.Step(10, 0, 1));
    CHECK(tower.Owner() == Side::Alliance);
    CHECK_FALSE(tower.Step(0, 0, 1000));        // holds while empty
    CHECK_FALSE(tower.Step(0, 40, 19));
    CHECK(tower.Step(0, 40, 1));
    CHECK(tower.Owner() == Side::None);
    CHECK(tower.Step(0, 40, 20));
    CHECK(tower.Owner() == Side::Horde);
}

TEST_CASE("Grudges end with revenge or time", "[LivingFactions]")
{
    GrudgeBook book;
    book.Killed(1, 2, 100);
    CHECK(book.EnemyOf(2) == 1);
    CHECK(book.EnemyOf(1) == 0);
    book.Killed(2, 1, 200);
    CHECK(book.EnemyOf(2) == 0);
    CHECK(book.EnemyOf(1) == 2);
    book.Forget(3799, 3600);
    CHECK(book.Size() == 1);
    book.Forget(3800, 3600);
    CHECK(book.Size() == 0);
}

TEST_CASE("A bounty needs different victims", "[LivingFactions]")
{
    BountyBoard board;
    for (u32 i = 0; i < 10; ++i)
        CHECK_FALSE(board.Killed(1, 50, 100 + i, 5, 600).Posted);
    CHECK(board.StreakOf(1) == 1);
    board.Killed(1, 51, 110, 5, 600);
    board.Killed(1, 52, 110, 5, 600);
    CHECK_FALSE(board.Killed(1, 53, 110, 5, 600).Posted);
    CHECK(board.Killed(1, 54, 110, 5, 600).Posted);
    CHECK_FALSE(board.Killed(1, 55, 110, 5, 600).Posted);
    REQUIRE(board.Wanted(5).size() == 1);
    CHECK(board.Killed(9, 1, 120, 5, 600).Claimed == 6);
    CHECK(board.StreakOf(1) == 0);
    CHECK(board.Killed(9, 1, 121, 5, 600).Claimed == 0);
}

TEST_CASE("Guild rivals are the ones with the most blood between them", "[LivingFactions]")
{
    GuildBook book;
    CHECK(book.RivalOf(1) == 0);
    book.Kill(1, 2);
    book.Kill(3, 1);
    book.Kill(3, 1);
    CHECK(book.RivalOf(1) == 3);
    CHECK(book.RivalOf(3) == 1);
    book.War(1, 3);
    book.War(1, 3);
    CHECK(book.Find(1)->Streak == 2);
    book.War(3, 1);
    CHECK(book.Find(1)->Streak == 0);
    CHECK(book.Find(1)->Wins == 2);
}

TEST_CASE("Every race has a taunt for every other", "[LivingFactions]")
{
    for (Mood mood : { Mood::Sight, Mood::Kill, Mood::Victory, Mood::Flee, Mood::Revenge, Mood::Tease })
        for (std::uint8_t race = 1; race <= 8; ++race)
            for (std::uint8_t target = 0; target <= 8; ++target)
                for (u32 roll = 0; roll < 50; ++roll)
                    REQUIRE(PickTaunt(mood, race, target, roll) != 0);
    CHECK(PickTaunt(Mood::Sight, 2, 4, 0) == Emotes::Spit);
    CHECK(PickTaunt(Mood::Sight, 3, 5, 0) == Emotes::Laugh);
}

TEST_CASE("Taunts keep their pauses", "[LivingFactions]")
{
    TauntLimiter limit;
    CHECK(limit.Allow(1, 9, 100000, 30000, 15000, 2));
    CHECK_FALSE(limit.Allow(1, 8, 101500, 30000, 15000, 2));   // the bot
    CHECK_FALSE(limit.Allow(2, 9, 101500, 30000, 15000, 2));   // the target
    CHECK(limit.Allow(2, 8, 101500, 30000, 15000, 2));
    CHECK(limit.Allow(3, 7, 101600, 30000, 15000, 2));
    CHECK_FALSE(limit.Allow(4, 6, 101700, 30000, 15000, 2));   // over all
    CHECK(limit.Allow(1, 9, 130000, 30000, 15000, 2));
}

TEST_CASE("An army goes from tower to tower and strikes back elsewhere", "[LivingFactions]")
{
    ArmyTimes const t;
    std::array<Side, 4> owners = { Side::None, Side::None, Side::Horde, Side::None };
    std::array<float, 4> const distance = { 10.f, 1200.f, 900.f, 1300.f };
    Army army;
    army.Begin(0);
    CHECK(army.Step(30, 30, owners, distance, Side::Alliance, 0, 1000, t) == ArmyEvent::None);
    owners[0] = Side::Alliance;
    CHECK(army.Step(27, 30, owners, distance, Side::Alliance, 0, 2000, t) == ArmyEvent::Marches);
    CHECK(army.Target() == 2);

    CHECK(army.Step(8, 30, owners, distance, Side::Alliance, 0, 3000, t) == ArmyEvent::Routed);
    CHECK(army.Rallying());
    CHECK(army.Step(17, 30, owners, distance, Side::Alliance, 2, 4000, t) == ArmyEvent::None);
    CHECK(army.Step(18, 30, owners, distance, Side::Alliance, 2, 5000, t) == ArmyEvent::Marches);
    CHECK(army.Target() == 1);              // not where it was beaten (2)
    CHECK(army.Step(5, 30, owners, distance, Side::Alliance, 2, 6000, t) == ArmyEvent::Routed);
    CHECK(army.Step(5, 30, owners, distance, Side::Alliance, 2, 6000 + t.RallyMs, t) == ArmyEvent::Marches);
    CHECK(army.Routs() == 2);

    owners.fill(Side::Alliance);
    CHECK(army.Step(20, 30, owners, distance, Side::Alliance, 2, 900000, t) == ArmyEvent::None);
    CHECK(army.Target() == NoTower);
}

TEST_CASE("The enemy's goal is attacked only when nothing else is left", "[LivingFactions]")
{
    std::array<float, 4> const distance = { 1.f, 2.f, 3.f, 4.f };
    std::array<Side, 4> const owners = { Side::Alliance, Side::Alliance, Side::Horde, Side::Alliance };
    CHECK(PickTower(owners, distance, Side::Alliance, 2) == 2);
    CHECK(PickTower(owners, distance, Side::Horde, 0) == 1);
    CHECK(PickTower(owners, distance, Side::Horde, NoTower) == 0);
    CHECK(PickTower(owners, distance, Side::Horde, 0, 1) == 3);
    CHECK(GuardsFor(30, 10) == 3);
    CHECK(GuardsFor(7, 10) == 0);
    CHECK(GuardsFor(40, 0) == 0);
}

TEST_CASE("A war over the towers ends with all four, too many defeats or the time", "[LivingFactions]")
{
    WarTimes const t;
    auto battle = [&](WarFacts& f)
    {
        f.Total = f.Alive = f.Ready = { 30, 30 };
        f.Rolling = true;
        WarClock war(0);
        war.Step(f, t, 90000);
        war.Step(f, t, 91000);
        war.Step(f, t, 92000);
        REQUIRE(war.Now() == Phase::Battle);
        f.Alive = { 2, 30 };
        CHECK(war.Step(f, t, 93000) == Phase::Battle);  // one lost clash does not end it
        return war;
    };
    WarFacts all;
    WarClock four = battle(all);
    all.Held = { 4, 0 };
    CHECK(four.Step(all, t, 94000) == Phase::Aftermath);
    CHECK(four.Winner == Side::Alliance);

    WarFacts lost;
    WarClock beaten = battle(lost);
    lost.Held = { 3, 1 };
    lost.Beaten = { true, false };
    CHECK(beaten.Step(lost, t, 94000) == Phase::Aftermath);
    CHECK(beaten.Winner == Side::Horde);

    WarFacts late;
    WarClock time = battle(late);
    late.Held = { 1, 2 };
    CHECK(time.Step(late, t, 92000 + t.TowersMs) == Phase::Aftermath);
    CHECK(time.Winner == Side::Horde);
}
