// What the lazy key (Session/LazyKey.cpp) and the lazy lock (Session/LazyLock.cpp) share between presses, on plain numbers so it is
// unit-tested (tests/game/ClassicLazyPress.cpp): the refused-spell list and the throttle on replies to the player.
//
// Refused spells: a spell the server refused is left out of the choice for a while, so the rest of the rotation moves up instead of
// the key repeating the same refusal. Per player, per key (a spell id for the lazy key, a Lazy::Cast for the lazy lock). A block can
// hold for one unit only (an immune or reflecting target): another target lifts it. Game time in ms wraps after about 49.7 days, so
// times are compared by their signed distance; entries that ran out are swept at most once a minute, players with none left go.
// World thread only (the command runs there), no locking.
#pragma once

#include <algorithm>
#include <cstdint>
#include <initializer_list>
#include <unordered_map>

namespace Playerbot::LazyPress {

// `a` comes before `b`, across the wrap of a 32-bit millisecond clock.
constexpr bool Before(uint32_t a, uint32_t b) { return int32_t(a - b) < 0; }

class BlockStore
{
public:
    static constexpr uint32_t kSweepMs = 60000;

    // Leave `key` out for `player` for `ms`; with `target` != 0 only while that unit is the one the press aims at.
    void Block(uint64_t player, uint32_t key, uint32_t now, uint32_t ms, uint64_t target = 0)
    {
        MaybeSweep(now);
        blocked_[player][key] = Entry{ now + ms, target };
    }

    // `key` is left out now: still running, and either for every unit or for one of `targets`.
    bool Blocked(uint64_t player, uint32_t key, uint32_t now, std::initializer_list<uint64_t> targets = {}) const
    {
        auto const p = blocked_.find(player);
        if (p == blocked_.end())
            return false;
        auto const e = p->second.find(key);
        return e != p->second.end() && Holds(e->second, now, targets);
    }

    // Calls `f(key)` for every key left out now for `player` (as Blocked).
    template <class F>
    void ForEachBlocked(uint64_t player, uint32_t now, std::initializer_list<uint64_t> targets, F&& f) const
    {
        auto const p = blocked_.find(player);
        if (p == blocked_.end())
            return;
        for (auto const& [key, entry] : p->second)
            if (Holds(entry, now, targets))
                f(key);
    }

    // Drops every entry that ran out, and the players left with none.
    void Sweep(uint32_t now)
    {
        last_sweep_ = now;
        swept_ = true;
        for (auto p = blocked_.begin(); p != blocked_.end();)
        {
            for (auto e = p->second.begin(); e != p->second.end();)
                e = Before(now, e->second.until) ? std::next(e) : p->second.erase(e);
            p = p->second.empty() ? blocked_.erase(p) : std::next(p);
        }
    }

    size_t Players() const { return blocked_.size(); }

private:
    struct Entry
    {
        uint32_t until = 0;
        uint64_t target = 0;   // 0: every unit
    };

    static bool Holds(Entry const& e, uint32_t now, std::initializer_list<uint64_t> targets)
    {
        if (!Before(now, e.until))
            return false;
        return e.target == 0 || std::find(targets.begin(), targets.end(), e.target) != targets.end();
    }

    void MaybeSweep(uint32_t now)
    {
        if (!swept_ || !Before(now, last_sweep_ + kSweepMs))
            Sweep(now);
    }

    std::unordered_map<uint64_t, std::unordered_map<uint32_t, Entry>> blocked_;
    uint32_t last_sweep_ = 0;
    bool swept_ = false;
};

// At most one reply every `gap` ms per player: a key held down or pressed fast must not flood the chat.
class TellThrottle
{
public:
    explicit TellThrottle(uint32_t gap) : gap_(gap) { }

    bool Allow(uint64_t player, uint32_t now)
    {
        if (last_.size() > 256)   // players who were told long ago: forget them
            for (auto it = last_.begin(); it != last_.end();)
                it = Before(now, it->second + gap_) ? std::next(it) : last_.erase(it);
        auto const it = last_.find(player);
        if (it != last_.end() && Before(now, it->second + gap_))
            return false;
        last_[player] = now;
        return true;
    }

private:
    uint32_t gap_;
    std::unordered_map<uint64_t, uint32_t> last_;
};

} // namespace Playerbot::LazyPress
