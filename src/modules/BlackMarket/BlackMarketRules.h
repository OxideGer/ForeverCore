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

#ifndef BLACK_MARKET_RULES_H
#define BLACK_MARKET_RULES_H

// The Black Market's decisions, without anything of the core, so the tests can check them (tests/game/BlackMarketRules.cpp).

#include <algorithm>
#include <cstdint>
#include <limits>

namespace BlackMarket::Rules
{
    constexpr uint64_t Gold = 10000;

    // The client's error numbers (SMSG_BLACK_MARKET_BID_ON_ITEM_RESULT).
    enum class BidResult : int32_t
    {
        Ok              = 0,
        ItemNotFound    = 1,
        AlreadyBid      = 2,
        HigherBid       = 4,
        DatabaseError   = 6,
        NotEnoughMoney  = 7,
        Restricted      = 9
    };

    // Generated stock needs no table: the market id carries the item. Ids below the base are rows of blackmarket_template.
    constexpr int32_t GeneratedBase = 0x40000000;
    constexpr bool IsGenerated(int32_t marketId) { return marketId > GeneratedBase; }
    constexpr int32_t GeneratedId(uint32_t itemId) { return GeneratedBase + int32_t(itemId); }
    constexpr uint32_t GeneratedItem(int32_t marketId) { return IsGenerated(marketId) ? uint32_t(marketId - GeneratedBase) : 0; }

    // How much the next bid has to add: a share of the current one in whole gold, at least 1 gold.
    constexpr uint64_t MinIncrement(uint64_t currentBid, uint32_t percent)
    {
        uint64_t const share = currentBid / 100 * percent;
        return std::max(share - share % Gold, Gold);
    }

    // The lowest bid that is accepted now.
    constexpr uint64_t LowestBid(uint64_t currentBid, uint64_t startingBid, uint32_t percent)
    {
        return currentBid ? currentBid + MinIncrement(currentBid, percent) : std::max<uint64_t>(startingBid, 1);
    }

    struct BidCheck
    {
        uint64_t Bid = 0;
        uint64_t CurrentBid = 0;
        uint64_t StartingBid = 0;
        uint64_t MaxBid = 0;
        uint64_t Money = 0;
        uint32_t IncrementPercent = 5;
        bool IsHighBidder = false;
        bool Ended = false;
    };

    constexpr BidResult Check(BidCheck const& check)
    {
        if (check.Ended)
            return BidResult::ItemNotFound;
        if (check.IsHighBidder)
            return BidResult::AlreadyBid;
        if (check.Bid < LowestBid(check.CurrentBid, check.StartingBid, check.IncrementPercent) || check.Bid > check.MaxBid)
            return BidResult::HigherBid;
        if (check.Money < check.Bid)
            return BidResult::NotEnoughMoney;
        return BidResult::Ok;
    }

    // A bid in the last `extension` seconds moves the end, so that others can still answer.
    constexpr int64_t EndAfterBid(int64_t now, int64_t end, int64_t extension)
    {
        return std::max(end, now + extension);
    }

    // Seconds until the end, never negative (an ended auction must not count as one that runs for 136 years).
    constexpr int32_t SecondsLeft(int64_t now, int64_t end)
    {
        return int32_t(std::clamp<int64_t>(end - now, 0, std::numeric_limits<int32_t>::max()));
    }

    // How many new auctions a delivery brings.
    constexpr uint32_t DeliverySize(uint32_t running, uint32_t maxAuctions)
    {
        return running < maxAuctions ? maxAuctions - running : 0;
    }

    // Whole gold, and from 100 gold on two leading digits: 357 gold 21 silver reads 350 gold.
    constexpr uint64_t RoundPrice(uint64_t copper)
    {
        uint64_t gold = std::max<uint64_t>(copper / Gold, 1);
        uint64_t step = 1;
        while (gold / step >= 100)
            step *= 10;
        return gold / step * step * Gold;
    }

    // Copper per item level squared: the scale of the auction house's value curve.
    constexpr uint32_t QualityFactor(uint32_t quality)
    {
        switch (quality)
        {
            case 0: return 1;
            case 1: return 2;
            case 2: return 28;
            case 3: return 110;
            case 4: return 900;
            default: return 9000;
        }
    }

    // Many recipes have item level 1: theirs is the skill they need (300 = level 60), and never less than 20.
    constexpr uint32_t PriceLevel(uint32_t itemLevel, bool recipe, uint32_t skill)
    {
        return recipe ? std::max({ itemLevel, skill / 5, uint32_t(20) }) : itemLevel;
    }

    // The starting bid of generated stock: the market price when the server knows one, otherwise from item level and quality.
    inline uint64_t StartingBid(uint32_t itemLevel, uint32_t quality, uint64_t marketPrice, float multiplier)
    {
        uint64_t const value = marketPrice ? marketPrice : uint64_t(itemLevel) * itemLevel * QualityFactor(quality);
        return RoundPrice(uint64_t(double(value) * std::clamp(multiplier, 0.01f, 1000.f)));
    }
}

#endif
