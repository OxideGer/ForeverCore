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

#include "../../src/modules/LazyKey/LazyLockRules.h"
#include "../../src/modules/SelfBotRemaster/Rules/Avoidance.h"
#include "../../src/modules/SelfBotRemaster/Rules/BehaviorTree.h"
#include "../../src/modules/SelfBotRemaster/Rules/BuildProfile.h"
#include "../../src/modules/SelfBotRemaster/Rules/Commands.h"
#include "../../src/modules/SelfBotRemaster/Rules/SpellNeeds.h"
#include "../../src/modules/SelfBotRemaster/Rules/Steering.h"

using namespace SelfBot;

TEST_CASE("SelfBotRemaster: the feature bits are the panel's", "[selfbotremaster]")
{
    CHECK(FeatureBit("combat") == 1u);
    CHECK(FeatureBit("heal") == 2u);
    CHECK(FeatureBit("aoe") == 256u);
    CHECK(FeatureBit("autorecovery") == 65536u);
    CHECK(FeatureBit("avoidance") == 1073741824u);
    CHECK(FeatureBit("trinkets") == 2147483648u);
    CHECK(FeatureBit("nonsense") == 0u);
    uint32_t all = 0;
    for (FeatureName const& f : kFeatures)
    {
        CHECK((all & f.bit) == 0u);
        all |= f.bit;
    }
    CHECK(all == 0xFFFFFFFFu);
}

TEST_CASE("SelfBotRemaster: words change the settings", "[selfbotremaster]")
{
    Settings s;
    CHECK(Read(Words("  Mode  RAID "), 1, s).ask == Ask::State);
    CHECK(s.mode == Mode::Raid);
    CHECK(!s.Has(Taunt));
    CHECK(Read(Words("taunt on"), 1, s).ask == Ask::State);
    CHECK(s.Has(Taunt));
    CHECK(s.mode == Mode::Custom);
    CHECK(Read(Words("preset dungeon"), 1, s).ask == Ask::State);
    CHECK(!s.Has(Resurrect));
    CHECK(Read(Words("on"), 1, s).ask == Ask::Start);
    CHECK(Read(Words("status raid"), 1, s).ask == Ask::Group);
    CHECK(Read(Words("go"), 1, s).ask == Ask::NotOurs);

    uint32_t const before = s.features;
    CHECK(Read(Words("taunt maybe"), 1, s).ask == Ask::Error);
    CHECK(Read(Words("set 99999999999"), 1, s).ask == Ask::Error);
    CHECK(Read(Words("set -1"), 1, s).ask == Ask::Error);
    CHECK(s.features == before);
    CHECK(Read(Words("role healer"), 1, s).text == "role-unavailable");
    CHECK(s.role == RoleChoice::Auto);
    CHECK(Read(Words("role healer"), 5, s).ask == Ask::State);
}

TEST_CASE("SelfBotRemaster: pull is a press, never a stored switch", "[selfbotremaster]")
{
    Settings s;
    CHECK(Read(Words("pull on"), 1, s).ask == Ask::Pull);
    CHECK(!s.Has(Pull));
    CHECK(Read(Words("set 4294967295"), 1, s).ask == Ask::State);
    CHECK(!s.Has(Pull));
    CHECK(s.Has(Move));
}

TEST_CASE("SelfBotRemaster: session switches end with the session and stay out of profiles", "[selfbotremaster]")
{
    Settings s;
    s.SetFeatures(s.features | Move | Avoidance);
    s.plan = true;
    s.SetMode(Mode::Raid);
    CHECK(s.Has(Move | Avoidance));
    std::string const text = EncodeProfile(s);
    s.EndSession();
    CHECK(!s.Has(Move));
    CHECK(!s.plan);

    Settings loaded;
    CHECK(DecodeProfile(text, loaded));
    CHECK(loaded.mode == Mode::Raid);
    CHECK(!loaded.Has(Move));
    CHECK(loaded.features == s.features);
    for (char const* bad : { "", "1", "2;1;0;0;0;0", "1;1;9;0;0;0", "1;1;0;0;0;0;0", "1;x;0;0;0;0" })
        CHECK(!DecodeProfile(bad, loaded));
}

TEST_CASE("SelfBotRemaster: profile names", "[selfbotremaster]")
{
    Settings s;
    CHECK(Read(Words("profile save Raid_1"), 1, s).text == "raid_1");
    CHECK(Read(Words("profile save none"), 1, s).text == "profile-name");
    CHECK(Read(Words("profile save a'b"), 1, s).ask == Ask::Error);
    CHECK(Read(Words("profile delete"), 1, s).ask == Ask::Error);
    CHECK(Read(Words("profile"), 1, s).ask == Ask::ProfileList);
}

