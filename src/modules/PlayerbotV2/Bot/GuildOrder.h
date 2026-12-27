// GuildOrder - the pure part of a guild order: a player whispers a world bot of their own guild "order <item link or name> [x20]", and
// the bot gets that item for them (from its bags, by gathering it, or by making it) and mails it to them when the count is there.
// "order list" says what the bot is working on, "order cancel" ends it. Parsing, who may order, where to farm and what the order does
// next live here (no engine types), tested in tests/game/ClassicGuildOrder.cpp. The game side is Fleet/GuildOrders.cpp.
//
// Sources: the bot's bags, herb and ore nodes on its own continent, things it can make with what it carries (handed to PlayerCraftOrders),
// and creature drops (it hunts the creatures that drop the item, at or below its level). Later: skinning, buying, and asking other guild
// bots for parts.
// Nothing comes from nowhere: the bot gathers with its own skill and pays nothing it does not have.

#pragma once

#include "PlayerCraftOrder.h"

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <span>
#include <string>
#include <string_view>
#include <vector>

namespace Playerbot::V2::GuildOrder {

enum class Kind : std::uint8_t { None, Get, List, Cancel };

struct Request
{
    Kind type = Kind::None;
    std::uint32_t count = 1;
    std::uint32_t item_entry = 0;   // from an item link, else 0
    std::string name;               // lower case free text, empty for a link
    bool to_bank = false;           // "order bank ...": into the guild bank instead of the mail
};

namespace detail {

inline std::string Lower(std::string_view text)
{
    std::string s;
    s.reserve(text.size());
    for (char c : text)
        s.push_back(c >= 'A' && c <= 'Z' ? char(c - 'A' + 'a') : c);
    return PlayerCraft::detail::Squeeze(s);
}

} // namespace detail

// `text` is the whole whisper: "order list" | "order cancel" | "order |hitem:2770::::|h[Copper Ore]|h x20" | "order copper ore 20".
// Case-insensitive; the count is the first or last word ("x20", "20x" or "20"), clamped to 1..max_count. Kind::None when the first word
// is not "order" or nothing was asked for. The item part is read exactly like a craft order (PlayerCraft::ParseRequest).
inline Request ParseRequest(std::string_view text, std::uint32_t max_count)
{
    Request r;
    std::string const s = detail::Lower(text);
    if (s.rfind("order", 0) != 0 || (s.size() > 5 && s[5] != ' '))
        return r;
    std::string const rest = s.size() > 5 ? s.substr(6) : std::string();
    if (rest.empty())
        return r;
    if (rest == "list" || rest == "status")
    {
        r.type = Kind::List;
        return r;
    }
    if (rest == "cancel" || rest == "stop")
    {
        r.type = Kind::Cancel;
        return r;
    }
    // the original text keeps the link's case; only the word "order" is swapped for "craft"
    std::string_view t = text;
    while (!t.empty() && (t.front() == ' ' || t.front() == '\t'))
        t.remove_prefix(1);
    t = t.substr(std::min<std::size_t>(5, t.size()));
    if (rest.rfind("bank ", 0) == 0)
    {
        while (!t.empty() && (t.front() == ' ' || t.front() == '\t'))
            t.remove_prefix(1);
        t.remove_prefix(4);
        r.to_bank = true;
    }
    PlayerCraft::Request const c = PlayerCraft::ParseRequest("craft" + std::string(t), max_count);
    if (c.type != PlayerCraft::Kind::Craft)
        return r;
    r.type = Kind::Get;
    r.count = c.count;
    r.item_entry = c.item_entry;
    r.name = c.name;
    return r;
}

// Who may give the order: a player of the bot's guild, or one of its group. A bot that belongs to another player or runs with
// another group refuses.
struct Who
{
    bool enabled = false;          // Playerbot.GuildOrders.Enable
    bool bot_owned = false;        // a companion or hired bot of another player: its owner's orders only
    bool bot_in_group = false;
    bool same_group = false;       // bot and player are in one group: it takes the order and may leave the group for it
    std::uint64_t bot_guild = 0;
    std::uint64_t player_guild = 0;
    bool busy_for_other = false;   // the bot already works an order for another player
};

// nullptr: the order may be taken; else the reason word for the reply.
constexpr char const* Refusal(Who const& w)
{
    if (!w.enabled)                             return "disabled";
    if (w.bot_owned)                            return "owned";
    if (!w.same_group && (w.player_guild == 0 || w.bot_guild != w.player_guild)) return "not_guild";
    if (w.bot_in_group && !w.same_group)        return "in_group";
    if (w.busy_for_other)                       return "busy";
    return nullptr;
}

// ---- Where to farm ---------------------------------------------------------------------------------------------------------------

struct Spawn { float x = 0.f, y = 0.f, z = 0.f; };

struct Spot
{
    float x = 0.f, y = 0.f, z = 0.f;   // a real spawn (correct floor)
    std::uint32_t nodes = 0;           // spawns within kSpotRadius
};

constexpr float kSpotRadius   = 150.0f;   // nodes counted around a spot, and how far the bot roams from it
constexpr float kSpotApart    = 300.0f;   // two spots of one order are at least this far apart
constexpr std::size_t kMaxSpots = 6;

// The farm spots for a bot at (bx, by): spawns of the node on the bot's map, ranked by distance with a bonus for a dense patch (each
// other node within kSpotRadius is worth 40 yards), a patch of fewer than 3 nodes only when nothing better exists. Up to kMaxSpots,
// kSpotApart apart, nearest-ranked first. Spawns past `max_dist` are left out (0 = no limit).
inline std::vector<Spot> PickSpots(std::span<Spawn const> spawns, float bx, float by, float max_dist = 0.f)
{
    struct Cand { Spot spot; float score; float dist; };
    std::vector<Cand> c;
    c.reserve(spawns.size());
    float const r2 = kSpotRadius * kSpotRadius;
    for (std::size_t i = 0; i < spawns.size(); ++i)
    {
        Spawn const& a = spawns[i];
        float const dx = a.x - bx, dy = a.y - by;
        float const d = std::sqrt(dx * dx + dy * dy);
        if (max_dist > 0.f && d > max_dist)
            continue;
        std::uint32_t n = 0;
        for (Spawn const& b : spawns)
        {
            float const ex = b.x - a.x, ey = b.y - a.y;
            if (ex * ex + ey * ey <= r2)
                ++n;
        }
        float score = d - 40.0f * float(n - 1);
        if (n < 3)
            score += 100000.0f;   // a lone node: last resort
        c.push_back({ { a.x, a.y, a.z, n }, score, d });
    }
    std::sort(c.begin(), c.end(), [](Cand const& l, Cand const& r) { return l.score != r.score ? l.score < r.score : l.dist < r.dist; });
    std::vector<Spot> out;
    float const apart2 = kSpotApart * kSpotApart;
    for (Cand const& k : c)
    {
        bool near_taken = false;
        for (Spot const& s : out)
        {
            float const ex = s.x - k.spot.x, ey = s.y - k.spot.y;
            if (ex * ex + ey * ey < apart2)
            {
                near_taken = true;
                break;
            }
        }
        if (near_taken)
            continue;
        out.push_back(k.spot);
        if (out.size() >= kMaxSpots)
            break;
    }
    return out;
}

// ---- The spawns that are up (Playerbot.GuildOrders.KnowSpawns) ---------------------------------------------------------------------

// A spawn of the order's nodes or creatures: its spawn id and where it is.
// `extra`: how much longer the walk is than the straight line, where it was measured (a node behind a mountain).
struct Known { std::uint64_t id = 0; float x = 0.f, y = 0.f, z = 0.f; float extra = 0.f; bool measured = false; };

constexpr std::uint32_t kSeekEveryMs = 60000;                 // how often the bot looks which spawns are up
constexpr std::uint32_t kSeekNearMs  = 40000;                 // this long beside one without getting it: left alone
constexpr std::uint32_t kSeekSkipMs  = 10u * 60u * 1000u;     // ... for this long
constexpr float kSeekNear = 40.0f;
constexpr float kSeekMeasure = 300.0f;                        // so near the way is measured with the pathfinder
constexpr std::uint32_t kSeekPaths = 5;                       // ... for so many spawns a look
constexpr float kSeekNoWay = 500.0f;                          // no way found: as if it was this much further off
constexpr std::size_t kNoTarget = std::size_t(-1);

// The way there may take this long: a minute and nearly three times the time of a straight run.
constexpr std::uint32_t SeekWayMs(float dist)
{
    return 60000u + std::uint32_t((dist < 0.f ? 0.f : dist > 6000.f ? 6000.f : dist) * 400.f);
}

// Which of the spawns that are up a bot at (bx, by, bz) goes for: the nearest, where a spawn far above or below counts as further off
// and one with others around it as nearer. The one it is going for (`current`) stays unless another is clearly better, so it does not
// turn round on the way. Index into `up`, kNoTarget when nothing is up.
inline std::size_t PickTarget(std::span<Known const> up, float bx, float by, float bz, std::uint64_t current = 0)
{
    struct Cand { std::size_t i; float score; };
    std::vector<Cand> c;
    c.reserve(up.size());
    for (std::size_t i = 0; i < up.size(); ++i)
    {
        float const dx = up[i].x - bx, dy = up[i].y - by, dz = std::fabs(up[i].z - bz);
        c.push_back({ i, std::sqrt(dx * dx + dy * dy) + (up[i].measured ? up[i].extra : dz > 15.f ? 2.f * (dz - 15.f) : 0.f) });
    }
    std::size_t const n = std::min<std::size_t>(c.size(), 60);   // company is only counted among the nearest
    std::partial_sort(c.begin(), c.begin() + std::ptrdiff_t(n), c.end(), [](Cand const& l, Cand const& r) { return l.score < r.score; });
    std::size_t best = kNoTarget, mine = kNoTarget;
    float best_score = 0.f, mine_score = 0.f;
    for (std::size_t k = 0; k < n; ++k)
    {
        Known const& a = up[c[k].i];
        std::uint32_t company = 0;
        for (std::size_t m = 0; m < n; ++m)
        {
            float const ex = up[c[m].i].x - a.x, ey = up[c[m].i].y - a.y;
            if (m != k && ex * ex + ey * ey <= 80.f * 80.f)
                ++company;
        }
        float const score = c[k].score - 12.f * float(std::min(company, 5u));
        if (best == kNoTarget || score < best_score)
        {
            best = c[k].i;
            best_score = score;
        }
        if (current && a.id == current)
        {
            mine = c[k].i;
            mine_score = score;
        }
    }
    return mine != kNoTarget && best_score + 40.f >= mine_score ? mine : best;
}

// ---- A way that leads nowhere ------------------------------------------------------------------------------------------------------

// A walk straight at a far place ends at the first mountain: the bot ran to and fro on its slope. Once it has come no nearer for
// kWayStuckMs it takes the roads (the travel graph), and stays with them until the goal is another one.
constexpr std::uint32_t kWayStuckMs = 25000;
struct WayWatch
{
    float x = 0.f, y = 0.f, best = 0.f;
    std::uint32_t since_ms = 0, seen_ms = 0;
    bool roads = false;

