/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// Dungeon Ascension: the rules, without anything of the core, so the unit tests can run them (tests/game/DungeonAscensionRules.cpp).

#ifndef DUNGEON_ASCENSION_RULES_H
#define DUNGEON_ASCENSION_RULES_H

#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>

namespace Ascension
{
    enum class Tier : uint8_t { Casual, Challenging, Hard, Heroic, VeryHard, Mythic };
    inline constexpr std::size_t TierCount = 6;

    struct TierValues
    {
        uint32_t MinMembers;    // a group of this size or more plays at least this tier
        float Health;
        float Damage;
    };

    struct Factors
    {
        float Health = 1.0f;
        float Damage = 1.0f;

        bool operator==(Factors const&) const = default;
    };

    struct Balance
    {
        std::array<TierValues, TierCount> Tiers =
        {{
            {  1, 1.25f, 1.10f },
            {  6, 1.75f, 1.35f },
            { 11, 2.50f, 1.60f },
            { 16, 3.25f, 1.90f },
            { 21, 4.25f, 2.25f },
            { 31, 5.50f, 2.70f }
        }};
        float HealthExponent = 0.8f;    // below 1: enemies grow slower than the group, so a fight never becomes endless
        float DamageExponent = 0.15f;
        float MaxHealth = 40.0f;        // whatever the values above say, an enemy never gets more than this
        float MaxDamage = 6.0f;
        uint32_t LateJoinMs = 60000;

        // The thresholds must rise, or a tier could never be reached; the factors must be usable numbers.
        bool IsValid() const
        {
            if (Tiers[0].MinMembers != 1)
                return false;
            for (std::size_t i = 0; i < TierCount; ++i)
            {
                if (i && Tiers[i].MinMembers <= Tiers[i - 1].MinMembers)
                    return false;
                if (!(Tiers[i].Health > 0.0f) || !(Tiers[i].Damage > 0.0f))
                    return false;
            }
            return HealthExponent >= 0.0f && HealthExponent <= 1.0f && DamageExponent >= 0.0f && DamageExponent <= 1.0f
                && MaxHealth >= 1.0f && MaxDamage >= 1.0f;
        }

        Tier MinimumTier(uint32_t members) const
        {
            std::size_t tier = 0;
            while (tier + 1 < TierCount && members >= Tiers[tier + 1].MinMembers)
                ++tier;
            return Tier(tier);
        }

        // The largest group that still plays this tier; the top tier has no limit of its own.
        uint32_t MaxMembers(Tier tier) const
        {
            std::size_t const next = std::size_t(tier) + 1;
            return next < TierCount ? Tiers[next].MinMembers - 1 : UINT32_MAX;
        }

        Factors For(Tier tier, uint32_t members) const
        {
            float const group = std::max(members, 5u) / 5.0f;
            TierValues const& values = Tiers[std::size_t(tier)];
            return { std::min(values.Health * std::pow(group, HealthExponent), MaxHealth),
                     std::min(values.Damage * std::pow(group, DamageExponent), MaxDamage) };
        }
    };

    enum class Event : uint8_t { None, TierRaised, Started, Wiped, Finished };
    enum class ChoiceResult : uint8_t { Ok, RunActive, BelowMinimum };

    // One dungeon copy. A run starts with the first fight and ends with the last boss or when nobody inside is alive.
    class Run
    {
    public:
        Tier GetTier() const { return _tier; }
        uint32_t GetMembers() const { return _members; }
        bool IsActive() const { return _active; }
        Factors GetFactors(Balance const& balance) const { return balance.For(_tier, _members); }

        // Called regularly with who is inside.
        Event Update(Balance const& balance, uint32_t inside, uint32_t alive, uint64_t nowMs)
        {
            if (_active)
            {
                if (!alive)
                {
                    End(balance, inside);
                    return inside ? Event::Wiped : Event::None;
                }

                // Members who come late make the enemies stronger; members who leave do not make them weaker.
                _members = std::max(_members, inside);
                if (InGrace(balance, nowMs))
                    return RaiseTo(balance.MinimumTier(_members));
                return Event::None;
            }

            if (!inside)
            {
                _chosen = _tier = Tier::Casual;
                _members = 0;
                return Event::None;
            }

            _members = inside;
            Tier const before = _tier;
            _tier = std::max(_chosen, balance.MinimumTier(inside));
            return _tier > before ? Event::TierRaised : Event::None;
        }

        Event Engage(uint64_t nowMs)
        {
            if (_active)
                return Event::None;
            _active = true;
            _startedMs = nowMs;
            return Event::Started;
        }

        Event Finish(Balance const& balance)
        {
            if (!_active)
                return Event::None;
            End(balance, _members);
            return Event::Finished;
        }

        ChoiceResult Choose(Balance const& balance, Tier tier)
        {
            if (_active)
                return ChoiceResult::RunActive;
            if (tier < balance.MinimumTier(_members))
                return ChoiceResult::BelowMinimum;
            _chosen = _tier = tier;
            return ChoiceResult::Ok;
        }

        // May one more member enter? `bossFight`: a newcomer in the middle of a boss fight would fight a boss made for fewer.
        bool CanEnter(Balance const& balance, uint32_t inside, bool bossFight, uint64_t nowMs) const
        {
            if (!_active || inside < _members || InGrace(balance, nowMs))
                return true;
            return !bossFight && inside < balance.MaxMembers(_tier);
        }

    private:
        bool InGrace(Balance const& balance, uint64_t nowMs) const { return nowMs < _startedMs + balance.LateJoinMs; }

        Event RaiseTo(Tier tier)
        {
            if (tier <= _tier)
                return Event::None;
            _tier = tier;
            return Event::TierRaised;
        }

        void End(Balance const& balance, uint32_t inside)
        {
            _active = false;
            _members = inside;
            _chosen = Tier::Casual;
            _tier = balance.MinimumTier(inside);
        }

        Tier _tier = Tier::Casual;
        Tier _chosen = Tier::Casual;
        uint32_t _members = 0;
        bool _active = false;
        uint64_t _startedMs = 0;
    };
}

#endif
