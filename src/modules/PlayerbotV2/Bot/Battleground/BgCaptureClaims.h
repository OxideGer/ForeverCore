// Who captures which battleground banner (no Player / Battleground, so tests/game/BgCaptureClaims.cpp can run it).
//
// Only one bot ever channels a banner, but up to sixteen others stood round the pole and clicked it every three seconds (beta, Arathi
// Basin, 2026-12-27). The first bot at a banner claims it; the others see the claim before they walk up, and cover the capper instead.
// A claim ends by itself soon after its owner stops renewing it (dead, in a fight, sent elsewhere), so a banner is never left blocked.
#pragma once

#include <cmath>
#include <cstdint>
#include <mutex>
#include <vector>

namespace Playerbot
{
    class BgCaptureClaims
    {
    public:
        static constexpr uint32_t kClaimMs = 4000;          // after the last renewal
        static constexpr float    kSameBanner = 3.0f;       // a node can carry two banner objects on one spot

        // True when `who` captures the banner at (x, y): the claim was free, had run out, or is its own (renewed).
        bool TryClaim(uint32_t instance, uint8_t team, float x, float y, uint64_t who, uint32_t now)
        {
            std::lock_guard<std::mutex> lock(mutex_);
            Claim* c = Find(instance, team, x, y, now);
            if (c && c->who != who)
                return false;
            Set(c, instance, team, x, y, who, now);
            return true;
        }

        // Somebody else holds it.
        bool TakenByOther(uint32_t instance, uint8_t team, float x, float y, uint64_t who, uint32_t now)
        {
            std::lock_guard<std::mutex> lock(mutex_);
            Claim const* c = Find(instance, team, x, y, now);
            return c && c->who != who;
        }

        // A player is seen capturing: that wins over any claim of a bot.
        void Force(uint32_t instance, uint8_t team, float x, float y, uint64_t who, uint32_t now)
        {
            std::lock_guard<std::mutex> lock(mutex_);
            Set(Find(instance, team, x, y, now), instance, team, x, y, who, now);
        }

        // While the capture cast runs.
        void RenewOwn(uint64_t who, uint32_t now)
        {
            std::lock_guard<std::mutex> lock(mutex_);
            for (Claim& c : claims_)
                if (c.who == who && int32_t(c.until - now) > 0)
                    c.until = now + kClaimMs;
        }

        static BgCaptureClaims& Instance() { static BgCaptureClaims claims; return claims; }

    private:
        struct Claim { uint32_t instance; uint8_t team; float x, y; uint64_t who; uint32_t until; };

        Claim* Find(uint32_t instance, uint8_t team, float x, float y, uint32_t now)
        {
            Claim* found = nullptr;
            for (size_t i = 0; i < claims_.size();)
            {
                if (int32_t(claims_[i].until - now) <= 0)
                {
                    claims_[i] = claims_.back();
                    claims_.pop_back();
                    continue;
                }
                ++i;
            }
            for (Claim& c : claims_)
                if (c.instance == instance && c.team == team && std::hypot(c.x - x, c.y - y) < kSameBanner)
                    found = &c;
            return found;
        }

        void Set(Claim* c, uint32_t instance, uint8_t team, float x, float y, uint64_t who, uint32_t now)
        {
            if (!c)
                c = &claims_.emplace_back();
            *c = Claim{ instance, team, x, y, who, now + kClaimMs };
        }

        std::mutex mutex_;              // battlegrounds run on different map threads
        std::vector<Claim> claims_;
    };

    // Where a bot covers the capper: a ring round the banner, every bot at its own spot.
    inline void BgCoverSpot(float x, float y, uint64_t who, float& cx, float& cy)
    {
        uint32_t h = uint32_t(who) * 2654435761u;
        h ^= h >> 15;
        float const angle = float(h % 628u) / 100.0f;
        float const radius = 9.0f + float((h >> 12) % 6u);
        cx = x + std::cos(angle) * radius;
        cy = y + std::sin(angle) * radius;
    }
}
