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

#include "../../src/modules/BlackMarket/BlackMarketRules.h"

using namespace BlackMarket::Rules;

TEST_CASE("BlackMarket: the first bid must reach the starting bid", "[blackmarket]")
{
    BidCheck check{ .Bid = 99 * Gold, .StartingBid = 100 * Gold, .MaxBid = 1000 * Gold, .Money = 5000 * Gold };
    CHECK(Check(check) == BidResult::HigherBid);
    check.Bid = 100 * Gold;
    CHECK(Check(check) == BidResult::Ok);
}

TEST_CASE("BlackMarket: later bids need the increment", "[blackmarket]")
{
    CHECK(MinIncrement(1000 * Gold, 5) == 50 * Gold);
    CHECK(MinIncrement(210 * Gold, 5) == 10 * Gold);    // whole gold
    CHECK(MinIncrement(10 * Gold, 5) == Gold);          // at least 1 gold
    CHECK(MinIncrement(1000 * Gold, 0) == Gold);

    BidCheck check{ .Bid = 1049 * Gold, .CurrentBid = 1000 * Gold, .StartingBid = 100 * Gold, .MaxBid = 2000 * Gold, .Money = 5000 * Gold };
    CHECK(Check(check) == BidResult::HigherBid);
    check.Bid = 1050 * Gold;
    CHECK(Check(check) == BidResult::Ok);
}

TEST_CASE("BlackMarket: bids that are refused", "[blackmarket]")
{
    BidCheck const good{ .Bid = 200 * Gold, .CurrentBid = 100 * Gold, .StartingBid = 50 * Gold, .MaxBid = 1000 * Gold, .Money = 200 * Gold };
    CHECK(Check(good) == BidResult::Ok);

    BidCheck check = good;
    check.Ended = true;
    CHECK(Check(check) == BidResult::ItemNotFound);
    check = good;
    check.IsHighBidder = true;
    CHECK(Check(check) == BidResult::AlreadyBid);
    check = good;
    check.Money = 200 * Gold - 1;
    CHECK(Check(check) == BidResult::NotEnoughMoney);
    check = good;
    check.Bid = 1001 * Gold;
    check.Money = 5000 * Gold;
    CHECK(Check(check) == BidResult::HigherBid);
}

TEST_CASE("BlackMarket: a late bid moves the end, an early one does not", "[blackmarket]")
{
    CHECK(EndAfterBid(1000, 1010, 1800) == 2800);
    CHECK(EndAfterBid(1000, 9000, 1800) == 9000);
    CHECK(EndAfterBid(1000, 1010, 0) == 1010);
}

TEST_CASE("BlackMarket: an ended auction has no time left", "[blackmarket]")
{
    CHECK(SecondsLeft(1000, 1060) == 60);
    CHECK(SecondsLeft(1000, 1000) == 0);
    CHECK(SecondsLeft(1000, 500) == 0);     // the tick missed the exact second
}

TEST_CASE("BlackMarket: market ids of the stock carry the item", "[blackmarket]")
{
    CHECK(IsGenerated(GeneratedId(13335)));
    CHECK(GeneratedItem(GeneratedId(13335)) == 13335);
    CHECK_FALSE(IsGenerated(12));
    CHECK(GeneratedItem(12) == 0);
}

TEST_CASE("BlackMarket: deliveries fill up to the limit", "[blackmarket]")
{
    CHECK(DeliverySize(0, 12) == 12);
    CHECK(DeliverySize(9, 12) == 3);
    CHECK(DeliverySize(20, 12) == 0);       // the limit was lowered
}

TEST_CASE("BlackMarket: starting bids", "[blackmarket]")
{
    CHECK(StartingBid(63, 4, 0, 1.f) == 350 * Gold);
    CHECK(StartingBid(63, 4, 0, 2.f) == 710 * Gold);
    CHECK(StartingBid(63, 4, 1234 * Gold, 1.f) == 1200 * Gold);     // a known market price counts
    CHECK(StartingBid(1, 2, 0, 1.f) == Gold);                       // never free

    CHECK(PriceLevel(63, false, 0) == 63);
    CHECK(PriceLevel(1, true, 300) == 60);      // a recipe with item level 1
    CHECK(PriceLevel(1, true, 0) == 20);
}