TEST_CASE("SelfBotRemaster: panel requests and answers", "[selfbotremaster]")
{
    PanelRequest r;
    CHECK(ParsePanelRequest("selfpanel 12 taunt off", r));
    CHECK(r.id == "12");
    CHECK(r.words.size() == 2u);
    CHECK(!ParsePanelRequest("selfpanel", r));
    CHECK(!ParsePanelRequest("selfpanel 1|2 on", r));
    CHECK(!ParsePanelRequest("other 1 on", r));

    // Panel 2.0.0 checks the start and the end of the state body.
    std::string const body = StateText(Settings(), Status{ true, "fighting", 2 });
    CHECK(body.rfind("attached=1 ", 0) == 0u);
    std::string const tail = " features=" + std::to_string(kDefault);
    CHECK(body.substr(body.size() - tail.size()) == tail);
    std::string const answer = PanelAnswer("12", "state", body);
    CHECK(answer.rfind("TBM:SELF|12|state|attached=1 ", 0) == 0u);
    CHECK(answer.size() < 255u);
    CHECK(PanelAnswer("1", "group", "a|b") == "TBM:SELF|1|group|a b");
}

TEST_CASE("SelfBotRemaster: the build follows the talents and a fitting assignment", "[selfbotremaster]")
{
    CHECK(ChooseBuild(9, { 31, 10, 10 }, 0).tree == 1);
    CHECK(ChooseBuild(9, { 31, 10, 10 }, 0).from == From::Talents);
    CHECK(ChooseBuild(9, { 20, 0, 31 }, 265).tree == 1);        // assigned, 20 points back it
    CHECK(ChooseBuild(9, { 5, 0, 46 }, 265).tree == 3);         // respecced away from the assignment
    CHECK(ChooseBuild(9, { 0, 0, 0 }, 266).tree == 2);
    CHECK(ChooseBuild(9, { 0, 0, 0 }, 0).tree == 0);
    CHECK(ChooseBuild(9, { 31, 0, 0 }, 71).tree == 1);          // another class's spec
    CHECK(ChooseBuild(11, { 0, 51, 0 }, 104).spec == 104u);
    for (uint8_t cls : { 1, 2, 3, 4, 5, 7, 8, 9, 11 })
        for (int tree = 1; tree <= 3; ++tree)
        {
            std::array<int32_t, 3> points = {};
            points[size_t(tree - 1)] = 51;
            Build const b = ChooseBuild(cls, points, 0);
            CHECK(b.tree == tree);
            CHECK(TreeOf(cls, b.spec) == tree);
        }
}

TEST_CASE("SelfBotRemaster: the role", "[selfbotremaster]")
{
    Build const feral = ChooseBuild(11, { 0, 51, 0 }, 0), guardian = ChooseBuild(11, { 0, 51, 0 }, 104);
    CHECK(PlayedRole(RoleChoice::Auto, 11, feral, false) == RoleChoice::Dps);
    CHECK(PlayedRole(RoleChoice::Auto, 11, feral, true) == RoleChoice::Tank);
    CHECK(PlayedRole(RoleChoice::Auto, 11, guardian, false) == RoleChoice::Tank);
    CHECK(PlayedRole(RoleChoice::Dps, 11, guardian, true) == RoleChoice::Dps);
    CHECK(PlayedRole(RoleChoice::Auto, 2, ChooseBuild(2, { 51, 0, 0 }, 0), false) == RoleChoice::Healer);
}

TEST_CASE("SelfBotRemaster: switches take spells out of the rotation", "[selfbotremaster]")
{
    namespace Id = LazyKey::Id;
    CHECK(Allowed(kDefault, Id::Taunt, true));
    CHECK(!Allowed(kDefault & ~uint32_t(Taunt), Id::Taunt, true));
    CHECK(!Allowed(kDefault & ~uint32_t(Combat), Id::HeroicStrike, false));
    CHECK(Allowed(kDefault & ~uint32_t(Combat), Id::BattleShout, false));
    CHECK(Allowed(kDefault & ~uint32_t(Combat), Id::Heal, false));
    CHECK(!Allowed(kDefault & ~uint32_t(Heal), Id::Heal, false));
    CHECK(!Allowed(kDefault & ~uint32_t(DotManagement), Id::ShadowWordPain, false));
    CHECK(Allowed(kDefault & ~uint32_t(AoeAggro), Id::ThunderClap, false));
    CHECK(!Allowed(kDefault & ~uint32_t(AoeAggro), Id::ThunderClap, true));
    // With everything on, nothing is missing from any class's list.
    for (uint8_t cls : { 1, 2, 3, 4, 5, 7, 8, 11 })
        for (uint32_t id : LazyKey::Spells(cls))
            CHECK(Allowed(kDefault, id, true));
}

