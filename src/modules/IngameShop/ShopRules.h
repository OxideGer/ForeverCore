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

#ifndef SHOP_RULES_H
#define SHOP_RULES_H

// The shop's decisions, without anything of the core, so the tests can check them (tests/game/ShopRules.cpp).

#include <algorithm>
#include <cstdint>
#include <string>
#include <string_view>

namespace Shop::Rules
{
    // Price after a discount, rounded up: a product that costs something never becomes free.
    constexpr uint32_t Discounted(uint32_t price, uint32_t percent)
    {
        return uint32_t((uint64_t(price) * (100 - std::min<uint32_t>(percent, 99)) + 99) / 100);
    }

    // What the Gold Market keeps from a sale: at least 1 point while there is a fee.
    constexpr uint32_t Fee(uint32_t price, uint32_t percent)
    {
        uint32_t const fee = uint32_t(uint64_t(price) * std::min<uint32_t>(percent, 100) / 100);
        return percent && price && !fee ? 1 : fee;
    }

    // Weekdays as "0,6" (0 = Sunday), empty = every day. Anything that is no weekday is ignored.
    constexpr bool OnWeekday(std::string_view days, uint32_t today)
    {
        bool any = false;
        for (char day : days)
        {
            if (day < '0' || day > '6')
                continue;
            any = true;
            if (uint32_t(day - '0') == today)
                return true;
        }
        return !any;
    }

    // A row of shop_product_rule. 0 = no limit.
    struct Offer
    {
        int64_t Start = 0;
        int64_t End = 0;
        uint32_t Discount = 0;
        uint32_t LimitPerAccount = 0;
        uint32_t LimitPerDay = 0;
        uint32_t MinLevel = 0;
    };

    constexpr bool OnSale(Offer const& offer, int64_t now)
    {
        return (!offer.Start || now >= offer.Start) && (!offer.End || now < offer.End);
    }

    constexpr bool WithinLimits(Offer const& offer, uint32_t bought, uint32_t boughtToday)
    {
        return (!offer.LimitPerAccount || bought < offer.LimitPerAccount) && (!offer.LimitPerDay || boughtToday < offer.LimitPerDay);
    }

    // How much of a reward still fits under the daily cap (0 = no cap).
    constexpr uint32_t Capped(uint32_t points, uint32_t today, uint32_t cap)
    {
        if (!cap)
            return points;
        return today >= cap ? 0 : std::min(points, cap - today);
    }

    // Bosses far below the player are no achievement.
    constexpr bool BossCounts(uint32_t bossLevel, uint32_t playerLevel)
    {
        return bossLevel + 10 >= playerLevel;
    }

    // Voucher codes: letters, digits and dashes, 4 to 32 characters, upper case. Empty when it is none.
    inline std::string VoucherCode(std::string_view text)
    {
        if (text.size() < 4 || text.size() > 32)
            return {};
        std::string code;
        for (char c : text)
        {
            if (c >= 'a' && c <= 'z')
                c = char(c - 'a' + 'A');
            if (!((c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '-'))
                return {};
            code += c;
        }
        return code;
    }
}

#endif
