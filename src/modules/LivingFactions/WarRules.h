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

#ifndef LIVING_FACTIONS_RULES_H
#define LIVING_FACTIONS_RULES_H

// The module's decisions without server types, tested in tests/game/LivingFactionsRules.cpp.

#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <map>
#include <span>
#include <unordered_map>
#include <utility>
#include <vector>

namespace LivingFactions
{
    using u8 = std::uint8_t;
    using u32 = std::uint32_t;
    using u64 = std::uint64_t;

    // ---- how many groups of each size ----------------------------------------------------------------------------------------

    struct Shares { u32 Party = 25, Raid10 = 15, Raid25 = 8, Raid40 = 12; };   // percent of the open-world bots, the rest is solo
    struct Sizes { u32 Party = 5, Raid10 = 10, Raid25 = 22, Raid40 = 36; };
    struct GroupPlan { u32 Solo = 0, Party = 0, Raid10 = 0, Raid25 = 0, Raid40 = 0; };   // Solo in bots, the rest in groups

    // A share too small for a whole group falls to the next smaller size. The two big sizes come in pairs, one per faction.
    inline GroupPlan PlanGroups(u32 bots, Shares const& shares, Sizes const& sizes, u32 maxGroupSize)
    {
        GroupPlan plan;
        u32 left = 0;
        auto fit = [&](u32 pct, u32 size, bool pairs)
        {
            left += bots * pct / 100;
            if (!size || size > maxGroupSize)
                return 0u;
            u32 groups = left / size;
            if (pairs)
                groups &= ~1u;
            left -= groups * size;
            return groups;
        };
        plan.Raid40 = fit(shares.Raid40, sizes.Raid40, true);
        plan.Raid25 = fit(shares.Raid25, sizes.Raid25, true);
        plan.Raid10 = fit(shares.Raid10, sizes.Raid10, false);
        plan.Party = fit(shares.Party, sizes.Party, false);
        plan.Solo = bots - plan.Raid40 * sizes.Raid40 - plan.Raid25 * sizes.Raid25 - plan.Raid10 * sizes.Raid10 - plan.Party * sizes.Party;
        return plan;
    }

    // Bots per side of a war: the biggest raid size the plan has a pair of, else ten against ten, else none.
    inline u32 WarSize(GroupPlan const& plan, Sizes const& sizes, u32 maxPerSide)
    {
        u32 const size = plan.Raid40 ? sizes.Raid40 : plan.Raid25 ? sizes.Raid25 : plan.Raid10 >= 2 ? sizes.Raid10 : 0;
        return std::min(size, maxPerSide);
    }

    // ---- load guard ------------------------------------------------------------------------------------------------------------

    enum class Load : std::uint8_t { Green, Yellow, Orange, Red };
    constexpr std::array<char const*, 4> LoadNames = { "green", "yellow", "orange", "red" };

    // Goes up at once and comes down one level at a time, after HoldMs of a lower reading.
    class LoadGuard
    {
    public:
        static Load Rate(double memoryMb, double memoryLimitMb, double tickMs, double tickLimitMs)
        {
            double const memory = memoryLimitMb > 0 ? memoryMb / memoryLimitMb : 0;
            double const tick = tickLimitMs > 0 ? tickMs / tickLimitMs : 0;
            double const load = std::max(memory, tick);
            return load >= 1.05 ? Load::Red : load >= 0.95 ? Load::Orange : load >= 0.85 ? Load::Yellow : Load::Green;
        }

        Load Update(Load reading, u32 nowMs, u32 holdMs)
        {
            if (reading >= _level)
            {
                _level = reading;
                _lowerSince = 0;
            }
            else if (!_lowerSince)
                _lowerSince = nowMs ? nowMs : 1;
            else if (nowMs - _lowerSince >= holdMs)
            {
                _level = Load(std::uint8_t(_level) - 1);
                _lowerSince = nowMs ? nowMs : 1;
            }
            return _level;
        }

        Load Level() const { return _level; }

    private:
        Load _level = Load::Green;
        u32 _lowerSince = 0;
    };

    // ---- fight or flee ---------------------------------------------------------------------------------------------------------

    struct Force { u32 Alive = 0; float Level = 0.f; float HealthPct = 100.f; };
    enum class Stance : std::uint8_t { Attack, CallHelp, Retreat };

