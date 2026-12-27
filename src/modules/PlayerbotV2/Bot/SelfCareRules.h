// SPDX-License-Identifier: GPL-2.0-or-later
// SelfCareRules - the numbers behind Fleet/SelfCare (bandages, cooking), the shared healing supplies (Session/GroupOrders SUPPLY_SHARE)
// and what goes to the enchanter (Session/EnchantDesk). Pure, tested in tests/game/ClassicSelfCareRules.cpp.

#pragma once

#include <cstdint>
#include <vector>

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

// ---- Old supplies for the auction house (Fleet/OldSupplies) ----
constexpr std::uint32_t kKeepOfKind = 5;       // of one kind of potion, elixir or bandage this many stay, old or new

// One effect of using an item.
struct Effect
{
    std::uint32_t effect = 0;   // SpellEffectName
    std::uint32_t aura = 0;     // AuraType
    std::int32_t misc = 0;      // which stat, power, school
    std::int32_t value = 0;
};

// Both do the same thing, one perhaps more of it. Nothing known about an item: never the same.
inline bool SameKind(std::vector<Effect> const& a, std::vector<Effect> const& b)
{
    if (a.empty() || a.size() != b.size())
        return false;
    for (std::size_t i = 0; i < a.size(); ++i)
        if (a[i].effect != b[i].effect || a[i].aura != b[i].aura || a[i].misc != b[i].misc)
            return false;
    return true;
}

// `a` does what `b` does, more of it in at least one effect and less in none.
inline bool Better(std::vector<Effect> const& a, std::vector<Effect> const& b)
{
    if (!SameKind(a, b))
        return false;
    bool more = false;
    for (std::size_t i = 0; i < a.size(); ++i)
    {
        std::int32_t const x = a[i].value < 0 ? -a[i].value : a[i].value, y = b[i].value < 0 ? -b[i].value : b[i].value;
        if (x < y)
            return false;
        more = more || x > y;
    }
    return more;
}

// How many of an old stack are sold while `of_kind` of that kind (this stack too, if the bot can use it) are in the bags.
constexpr std::uint32_t OldToSell(std::uint32_t stack, std::uint32_t of_kind)
{
    std::uint32_t const spare = of_kind > kKeepOfKind ? of_kind - kKeepOfKind : 0;
    return stack < spare ? stack : spare;
}

} // namespace Playerbot::V2::SelfCareRules