TEST_CASE("SelfBotRemaster: avoidance", "[selfbotremaster]")
{
    std::vector<Circle> const one = { { 0, 0, 4 } };
    CHECK(Exits(one, { 10, 0 }, { 10, 0 }, 20).empty());            // safe already
    CHECK(Exits(one, { 0, 0 }, { 0, 0 }, 3).empty());               // no exit in reach
    std::vector<Spot> const out = Exits(one, { 3, 0 }, { 3, 0 }, 20);
    REQUIRE(!out.empty());
    CHECK(out.front().x > 4.9f);                                    // the near side, not across the ring
    CHECK(Dist(out.front(), { 3, 0 }) < 2.6f);

    // The nearest edge of the first ring lies inside the second: the exit clears both.
    std::vector<Circle> const two = { { 0, 0, 4 }, { 6, 0, 4 } };
    for (Spot const& p : Exits(two, { 3, 0 }, { 3, 0 }, 20))
        CHECK(!InAny(two, p, 0.9f));

    CHECK(WalkInside(one, { -10, 0 }, { 10, 0 }) > 7.9f);
    CHECK(WalkInside(one, { -10, 5 }, { 10, 5 }) == 0.0f);
    CHECK(WalkInside(one, { 5, 0 }, { 10, 0 }) == 0.0f);
    // Between two equal ways out, the one towards the target.
    CHECK(Exits(one, { 0, 0 }, { 0, 20 }, 20).front().y > 4.0f);
}

TEST_CASE("SelfBotRemaster: the first branch that acts ends the tick", "[selfbotremaster]")
{
    int ran = 0;
    std::vector<Branch<int>> const tree = {
        { "skipped", [](int& c) { return c > 100; }, [](int& c) { return ++c, true; } },
        { "tried", {}, [](int& c) { ++c; return false; } },
        { "done", {}, [](int& c) { ++c; return true; } },
        { "never", {}, [](int& c) { ++c; return true; } } };
    CHECK(RunFirst(tree, ran) == "done");
    CHECK(ran == 2);
}

TEST_CASE("SelfBotRemaster: an Affliction warlock plays damage over time only", "[selfbotremaster]")
{
    namespace L = LazyLock;
    CHECK(DotsOnly(Style::Auto, 9, ChooseBuild(9, { 31, 0, 20 }, 0)));
    CHECK(!DotsOnly(Style::Auto, 9, ChooseBuild(9, { 0, 31, 20 }, 0)));
    CHECK(DotsOnly(Style::Dots, 9, ChooseBuild(9, { 0, 31, 20 }, 0)));
    CHECK(!DotsOnly(Style::Standard, 9, ChooseBuild(9, { 31, 0, 20 }, 0)));

    L::Input in;
    for (L::Cast s : { L::DemonArmor, L::DrainLife, L::LifeTap, L::CurseOfElements, L::BaneOfAgony, L::Corruption, L::Immolate,
                       L::SiphonLife, L::ShadowBolt, L::ShadowBoltTrance })
        in.known |= L::Bit(s);
    in.ready = in.known;
    in.talents = L::TBit(L::ShadowMastery);
    in.points = { 31, 0, 20 };
    in.has_target = in.in_combat = in.has_pet = in.armor_up = in.in_group = true;
    in.dots_only = true;
    // Play the list through: each DoT once, then the channel, never a hard-cast Shadow Bolt.
    std::vector<L::Cast> played;
    for (int i = 0; i < 6; ++i)
    {
        L::Cast const c = L::Pick(in);
        played.push_back(c);
        in.on_target |= L::Bit(c);
        in.target_left_ms[c] = 15000;
    }
    CHECK(played == std::vector<L::Cast>{ L::BaneOfAgony, L::CurseOfElements, L::Corruption, L::SiphonLife, L::Immolate, L::DrainLife });
    in.trance = true;
    CHECK(L::Pick(in) == L::ShadowBoltTrance);
    in.trance = false;
    in.dots_only = false;
    CHECK(L::Pick(in) == L::ShadowBolt);        // the plain key is unchanged
}

TEST_CASE("SelfBotRemaster: whoever holds a movement key steers", "[selfbotremaster]")
{
    Hands hands;
    hands.Start(10000);
    CHECK_FALSE(hands.MayWalk(10000));
    CHECK(hands.MayWalk(11500));

    // Running on while something attacks: neither a step nor a turn, however long it takes.
    for (uint32_t now = 20000; now <= 30000; now += 250)
    {
        hands.See(now, true, false);
        CHECK_FALSE(hands.MayWalk(now));
        CHECK_FALSE(hands.MayTurn(now));
    }
    CHECK_FALSE(hands.MayTurn(31499));
    CHECK(hands.MayTurn(31500));
    CHECK(hands.MayWalk(31500));

    // After a walk of its own the keys get through before the next one.
    hands.See(40000, false, true);
    CHECK_FALSE(hands.MayWalk(40250));
    CHECK(hands.MayTurn(40250));
    CHECK(hands.MayWalk(40300));

    // The clock wraps after 49 days.
    hands.Start(4294967000u);
    CHECK(hands.PlayerSteers(200u));
    CHECK_FALSE(hands.PlayerSteers(1300u));
}

TEST_CASE("SelfBotRemaster: walking and turning are off until switched on", "[selfbotremaster]")
{
    for (Mode mode : { Mode::Auto, Mode::Combat, Mode::Raid })
    {
        Settings s;
        s.SetMode(mode);
        CHECK_FALSE(s.Has(Move));
        CHECK_FALSE(s.Has(Facing));
        CHECK_FALSE(s.Has(Avoidance));
    }
    Settings s;
    s.features |= Move | Facing;
    s.EndSession();
    CHECK_FALSE(s.Has(Move));
    CHECK_FALSE(s.Has(Facing));
}