    inline float Strength(Force const& f) { return float(f.Alive) * f.Level * f.Level * std::clamp(f.HealthPct, 0.f, 100.f) / 100.f; }

    inline Stance Judge(Force const& own, Force const& enemy, float retreatBelow = 0.45f)
    {
        float const theirs = Strength(enemy);
        if (theirs <= 0.f)
            return Stance::Attack;
        float const ratio = Strength(own) / theirs;
        return ratio < retreatBelow ? Stance::Retreat : ratio < 0.85f ? Stance::CallHelp : Stance::Attack;
    }

    // Escalation: how many bots a side may have once a fight has gone on for so long. Duel, group, raid.
    inline u32 EscalationSize(u32 fightMs, u32 stepMs, u32 maxPerSide)
    {
        u32 const step = stepMs ? fightMs / stepMs : 0;
        return std::min(step == 0 ? 1u : step == 1 ? 5u : 10u, maxPerSide);
    }

    // ---- a war -----------------------------------------------------------------------------------------------------------------

    enum class Phase : std::uint8_t { Recruit, Gather, March, Battle, Aftermath, Done };
    constexpr std::array<char const*, 6> PhaseNames = { "recruit", "gather", "march", "battle", "aftermath", "done" };
    enum class Side : std::uint8_t { Alliance, Horde, None };

    struct WarFacts
    {
        std::array<u32, 2> Total{};     // members in the raid
        std::array<u32, 2> Alive{};
        std::array<u32, 2> Ready{};     // at the gathering point, later at the battlefield
        bool Contact = false;           // the sides see each other
        bool Abort = false;             // load guard, GM
        bool Rolling = false;           // a war over all four towers: one lost clash does not end it
        std::array<u32, 2> Held{};      // towers
        std::array<bool, 2> Beaten{};   // routed too often
    };

    struct WarTimes
    {
        u32 RecruitMs = 90000, GatherMs = 60000, MarchMs = 240000, BattleMs = 1200000, AftermathMs = 45000;
        u32 MinPerSide = 5;
        u32 BrokenPct = 30;             // a side with fewer alive has lost
        u32 TowersMs = 2100000;         // a war over all four towers
    };

    class WarClock
    {
    public:
        explicit WarClock(u32 nowMs = 0) : _since(nowMs) { }

        Phase Step(WarFacts const& f, WarTimes const& t, u32 nowMs)
        {
            u32 const run = nowMs - _since;
            if (_phase < Phase::Aftermath && f.Abort)
                return Go(Phase::Done, nowMs);
            switch (_phase)
            {
                case Phase::Recruit:
                    if (run < t.RecruitMs)
                        break;
                    return Go(std::min(f.Total[0], f.Total[1]) >= t.MinPerSide ? Phase::Gather : Phase::Done, nowMs);
                case Phase::Gather:
                    if (run >= t.GatherMs || (f.Ready[0] * 5 >= f.Total[0] * 4 && f.Ready[1] * 5 >= f.Total[1] * 4))
                    {
                        Muster = f.Total;
                        return Go(Phase::March, nowMs);
                    }
                    break;
                case Phase::March:
                    if (f.Contact || run >= t.MarchMs || (f.Ready[0] * 2 >= f.Total[0] && f.Ready[1] * 2 >= f.Total[1]))
                        return Go(Phase::Battle, nowMs);
                    break;
                case Phase::Battle:
                    if (f.Rolling)
                    {
                        if (!f.Beaten[0] && !f.Beaten[1] && f.Held[0] < 4 && f.Held[1] < 4 && run < t.TowersMs)
                            break;
                        if (f.Beaten[0] != f.Beaten[1])
                            Winner = f.Beaten[0] ? Side::Horde : Side::Alliance;
                        else
                            Winner = f.Held[0] == f.Held[1] ? Side::None : f.Held[0] > f.Held[1] ? Side::Alliance : Side::Horde;
                        return Go(Phase::Aftermath, nowMs);
                    }
                {
                    bool const brokenA = f.Alive[0] * 100 < Muster[0] * t.BrokenPct;
                    bool const brokenH = f.Alive[1] * 100 < Muster[1] * t.BrokenPct;
                    if (!brokenA && !brokenH && run < t.BattleMs)
                        break;
                    if (brokenA != brokenH)
                        Winner = brokenA ? Side::Horde : Side::Alliance;
                    else   // both broken or out of time: the bigger share still standing wins
                    {
                        u64 const a = u64(f.Alive[0]) * std::max(1u, Muster[1]), h = u64(f.Alive[1]) * std::max(1u, Muster[0]);
                        Winner = a == h ? Side::None : a > h ? Side::Alliance : Side::Horde;
                    }
                    return Go(Phase::Aftermath, nowMs);
                }
                case Phase::Aftermath:
                    if (run >= t.AftermathMs)
                        return Go(Phase::Done, nowMs);
                    break;
                default:
                    break;
            }
            return _phase;
        }

