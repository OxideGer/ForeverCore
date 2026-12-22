// WarBoard - the orders an outside module (src/modules/WorldAtWar) gives to world bots.
//
// The module's director writes on the world thread; the bot workers read (Bot/States/Rules/WarRules.cpp, State_InGroup, State_InCombat)
// and the world spawner counts. Empty unless the module is built and enabled: every reader then costs one relaxed atomic load.
//
// World cap: the spawner does not count grouped bots (they are "tied"), so it refills their places. A bot the board owns stays part of
// the open-world population: it is counted although it is grouped, and SlotHold() reserves the places of bots still logging in.
#pragma once

#include "ObjectGuid.h"

#include <atomic>
#include <cstdint>
#include <mutex>
#include <optional>
#include <shared_mutex>
#include <unordered_map>

namespace Playerbot::V2::War
{

enum class Act : std::uint8_t
{
    Free,    // in the module's care, plays on as it likes
    Go,      // walk to the point and hold there
    Fight,   // attack the target (none: stay near the point, a healer's place)
    Flee     // run to the point, also out of a fight
};

struct Order
{
    Act           act = Act::Free;
    std::uint32_t map = 0;
    float         x = 0.f, y = 0.f, z = 0.f;
    float         arrive = 6.f;
    ObjectGuid    target;
    bool          pvp = false;    // keep the PvP flag on
};

class Board
{
public:
    static Board& Get()
    {
        static Board board;
        return board;
    }

    void Set(std::uint64_t bot, Order const& order)
    {
        std::unique_lock lock(mutex_);
        orders_[bot] = order;
        count_.store(std::uint32_t(orders_.size()), std::memory_order_relaxed);
    }

    void Clear(std::uint64_t bot)
    {
        std::unique_lock lock(mutex_);
        orders_.erase(bot);
        count_.store(std::uint32_t(orders_.size()), std::memory_order_relaxed);
    }

    bool Owns(std::uint64_t bot) const
    {
        if (!count_.load(std::memory_order_relaxed))
            return false;
        std::shared_lock lock(mutex_);
        return orders_.contains(bot);
    }

    std::optional<Order> Find(std::uint64_t bot) const
    {
        if (!count_.load(std::memory_order_relaxed))
            return std::nullopt;
        std::shared_lock lock(mutex_);
        auto const it = orders_.find(bot);
        if (it == orders_.end())
            return std::nullopt;
        return it->second;
    }

    // The bot has something to do right now (anything but Free).
    bool Busy(std::uint64_t bot) const
    {
        auto const order = Find(bot);
        return order && order->act != Act::Free;
    }

    std::uint32_t Count() const { return count_.load(std::memory_order_relaxed); }
    std::uint32_t SlotHold() const { return slot_hold_.load(std::memory_order_relaxed); }
    void SetSlotHold(std::uint32_t slots) { slot_hold_.store(slots, std::memory_order_relaxed); }

private:
    mutable std::shared_mutex                mutex_;
    std::unordered_map<std::uint64_t, Order> orders_;
    std::atomic<std::uint32_t>               count_{ 0 };
    std::atomic<std::uint32_t>               slot_hold_{ 0 };
};

} // namespace Playerbot::V2::War
