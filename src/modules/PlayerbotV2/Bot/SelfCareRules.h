// SPDX-License-Identifier: GPL-2.0-or-later
// SelfCareRules - the numbers behind Fleet/SelfCare (bandages, cooking), the shared healing supplies (Session/GroupOrders SUPPLY_SHARE)
// and what goes to the enchanter (Session/EnchantDesk). Pure, tested in tests/game/ClassicSelfCareRules.cpp.

#pragma once

#include <cstdint>

namespace Playerbot::V2::SelfCareRules {

constexpr std::uint32_t kBandageStock = 10;    // it makes bandages until it carries this many
constexpr std::uint8_t kBandageBelow = 65;     // health (percent) below which somebody else is bandaged

// ---- Healing supplies shared in the group ----
constexpr std::uint32_t kReserve = 3;          // what the giver keeps at least
constexpr std::uint32_t kShareMost = 5;        // handed over at once

// How many of one kind (bandages, healing or mana potions) go from a bot that has `giver` to one that has `taker`: only to one with
// none, half of what the giver has over its reserve. 0 = nothing.
constexpr std::uint32_t Share(std::uint32_t giver, std::uint32_t taker)
{
    if (taker || giver <= kReserve)
        return 0;
    std::uint32_t const half = (giver - kReserve + 1) / 2;
    return half < kShareMost ? half : kShareMost;
}

// ---- Gear for the enchanter ----
// How many pieces the others may bring an enchanter with `free` bag slots: two stay open for what comes out.
constexpr std::uint32_t kDustSlots = 2;
constexpr std::uint32_t Room(std::uint32_t free) { return free > kDustSlots ? free - kDustSlots : 0; }
// A piece the game refuses to take apart this often is given up.
constexpr std::uint32_t kApartTries = 5;

struct Piece
{
    std::uint32_t quality = 0;        // 2 green, 3 blue, 4 purple
    bool gear = false;                // a weapon or armour
    bool bound = false;
    bool quest = false;
    std::uint32_t skill_needed = 0;   // Enchanting skill the disenchant takes
    bool can_be = false;              // the game has a disenchant result for it
    bool wanted = false;              // a bot of the group or the player would wear it, now or within a few levels
};

// `handed`: the piece changes hands for it (then it may not be soulbound). `max_quality`: Playerbot.Enchanter.MaxQuality.
constexpr bool ToDisenchant(Piece const& p, std::uint32_t skill, std::uint32_t max_quality, bool handed)
{
    return p.gear && p.can_be && !p.quest && !p.wanted && p.quality >= 2 && p.quality <= max_quality && p.quality <= 4 && skill >= p.skill_needed
        && !(handed && p.bound);
}

} // namespace Playerbot::V2::SelfCareRules