    // True once, when the bot has to change over to the roads.
    bool Look(float gx, float gy, float dist, std::uint32_t now_ms)
    {
        bool const other = !seen_ms || (gx - x) * (gx - x) + (gy - y) * (gy - y) > 100.f;
        bool const pause = now_ms - seen_ms > 5000u;   // a fight, a meal
        seen_ms = now_ms ? now_ms : 1u;
        if (other)
        {
            x = gx; y = gy; best = dist; since_ms = now_ms; roads = false;
            return false;
        }
        if (pause || dist < best - 10.f)
        {
            since_ms = now_ms;
            best = dist < best ? dist : best;
        }
        if (roads || now_ms - since_ms < kWayStuckMs)
            return false;
        return roads = true;
    }
};

// ---- What the order does next ------------------------------------------------------------------------------------------------------

constexpr std::uint32_t kSpotNoGainMs  = 15u * 60u * 1000u;   // a spot that gave nothing for this long: next spot
constexpr std::uint32_t kWayMs         = 40u * 60u * 1000u;   // the way to a spot may take this long (ships, flights) before its time runs
constexpr std::uint32_t kNoGainEndMs   = 60u * 60u * 1000u;   // nothing new for an hour: the order ends
constexpr std::uint32_t kOrderMaxMs    = 3u * 60u * 60u * 1000u;
constexpr std::uint32_t kOfflineKeepMs = 30u * 60u * 1000u;   // a bot that logged out keeps its order this long

enum class Step : std::uint8_t
{
    Deliver,      // the count is there: mail it
    Farm,         // keep working the current spot
    NextSpot,     // the spot is spent: go to the next one
    EndNoSource,  // no spot left (all tried) and the count is not there
    EndTimeout,   // too long without a new item, or past the order's time
    EndGone,      // the bot stayed offline
};

struct State
{
    std::uint32_t have = 0;         // the item in the bot's bags now
    std::uint32_t want = 0;
    bool online = true;
    std::uint32_t now_ms = 0;
    std::uint32_t started_ms = 0;
    std::uint32_t last_gain_ms = 0; // last time `have` went up (started_ms at first)
    std::uint32_t spot_since_ms = 0;// when the bot took its current spot
    std::size_t spot = 0;           // index of the current spot
    std::size_t spots = 0;          // spots planned (0: nothing to farm, bags or crafting only)
    std::uint32_t offline_since_ms = 0;
    bool patient = false;           // it left the player's group for the order: no time limit, the spots go round and round
};

constexpr Step Next(State const& s)
{
    if (s.have >= s.want && s.want > 0)
        return Step::Deliver;
    if (!s.online)
        return s.now_ms - s.offline_since_ms >= kOfflineKeepMs ? Step::EndGone : Step::Farm;
    if (!s.patient && (s.now_ms - s.started_ms >= kOrderMaxMs || s.now_ms - s.last_gain_ms >= kNoGainEndMs))
        return Step::EndTimeout;
    if (s.spots == 0)
        return Step::EndNoSource;
    std::uint32_t const since = s.last_gain_ms > s.spot_since_ms ? s.last_gain_ms : s.spot_since_ms;
    if (s.now_ms - since >= kSpotNoGainMs)
        return s.patient || s.spot + 1 < s.spots ? Step::NextSpot : Step::EndNoSource;
    return Step::Farm;
}

constexpr std::size_t SpotAfter(std::size_t spot, std::size_t spots)
{
    return spot + 1 < spots ? spot + 1 : 0;
}

// The quarters of the count that are in (0..4): the log gets a line when one more is done.
constexpr std::uint32_t Quarter(std::uint32_t have, std::uint32_t want)
{
    return want == 0 || have >= want ? 4u : std::uint32_t(std::uint64_t(have) * 4u / want);
}

// ---- Taking a bot of another guild into yours --------------------------------------------------------------------------------------
struct Recruit
{
    bool has_guild = false;        // the inviting player is in a guild
    bool may_invite = false;       // and its rank may invite
    bool is_bot = false;
    bool same_faction = true;
    bool same_guild = false;
    bool others_bot = false;       // it belongs to another player
    bool guild_master = false;     // of its present guild
};

constexpr char const* RecruitRefusal(Recruit const& r)
{
    if (!r.is_bot)        return "nobot";
    if (!r.has_guild)     return "noguild";
    if (!r.may_invite)    return "rank";
    if (r.same_guild)     return "member";
    if (!r.same_faction)  return "faction";
    if (r.others_bot)     return "owned";
    if (r.guild_master)   return "master";
    return nullptr;
}

// ---- Picking the item (Fleet/OrderCatalog) ----------------------------------------------------------------------------------------

constexpr std::size_t kMinSearch = 2;        // letters a search over all items needs
constexpr std::uint32_t kFindPage = 30;      // most items of one page
constexpr std::uint32_t kMaxFound = 600;     // pages end here: a longer name finds the rest

// Order of the hits: the exact name, names that start with it, names with a word that starts with it, the rest. Both in lower case.
inline std::uint32_t NameRank(std::wstring_view name, std::wstring_view want)
{
    std::size_t const at = name.find(want);
    if (at == 0)
        return name.size() == want.size() ? 0u : 1u;
    for (std::size_t i = at; i != std::wstring_view::npos; i = name.find(want, i + 1))
        if (name[i - 1] == L' ' || name[i - 1] == L'-')
            return 2;
    return 3;
}

// The rank a skill belongs to: 1 Apprentice (to 75), 2 Journeyman (to 150), 3 Expert (to 225), 4 Artisan; 0 = no skill known.
constexpr std::uint32_t TierOf(std::uint32_t skill)
{
    return skill == 0 ? 0u : skill <= 75 ? 1u : skill <= 150 ? 2u : skill <= 225 ? 3u : 4u;
}

struct Page { std::uint32_t page = 1, pages = 1, from = 0, to = 0; };   // [from, to) of the hits

constexpr Page PageOf(std::uint32_t found, std::uint32_t page, std::uint32_t size)
{
    size = size < 1 ? 1 : size > kFindPage ? kFindPage : size;
    std::uint32_t const usable = found < kMaxFound ? found : kMaxFound;
    Page p;
    p.pages = usable ? (usable + size - 1) / size : 1;
    p.page = page < 1 ? 1 : page > p.pages ? p.pages : page;
    p.from = (p.page - 1) * size;
    p.to = p.from + size < usable ? p.from + size : usable;
    return p;
}

// ---- Mailing it --------------------------------------------------------------------------------------------------------------------

// The count is there: the bot walks to a mailbox and mails it there, never from the road.
constexpr std::uint32_t kBoxGiveUpMs = 10u * 60u * 1000u;   // a mailbox not reached in this time: the next one
constexpr float kBoxReach = 6.0f;

enum class Post : std::uint8_t { Walk, Send, NextBox, GiveUp };

struct PostState
{
    std::size_t box = 0;         // index of the mailbox it walks to
    std::size_t boxes = 0;       // mailboxes known on its continent
    float dist = 0.f;            // to that one
    bool box_there = false;      // a mailbox really stands next to the bot
    bool busy = false;           // walking, fighting or casting
    std::uint32_t since_ms = 0;  // when it set off for this one
    std::uint32_t now_ms = 0;
};

constexpr Post NextPost(PostState const& s)
{
    if (s.box >= s.boxes)
        return Post::GiveUp;
    if (s.dist <= kBoxReach && s.box_there)
        return s.busy ? Post::Walk : Post::Send;
    if ((s.dist <= kBoxReach && !s.busy) || s.now_ms - s.since_ms >= kBoxGiveUpMs)
        return s.box + 1 < s.boxes ? Post::NextBox : Post::GiveUp;
    return Post::Walk;
}

// A bot on its way or at its spot stops for these: a fight, low health or mana (it eats and drinks first), nearly full bags.
struct Pause
{
    bool in_combat = false;
    std::uint32_t hp_pct = 100;
    std::uint32_t mana_pct = 100;   // 100 for a class without mana
    std::uint32_t free_slots = 16;
    bool dead = false;
};

constexpr bool Paused(Pause const& p)
{
    return p.dead || p.in_combat || p.hp_pct < 60 || p.mana_pct < 40 || p.free_slots < 2;
}

} // namespace Playerbot::V2::GuildOrder
