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

// The world-boss response (src/modules/PlayerbotV2/Fleet/WorldBossResponse.h): detection, cooldown, the draft, reservations and
// the end of an event. ctest -L ClassicWorldBoss  (or: tests "[ClassicWorldBoss]")

#include "tc_catch2.h"

#include "../../src/modules/PlayerbotV2/Fleet/BotPool.h"
#include "../../src/modules/PlayerbotV2/Fleet/WorldBossResponse.h"

using namespace Playerbot::V2::WorldBoss;
namespace Pool = Playerbot::Pool;

namespace
{
constexpr std::uint64_t kBoss = 4242;
constexpr std::uint32_t kEntry = 6109;   // Azuregos

Settings TestSettings()
{
    Settings s;
    s.min_bots = 3;
    s.max_bots = 5;
    s.standby_ms = 60000;
    s.cooldown_ms = 900000;
    s.timeout_ms = 1800000;
    return s;
}

BossFacts Boss(bool in_combat = true)
{
    BossFacts b;
    b.guid = kBoss; b.entry = kEntry; b.name = "Azuregos"; b.map = 1;
    b.x = 2700.f; b.y = -5900.f; b.z = 100.f;
    b.in_combat = in_combat;
    b.hostile_alliance = true;
    b.hostile_horde = false;   // one faction keeps the tests short
    return b;
}

std::vector<Member> Members(std::uint64_t first, std::uint32_t n)
{
    std::vector<Member> m;
    for (std::uint32_t i = 0; i < n; ++i)
        m.push_back({ first + i, i == 0 ? MemberRole::Tank : i == 1 ? MemberRole::Healer : MemberRole::Melee });
    return m;
}

std::vector<MemberView> Views(std::uint64_t first, std::uint32_t n, float dist, bool alive = true)
{
    std::vector<MemberView> v;
    for (std::uint32_t i = 0; i < n; ++i)
        v.push_back({ first + i, true, alive, dist });
    return v;
}

// A tracker with the Alliance group of three formed for the boss.
Tracker Formed(std::uint32_t now = 1000)
{
    Tracker t;
    t.Configure(TestSettings());
    REQUIRE(t.Observe(Boss(), now) == kAlliance);
    REQUIRE(t.OnGroupFormed(kBoss, kAlliance, 100, 77, Members(100, 3), Point{ 2900.f, -5900.f, 100.f }, now + 10));
    return t;
}
}

TEST_CASE("A fighting world boss is spotted once, not on every tick", "[ClassicWorldBoss]")
{
    Tracker t;
    t.Configure(TestSettings());
    CHECK(t.Observe(Boss(), 1000) == kAlliance);
    for (std::uint32_t now = 1100; now < 60000; now += 100)
        CHECK(t.Observe(Boss(), now) == 0);
    REQUIRE(t.Events().size() == 1);
    CHECK(t.Events()[0].phase == Phase::Spotted);
    CHECK(t.Events()[0].factions == kAlliance);
    CHECK(t.Events()[0].name == "Azuregos");
}

TEST_CASE("An idle world boss counts as active only after the standby time", "[ClassicWorldBoss]")
{
    Tracker t;
    t.Configure(TestSettings());
    CHECK(t.Observe(Boss(false), 1000) == 0);
    CHECK(t.Observe(Boss(false), 30000) == 0);
    CHECK(t.StandbyLeftMs(kBoss, 30000) == 31000);
    CHECK(t.Observe(Boss(false), 61000) == kAlliance);
    CHECK(t.Observe(Boss(false), 62000) == 0);
}

TEST_CASE("Both factions answer a boss hostile to both, a neutral one only when allowed", "[ClassicWorldBoss]")
{
    Tracker t;
    t.Configure(TestSettings());
    BossFacts b = Boss();
    b.hostile_horde = true;
    CHECK(t.Observe(b, 1000) == kBothFactions);
    REQUIRE(t.Events().size() == 1);
    CHECK(t.Events()[0].sides.size() == 2);

    Tracker n;
    n.Configure(TestSettings());
    BossFacts neutral = Boss();
    neutral.guid = 9; neutral.hostile_alliance = false; neutral.hostile_horde = false;
    CHECK(n.Observe(neutral, 1000) == 0);
    Settings s = TestSettings();
    s.allow_neutral = true;
    n.Configure(s);
    CHECK(n.Observe(neutral, 2000) == kBothFactions);
}

