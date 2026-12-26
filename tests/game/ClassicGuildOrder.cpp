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

#include "../../src/modules/PlayerbotV2/Bot/GuildOrder.h"

#include <string_view>
#include <vector>

using namespace Playerbot::V2::GuildOrder;

TEST_CASE("GuildOrder: parsing an order", "[guildorder]")
{
    SECTION("not an order")
    {
        CHECK(ParseRequest("follow", 100).type == Kind::None);
        CHECK(ParseRequest("orders", 100).type == Kind::None);
        CHECK(ParseRequest("order", 100).type == Kind::None);
        CHECK(ParseRequest("order   ", 100).type == Kind::None);
    }
    SECTION("list and cancel")
    {
        CHECK(ParseRequest("order list", 100).type == Kind::List);
        CHECK(ParseRequest("  ORDER  Status", 100).type == Kind::List);
        CHECK(ParseRequest("order cancel", 100).type == Kind::Cancel);
        CHECK(ParseRequest("Order stop", 100).type == Kind::Cancel);
    }
    SECTION("by name, count first, last or absent")
    {
        Request r = ParseRequest("order copper ore 20", 100);
        CHECK(r.type == Kind::Get);
        CHECK(r.name == "copper ore");
        CHECK(r.count == 20);
        r = ParseRequest("Order x5 Peacebloom", 100);
        CHECK(r.name == "peacebloom");
        CHECK(r.count == 5);
        r = ParseRequest("order silverleaf", 100);
        CHECK(r.name == "silverleaf");
        CHECK(r.count == 1);
    }
    SECTION("by link, count clamped")
    {
        Request const r = ParseRequest("order |cffffffff|Hitem:2770::::::::|h[Copper Ore]|h|r x500", 100);
        CHECK(r.type == Kind::Get);
        CHECK(r.item_entry == 2770);
        CHECK(r.count == 100);
    }
}

TEST_CASE("GuildOrder: who may order", "[guildorder]")
{
    Who w;
    w.enabled = true;
    w.bot_guild = 7;
    w.player_guild = 7;
    CHECK(Refusal(w) == nullptr);

    Who off = w;
    off.enabled = false;
    CHECK(std::string_view(Refusal(off)) == "disabled");

    Who owned = w;
    owned.bot_owned = true;
    CHECK(std::string_view(Refusal(owned)) == "owned");

    Who other = w;
    other.player_guild = 8;
    CHECK(std::string_view(Refusal(other)) == "not_guild");

    Who none = w;
    none.player_guild = 0;
    none.bot_guild = 0;
    CHECK(std::string_view(Refusal(none)) == "not_guild");   // two guildless characters are not one guild

    Who grouped = w;
    grouped.bot_in_group = true;
    CHECK(std::string_view(Refusal(grouped)) == "in_group");

    Who own_group = grouped;
    own_group.same_group = true;
    CHECK(Refusal(own_group) == nullptr);                    // a bot of the player's group may go off for it
    own_group.player_guild = 0;
    CHECK(Refusal(own_group) == nullptr);                    // guild or not
    own_group.bot_owned = true;
    CHECK(std::string_view(Refusal(own_group)) == "owned");  // another player's companion in the same group

    Who busy = w;
    busy.busy_for_other = true;
    CHECK(std::string_view(Refusal(busy)) == "busy");
}

TEST_CASE("GuildOrder: farm spots", "[guildorder]")
{
    SECTION("a dense patch a little further beats a lone node next door")
    {
        std::vector<Spawn> s = { { 50, 0, 0 } };                      // lone node 50 y away
        for (int i = 0; i < 6; ++i)
            s.push_back({ 600.0f + 20.0f * float(i), 0, 0 });         // six nodes ~600 y away
        std::vector<Spot> const spots = PickSpots(s, 0, 0);
        REQUIRE(!spots.empty());
        CHECK(spots.front().x >= 600.0f);
        CHECK(spots.front().nodes >= 3);
        CHECK(spots.back().x == 50.0f);                               // the lone node is kept as a last resort
    }
    SECTION("spots are apart and capped")
    {
        std::vector<Spawn> s;
        for (int i = 0; i < 40; ++i)
            s.push_back({ 100.0f * float(i), 0, 0 });
        std::vector<Spot> const spots = PickSpots(s, 0, 0);
        CHECK(spots.size() == kMaxSpots);
        for (std::size_t a = 0; a < spots.size(); ++a)
            for (std::size_t b = a + 1; b < spots.size(); ++b)
            {
                float const dx = spots[a].x - spots[b].x, dy = spots[a].y - spots[b].y;
                CHECK(dx * dx + dy * dy >= kSpotApart * kSpotApart);
            }
    }
    SECTION("past the range: none")
    {
        std::vector<Spawn> const s = { { 5000, 0, 0 }, { 5010, 0, 0 }, { 5020, 0, 0 } };
        CHECK(PickSpots(s, 0, 0, 3000.0f).empty());
        CHECK(PickSpots(std::vector<Spawn>{}, 0, 0).empty());
    }
}

