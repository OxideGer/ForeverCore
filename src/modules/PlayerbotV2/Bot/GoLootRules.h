// SPDX-License-Identifier: GPL-2.0-or-later
// GoLootRules - the pure part of "Go Loot" (Fleet/GoLoot.cpp): which bot of the group runs to which corpse. No engine types; tested in
// tests/game/ClassicGoLoot.cpp.
//
// Every bot gets a corpse of its own and no corpse gets two bots. The closest pair goes first, so nobody crosses the field for a corpse
// another bot stands beside; a bot that is done gets the next free corpse on the next look.

#pragma once

#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <span>
#include <utility>
#include <vector>

namespace Playerbot::V2::GoLootRules {

constexpr float         kReachYd    = 40.0f;    // corpses this close to the player count
constexpr float         kBotReachYd = 60.0f;    // a bot further from the corpse than this is not sent
constexpr float         kTakeYd     = 5.0f;     // the bot stands this close when it loots
constexpr std::uint32_t kWalkMs     = 20000;    // one corpse: the walk and the look into it
constexpr std::uint32_t kOnceMs     = 90000;    // a single "Go Loot" is over after this at the latest

struct Point { float x = 0.f, y = 0.f, z = 0.f; };

struct Runner
{
    std::uint64_t id = 0;
    Point at;
};

struct Body
{
    std::uint64_t id = 0;
    Point at;
    std::vector<std::uint64_t> takers;   // the bots with something to take here
};

inline float Dist2(Point const& a, Point const& b)
{
    float const dx = a.x - b.x, dy = a.y - b.y, dz = a.z - b.z;
    return dx * dx + dy * dy + dz * dz;
}

// (bot, corpse) pairs. Runners and bodies are the free ones only.
inline std::vector<std::pair<std::uint64_t, std::uint64_t>> Assign(std::span<Runner const> runners, std::span<Body const> bodies)
{
    struct Cand { float d; std::size_t r, b; };
    std::vector<Cand> cands;
    for (std::size_t r = 0; r < runners.size(); ++r)
        for (std::size_t b = 0; b < bodies.size(); ++b)
        {
            if (std::find(bodies[b].takers.begin(), bodies[b].takers.end(), runners[r].id) == bodies[b].takers.end())
                continue;
            float const d = Dist2(runners[r].at, bodies[b].at);
            if (d <= kBotReachYd * kBotReachYd)
                cands.push_back({ d, r, b });
        }
    std::sort(cands.begin(), cands.end(), [&](Cand const& x, Cand const& y)
    {
        if (x.d != y.d) return x.d < y.d;
        if (runners[x.r].id != runners[y.r].id) return runners[x.r].id < runners[y.r].id;
        return bodies[x.b].id < bodies[y.b].id;
    });
    std::vector<bool> used_r(runners.size()), used_b(bodies.size());
    std::vector<std::pair<std::uint64_t, std::uint64_t>> out;
    for (Cand const& c : cands)
    {
        if (used_r[c.r] || used_b[c.b])
            continue;
        used_r[c.r] = used_b[c.b] = true;
        out.emplace_back(runners[c.r].id, bodies[c.b].id);
    }
    return out;
}

// A run ends: a single one when nothing is left to do or its time is up, one that is switched on never by itself.
constexpr bool Over(bool stays_on, std::uint32_t age_ms, std::size_t running, std::size_t left)
{
    return !stays_on && (age_ms >= kOnceMs || (running == 0 && left == 0));
}

} // namespace Playerbot::V2::GoLootRules
