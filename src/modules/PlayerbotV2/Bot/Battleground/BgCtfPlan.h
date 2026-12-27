// Capture-the-flag team split as pure functions (no Player / Battleground), so tests/game/BgCtfPlan.cpp can run them.
//
// The planner (BgTeamCoordinator::PlanCtf) asks one question every plan: given what happens to the two flags, how many of the free bots
// guard our carrier, chase theirs, hold our flag room, and fight for the middle. Shares of the team, not fixed numbers: the old three
// escorts and three hunters were right for 10 against 10, and in a 40 against 40 match they left about 65% of all marches without an
// order (beta log, 2026-12-26).
#pragma once

#include <algorithm>

namespace Playerbot::BgCtfPlan
{
    enum class FlagState
    {
        BothHome,       // nobody carries: take their flag, keep ours
        WeCarry,        // our carrier runs home, our own flag is safe
        TheyCarry,      // our flag is gone, nobody of us has theirs
        BothOut,        // both teams carry: nobody can score until one carrier dies
    };

    inline FlagState StateOf(bool we_carry, bool they_carry)
    {
        if (we_carry)
            return they_carry ? FlagState::BothOut : FlagState::WeCarry;
        return they_carry ? FlagState::TheyCarry : FlagState::BothHome;
    }

    // Percent of the free bots per job. What is left over holds the middle.
    struct Shares { int escort = 0, hunt = 0, home = 0; };

    inline Shares SharesFor(FlagState state)
    {
        switch (state)
        {
            case FlagState::WeCarry:   return { 60, 0, 20 };    // bring it home; the capture needs our own flag on its stand
            case FlagState::TheyCarry: return { 20, 80, 0 };    // everybody after our flag, a small group with the runner takes theirs
            case FlagState::BothOut:   return { 30, 70, 0 };    // nobody can score: most hunt, a few keep our carrier alive
            case FlagState::BothHome:  break;
        }
        return { 55, 0, 20 };                                   // escort = the group that goes for their flag with the runner
    }

    struct Split { int escort = 0, hunt = 0, home = 0, middle = 0; };

    // `free_bots` = living bots without an order yet (the carrier, the runner and whoever fetches a dropped flag are already out).
    // Every bot ends up in exactly one group.
    inline Split SplitTeam(int free_bots, FlagState state)
    {
        Split out;
        if (free_bots <= 0)
            return out;
        Shares const s = SharesFor(state);
        auto part = [free_bots](int percent) { return (free_bots * std::clamp(percent, 0, 100) + 50) / 100; };
        int left = free_bots;
        auto take = [&left](int want) { int const n = std::min(want, left); left -= n; return n; };
        // The job that decides the state is filled first, so rounding never costs it a bot.
        out.hunt = take(part(s.hunt));
        out.escort = take(part(s.escort));
        out.home = take(part(s.home));
        out.middle = left;
        return out;
    }

    // Bots that run for the enemy flag at once: when the first one falls in the flag room the next one is already there.
    inline int Runners(int team_size) { return 1 + team_size / 10; }

    // The raid on the enemy flag room (runners and escorts) gathers on its own side of the middle and crosses together. One by one they
    // died to the guards: 12 minutes of 10 against 10 without a single flag taken, and a gathering point at the enemy's door did not help,
    // because one bot in three got that far (test server, 2026-12-26).
    constexpr float kRaidStageBack = 370.0f;        // the gathering point: this far before the enemy flag on the recorded route
    constexpr float kRaidStageRadius = 35.0f;
    constexpr unsigned kRaidMaxWaitMs = 25000;      // after this long those who are there go

    // `going` = the raid went in at the last plan; `at_stage` = members at the gathering point; `inside` = members at or past it;
    // `waited_ms` since the first one arrived. A raid that went in goes on while a third of it is left; the next wave gathers then.
    inline bool RaidGo(bool going, int group, int at_stage, int inside, unsigned waited_ms)
    {
        if (going)
            return inside >= std::max(1, (group + 1) / 3);
        int const enough = std::max(2, (group * 6 + 9) / 10);
        return at_stage >= enough || (at_stage >= 1 && waited_ms >= kRaidMaxWaitMs);
    }

    // Bots sent to a flag on the ground: one can be stunned or killed on the way.
    inline int DropPickers(int team_size) { return std::clamp(team_size / 5, 1, 5); }

    // Cost of a bot as the pickup runner: distance, a stealth class counts as this much nearer, and the bot that is the runner already
    // keeps the job unless another one is much closer.
    inline float RunnerCost(float dist, bool preferred_class, bool already_runner)
    {
        float const cost = dist + (preferred_class ? 0.0f : 60.0f);
        return already_runner ? cost * 0.6f : cost;
    }
}
