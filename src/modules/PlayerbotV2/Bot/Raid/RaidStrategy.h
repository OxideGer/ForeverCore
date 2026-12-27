// RaidStrategy - the player's own strategy for a raid boss: numbered places in the room and rules that send bots to them.
//
//   strategy Onyxia: place 1 here radius 6            place 1 is where the player stands
//   strategy Onyxia: place 2 at -50 -200 -88          the same with coordinates (console, tests)
//   strategy Onyxia: rule 1 group 1 below 90 go 1     below 90% group 1 stands on place 1
//   strategy Onyxia: rule 2 healers phase 2 go 2      in phase 2 the healers stand on place 2
//   strategy Onyxia: rule 2 off / on / delete         place 1 delete
//   strategy Onyxia: use 2 / use none                 play and edit strategy 2 / play none
//   strategy Onyxia: clear                            empty the strategy in use
//   strategy Onyxia                                   show it
//
// Up to kSlots strategies per account and boss; an order changes the one in use (none in use: strategy 1, which is then used).
// The raid brain takes the group leader's strategy (else the first real player's who has one) when the boss joins the fight and keeps
// it for that fight; a change counts from the next pull. What kills where a bot stands (hazards, cones, breaths, scripted mechanics)
// always comes before a place; the built-in posts, spread and facing of a bot with a place stand down.
//
// Pure data and text: no Player, no database (tests/game/ClassicRaidStrategy.cpp). Storage and the brain's side: RaidStrategy.cpp.

#pragma once

#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <optional>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

namespace Playerbot::Raid::Strategy {

constexpr uint8_t kSlots = 5;            // strategies per account and boss
constexpr uint8_t kMaxPlaces = 20;       // place numbers 1..20
constexpr uint8_t kMaxRules = 30;        // rule numbers 1..30
constexpr uint8_t kGroups = 8;           // raid groups 1..8
constexpr float kMinRadius = 2.0f;
constexpr float kMaxRadius = 30.0f;
constexpr float kDefaultRadius = 5.0f;
constexpr float kSpotSpacing = 2.5f;     // yards between two bots that share a place

// The numbers below are stored (playerbot_v2_strategy_rule): add at the end, never renumber.
enum class Target : uint8_t { Everyone = 0, Tanks = 1, MainTank = 2, OffTanks = 3, Healers = 4, Melee = 5, Ranged = 6, Group = 7, Count };
enum class Trigger : uint8_t { Always = 0, HealthBelow = 1, Count };
enum class Action : uint8_t { GoTo = 0, Count };

struct Place { float x = 0.f, y = 0.f, z = 0.f, radius = kDefaultRadius; };

struct Rule
{
    bool     enabled = true;
    uint8_t  phase = 0;                  // 0 = the whole fight, else the boss's phase number (PhasesOf)
    Trigger  trigger = Trigger::Always;
    uint32_t value = 0;                  // HealthBelow: percent
    Target   who = Target::Everyone;
    uint8_t  group = 0;                  // Target::Group: raid group 1..8
    Action   action = Action::GoTo;
    uint8_t  place = 0;
};

struct Strategy
{
    std::string name;
    std::map<uint8_t, Place> places;
    std::map<uint8_t, Rule> rules;

