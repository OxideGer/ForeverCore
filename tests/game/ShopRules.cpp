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

#include "../../src/modules/IngameShop/ShopRules.h"

using namespace Shop::Rules;

TEST_CASE("Shop: discounts never make a product free", "[shop]")
{
    CHECK(Discounted(100, 0) == 100);
    CHECK(Discounted(100, 25) == 75);
    CHECK(Discounted(1, 50) == 1);
    CHECK(Discounted(10, 100) == 1);
    CHECK(Discounted(0, 50) == 0);
    CHECK(Discounted(4000000000u, 50) == 2000000000u);
}

TEST_CASE("Shop: Gold Market fee", "[shop]")
{
    CHECK(Fee(100, 10) == 10);
    CHECK(Fee(5, 10) == 1);
    CHECK(Fee(5, 0) == 0);
    CHECK(Fee(50, 500) == 50);
}

TEST_CASE("Shop: sale weekdays", "[shop]")
{
    CHECK(OnWeekday("", 3));
    CHECK(OnWeekday("0,6", 6));
    CHECK(OnWeekday("0, 6", 0));
    CHECK_FALSE(OnWeekday("0,6", 3));
    CHECK(OnWeekday("9", 3));       // no weekday in it: like empty
}

TEST_CASE("Shop: times and limits of an offer", "[shop]")
{
    CHECK(OnSale({}, 1000));
    CHECK_FALSE(OnSale({ .Start = 1001 }, 1000));
    CHECK(OnSale({ .Start = 1000, .End = 1001 }, 1000));
    CHECK_FALSE(OnSale({ .End = 1000 }, 1000));

    CHECK(WithinLimits({}, 99, 99));
    CHECK(WithinLimits({ .LimitPerAccount = 2 }, 1, 1));
    CHECK_FALSE(WithinLimits({ .LimitPerAccount = 2 }, 2, 0));
    CHECK_FALSE(WithinLimits({ .LimitPerDay = 1 }, 5, 1));
    CHECK(WithinLimits({ .LimitPerDay = 1 }, 5, 0));
}

TEST_CASE("Shop: the daily cap", "[shop]")
{
    CHECK(Capped(5, 0, 10) == 5);
    CHECK(Capped(5, 8, 10) == 2);
    CHECK(Capped(5, 10, 10) == 0);
    CHECK(Capped(5, 12, 10) == 0);      // the cap was lowered
    CHECK(Capped(5, 500, 0) == 5);      // none
}

TEST_CASE("Shop: old bosses are no achievement", "[shop]")
{
    CHECK(BossCounts(63, 60));
    CHECK(BossCounts(50, 60));
    CHECK_FALSE(BossCounts(20, 60));
}

TEST_CASE("Shop: voucher codes are safe in a query", "[shop]")
{
    CHECK(VoucherCode("xmas-2026") == "XMAS-2026");
    CHECK(VoucherCode("abc").empty());
    CHECK(VoucherCode("A' OR 1=1").empty());
    CHECK(VoucherCode(std::string(33, 'A')).empty());
}
