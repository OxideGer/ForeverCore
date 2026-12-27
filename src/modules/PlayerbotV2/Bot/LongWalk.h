// SPDX-License-Identifier: GPL-2.0-or-later
// LongWalk (Playerbot.Behavior.LongWalksOnPath) - the decisions of a walk longer than one navmesh path.
// A leg of the travel graph can be 500 yards long. Walked as straight 35 yard steps it leaves the road at the first bend: from the gate
// of Stormwind toward Elwynn that is off the bridge and into the moat. move_to walks a path it can only compute in part up to where it
// ends and goes on from there, so the whole way is asked for, and the straight step is only what is left when that was refused.
// Pure, tested.

#pragma once

#include <cstddef>
#include <cstdint>

namespace Playerbot::V2::LongWalk {

// Ask for the goal itself (true) or for a straight step toward it (false).
constexpr bool WholeWay(bool on, float dist, float full_leg, std::uint32_t blocked)
{
    return dist <= full_leg || (on && blocked == 0);
}

enum class Wedged : std::uint8_t
{
    Skip,     // go for the next leg of the plan
    Replan,   // throw the plan away, plan again over the graph
    Wait,     // keep the plan, let the rule's fallback walk
};

constexpr std::uint32_t kSkipGapMs   = 6000;
constexpr std::uint32_t kReplanGapMs = 30000;   // as long as the wedge guard reports the same wedge

// The leg can't be walked. The guard says so in every tick for half a minute: a plan thrown away right after its leg was skipped starts
// at the very node the bot just gave up, and it walks back there for good.
constexpr Wedged OnWedge(bool on, bool walk, std::size_t leg, std::size_t legs, bool forced, std::uint32_t now_ms,
                         std::uint32_t skipped_ms, std::uint32_t replanned_ms)
{
    if (walk && leg + 1 < legs && now_ms - skipped_ms > kSkipGapMs)
        return Wedged::Skip;
    if (forced)
        return Wedged::Wait;
    if (on && ((skipped_ms && now_ms - skipped_ms < kReplanGapMs) || (replanned_ms && now_ms - replanned_ms < kReplanGapMs)))
        return Wedged::Wait;
    return Wedged::Replan;
}

// A plan starts at the graph's node nearest to the bot, and that may lie behind it: from the road outside Stormwind back up to the flight
// master, at every new plan. The first leg is left out when the way over its node is clearly longer than the way to the next one.
constexpr float kDirectShare = 0.9f;
constexpr float kDirectMax   = 700.0f;

constexpr bool SkipFirstLeg(float to_first, float first_to_second, float to_second)
{
    return to_second <= kDirectMax && to_second < kDirectShare * (to_first + first_to_second);
}

// A flight master talks to a bot within 5 yards or so; seen from further off it is walked up to first.
constexpr float kTaxiTalk = 4.0f;

} // namespace Playerbot::V2::LongWalk