    bool Empty() const { return places.empty() && rules.empty(); }
};

// The phases of a boss by its health, from the encounter data (RaidEncounterData_*.cpp): a phase runs from its own percent down to the
// next one's. A boss that is not listed has one phase, the whole fight.
struct PhaseTable { uint32_t boss; uint8_t count; uint8_t from[4]; };
constexpr PhaseTable kPhaseTables[] =
{
    { 10184, 3, { 100, 65, 40, 0 } },    // Onyxia: ground, air, ground
};

constexpr PhaseTable const* PhasesOf(uint32_t boss)
{
    for (PhaseTable const& t : kPhaseTables)
        if (t.boss == boss)
            return &t;
    return nullptr;
}

constexpr uint8_t PhaseCount(uint32_t boss)
{
    PhaseTable const* t = PhasesOf(boss);
    return t ? t->count : uint8_t(1);
}

constexpr uint8_t PhaseAt(uint32_t boss, float healthPct)
{
    uint8_t phase = 1;
    if (PhaseTable const* t = PhasesOf(boss))
        for (uint8_t i = 1; i < t->count; ++i)
            if (healthPct <= float(t->from[i]))
                phase = uint8_t(i + 1);
    return phase;
}

// The lowest health of a phase: a "below" rule bound to it must name a higher percent, or it never runs.
constexpr uint8_t PhaseEnd(uint32_t boss, uint8_t phase)
{
    PhaseTable const* t = PhasesOf(boss);
    return t && phase >= 1 && phase < t->count ? t->from[phase] : uint8_t(0);
}

// What a rule asks about a raider.
struct Raider
{
    bool tank = false, mainTank = false, healer = false, ranged = false;
    uint8_t group = 0;                   // raid group 1..8
};

constexpr bool Matches(Rule const& r, Raider const& m)
{
    switch (r.who)
    {
        case Target::Everyone: return true;
        case Target::Tanks:    return m.tank;
        case Target::MainTank: return m.mainTank;
        case Target::OffTanks: return m.tank && !m.mainTank;
        case Target::Healers:  return m.healer;
        case Target::Melee:    return !m.tank && !m.healer && !m.ranged;
        case Target::Ranged:   return !m.tank && !m.healer && m.ranged;
        case Target::Group:    return r.group != 0 && m.group == r.group;
        default:               return false;
    }
}

constexpr bool Running(Rule const& r, uint32_t boss, float healthPct)
{
    if (!r.enabled || (r.phase && r.phase != PhaseAt(boss, healthPct)))
        return false;
    return r.trigger != Trigger::HealthBelow || healthPct < float(r.value);
}

// How narrow the circle of a rule is: a raid group before one tank, before a role, before everyone.
constexpr int Narrowness(Rule const& r)
{
    switch (r.who)
    {
        case Target::Group:    return 3;
        case Target::MainTank:
        case Target::OffTanks: return 2;
        case Target::Everyone: return 0;
        default:               return 1;
    }
}

// The rule that holds for this raider now, 0 = none: the narrowest one, among equals the one with the higher number (the later in the
// list). A rule whose place is gone does not count.
inline uint8_t RuleFor(Strategy const& s, uint32_t boss, float healthPct, Raider const& m)
{
    uint8_t best = 0;
    int bestNarrow = -1;
    for (auto const& [number, r] : s.rules)
        if (Running(r, boss, healthPct) && Matches(r, m) && s.places.count(r.place) && Narrowness(r) >= bestNarrow)
        {
            best = number;
            bestNarrow = Narrowness(r);
        }
    return best;
}

// Where the <seat>th bot of a place stands, as an offset from the centre: a sunflower pattern, so the first ones stand in the middle and
// every next one further out. A seat past the radius starts again inside it, turned a little: a small place gets crowded, nobody stands outside it.
inline void SeatOffset(uint32_t seat, float radius, float& dx, float& dy)
{
    float const steps = radius / kSpotSpacing;
    uint32_t const fits = uint32_t(steps * steps) + 1u;
    float const r = kSpotSpacing * std::sqrt(float(seat % fits));
    float const angle = 2.39996f * float(seat % fits) + 0.7f * float(seat / fits);
    dx = r * std::cos(angle);
    dy = r * std::sin(angle);
}

// Whether the straight walk from (ax,ay) to (bx,by) stays clear of danger(x, y), looked at every 2 y. A walk that starts in danger counts from
// where it first comes out: leaving is another step's job.
template <typename Danger>
bool WayClear(float ax, float ay, float bx, float by, Danger const& danger)
{
    float const length = std::hypot(bx - ax, by - ay);
    int const steps = std::max(1, int(std::ceil(length / 2.0f)));
    bool out = false;
    for (int i = 0; i <= steps; ++i)
    {
        float const t = float(i) / float(steps);
        bool const bad = danger(ax + (bx - ax) * t, ay + (by - ay) * t);
        if (bad && out)
            return false;
        out = out || !bad;
    }
    return out;
}

// The stops that lead from (ax,ay) to (bx,by) with both legs clear of danger, shortest way first: rings round the middle of the walk. Looked
// for only when the straight way is not clear (onyxia_full 2026-12-27: a warlock walked into the tail cone and out of it 120 times in 75 s, no cast).
template <typename Danger>
std::vector<std::pair<float, float>> WaysRound(float ax, float ay, float bx, float by, Danger const& danger)
{
    float const ex = (ax + bx) / 2.0f, ey = (ay + by) / 2.0f;
    struct Stop { float length, x, y; };
    std::vector<Stop> stops;
    for (float r : { 10.0f, 20.0f, 30.0f, 40.0f })
        for (int deg = 0; deg < 360; deg += 30)
        {
            float const a = float(deg) * 3.14159265f / 180.0f;
            float const x = ex + r * std::cos(a), y = ey + r * std::sin(a);
            if (std::hypot(x - ax, y - ay) < 3.0f || danger(x, y))
                continue;
            if (WayClear(ax, ay, x, y, danger) && WayClear(x, y, bx, by, danger))
                stops.push_back({ std::hypot(x - ax, y - ay) + std::hypot(bx - x, by - y), x, y });
        }
    std::sort(stops.begin(), stops.end(), [](Stop const& l, Stop const& r) { return l.length < r.length; });
    std::vector<std::pair<float, float>> ways;
    for (Stop const& s : stops)
        ways.emplace_back(s.x, s.y);
    return ways;
}

// Whether a bot off its place walks there now or first goes on with what it does.
struct WalkQuestion
{
    float yardsOff = 0.f;                // how far it stands from its spot
    bool  healer = false;
    bool  hurtTankInReach = false;       // a healer: a tank below 70% it can heal from here
    bool  targetInReach = false;         // a ranged damage dealer: its target is in reach and sight from here
};

constexpr float kShortWalkYd = 8.0f;     // about a second on foot: always walked at once

// A healer keeps healing a hurt tank before a longer walk. A damage dealer never waits: it reaches its target from somewhere nearly all the
// time, and its place would stay empty for the whole fight.
inline bool WalksNow(WalkQuestion const& q)
{
    if (q.yardsOff <= kShortWalkYd)
        return true;
    return !(q.healer && q.hurtTankInReach);
}

// ---- words ----

inline std::string Num(float v)
{
    char buf[32];
    std::snprintf(buf, sizeof(buf), "%.1f", v);
    std::string s = buf;
    if (s.size() > 2 && s.compare(s.size() - 2, 2, ".0") == 0)
        s.resize(s.size() - 2);
    return s;
}

inline std::string DescribeWho(Rule const& r)
{
    switch (r.who)
    {
        case Target::Tanks:    return "tanks";
        case Target::MainTank: return "main tank";
        case Target::OffTanks: return "off tanks";
        case Target::Healers:  return "healers";
        case Target::Melee:    return "melee";
        case Target::Ranged:   return "ranged";
        case Target::Group:    return "group " + std::to_string(r.group);
        default:               return "everyone";
    }
}

// "group 1, below 90%, go to place 1" - with the state when it is off.
inline std::string DescribeRule(Rule const& r)
{
    std::string s = DescribeWho(r);
    if (r.phase)
        s += ", phase " + std::to_string(r.phase);
    if (r.trigger == Trigger::HealthBelow)
        s += ", below " + std::to_string(r.value) + "%";
    s += ", go to place " + std::to_string(r.place);
    return r.enabled ? s : s + " (off)";
}

inline std::string DescribePlace(Place const& p)
{
    return Num(p.x) + " " + Num(p.y) + " " + Num(p.z) + ", radius " + Num(p.radius);
}

// One "strategy ..." line, read.
struct Order
{
    enum class Kind : uint8_t { Show, PlaceHere, PlaceAt, PlaceRadius, PlaceDelete, RuleSet, RuleSwitch, RuleDelete, Use, Clear, Bad };

