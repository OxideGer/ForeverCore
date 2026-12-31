// SPDX-License-Identifier: GPL-2.0-or-later
// RemoteGetRules - the pure part of "Get Items" (All Bots, Session/GroupOrders.cpp): what the player asked for, how much of it a bot
// may hand over, and which stacks go. No engine types. Tested in tests/game/ClassicRemoteGet.cpp.

#pragma once

#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <optional>
#include <string_view>
#include <vector>

namespace Playerbot::V2::RemoteGet {

constexpr std::size_t kTradeSlots = 6;        // TRADE_SLOT_TRADED_COUNT: items in one trade window
constexpr std::uint32_t kMaxCount = 100000;   // of one item

enum class Mode : std::uint8_t { Trade, Mail, Bank };   // Bank: the guild bank

constexpr std::optional<Mode> ParseMode(std::string_view w)
{
    if (w == "trade") return Mode::Trade;
    if (w == "mail")  return Mode::Mail;
    if (w == "bank")  return Mode::Bank;
    return std::nullopt;
}

struct Want
{
    std::uint32_t entry = 0;
    std::uint32_t count = 0;   // 0 = everything the bots may give
    constexpr bool operator==(Want const&) const = default;
};

// "2589:20,2592" -> { 2589 x20, all of 2592 }. nullopt when a part is not a number, names entry 0 or asks for more than kMaxCount.
// An entry named twice counts once (the first).
inline std::optional<std::vector<Want>> ParseWants(std::string_view s)
{
    auto number = [](std::string_view t) -> std::optional<std::uint32_t>
    {
        if (t.empty() || t.size() > 9)
            return std::nullopt;
        std::uint32_t n = 0;
        for (char c : t)
        {
            if (c < '0' || c > '9')
                return std::nullopt;
            n = n * 10 + std::uint32_t(c - '0');
        }
        return n;
    };
    std::vector<Want> out;
    while (!s.empty())
    {
        std::size_t const comma = s.find(',');
        std::string_view const part = s.substr(0, comma);
        s = comma == std::string_view::npos ? std::string_view() : s.substr(comma + 1);
        if (part.empty())
            continue;
        std::size_t const colon = part.find(':');
        std::optional<std::uint32_t> const entry = number(part.substr(0, colon));
        std::optional<std::uint32_t> const count = colon == std::string_view::npos ? std::optional<std::uint32_t>(0) : number(part.substr(colon + 1));
        if (!entry || !*entry || !count || *count > kMaxCount)
            return std::nullopt;
        if (std::none_of(out.begin(), out.end(), [&](Want const& w) { return w.entry == *entry; }))
            out.push_back({ *entry, *count });
    }
    return out;
}

// What a bot may give: never what its open quests still hold (`need`), never more than can change hands.
constexpr std::uint32_t Givable(std::uint32_t in_bags, std::uint32_t tradeable, std::uint32_t need)
{
    return std::min(tradeable, in_bags > need ? in_bags - need : 0u);
}

// How much of each stack goes for `take` in all: whole stacks first (biggest first), at most one stack is split. Same order as `stacks`.
inline std::vector<std::uint32_t> PickStacks(std::uint32_t take, std::vector<std::uint32_t> const& stacks)
{
    std::vector<std::size_t> order(stacks.size());
    for (std::size_t i = 0; i < order.size(); ++i)
        order[i] = i;
    std::stable_sort(order.begin(), order.end(), [&](std::size_t a, std::size_t b) { return stacks[a] > stacks[b]; });
    std::vector<std::uint32_t> out(stacks.size(), 0);
    for (std::size_t i : order)
        if (stacks[i] <= take)
        {
            out[i] = stacks[i];
            take -= stacks[i];
        }
    if (take)
        for (auto i = order.rbegin(); i != order.rend(); ++i)   // the smallest stack that still holds the rest
            if (!out[*i] && stacks[*i] > take)
            {
                out[*i] = take;
                break;
            }
    return out;
}

// ---- deleting ------------------------------------------------------------------------------------------------------------
// What speaks against deleting a stack for good (GroupOrders DELETE_ONE, DELETE_ITEMS).
struct Discard
{
    bool in_trade = false;
    bool full_bag = false;         // a bag with something in it
    bool indestructible = false;   // the game does not let a player destroy it either
    bool quest_uses = false;       // an open quest gave it to the bot or is made with it
    bool hearthstone = false;
    bool busy = false;             // the bot is on another order
    bool upgrade = false;          // a bot of the group would wear it
};

// The reason a stack is kept, or "" when it may go. What an open quest still has to hand in is kept by its count (Givable), not here.
constexpr char const* KeptFromDelete(Discard const& d)
{
    if (d.in_trade)       return "trade";
    if (d.full_bag)       return "container";
    if (d.indestructible) return "nodestroy";
    if (d.quest_uses)     return "need";
    if (d.hearthstone)    return "keep";
    if (d.busy)           return "reserved";
    if (d.upgrade)        return "upgrade";
    return "";
}

} // namespace Playerbot::V2::RemoteGet
