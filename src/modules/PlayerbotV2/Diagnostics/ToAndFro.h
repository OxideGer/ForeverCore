// SPDX-License-Identifier: GPL-2.0-or-later
// ToAndFro - which rules send a bot back and forth between two places.
//
// Two rules that each want the bot somewhere else and take turns run it up and down on one spot: the player sees a broken pathfinder,
// the move log only many short moves. This keeps the last four destinations of each bot with the rule that asked for them and tells
// when they go A, B, A, B within a short time:
//   [to_and_fro] Name idle:guild_order_node (-9219,97) <-> idle:pursue_quest_goal (-9253,91), 34 y apart
// Only counting; nothing here changes what a bot does. World thread only (the intent executor).

#pragma once

#include <array>
#include <cmath>
#include <cstdint>
#include <string>
#include <string_view>
#include <unordered_map>

namespace Playerbot::Diagnostics::ToAndFro
{
constexpr float kSamePlace = 6.0f;            // two destinations this close are one place
constexpr float kApart = 8.0f;                // the two places are at least this far from each other
constexpr std::uint32_t kWithinMs = 20000;    // the four moves of A, B, A, B
constexpr std::uint32_t kTellEveryMs = 60000; // per bot

struct Move
{
    float x = 0.f, y = 0.f;
    std::uint32_t at_ms = 0;
    std::string rule;
};

struct Report
{
    Move a, b;
    float apart = 0.f;
};

class Tracker
{
public:
    // The bot was sent to (x, y) by `rule`. True when that makes it A, B, A, B (at most once a minute per bot); `out` names both.
    bool Note(std::uint64_t bot, float x, float y, std::string_view rule, std::uint32_t now_ms, Report& out)
    {
        if (_bots.size() > 8192)
            _bots.clear();
        Trail& t = _bots[bot];
        if (t.n && Dist(t.last[0], x, y) <= kSamePlace)
        {
            t.last[0].at_ms = now_ms;   // still on its way to the same place
            return false;
        }
        for (std::size_t i = t.last.size() - 1; i > 0; --i)
            t.last[i] = std::move(t.last[i - 1]);
        t.last[0] = Move{ x, y, now_ms, std::string(rule) };
        if (t.n < t.last.size())
            ++t.n;
        if (t.n < t.last.size() || now_ms - t.last[3].at_ms > kWithinMs)
            return false;
        float const apart = Dist(t.last[1], x, y);
        if (apart < kApart || Dist(t.last[2], x, y) > kSamePlace || Dist(t.last[3], t.last[1].x, t.last[1].y) > kSamePlace)
            return false;
        if (t.told_ms && now_ms - t.told_ms < kTellEveryMs)
            return false;
        t.told_ms = now_ms ? now_ms : 1u;
        out = Report{ t.last[1], t.last[0], apart };
        return true;
    }

private:
    struct Trail
    {
        std::array<Move, 4> last;
        std::size_t n = 0;
        std::uint32_t told_ms = 0;
    };

    static float Dist(Move const& m, float x, float y) { return std::hypot(m.x - x, m.y - y); }

    std::unordered_map<std::uint64_t, Trail> _bots;
};
}
