// SPDX-License-Identifier: GPL-2.0-or-later
// FishRules - the pure part of fishing on order (Fleet/FishJobs, "Fish here" of the panel and guild orders for fish). No engine types,
// tested in tests/game/ClassicFishRules.cpp.

#pragma once

#include <cmath>
#include <cstdint>
#include <vector>

namespace Playerbot::V2::FishRules {

// ---- How likely a cast in some water gives an item --------------------------------------------------------------------------------
struct Row { std::uint32_t item = 0; float chance = 0.f; std::uint32_t group = 0; };

// The rows of one water. Inside a group one item comes out: rows with a chance take theirs, rows with 0 share what is left.
inline float CatchChance(std::vector<Row> const& rows, std::uint32_t item)
{
    float best = 0.f;
    for (Row const& r : rows)
    {
        if (r.item != item)
            continue;
        float p = r.chance;
        if (p <= 0.f && r.group)
        {
            float sum = 0.f;
            std::uint32_t open = 0;
            for (Row const& o : rows)
                if (o.group == r.group)
                {
                    sum += o.chance > 0.f ? o.chance : 0.f;
                    open += o.chance <= 0.f ? 1u : 0u;
                }
            p = sum < 100.f && open ? (100.f - sum) / float(open) : 0.f;
        }
        best = p > best ? p : best;
    }
    return (best > 100.f ? 100.f : best) / 100.f;
}

constexpr float kWorthFishing = 0.03f;   // under 3 % of the casts: nobody stands at that water for it

// ---- Places round the player ------------------------------------------------------------------------------------------------------
struct Point { float x = 0.f, y = 0.f; };

constexpr float kApart = 2.5f;           // yards between two bots at the water
constexpr float kApartTight = 1.2f;      // the same where the bank is short

inline bool FarEnough(std::vector<Point> const& taken, Point const& p, float apart = kApart)
{
    for (Point const& t : taken)
        if (std::hypot(t.x - p.x, t.y - p.y) < apart)
            return false;
    return true;
}

// ---- "Fish here": when it ends ----------------------------------------------------------------------------------------------------
constexpr std::uint32_t kMaxWant = 1000;
constexpr float kLeaveYards = 60.f;                        // the player walked off
constexpr std::uint32_t kIdleEndMs = 10u * 60u * 1000u;    // no bot caught anything for this long

struct Party
{
    std::uint32_t want = 0;          // 0 = until told otherwise
    std::uint32_t caught = 0;
    std::uint32_t fishing = 0;       // bots still at it
    float player_moved = 0.f;        // yards from where the player pressed the button
    bool same_map = true;
    std::uint32_t since_catch_ms = 0;
};

// nullptr = goes on, else the reason word for the panel.
constexpr char const* Over(Party const& p)
{
    if (p.want && p.caught >= p.want) return "done";
    if (!p.same_map || p.player_moved > kLeaveYards) return "away";
    if (!p.fishing) return "nobots";
    if (p.since_catch_ms >= kIdleEndMs) return "nothing";
    return nullptr;
}

// One bot of the party: does it stop by itself?
struct Angler
{
    bool here = true;                // in the world, on the map, alive
    bool in_party = true;            // still in the player's group
    std::uint32_t free_slots = 16;
    std::uint32_t order_ms = 0;      // the player's last word to it
    std::uint32_t start_ms = 0;
};

constexpr char const* Stops(Angler const& a)
{
    if (!a.here) return "gone";
    if (!a.in_party) return "left";
    if (a.free_slots < 1) return "bags";
    if (a.order_ms && std::int32_t(a.order_ms - a.start_ms) > 0) return "order";
    return nullptr;
}

} // namespace Playerbot::V2::FishRules
