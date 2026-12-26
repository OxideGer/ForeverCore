// SPDX-License-Identifier: GPL-2.0-or-later
// WardrobeRules - the pure part of a companion's fixed look (Session/BotWardrobe.cpp): which item looks fit which slot and class. No
// engine types; tested in tests/game/ClassicWardrobe.cpp.
//
// The look follows the class, not the level: anything the class can ever wear is fine from level 1. A weapon's look shows while the bot
// holds a weapon of the same kind (one hand, two hands, ranged, shield, held in the off hand), so a staff never turns into a dagger.

#pragma once

#include <array>
#include <cstdint>
#include <string_view>
#include <utility>
#include <vector>

namespace Playerbot::V2::Wardrobe {

// Equipment slots with a look (EquipmentSlots values).
inline constexpr std::array<std::uint8_t, 14> kSlots = { 0, 2, 3, 4, 5, 6, 7, 8, 9, 14, 15, 16, 17, 18 };

constexpr bool IsLookSlot(std::uint32_t slot)
{
    for (std::uint8_t s : kSlots)
        if (s == slot)
            return true;
    return false;
}

// `inv` is the item's InventoryType value.
constexpr bool FitsSlot(std::uint32_t slot, std::uint32_t inv)
{
    switch (slot)
    {
        case 0:  return inv == 1;                               // head
        case 2:  return inv == 3;                               // shoulders
        case 3:  return inv == 4;                               // shirt
        case 4:  return inv == 5 || inv == 20;                  // chest, robe
        case 5:  return inv == 6;                               // waist
        case 6:  return inv == 7;                               // legs
        case 7:  return inv == 8;                               // feet
        case 8:  return inv == 9;                               // wrists
        case 9:  return inv == 10;                              // hands
        case 14: return inv == 16;                              // back
        case 15: return inv == 13 || inv == 17 || inv == 21;    // main hand: one-hand, two-hand, main hand
        case 16: return inv == 13 || inv == 14 || inv == 22 || inv == 23;   // off hand: one-hand, shield, off hand, held
        case 17: return inv == 15 || inv == 25 || inv == 26;    // ranged: bow, thrown, gun / crossbow / wand
        case 18: return inv == 19;                              // tabard
        default: return false;
    }
}

struct Piece
{
    std::uint32_t item_class = 0;      // 2 weapon, 4 armor
    std::uint32_t subclass = 0;
    std::uint32_t inv = 0;
    std::int32_t  allowable_class = -1;
};

// `armor_tier` is the best armor subclass of the class (1 cloth .. 4 plate), `weapon_mask` its weapon subclasses.
constexpr bool ClassMayWear(Piece const& p, std::uint8_t cls, std::uint32_t armor_tier, std::uint32_t weapon_mask)
{
    if (cls == 0 || cls > 31 || !(std::uint32_t(p.allowable_class) & (1u << (cls - 1))))
        return false;
    if (p.item_class == 2)
        return p.subclass < 32 && (weapon_mask & (1u << p.subclass)) != 0;
    if (p.item_class != 4)
        return false;
    if (p.inv == 14)                                    // shield
        return cls == 1 || cls == 2 || cls == 7;
    if (p.inv == 16 || p.subclass == 0 || p.subclass == 5)   // cloaks, shirts, tabards, held items, cosmetic pieces
        return true;
    return p.subclass <= armor_tier;
}

// "0:16866;4:0": slot and item (0 = the worn item again). Bad parts make the whole list bad; a slot named twice counts once, the last.
inline std::vector<std::pair<std::uint8_t, std::uint32_t>> ParseLooks(std::string_view text, bool& bad)
{
    std::vector<std::pair<std::uint8_t, std::uint32_t>> out;
    bad = false;
    while (!text.empty())
    {
        std::size_t const end = text.find(';');
        std::string_view const part = text.substr(0, end);
        text = end == std::string_view::npos ? std::string_view() : text.substr(end + 1);
        std::size_t const colon = part.find(':');
        auto number = [&](std::string_view s) -> std::uint32_t
        {
            if (s.empty() || s.size() > 9)
            {
                bad = true;
                return 0;
            }
            std::uint32_t n = 0;
            for (char c : s)
            {
                if (c < '0' || c > '9')
                {
                    bad = true;
                    return 0;
                }
                n = n * 10u + std::uint32_t(c - '0');
            }
            return n;
        };
        if (colon == std::string_view::npos)
        {
            bad = true;
            return {};
        }
        std::uint32_t const slot = number(part.substr(0, colon));
        std::uint32_t const item = number(part.substr(colon + 1));
        if (bad || !IsLookSlot(slot))
        {
            bad = true;
            return {};
        }
        std::erase_if(out, [&](auto const& e) { return e.first == slot; });
        out.emplace_back(std::uint8_t(slot), item);
    }
    return out;
}

} // namespace Playerbot::V2::Wardrobe
