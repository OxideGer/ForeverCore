// SelfPlay - a boss fight the raid plays on its own after the leader's "pull" (Playerbot.Raid.SelfPlay, RaidRules::selfPlay):
//
//   before the pull   the main tank waits until every bot is alive and here and the healers have mana, says what is missing, and then
//                     pulls by itself; a second "pull" goes at once
//   adds phase        the adds die first; a skull or cross on the boss does not take the raid off them
//   burn phase        everybody on the boss: near the end of his health, or earlier when the healers run dry
//
// Pure decisions: no Player, no map (tests/game/ClassicRaidSelfPlay.cpp). The state and the game side: SelfPlay.cpp.

#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace Playerbot::Raid {

struct SelfPlayRule
{
    uint32_t boss = 0;
    int burnPct = 20;          // the boss at or below this health: burn him
    int dryBurnPct = 35;       // ... or at or below this one while the healers are dry (dryManaPct)
    int dryManaPct = 20;
    int pullManaPct = 90;      // average healer mana the main tank waits for
};

namespace SelfPlay {

enum class Phase : uint8_t { Adds = 0, Burn = 1 };

// healerManaPct < 0: no living healer with mana, which counts as dry. called: the leader's skull or cross is on the boss; from dryBurnPct
// down that is his call to burn, above it it is not (Bandalar 30 Dec 2026: a skull on him from the pull on, 4 of 28 Treants dead, a wipe).
// A burn never goes back to the adds: healers that drink a potion would swing the raid to and fro.
constexpr Phase Decide(SelfPlayRule const& rule, float bossPct, int healerManaPct, bool called, Phase before)
{
    if (before == Phase::Burn || bossPct <= float(rule.burnPct))
        return Phase::Burn;
    if (bossPct <= float(rule.dryBurnPct) && (called || healerManaPct <= rule.dryManaPct))
        return Phase::Burn;
    return Phase::Adds;
}

struct Readiness
{
    std::vector<std::string> dead;
    std::vector<std::string> away;     // offline, on another map, or too far off to join
    int healerManaPct = -1;            // -1 = no healer with a mana bar
};

inline bool Ready(SelfPlayRule const& rule, Readiness const& r)
{
    return r.dead.empty() && r.away.empty() && (r.healerManaPct < 0 || r.healerManaPct >= rule.pullManaPct);
}

// "dead: Caelindra; not here: Fizzi, Jaid and 3 more; healers at 62% mana (90% wanted)". Empty when ready.
inline std::string MissingText(SelfPlayRule const& rule, Readiness const& r)
{
    constexpr size_t kNames = 5;
    auto const names = [](std::vector<std::string> const& v)
    {
        std::string out;
        for (size_t i = 0; i < v.size() && i < kNames; ++i)
            out += (i ? ", " : "") + v[i];
        if (v.size() > kNames)
            out += " and " + std::to_string(v.size() - kNames) + " more";
        return out;
    };
    std::string out;
    auto const add = [&out](std::string const& part) { out += (out.empty() ? "" : "; ") + part; };
    if (!r.dead.empty())
        add("dead: " + names(r.dead));
    if (!r.away.empty())
        add("not here: " + names(r.away));
    if (r.healerManaPct >= 0 && r.healerManaPct < rule.pullManaPct)
        add("healers at " + std::to_string(r.healerManaPct) + "% mana (" + std::to_string(rule.pullManaPct) + "% wanted)");
    return out;
}

} // namespace SelfPlay
} // namespace Playerbot::Raid