TEST_CASE("GuildOrder: next step", "[guildorder]")
{
    State s;
    s.want = 20;
    s.started_ms = s.last_gain_ms = s.spot_since_ms = 1000;
    s.now_ms = 2000;
    s.spots = 3;

    SECTION("count there: deliver, even with no spots")
    {
        s.have = 20;
        CHECK(Next(s) == Step::Deliver);
        s.spots = 0;
        CHECK(Next(s) == Step::Deliver);
    }
    SECTION("working")
    {
        s.have = 4;
        CHECK(Next(s) == Step::Farm);
    }
    SECTION("a spent spot moves on, the last one ends the order")
    {
        s.now_ms = 1000 + kSpotNoGainMs;
        CHECK(Next(s) == Step::NextSpot);
        s.spot = 2;
        CHECK(Next(s) == Step::EndNoSource);
    }
    SECTION("a new item resets the spot clock")
    {
        s.now_ms = 1000 + kSpotNoGainMs;
        s.last_gain_ms = s.now_ms - 1000;
        CHECK(Next(s) == Step::Farm);
    }
    SECTION("nothing to farm and the bags fall short")
    {
        s.spots = 0;
        CHECK(Next(s) == Step::EndNoSource);
    }
    SECTION("time limits")
    {
        s.spots = 6;
        s.now_ms = 1000 + kNoGainEndMs;
        s.last_gain_ms = 1000;
        s.spot_since_ms = s.now_ms;   // even on a fresh spot
        CHECK(Next(s) == Step::EndTimeout);
        s.last_gain_ms = s.now_ms;
        s.now_ms = 1000 + kOrderMaxMs;
        CHECK(Next(s) == Step::EndTimeout);
    }
    SECTION("a bot that left the group for it has no time limit and goes round its spots")
    {
        s.patient = true;
        s.now_ms = 1000 + kOrderMaxMs * 5;
        s.last_gain_ms = s.now_ms - 1000;
        CHECK(Next(s) == Step::Farm);
        s.spot = s.spots - 1;
        s.last_gain_ms = s.now_ms - kNoGainEndMs;
        CHECK(Next(s) == Step::NextSpot);
        CHECK(SpotAfter(s.spot, s.spots) == 0);
        CHECK(SpotAfter(0, 3) == 1);
        CHECK(SpotAfter(0, 1) == 0);
    }
    SECTION("offline: kept a while, then dropped")
    {
        s.online = false;
        s.offline_since_ms = 2000;
        s.now_ms = 2000 + kOfflineKeepMs - 1;
        CHECK(Next(s) == Step::Farm);
        s.now_ms = 2000 + kOfflineKeepMs;
        CHECK(Next(s) == Step::EndGone);
    }
}

TEST_CASE("GuildOrder: pauses", "[guildorder]")
{
    Pause p;
    CHECK(!Paused(p));
    Pause c = p; c.in_combat = true;   CHECK(Paused(c));
    Pause h = p; h.hp_pct = 50;        CHECK(Paused(h));
    Pause m = p; m.mana_pct = 30;      CHECK(Paused(m));
    Pause b = p; b.free_slots = 1;     CHECK(Paused(b));
    Pause d = p; d.dead = true;        CHECK(Paused(d));
}

TEST_CASE("GuildOrder: progress in quarters", "[guildorder]")
{
    CHECK(Quarter(0, 20) == 0);
    CHECK(Quarter(4, 20) == 0);
    CHECK(Quarter(5, 20) == 1);
    CHECK(Quarter(19, 20) == 3);
    CHECK(Quarter(20, 20) == 4);
    CHECK(Quarter(0, 0) == 4);
}

