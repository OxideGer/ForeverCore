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

// SelfBot Remaster: which talent tree a character plays. LazyKey's class lists recognise the finer builds by their talents; this
// settles what talents alone cannot tell (a build assigned to the character) and what to play before and between them.
#pragma once

#include "Features.h"

#include <array>

namespace SelfBot {

// Retail ChrSpecialization ids of the three trees, left to right (ChrClasses id). Guardian (104) is the Feral tree played as a tank.
constexpr std::array<uint32_t, 3> SpecsOf(uint8_t cls)
{
    switch (cls)
    {
        case 1:  return { 71, 72, 73 };
        case 2:  return { 65, 66, 70 };
        case 3:  return { 253, 254, 255 };
        case 4:  return { 259, 260, 261 };
        case 5:  return { 256, 257, 258 };
        case 7:  return { 262, 263, 264 };
        case 8:  return { 62, 63, 64 };
        case 9:  return { 265, 266, 267 };
        case 11: return { 102, 103, 105 };
        default: return { 0, 0, 0 };
    }
}

constexpr int TreeOf(uint8_t cls, uint32_t spec)
{
    if (!spec) return 0;
    if (cls == 11 && spec == 104) return 2;
    std::array<uint32_t, 3> const specs = SpecsOf(cls);
    for (int i = 0; i < 3; ++i)
        if (specs[size_t(i)] == spec) return i + 1;
    return 0;
}

constexpr int Deepest(std::array<int32_t, 3> const& points)
{
    int best = 0;
    for (int i = 0; i < 3; ++i)
        if (points[size_t(i)] > 0 && (!best || points[size_t(i)] > points[size_t(best - 1)])) best = i + 1;
    return best;
}

enum class From : uint8_t { Unknown, Talents, Assigned };

struct Build
{
    int tree = 0;
    uint32_t spec = 0;
    From from = From::Unknown;
};

// An assigned spec counts while the talents back it: 11 points in its tree (the first real talent of a tree), or none spent at all.
constexpr Build ChooseBuild(uint8_t cls, std::array<int32_t, 3> const& points, uint32_t assigned)
{
    int const wanted = TreeOf(cls, assigned);
    bool const none = points[0] + points[1] + points[2] == 0;
    if (wanted && (none || points[size_t(wanted - 1)] >= 11))
        return { wanted, assigned, From::Assigned };
    if (int const tree = Deepest(points))
        return { tree, SpecsOf(cls)[size_t(tree - 1)], From::Talents };
    return {};
}

constexpr RoleChoice RoleOfSpec(uint32_t spec)
{
    switch (spec)
    {
        case 73: case 66: case 104: return RoleChoice::Tank;
        case 65: case 256: case 257: case 264: case 105: return RoleChoice::Healer;
        default: return RoleChoice::Dps;
    }
}

// The role to play. `bear`: a feral druid in Bear Form tanks, whatever the talents say.
constexpr RoleChoice PlayedRole(RoleChoice chosen, uint8_t cls, Build const& build, bool bear)
{
    if (chosen != RoleChoice::Auto) return chosen;
    if (cls == 11 && build.tree == 2 && bear) return RoleChoice::Tank;
    return RoleOfSpec(build.spec);
}

// A warlock with Affliction as the deepest tree plays damage over time only, unless told otherwise.
constexpr bool DotsOnly(Style style, uint8_t cls, Build const& build)
{
    return cls == 9 && (style == Style::Dots || (style == Style::Auto && build.tree == 1));
}

} // namespace SelfBot
