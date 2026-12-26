// CraftPlan - the pure part of a guild order that makes its item from parts (Playerbot.GuildOrders.CraftParts): what the bot has to get
// and to make, in which order, for `count` of an item. No engine types, tested in tests/game/ClassicCraftPlan.cpp. The game side is
// Fleet/GuildOrders.cpp, which works the first step only and plans again from the bags when it is done: what was lost, used up or came
// in by another way is right again with the next plan.
//
// An item comes, in this order, from: the bags, the mailbox, the guild bank, a herb or ore node, the water, a recipe the bot knows (its
// parts found the same way), a vendor, creatures that drop it. Only when none of that works for the whole plan is the auction house asked, and then for the
// smallest part that is missing, not for the finished item.

#pragma once

#include <algorithm>
#include <cstdint>
#include <functional>
#include <unordered_map>
#include <vector>

namespace Playerbot::V2::CraftPlan {

enum class Source : std::uint8_t { Mail, Bank, Gather, Vendor, Fish, Hunt, Auction, Craft };   // the order the steps are worked in

struct Part
{
    std::uint32_t item = 0;
    std::uint32_t count = 0;
    bool tool = false;          // only has to be there (a hammer), is not used up
};

struct Recipe
{
    std::uint32_t spell = 0;
    std::uint32_t item = 0;
    std::uint32_t yield = 1;    // items one cast makes
    std::vector<Part> parts;
};

struct Step
{
    Source source = Source::Gather;
    std::uint32_t item = 0;
    std::uint32_t count = 0;    // to add to what the bot has now
    std::uint32_t spell = 0;    // Craft only
};

struct World
{
    std::function<std::uint32_t(std::uint32_t item)> have;                                        // in the bags
    std::function<std::vector<Recipe> const*(std::uint32_t item)> recipes;                        // known and ready; nullptr = none
    std::function<bool(std::uint32_t item, std::uint32_t count, Source source)> can;              // never asked for Craft
};

struct Plan
{
    bool ok = false;
    std::vector<Step> steps;             // work them front to back
    std::vector<std::uint32_t> missing;  // no plan: the parts nothing gives
};

constexpr std::uint32_t kMaxDepth = 5;   // recipes inside recipes

namespace detail {

struct Search
{
    World const& w;
    std::unordered_map<std::uint32_t, std::uint32_t> pool;   // what is left of the bags, plus what the plan makes too much
    std::vector<Step> steps;
    std::vector<std::uint32_t> path;                         // the items being made above this one: no recipe goes in a circle
    std::vector<std::uint32_t> missing;

    std::uint32_t& Pool(std::uint32_t item)
    {
        auto [it, fresh] = pool.try_emplace(item, 0u);
        if (fresh)
            it->second = w.have(item);
        return it->second;
    }

    bool Get(std::uint32_t item, std::uint32_t count, Source source)
    {
        // the parts of two recipes are fetched in one go, so the source is asked for the sum
        for (Step& s : steps)
            if (s.item == item && s.source == source)
            {
                if (!w.can(item, s.count + count, source))
                    return false;
                s.count += count;
                return true;
            }
        if (!w.can(item, count, source))
            return false;
        steps.push_back({ source, item, count, 0 });
        return true;
    }

    bool Make(std::uint32_t item, std::uint32_t count, bool auction)
    {
        std::vector<Recipe> const* known = path.size() < kMaxDepth ? w.recipes(item) : nullptr;
        if (!known || std::find(path.begin(), path.end(), item) != path.end())
            return false;
        path.push_back(item);
        bool done = false;
        for (Recipe const& r : *known)
        {
            auto const pool_before = pool;
            auto const steps_before = steps;
            std::uint32_t const yield = std::max<std::uint32_t>(r.yield, 1);
            std::uint32_t const casts = (count + yield - 1) / yield;
            bool all = true;
            for (Part const& p : r.parts)
                all = Need(p.item, p.tool ? p.count : p.count * casts, p.tool, auction) && all;   // look at every part: `missing` names them all
            if (all)
            {
                steps.push_back({ Source::Craft, item, casts * yield, r.spell });
                Pool(item) += casts * yield - count;
                done = true;
                break;
            }
            pool = pool_before;
            steps = steps_before;
        }
        path.pop_back();
        return done;
    }

    bool Need(std::uint32_t item, std::uint32_t count, bool tool, bool auction)
    {
        std::uint32_t& left = Pool(item);
        std::uint32_t const used = std::min(left, count);
        if (!tool)
            left -= used;
        std::uint32_t const rest = count - used;
        if (!rest)
            return true;
        bool const got = Get(item, rest, Source::Mail) || Get(item, rest, Source::Bank) || Get(item, rest, Source::Gather)
            || Get(item, rest, Source::Fish) || Make(item, rest, false)
            || Get(item, rest, Source::Vendor) || Get(item, rest, Source::Hunt)
            || (auction && (Make(item, rest, true) || Get(item, rest, Source::Auction)));
        if (got && tool)
            Pool(item) += rest;   // stays in the bags for the next recipe
        if (!got && !w.recipes(item) && std::find(missing.begin(), missing.end(), item) == missing.end())
            missing.push_back(item);
        return got;
    }
};

} // namespace detail

// How to come by `count` more of `item`. The bot's own stock of the item itself does not count: the caller asks for what is missing.
inline Plan Make(World const& w, std::uint32_t item, std::uint32_t count)
{
    Plan out;
    for (bool const auction : { false, true })
    {
        detail::Search s{ w, {}, {}, {}, {} };
        s.pool[item] = 0;
        out.ok = count > 0 && s.Need(item, count, false, auction);
        out.missing = std::move(s.missing);
        if (!out.ok)
            continue;
        out.steps = std::move(s.steps);
        out.missing.clear();
        // Everything is fetched before anything is made (the auction house last), the recipes stay in the order they build on each other.
        std::stable_sort(out.steps.begin(), out.steps.end(), [](Step const& a, Step const& b) { return a.source < b.source; });
        break;
    }
    return out;
}

} // namespace Playerbot::V2::CraftPlan