TEST_CASE("GuildOrder: taking a bot of another guild", "[guildorder]")
{
    Recruit r;
    r.is_bot = r.has_guild = r.may_invite = true;
    CHECK(RecruitRefusal(r) == nullptr);
    auto why = [](Recruit const& x) { return std::string_view(RecruitRefusal(x)); };
    Recruit x = r; x.guild_master = true;  CHECK(why(x) == "master");
    x = r; x.may_invite = false;           CHECK(why(x) == "rank");
    x = r; x.has_guild = false;            CHECK(why(x) == "noguild");
    x = r; x.same_guild = true;            CHECK(why(x) == "member");
    x = r; x.same_faction = false;         CHECK(why(x) == "faction");
    x = r; x.others_bot = true;            CHECK(why(x) == "owned");
    x = r; x.is_bot = false;               CHECK(why(x) == "nobot");
}

TEST_CASE("GuildOrder: mails only at a mailbox", "[guildorder]")
{
    PostState s;
    CHECK(NextPost(s) == Post::GiveUp);          // no mailbox on the map
    s.boxes = 2; s.dist = 400.f; s.busy = true; s.since_ms = 1000; s.now_ms = 60000;
    CHECK(NextPost(s) == Post::Walk);            // on the road
    s.busy = false;
    CHECK(NextPost(s) == Post::Walk);            // a stop to eat is no reason to mail or to give up
    s.dist = 3.f; s.box_there = true; s.busy = true;
    CHECK(NextPost(s) == Post::Walk);            // there, but still walking or in a fight
    s.busy = false;
    CHECK(NextPost(s) == Post::Send);
    s.now_ms = s.since_ms + kBoxGiveUpMs;
    CHECK(NextPost(s) == Post::Send);            // late, but there
    s.box_there = false; s.now_ms = 60000;
    CHECK(NextPost(s) == Post::NextBox);         // the place without its mailbox
    s.dist = 400.f;
    CHECK(NextPost(s) == Post::Walk);
    s.now_ms = s.since_ms + kBoxGiveUpMs;
    CHECK(NextPost(s) == Post::NextBox);         // not reached in time
    s.box = 1;
    CHECK(NextPost(s) == Post::GiveUp);
    s.since_ms = 0xFFFFFF00u; s.now_ms = 0x100u; // the clock went round
    CHECK(NextPost(s) == Post::Walk);
}

TEST_CASE("GuildOrder: picking an item", "[guildorder]")
{
    CHECK(NameRank(L"copper ore", L"copper ore") == 0);
    CHECK(NameRank(L"copper ore", L"copper") == 1);
    CHECK(NameRank(L"rough copper vest", L"copper") == 2);
    CHECK(NameRank(L"uncoppered copper", L"copper") == 2);   // a later word counts
    CHECK(NameRank(L"uncoppered", L"copper") == 3);

    Page p = PageOf(0, 5, 18);
    CHECK(p.page == 1); CHECK(p.pages == 1); CHECK(p.from == p.to);
    p = PageOf(40, 3, 18);
    CHECK(p.pages == 3); CHECK(p.from == 36); CHECK(p.to == 40);
    p = PageOf(40, 9, 18);
    CHECK(p.page == 3);
    p = PageOf(100000, 1000, 30);
    CHECK(p.pages == 20); CHECK(p.to == kMaxFound);
    p = PageOf(100, 1, 0);
    CHECK(p.to == 1);
    p = PageOf(100, 1, 500);
    CHECK(p.to == kFindPage);
}

TEST_CASE("GuildOrder: ranks of the item list", "[guildorder]")
{
    CHECK(TierOf(0) == 0);
    CHECK(TierOf(1) == 1); CHECK(TierOf(75) == 1);
    CHECK(TierOf(76) == 2); CHECK(TierOf(150) == 2);
    CHECK(TierOf(151) == 3); CHECK(TierOf(225) == 3);
    CHECK(TierOf(226) == 4); CHECK(TierOf(300) == 4);
}

TEST_CASE("GuildOrder: into the guild bank", "[guildorder]")
{
    auto const link = Playerbot::V2::GuildOrder::ParseRequest("order bank |Hitem:2589::::|h[Linen Cloth]|h x20", 100);
    CHECK(link.to_bank);
    CHECK(link.item_entry == 2589);
    CHECK(link.count == 20);
    auto const name = Playerbot::V2::GuildOrder::ParseRequest("order  bank linen cloth x5", 100);
    CHECK(name.to_bank);
    CHECK(name.name == "linen cloth");
    CHECK(name.count == 5);
    CHECK_FALSE(Playerbot::V2::GuildOrder::ParseRequest("order linen cloth x5", 100).to_bank);
    CHECK_FALSE(Playerbot::V2::GuildOrder::ParseRequest("order bankers note x5", 100).to_bank);
}
