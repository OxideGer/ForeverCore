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

// SelfBot Remaster: circles on the ground to keep out of. Flat geometry; the caller checks a spot against the navmesh.
#pragma once

#include <algorithm>
#include <cmath>
#include <vector>

namespace SelfBot {

struct Spot { float x = 0.0f, y = 0.0f; };
struct Circle { float x = 0.0f, y = 0.0f, r = 0.0f; };

inline float Dist(Spot a, Spot b) { return std::hypot(a.x - b.x, a.y - b.y); }

inline bool InAny(std::vector<Circle> const& zones, Spot p, float margin = 0.0f)
{
    return std::ranges::any_of(zones, [&](Circle const& c) { return Dist(p, { c.x, c.y }) < c.r + margin; });
}

// How far the straight walk from a to b runs through the circles, added up.
inline float WalkInside(std::vector<Circle> const& zones, Spot a, Spot b)
{
    float const len = Dist(a, b);
    if (len < 0.01f) return 0.0f;
    float const dx = (b.x - a.x) / len, dy = (b.y - a.y) / len;
    float sum = 0.0f;
    for (Circle const& c : zones)
    {
        float const along = (c.x - a.x) * dx + (c.y - a.y) * dy;
        float const off2 = (c.x - a.x) * (c.x - a.x) + (c.y - a.y) * (c.y - a.y) - along * along;
        if (off2 >= c.r * c.r) continue;
        float const half = std::sqrt(c.r * c.r - std::max(0.0f, off2));
        sum += std::max(0.0f, std::min(len, along + half) - std::max(0.0f, along - half));
    }
    return sum;
}

// Lower is better: the walk, twice over for the part spent inside, and a little for drifting away from `anchor` (the target, or the
// player's own place when there is none) so a caster is not walked out of range for nothing.
inline float ExitCost(std::vector<Circle> const& zones, Spot from, Spot to, Spot anchor)
{
    float const drift = std::max(0.0f, Dist(to, anchor) - Dist(from, anchor));
    return Dist(from, to) + 2.0f * WalkInside(zones, from, to) + 0.5f * drift + 0.02f * Dist(to, anchor);   // the last term settles ties
}

// Spots outside every circle within `reach` of `from`, the best first. Empty when `from` is safe already or there is no way out.
inline std::vector<Spot> Exits(std::vector<Circle> const& zones, Spot from, Spot anchor, float reach, float margin = 1.0f)
{
    std::vector<Spot> out;
    if (!InAny(zones, from)) return out;
    constexpr int kBearings = 24;
    constexpr float kStep = 0.5f;
    for (int i = 0; i < kBearings; ++i)
    {
        float const angle = 6.2831853f * float(i) / float(kBearings);
        float const dx = std::cos(angle), dy = std::sin(angle);
        for (float d = kStep; d <= reach; d += kStep)
        {
            Spot const p{ from.x + dx * d, from.y + dy * d };
            if (InAny(zones, p, margin)) continue;
            out.push_back(p);
            break;
        }
    }
    std::ranges::stable_sort(out, [&](Spot a, Spot b) { return ExitCost(zones, from, a, anchor) < ExitCost(zones, from, b, anchor); });
    return out;
}

} // namespace SelfBot