TEST_CASE("The cooldown holds a boss per faction, also after the event ended", "[ClassicWorldBoss]")
{
    Tracker t = Formed(1000);
    StepResult r = t.Step(kBoss, [] { BossFacts b = Boss(); b.present = false; return b; }(), {}, 5000);
    CHECK(r.finished == EndReason::Despawned);

    BossFacts again = Boss();
    again.guid = 5555;                                  // the boss respawned with a new guid
    CHECK(t.Observe(again, 6000) == 0);                 // same entry: still in the cooldown
    CHECK(t.CooldownLeftMs(kEntry, kAlliance, 6000) == 899000);
    CHECK(t.Observe(again, 5000 + 900000) == kAlliance);

    // The Horde has its own cooldown: a boss hostile to both is answered by the Horde alone while the Alliance cools down.
    Tracker u;
    u.Configure(TestSettings());
    REQUIRE(u.Observe(Boss(), 1000) == kAlliance);
    u.Abort(kBoss, EndReason::Manual, 2000);
    BossFacts both = Boss();
    both.guid = 6666; both.hostile_horde = true;
    CHECK(u.Observe(both, 3000) == kHorde);
}

TEST_CASE("No response to bosses in instances, raids or battlegrounds, nor to dead or ordinary creatures", "[ClassicWorldBoss]")
{
    Tracker t;
    t.Configure(TestSettings());
    BossFacts inst = Boss();
    inst.open_world = false;                            // a dungeon, raid, battleground or arena map
    CHECK(t.Observe(inst, 1000) == 0);
    CHECK(t.Observe(inst, 1000 + 120000) == 0);
    std::string why;
    CHECK(t.Start(inst, 2000, &why) == 0);
    CHECK(why == "the target is not in the open world");

    BossFacts elite = Boss();
    elite.world_boss = false;
    CHECK(t.Observe(elite, 1000) == 0);
    CHECK(t.Start(elite, 2000, &why) == 0);
    CHECK(why == "the target is not a world boss");

    BossFacts dead = Boss();
    dead.alive = false;
    CHECK(t.Observe(dead, 1000) == 0);
    CHECK(t.Events().empty());
}

TEST_CASE("Disabled: nothing is spotted and a running event ends", "[ClassicWorldBoss]")
{
    Tracker t = Formed(1000);
    Settings off = TestSettings();
    off.enable = false;
    t.Configure(off);
    StepResult r = t.Step(kBoss, Boss(), Views(100, 3, 200.f), 2000);
    CHECK(r.finished == EndReason::Disabled);
    CHECK(t.ReservedCount() == 0);
    BossFacts other = Boss();
    other.guid = 7;
    CHECK(t.Observe(other, 3000) == 0);
}

TEST_CASE("A GM start skips standby and cooldown but not a running event", "[ClassicWorldBoss]")
{
    Tracker t;
    t.Configure(TestSettings());
    std::string why;
    CHECK(t.Start(Boss(false), 1000, &why) == kAlliance);
    CHECK(t.Events()[0].forced);
    CHECK(t.Start(Boss(false), 1500, &why) == 0);
    CHECK(why == "an event for it is already forming");
    t.Abort(kBoss, EndReason::Manual, 2000);
    CHECK(t.Start(Boss(false), 2500, &why) == kAlliance);   // in the cooldown, still allowed for a GM
}

TEST_CASE("The draft leaves out unsuitable bots", "[ClassicWorldBoss]")
{
    // The shared free-bot rule.
    Pool::FreeFacts free;
    CHECK(Pool::CheckDraftableForWorldBoss(free) == Pool::Verdict::Free);
    Pool::FreeFacts f = free;
    f.role = Pool::BotRole::Owned;                         // a companion or a player's alt
    CHECK(Pool::CheckDraftableForWorldBoss(f) == Pool::Verdict::NotAmbient);
    f = free; f.grouped = true;                            // in a player's group (or any group)
    CHECK(Pool::CheckDraftableForWorldBoss(f) == Pool::Verdict::Grouped);
    f = free; f.on_instance_map = true;                    // in a dungeon, raid, battleground or arena
    CHECK(Pool::CheckDraftableForWorldBoss(f) == Pool::Verdict::Instanced);
    f = free; f.role = Pool::BotRole::Bg;                  // committed to a battleground fill
    CHECK(Pool::CheckDraftableForWorldBoss(f) == Pool::Verdict::Committed);
    f = free; f.in_combat = true;                          // in a fight of its own
    CHECK(Pool::CheckDraftableForWorldBoss(f) == Pool::Verdict::Combat);
    f = free; f.reserved = true;                           // reserved for another world boss
    CHECK(Pool::CheckDraftableForWorldBoss(f) == Pool::Verdict::Reserved);
    CHECK(Pool::CheckFree(f) == Pool::Verdict::Reserved);  // and so for every other filler too
    f = free; f.world_busy = true;                         // a resident the world spawner placed: drafted by the world boss only
    CHECK(Pool::CheckFree(f) == Pool::Verdict::WorldBusy);
    CHECK(Pool::CheckDraftableForWorldBoss(f) == Pool::Verdict::Free);
    f.world_pending = true;                                // still being set up: never
    CHECK(Pool::CheckDraftableForWorldBoss(f) == Pool::Verdict::WorldBusy);

    // Level, faction, map and distance.
    Candidate c{ 60, kAlliance, 1, 300.f };
    CHECK(Draftable(c, 55, kAlliance, 1, 500.f));
    CHECK_FALSE(Draftable(Candidate{ 54, kAlliance, 1, 300.f }, 55, kAlliance, 1, 500.f));
    CHECK_FALSE(Draftable(Candidate{ 60, kHorde, 1, 300.f }, 55, kAlliance, 1, 500.f));
    CHECK_FALSE(Draftable(Candidate{ 60, kAlliance, 0, 300.f }, 55, kAlliance, 1, 500.f));
    CHECK_FALSE(Draftable(Candidate{ 60, kAlliance, 1, 501.f }, 55, kAlliance, 1, 500.f));
}