        Phase Now() const { return _phase; }
        u32 Since() const { return _since; }
        Side Winner = Side::None;
        std::array<u32, 2> Muster{};    // strength when the march began

    private:
        Phase Go(Phase phase, u32 nowMs) { _phase = phase; _since = nowMs; return phase; }
        Phase _phase = Phase::Recruit;
        u32 _since;
    };

    // ---- the towers of the Eastern Plaguelands -----------------------------------------------------------------------------------

    class Tower
    {
    public:
        // Fighters alive at the tower. True when it changed hands.
        bool Step(u32 alliance, u32 horde, float seconds)
        {
            int const lead = std::clamp(int(alliance) - int(horde), -10, 10);
            _bar = std::clamp(_bar + float(lead) * seconds * 0.5f, -100.f, 100.f);
            Side const owner = _bar >= 100.f ? Side::Alliance : _bar <= -100.f ? Side::Horde
                : (_owner == Side::Alliance && _bar <= 0.f) || (_owner == Side::Horde && _bar >= 0.f) ? Side::None : _owner;
            bool const changed = owner != _owner;
            _owner = owner;
            return changed;
        }

        Side Owner() const { return _owner; }
        float Bar() const { return _bar; }      // -100 Horde .. +100 Alliance

    private:
        Side _owner = Side::None;
        float _bar = 0.f;
    };

    constexpr u32 NoTower = 4;

    // The next tower to attack: the nearest one the side does not hold. The avoided ones only when nothing else is left.
    inline u32 PickTower(std::array<Side, 4> const& owners, std::array<float, 4> const& distance, Side own, u32 avoid, u32 avoidToo = NoTower)
    {
        auto nearest = [&](bool picky)
        {
            u32 best = NoTower;
            for (u32 i = 0; i < 4; ++i)
                if (owners[i] != own && !(picky && (i == avoid || i == avoidToo)) && (best == NoTower || distance[i] < distance[best]))
                    best = i;
            return best;
        };
        u32 const best = nearest(true);
        return best == NoTower ? nearest(false) : best;
    }

    // Bots left behind at a taken tower.
    inline u32 GuardsFor(u32 alive, u32 pct) { return pct && alive >= 8 ? std::clamp(alive * pct / 100, 2u, 6u) : 0; }

    struct ArmyTimes
    {
        u32 RoutPct = 30;               // fewer alive: the army falls back
        u32 RallyPct = 60;              // so many alive again: it strikes back
        u32 RallyMs = 150000;           // or after this long
        u32 MaxRouts = 3;               // then the war is lost
    };

    enum class ArmyEvent : std::uint8_t { None, Marches, Routed };

    // One side of a war over the towers: takes one after the other, falls back when beaten and strikes back somewhere else.
    class Army
    {
    public:
        void Begin(u32 target) { *this = Army(); _target = target; }

        ArmyEvent Step(u32 alive, u32 muster, std::array<Side, 4> const& owners, std::array<float, 4> const& distance, Side own,
            u32 enemyTarget, u32 nowMs, ArmyTimes const& t)
        {
            if (_rally)
            {
                if (alive * 100 < muster * t.RallyPct && nowMs - _since < t.RallyMs)
                    return ArmyEvent::None;
                _rally = false;
                _target = PickTower(owners, distance, own, enemyTarget, _target);    // neither where the enemy goes nor where it was beaten
                return ArmyEvent::Marches;
            }
            if (alive * 100 < muster * t.RoutPct)
            {
                _rally = true;
                _since = nowMs;
                ++_routs;
                return ArmyEvent::Routed;
            }
            if (_target < 4 && owners[_target] != own)
                return ArmyEvent::None;
            u32 const next = PickTower(owners, distance, own, NoTower);
            if (next == _target)
                return ArmyEvent::None;
            _target = next;
            return next < 4 ? ArmyEvent::Marches : ArmyEvent::None;
        }

