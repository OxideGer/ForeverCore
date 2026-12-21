// RegionPet - which beast of the region a hunter companion's granted pet is (Playerbot.HunterPet.Region.Enable). Pure rules, no core
// types: the caller lists the region's tameable beasts from the creature spawns.
#pragma once

#include <charconv>
#include <cstddef>
#include <cstdint>
#include <map>
#include <string_view>
#include <vector>

namespace Playerbot::V2::World {

struct RegionBeast
{
    std::uint32_t entry = 0;
    std::uint32_t family = 0;
    std::uint32_t attack_ms = 2000;
};

constexpr std::uint8_t kRegionPetRandomLevel = 60;   // from here on any beast of the region, not the best

// How good a pet family is for a group, from the vanilla family modifiers (percent of a plain pet): damage counts most, health and
// armor break the tie. A family vanilla did not have counts as a plain pet.
constexpr int RegionPetScore(std::uint32_t family)
{
    struct Mods { std::uint32_t family; int damage, health, armor; };
    constexpr Mods kMods[] = {
        { 1, 100, 100, 105 },   // wolf
        { 2, 110, 98, 100 },    // cat
        { 3, 107, 100, 100 },   // spider
        { 4, 91, 108, 105 },    // bear
        { 5, 90, 104, 109 },    // boar
        { 6, 95, 95, 110 },     // crocolisk
        { 7, 100, 100, 105 },   // carrion bird
        { 8, 95, 96, 113 },     // crab
        { 9, 102, 104, 100 },   // gorilla
        { 11, 110, 95, 103 },   // raptor
        { 12, 100, 105, 100 },  // tallstrider
        { 20, 94, 100, 110 },   // scorpid
        { 21, 90, 100, 113 },   // turtle
        { 24, 107, 100, 100 },  // bat
        { 25, 100, 100, 105 },  // hyena
        { 26, 107, 100, 100 },  // owl
        { 27, 107, 100, 100 },  // wind serpent
    };
    for (Mods const& m : kMods)
        if (m.family == family)
            return m.damage * 10 + m.health + m.armor;
    return 1200;
}

// The pet for a hunter of `level`: below 60 the best beast of `wanted_family` when the region has one (0 = no wish), else the best of
// all; from 60 on beast number `roll` of the region. 0 = the region has none.
inline std::uint32_t PickRegionPet(std::vector<RegionBeast> const& beasts, std::uint32_t wanted_family, std::uint8_t level, std::uint32_t roll)
{
    if (beasts.empty())
        return 0;
    if (level >= kRegionPetRandomLevel)
        return beasts[roll % beasts.size()].entry;
    RegionBeast const* best = nullptr;
    auto const better = [wanted_family](RegionBeast const& a, RegionBeast const& b)
    {
        bool const wa = wanted_family && a.family == wanted_family, wb = wanted_family && b.family == wanted_family;
        if (wa != wb)
            return wa;
        if (int const sa = RegionPetScore(a.family), sb = RegionPetScore(b.family); sa != sb)
            return sa > sb;
        if (a.attack_ms != b.attack_ms)
            return a.attack_ms < b.attack_ms;
        return a.entry < b.entry;
    };
    for (RegionBeast const& b : beasts)
        if (!best || better(b, *best))
            best = &b;
    return best->entry;
}

// "12:4, 40:1" -> { zone 12: family 4, zone 40: family 1 }. A part that is not two numbers is skipped.
inline std::map<std::uint32_t, std::uint32_t> ParseRegionFamilies(std::string_view text)
{
    std::map<std::uint32_t, std::uint32_t> out;
    auto const number = [](std::string_view s)
    {
        while (!s.empty() && s.front() == ' ') s.remove_prefix(1);
        while (!s.empty() && (s.back() == ' ' || s.back() == '\r')) s.remove_suffix(1);
        std::uint32_t v = 0;
        auto const [end, ec] = std::from_chars(s.data(), s.data() + s.size(), v);
        return ec == std::errc() && end == s.data() + s.size() ? v : 0u;
    };
    while (!text.empty())
    {
        std::size_t const comma = text.find(',');
        std::string_view const part = text.substr(0, comma);
        if (std::size_t const colon = part.find(':'); colon != std::string_view::npos)
            if (std::uint32_t const zone = number(part.substr(0, colon)), family = number(part.substr(colon + 1)); zone && family)
                out[zone] = family;
        if (comma == std::string_view::npos)
            break;
        text.remove_prefix(comma + 1);
    }
    return out;
}

} // namespace Playerbot::V2::World