    Kind        kind = Kind::Show;
    std::string boss;                    // the words that name the boss, lower case ("" = the player's target)
    uint8_t     number = 0;              // the place, the rule or the strategy (Use: 0 = none)
    Place       place;                   // PlaceAt: all of it; PlaceHere / PlaceRadius: the radius
    bool        radiusGiven = false;
    Rule        rule;
    bool        on = false;              // RuleSwitch
    std::string error;                   // Bad: what is wrong, ready to be said
};

namespace Detail {

inline std::vector<std::string> Words(std::string_view in)
{
    std::vector<std::string> out;
    std::string cur;
    auto const flush = [&] { if (!cur.empty()) out.push_back(cur); cur.clear(); };
    for (char c : in)
    {
        if (c == ' ' || c == '\t' || c == ',' || c == '%' || c == '\r' || c == '\n')
            flush();
        else
            cur += char(std::tolower(static_cast<unsigned char>(c)));
    }
    flush();
    return out;
}

inline std::optional<float> Number(std::string const& w)
{
    if (w.empty() || w.find_first_not_of("0123456789.-") != std::string::npos)
        return std::nullopt;
    char* end = nullptr;
    float const v = std::strtof(w.c_str(), &end);
    if (end != w.c_str() + w.size() || !std::isfinite(v))
        return std::nullopt;
    return v;
}

inline std::optional<uint32_t> Whole(std::string const& w)
{
    if (w.empty() || w.size() > 4 || w.find_first_not_of("0123456789") != std::string::npos)
        return std::nullopt;
    return uint32_t(std::strtoul(w.c_str(), nullptr, 10));
}

inline Order Bad(Order o, std::string why)
{
    o.kind = Order::Kind::Bad;
    o.error = std::move(why);
    return o;
}

// "radius 6" at word i, i moves past it. False = something else, or a radius that cannot be.
inline bool ReadRadius(std::vector<std::string> const& w, size_t& i, Order& o)
{
    if (i + 1 >= w.size() || w[i] != "radius")
        return false;
    auto const r = Number(w[i + 1]);
    if (!r || *r < kMinRadius || *r > kMaxRadius)
        return false;
    o.place.radius = *r;
    o.radiusGiven = true;
    i += 2;
    return true;
}

inline Order ReadPlace(std::vector<std::string> const& w, Order o)
{
    std::string const usage = "Say: place 1 here, place 1 here radius 6, place 1 radius 6 or place 1 delete (places 1 to " +
        std::to_string(kMaxPlaces) + ", radius " + Num(kMinRadius) + " to " + Num(kMaxRadius) + ").";
    auto const n = w.size() > 2 ? Whole(w[1]) : std::nullopt;
    if (!n || *n < 1 || *n > kMaxPlaces)
        return Bad(o, usage);
    o.number = uint8_t(*n);
    size_t i = 3;
    if (w[2] == "delete" || w[2] == "remove")
        o.kind = Order::Kind::PlaceDelete;
    else if (w[2] == "here")
        o.kind = Order::Kind::PlaceHere;
    else if (w[2] == "radius")
    {
        o.kind = Order::Kind::PlaceRadius;
        i = 2;
        if (!ReadRadius(w, i, o))
            return Bad(o, usage);
    }
    else if (w[2] == "at" && w.size() >= 6)
    {
        auto const x = Number(w[3]), y = Number(w[4]), z = Number(w[5]);
        if (!x || !y || !z || std::fabs(*x) > 17000.f || std::fabs(*y) > 17000.f || std::fabs(*z) > 5000.f)
            return Bad(o, usage);
        o.kind = Order::Kind::PlaceAt;
        o.place.x = *x; o.place.y = *y; o.place.z = *z;
        i = 6;
    }
    else
        return Bad(o, usage);
    if (o.kind != Order::Kind::PlaceDelete && i < w.size())
        ReadRadius(w, i, o);
    return i == w.size() ? o : Bad(o, usage);
}

inline Order ReadRule(std::vector<std::string> const& w, Order o)
{
    static std::string const usage = "Say: rule 1 group 1 below 90 go 1. Who: everyone, tanks, main tank, off tanks, healers, melee, ranged, "
        "group 1 to 8. When: always, phase 2, below 90. Or: rule 1 off, on, delete.";
    auto const n = w.size() > 2 ? Whole(w[1]) : std::nullopt;
    if (!n || *n < 1 || *n > kMaxRules)
        return Bad(o, usage);
    o.number = uint8_t(*n);
    if (w.size() == 3 && (w[2] == "on" || w[2] == "off"))
    {
        o.kind = Order::Kind::RuleSwitch;
        o.on = w[2] == "on";
        return o;
    }
    if (w.size() == 3 && (w[2] == "delete" || w[2] == "remove"))
    {
        o.kind = Order::Kind::RuleDelete;
        return o;
    }
    o.kind = Order::Kind::RuleSet;
    bool who = false;
    auto const setWho = [&](Target t) { if (who) return false; who = true; o.rule.who = t; return true; };
    for (size_t i = 2; i < w.size(); ++i)
    {
        std::string const& t = w[i];
        auto const next = i + 1 < w.size() ? Whole(w[i + 1]) : std::nullopt;
        bool ok = true;
        if (t == "group" || t == "phase" || t == "below" || t == "go")
        {
            if (t == "go" && i + 2 < w.size() && w[i + 1] == "to" && w[i + 2] == "place")   // "go to place 1"
            {
                auto const p = i + 3 < w.size() ? Whole(w[i + 3]) : std::nullopt;
                ok = p && *p >= 1 && *p <= kMaxPlaces && !o.rule.place;
                if (ok) o.rule.place = uint8_t(*p);
                i += 3;
            }
            else if (!next)
                ok = false;
            else
            {
                if (t == "group")      { ok = *next >= 1 && *next <= kGroups && setWho(Target::Group); o.rule.group = uint8_t(*next); }
                else if (t == "phase") { ok = *next >= 1 && *next <= 9 && !o.rule.phase; o.rule.phase = uint8_t(*next); }
                else if (t == "below") { ok = *next >= 1 && *next <= 100; o.rule.trigger = Trigger::HealthBelow; o.rule.value = *next; }
                else                   { ok = *next >= 1 && *next <= kMaxPlaces && !o.rule.place; o.rule.place = uint8_t(*next); }
                ++i;
            }
        }
        else if (t == "always")                                          ;
        else if (t == "everyone" || t == "all")                          ok = setWho(Target::Everyone);
        else if (t == "tanks" || t == "tank")                            ok = setWho(Target::Tanks);
        else if (t == "healers" || t == "healer")                        ok = setWho(Target::Healers);
        else if (t == "melee")                                           ok = setWho(Target::Melee);
        else if (t == "ranged")                                          ok = setWho(Target::Ranged);
        else if ((t == "main" || t == "off") && i + 1 < w.size() && (w[i + 1] == "tank" || w[i + 1] == "tanks"))
        {
            ok = setWho(t == "main" ? Target::MainTank : Target::OffTanks);
            ++i;
        }
        else
            ok = false;
        if (!ok)
            return Bad(o, usage);
    }
    return who && o.rule.place ? o : Bad(o, usage);
}

} // namespace Detail

// A chat line into an order; nothing = not about strategies. "strategy <boss>: <what>" or "strategy: <what>" for the target.
inline std::optional<Order> ParseOrder(std::string_view line)
{
    size_t const colon = line.find(':');
    std::vector<std::string> const head = Detail::Words(line.substr(0, colon));
    if (head.empty() || head[0] != "strategy")
        return std::nullopt;
    Order o;
    for (size_t i = 1; i < head.size(); ++i)
        o.boss += (i > 1 ? " " : "") + head[i];
    if (colon == std::string_view::npos)
        return o;
    std::vector<std::string> const w = Detail::Words(line.substr(colon + 1));
    if (w.empty())
        return o;
    if (w[0] == "place")
        return Detail::ReadPlace(w, std::move(o));
    if (w[0] == "rule")
        return Detail::ReadRule(w, std::move(o));
    if (w[0] == "clear" && w.size() == 1)
    {
        o.kind = Order::Kind::Clear;
        return o;
    }
    if (w[0] == "use" && w.size() == 2)
    {
        auto const n = w[1] == "none" ? std::optional<uint32_t>(0u) : Detail::Whole(w[1]);
        if (n && *n <= kSlots && (*n || w[1] == "none"))
        {
            o.kind = Order::Kind::Use;
            o.number = uint8_t(*n);
            return o;
        }
        return Detail::Bad(std::move(o), "Say: use 1 to use " + std::to_string(kSlots) + ", or use none.");
    }
    return Detail::Bad(std::move(o), "I know: place, rule, use and clear. Example: strategy Onyxia: rule 1 group 1 below 90 go 1.");
}

// Why this rule cannot work for this boss, "" = it can.
inline std::string CheckRule(Rule const& r, Strategy const& s, uint32_t boss)
{
    if (r.phase > PhaseCount(boss))
        return PhaseCount(boss) == 1 ? std::string("This boss has only one phase here.")
                                     : "This boss has " + std::to_string(PhaseCount(boss)) + " phases.";
    if (r.phase && r.trigger == Trigger::HealthBelow && r.value <= PhaseEnd(boss, r.phase))
        return "Phase " + std::to_string(r.phase) + " ends at " + std::to_string(PhaseEnd(boss, r.phase)) + "% health: pick a higher percent.";
    if (!s.places.count(r.place))
        return "There is no place " + std::to_string(r.place) + " yet.";
    return {};
}

// Changes the strategy as told (Place / Rule / Clear orders; Show, Use and Bad change nothing here). (x, y, z) is where the player stands.
// Returns what is wrong, "" = done.
inline std::string Apply(Strategy& s, Order const& o, uint32_t boss, float x, float y, float z)
{
    switch (o.kind)
    {
        case Order::Kind::PlaceHere:
        case Order::Kind::PlaceAt:
        {
            Place p = o.place;
            if (auto const old = s.places.find(o.number); old != s.places.end() && !o.radiusGiven)
                p.radius = old->second.radius;
            if (o.kind == Order::Kind::PlaceHere)
            {
                p.x = x; p.y = y; p.z = z;
            }
            s.places[o.number] = p;
            return {};
        }
        case Order::Kind::PlaceRadius:
            if (!s.places.count(o.number))
                return "There is no place " + std::to_string(o.number) + " yet.";
            s.places[o.number].radius = o.place.radius;
            return {};
        case Order::Kind::PlaceDelete:
            for (auto const& [number, r] : s.rules)
                if (r.place == o.number)
                    return "Rule " + std::to_string(number) + " still uses place " + std::to_string(o.number) + ".";
            return s.places.erase(o.number) ? std::string() : "There is no place " + std::to_string(o.number) + ".";
        case Order::Kind::RuleSet:
            if (std::string why = CheckRule(o.rule, s, boss); !why.empty())
                return why;
            s.rules[o.number] = o.rule;
            return {};
        case Order::Kind::RuleSwitch:
        case Order::Kind::RuleDelete:
        {
            auto const it = s.rules.find(o.number);
            if (it == s.rules.end())
                return "There is no rule " + std::to_string(o.number) + ".";
            if (o.kind == Order::Kind::RuleDelete)
                s.rules.erase(it);
            else
                it->second.enabled = o.on;
            return {};
        }
        case Order::Kind::Clear:
            s.places.clear();
            s.rules.clear();
            return {};
        default:
            return {};
    }
}

} // namespace Playerbot::Raid::Strategy