TEST_CASE("Role mix for the group sizes", "[ClassicWorldBoss]")
{
    RoleMix m = RoleMixFor(20);
    CHECK(m.tanks == 2); CHECK(m.healers == 4); CHECK(m.dps == 14);
    m = RoleMixFor(10);
    CHECK(m.tanks == 1); CHECK(m.healers == 2); CHECK(m.dps == 7);
    m = RoleMixFor(3);
    CHECK(m.tanks + m.healers + m.dps == 3);
    RoleCount rc = CountRoles(Members(1, 5));
    CHECK(rc.tanks == 1); CHECK(rc.healers == 1); CHECK(rc.melee == 3); CHECK(rc.ranged == 0);
}

TEST_CASE("A group below the minimum is refused and nobody is reserved", "[ClassicWorldBoss]")
{
    Tracker t;
    t.Configure(TestSettings());
    REQUIRE(t.Observe(Boss(), 1000) == kAlliance);
    CHECK_FALSE(t.OnGroupFormed(kBoss, kAlliance, 100, 77, Members(100, 2), Point{}, 1100));
    CHECK(t.ReservedCount() == 0);
    StepResult r = t.Step(kBoss, Boss(), {}, 1200);
    CHECK(r.finished == EndReason::Failed);             // the only side failed
}

TEST_CASE("Reservation: members are held for one boss and released at the end", "[ClassicWorldBoss]")
{
    Tracker t = Formed(1000);
    CHECK(t.ReservedCount() == 3);
    CHECK(t.IsReserved(100));
    CHECK(t.ReservedFor(102) == kBoss);
    CHECK(t.Events()[0].phase == Phase::Assembling);

    // A second boss cannot take a bot already held by the first.
    BossFacts other = Boss();
    other.guid = 9999; other.entry = 1234;
    REQUIRE(t.Observe(other, 2000) == kAlliance);
    std::vector<Member> mixed = Members(102, 4);         // 102 is reserved, 103-105 are free
    CHECK(t.OnGroupFormed(9999, kAlliance, 103, 78, mixed, Point{}, 2100));
    CHECK(t.ReservedFor(102) == kBoss);
    CHECK(t.ReservedFor(103) == 9999);
    CHECK(t.ReservedCount() == 6);

    std::vector<Release> rel = t.Abort(kBoss, EndReason::Manual, 3000);
    REQUIRE(rel.size() == 1);
    CHECK(rel[0].leader == 100);
    CHECK(rel[0].group == 77);
    CHECK(rel[0].bots.size() == 3);
    CHECK_FALSE(t.IsReserved(100));
    CHECK(t.IsReserved(103));                            // the other boss keeps its own
    CHECK(t.Abort(kBoss, EndReason::Manual, 3100).empty());   // never released twice
}

TEST_CASE("No attack before the minimum group stands in reach of the boss", "[ClassicWorldBoss]")
{
    Tracker t = Formed(1000);
    // Two of three in reach: keep gathering.
    std::vector<MemberView> v = Views(100, 3, 60.f);
    v[2].dist = 300.f;
    StepResult r = t.Step(kBoss, Boss(), v, 2000);
    CHECK(r.engage.empty());
    CHECK(t.Events()[0].phase == Phase::Assembling);
    // All three in reach: the side attacks, once.
    r = t.Step(kBoss, Boss(), Views(100, 3, 60.f), 3000);
    REQUIRE(r.engage.size() == 1);
    CHECK(r.engage[0] == kAlliance);
    CHECK(t.Events()[0].phase == Phase::Engaged);
    r = t.Step(kBoss, Boss(), Views(100, 3, 60.f), 4000);
    CHECK(r.engage.empty());
}