        u32 Target() const { return _target; }      // NoTower: holds them all
        bool Rallying() const { return _rally; }
        u32 Routs() const { return _routs; }

    private:
        u32 _target = NoTower, _routs = 0, _since = 0;
        bool _rally = false;
    };

    // ---- arch-enemies and bounties -----------------------------------------------------------------------------------------------

    // Who killed whom last. A bot looks for revenge until it has it or the grudge is forgotten.
    class GrudgeBook
    {
    public:
        void Killed(u64 killer, u64 victim, u32 nowS)
        {
            if (auto it = _grudges.find(killer); it != _grudges.end() && it->second.Enemy == victim)
                _grudges.erase(it);     // revenge taken
            if (_grudges.size() >= 5000)
                Forget(nowS, 0);
            Grudge& g = _grudges[victim];
            g = Grudge{ killer, g.Enemy == killer ? g.Kills + 1 : 1, nowS };
        }

        // 0 = none
        u64 EnemyOf(u64 bot) const
        {
            auto it = _grudges.find(bot);
            return it == _grudges.end() ? 0 : it->second.Enemy;
        }

        void Forget(u32 nowS, u32 afterS)
        {
            std::erase_if(_grudges, [&](auto const& g) { return nowS - g.second.At >= afterS; });
        }

        std::size_t Size() const { return _grudges.size(); }

    private:
        struct Grudge { u64 Enemy = 0; u32 Kills = 0; u32 At = 0; };
        std::unordered_map<u64, Grudge> _grudges;
    };

    // A kill counts once per victim and RepeatS, so nobody farms a streak from one bot.
    class BountyBoard
    {
    public:
        struct Result { bool Posted = false; u32 Claimed = 0; };    // Claimed: the streak that ended

        Result Killed(u64 killer, u64 victim, u32 nowS, u32 needed, u32 repeatS)
        {
            Result r;
            if (auto it = _hunted.find(victim); it != _hunted.end())
            {
                if (it->second.Streak >= needed)
                    r.Claimed = it->second.Streak;
                _hunted.erase(it);
            }
            Killer& k = _hunted[killer];
            auto [seen, fresh] = k.Victims.try_emplace(victim, nowS);
            if (!fresh && nowS - seen->second < repeatS)
                return r;
            seen->second = nowS;
            r.Posted = ++k.Streak == needed;
            return r;
        }

        u32 StreakOf(u64 who) const { auto it = _hunted.find(who); return it == _hunted.end() ? 0 : it->second.Streak; }

        std::vector<std::pair<u64, u32>> Wanted(u32 needed) const
        {
            std::vector<std::pair<u64, u32>> out;
            for (auto const& [who, k] : _hunted)
                if (k.Streak >= needed)
                    out.emplace_back(who, k.Streak);
            std::ranges::sort(out, [](auto const& a, auto const& b) { return a.second != b.second ? a.second > b.second : a.first < b.first; });
            return out;
        }

    private:
        struct Killer { u32 Streak = 0; std::unordered_map<u64, u32> Victims; };
        std::unordered_map<u64, Killer> _hunted;
    };

    // ---- war guilds ------------------------------------------------------------------------------------------------------------

    struct GuildRecord { u32 Wins = 0, Losses = 0, Streak = 0; std::map<u64, u32> KillsOn; };

    class GuildBook
    {
    public:
        void Kill(u64 killerGuild, u64 victimGuild)
        {
            if (killerGuild && victimGuild && killerGuild != victimGuild)
                ++_guilds[killerGuild].KillsOn[victimGuild];
        }

        void War(u64 winner, u64 loser)
        {
            if (winner) { GuildRecord& g = _guilds[winner]; ++g.Wins; ++g.Streak; }
            if (loser) { GuildRecord& g = _guilds[loser]; ++g.Losses; g.Streak = 0; }
        }

        // The guild it has the most kills with, both ways. 0 = none yet
        u64 RivalOf(u64 guild) const
        {
            std::map<u64, u32> blood;
            if (auto it = _guilds.find(guild); it != _guilds.end())
                blood = it->second.KillsOn;
            for (auto const& [other, record] : _guilds)
                if (auto it = record.KillsOn.find(guild); it != record.KillsOn.end())
                    blood[other] += it->second;
            u64 rival = 0;
            u32 most = 0;
            for (auto const& [other, kills] : blood)
                if (kills > most)
                {
                    rival = other;
                    most = kills;
                }
            return rival;
        }

