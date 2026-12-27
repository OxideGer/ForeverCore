// SPDX-License-Identifier: GPL-2.0-or-later
// SwapGuard - an equip order puts what was worn into the bag slot the new item came from. A bot thinks several times on one picture of
// its bags, so the same order sent again before the next picture takes the old item out of that very slot and undoes the swap (a bot
// told to fish held its weapon again and the cast failed). BotIntentEmitter::equip_item asks here first. Pure, tested.

#pragma once

#include <cstdint>

namespace Playerbot {

struct SwapGuard
{
    static constexpr std::uint32_t kSettleMs = 1500;   // the next picture of the bags is there by then

    std::uint32_t at_ms = 0;
    std::uint32_t key = 0;

    // The last swap may not show in the snapshot yet.
    bool Settling(std::uint32_t now_ms) const { return at_ms != 0 && now_ms - at_ms < kSettleMs; }

    // False: the same swap went out a moment ago.
    bool Take(std::uint8_t bag, std::uint8_t slot, std::uint8_t to, std::uint32_t now_ms)
    {
        std::uint32_t const k = (std::uint32_t(bag) << 16) | (std::uint32_t(slot) << 8) | to;
        if (Settling(now_ms) && key == k)
            return false;
        at_ms = now_ms ? now_ms : 1u;
        key = k;
        return true;
    }
};

} // namespace Playerbot