TEST_CASE("Boss death ends the event and releases everyone", "[ClassicWorldBoss]")
{
    Tracker t = Formed(1000);
    t.Step(kBoss, Boss(), Views(100, 3, 50.f), 2000);
    BossFacts dead = Boss();
    dead.alive = false;
    StepResult r = t.Step(kBoss, dead, Views(100, 3, 50.f), 3000);
    CHECK(r.finished == EndReason::Killed);
    REQUIRE(r.released.size() == 1);
    CHECK(r.released[0].bots.size() == 3);
    CHECK(t.ReservedCount() == 0);
    CHECK(t.Events()[0].phase == Phase::Finished);
    CHECK(t.Events()[0].reason == EndReason::Killed);
    CHECK_FALSE(t.IsActiveBoss(kBoss));
}

TEST_CASE("Despawn ends the event and releases everyone", "[ClassicWorldBoss]")
{
    Tracker t = Formed(1000);
    BossFacts gone = Boss();
    gone.present = false;
    StepResult r = t.Step(kBoss, gone, {}, 2000);
    CHECK(r.finished == EndReason::Despawned);
    CHECK(t.ReservedCount() == 0);
}

TEST_CASE("A boss that leaves combat after the attack has reset", "[ClassicWorldBoss]")
{
    Tracker t = Formed(1000);
    t.Step(kBoss, Boss(), Views(100, 3, 50.f), 2000);   // engaged at 2000
    StepResult r = t.Step(kBoss, Boss(false), Views(100, 3, 50.f), 20000);
    CHECK(r.finished == EndReason::None);                // inside the grace
    r = t.Step(kBoss, Boss(false), Views(100, 3, 50.f), 32001);
    CHECK(r.finished == EndReason::Reset);
    CHECK(t.ReservedCount() == 0);
}

TEST_CASE("Timeout ends the event", "[ClassicWorldBoss]")
{
    Tracker t = Formed(1000);
    t.Step(kBoss, Boss(), Views(100, 3, 50.f), 2000);
    StepResult r = t.Step(kBoss, Boss(), Views(100, 3, 50.f), 1000 + 1800000);
    CHECK(r.finished == EndReason::Timeout);
    CHECK(t.ReservedCount() == 0);
}

TEST_CASE("No group in time, a group that cannot reach the minimum, or a wiped group: the event fails", "[ClassicWorldBoss]")
{
    // No group at all.
    Tracker a;
    a.Configure(TestSettings());
    REQUIRE(a.Observe(Boss(), 1000) == kAlliance);
    CHECK(a.Step(kBoss, Boss(), {}, 100000).finished == EndReason::None);
    CHECK(a.Step(kBoss, Boss(), {}, 1000 + 180000).finished == EndReason::Failed);

    // Two of three logged out before the attack: below MinBots.
    Tracker b = Formed(1000);
    std::vector<MemberView> v = Views(100, 3, 300.f);
    v[1].present = false; v[2].present = false;
    StepResult r = b.Step(kBoss, Boss(), v, 2000);
    CHECK(r.finished == EndReason::Failed);
    CHECK(b.ReservedCount() == 0);

    // Engaged, then everybody dead.
    Tracker c = Formed(1000);
    c.Step(kBoss, Boss(), Views(100, 3, 50.f), 2000);
    r = c.Step(kBoss, Boss(), Views(100, 3, 50.f, /*alive*/ false), 3000);
    CHECK(r.finished == EndReason::Failed);
    CHECK(c.ReservedCount() == 0);

    // Never gathered: the assembly timeout.
    Tracker d = Formed(1000);
    CHECK(d.Step(kBoss, Boss(), Views(100, 3, 400.f), 1010 + 600000).finished == EndReason::Failed);
}

TEST_CASE("The assembly point lies between the boss and the group, off the boss", "[ClassicWorldBoss]")
{
    Point p = AssemblePoint(Point{ 0.f, 0.f, 0.f }, Point{ 300.f, 0.f, 0.f }, 40.f);
    CHECK(p.x == Catch::Approx(40.f));
    CHECK(p.y == Catch::Approx(0.f));
    Point q = AssemblePoint(Point{ 0.f, 0.f, 0.f }, Point{ 10.f, 0.f, 0.f }, 40.f);   // already closer than the standoff
    CHECK(q.x == Catch::Approx(10.f));
    Settings s;
    CHECK(StandoffFor(s) == Catch::Approx(40.f));
}

TEST_CASE("Finished events are pruned after a while, cooldowns when they run out", "[ClassicWorldBoss]")
{
    Tracker t = Formed(1000);
    t.Abort(kBoss, EndReason::Manual, 2000);
    t.Prune(3000);
    CHECK(t.Events().size() == 1);                       // kept for the status command
    t.Prune(2000 + 600000);
    CHECK(t.Events().empty());
    t.Prune(2000 + 900000);
    CHECK(t.CooldownLeftMs(kEntry, kAlliance, 2000 + 900000) == 0);
}