        GuildRecord const* Find(u64 guild) const { auto it = _guilds.find(guild); return it == _guilds.end() ? nullptr : &it->second; }

    private:
        std::unordered_map<u64, GuildRecord> _guilds;
    };

    // ---- taunts ------------------------------------------------------------------------------------------------------------------

    enum class Mood : std::uint8_t { Sight, Kill, Victory, Flee, Revenge, Tease };

    // Text emote ids (SharedDefines.h TEXT_EMOTE_*). The client shows them translated and to both factions.
    namespace Emotes
    {
        constexpr u32 Bored = 14, Cackle = 20, Cheer = 21, Chicken = 22, Cower = 28, Flex = 41, Gloat = 47, Guffaw = 52, Laugh = 60,
            Moon = 64, Point = 72, Roar = 75, Rude = 77, Snarl = 88, Spit = 89, Threaten = 98, Victory = 100, Yawn = 106, Insult = 113,
            Lick = 116, Mock = 119, Slap = 130, Snub = 133, Stink = 135, Taunt = 136, Violin = 143, Rasp = 183, Pity = 203, Growl = 204,
            Scared = 223, Moo = 226, Flee = 306;
    }

    // Races: 1 human, 2 orc, 3 dwarf, 4 night elf, 5 undead, 6 tauren, 7 gnome, 8 troll.
    inline u32 PickTaunt(Mood mood, std::uint8_t race, std::uint8_t target, u32 roll)
    {
        using namespace Emotes;
        auto pick = [roll](std::initializer_list<u32> list) { return *(list.begin() + roll % list.size()); };

        // what this race has against that one: half of the taunts on sight and after a kill
        if ((mood == Mood::Sight || mood == Mood::Kill) && roll % 2 == 0)
        {
            roll /= 2;
            u32 special = 0;
            if (race == 2 && target == 4) special = Spit;           // orc on night elf
            else if (race == 3 && target == 5) special = Laugh;     // dwarf on undead
            else if (race == 5 && target == 1) special = Lick;      // undead on human
            else if (race == 8 && target == 7) special = Guffaw;    // troll on gnome
            else if (race == 4 && target == 2) special = Yawn;      // night elf on orc
            else if (target == 6) special = roll % 2 ? Moo : Stink; // anyone on a tauren
            else if (race == 6 && target == 7) special = Pity;
            else if (race == 1 && target == 5) special = Stink;
            if (special)
                return special;
        }
        else
            roll /= 2;

        switch (mood)
        {
            case Mood::Sight:   return pick({ Threaten, Taunt, Rude, Spit, Growl, Roar, Insult, Chicken, Point, Snarl, Mock });
            case Mood::Kill:    return pick({ Laugh, Spit, Flex, Gloat, Cackle, Moon, Mock, Violin, Pity, Rasp });
            case Mood::Victory: return pick({ Cheer, Victory, Roar, Flex, Laugh });
            case Mood::Flee:    return pick({ Flee, Cower, Scared });
            case Mood::Revenge: return pick({ Laugh, Spit, Gloat, Roar, Slap });
            default:            return pick({ Chicken, Laugh, Bored, Yawn, Flex, Snub, Moon, Violin });     // teasing the own side
        }
    }

    // Per bot, per target and over all, so nobody's chat fills up.
    class TauntLimiter
    {
    public:
        bool Allow(u64 bot, u64 target, u32 nowMs, u32 botMs, u32 targetMs, u32 perSecond)
        {
            if (nowMs - _second >= 1000)
            {
                _second = nowMs;
                _sent = 0;
            }
            if (_sent >= perSecond || !Due(_bots, bot, nowMs, botMs) || (target && !Due(_targets, target, nowMs, targetMs)))
                return false;
            if (_bots.size() > 5000) _bots.clear();
            if (_targets.size() > 5000) _targets.clear();
            _bots[bot] = nowMs;
            if (target)
                _targets[target] = nowMs;
            ++_sent;
            return true;
        }

    private:
        static bool Due(std::unordered_map<u64, u32> const& last, u64 who, u32 nowMs, u32 waitMs)
        {
            auto it = last.find(who);
            return it == last.end() || nowMs - it->second >= waitMs;
        }

        std::unordered_map<u64, u32> _bots, _targets;
        u32 _second = 0, _sent = 0;
    };
}

#endif
