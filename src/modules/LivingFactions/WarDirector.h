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

#ifndef LIVING_FACTIONS_DIRECTOR_H
#define LIVING_FACTIONS_DIRECTOR_H

#include "DatabaseEnvFwd.h"
#include "AsyncCallbackProcessor.h"
#include "Define.h"
#include "ObjectGuid.h"
#include "QueryCallback.h"
#include "WarRules.h"

#include <functional>
#include <memory>
#include <mutex>
#include <string>
#include <unordered_set>

class Group;
class Map;
class Player;

namespace LivingFactions
{
    struct Settings
    {
        bool Enable = false;
        Shares Share;
        Sizes Size;
        u32 MaxGroupSize = 40;
        u32 MinLevel = 10;
        u32 LifeMs = 45 * 60000;
        float FormYards = 400.f, KeepYards = 2000.f;

        bool Pvp = true, AttackPlayers = true;
        std::unordered_set<u32> Zones, WarZones;
        u32 SoloPct = 35, SoloAttackPct = 40, GroupAttackPct = 80;
        u32 LevelsBelow = 5, LevelsAbove = 3;
        u32 EscalateMs = 20000, FightMaxPerSide = 10, RestMs = 60000, PlayerGraceMs = 120000;
        bool Hunt = true;
        u32 HuntMs = 600000;

        bool War = true, WarNeedsPlayer = true;
        u32 WarMinLevel = 58, WarMaxPerSide = 40;
        u32 WarIntervalMs = 120 * 60000, PlaguelandsIntervalMs = 8 * 60000;
        WarTimes Times;
        u32 WinnerHonor = 100;
        bool TowerBuff = true, RollingTowers = true, TowerBanners = true;
        ArmyTimes Armies;
        u32 GuardPct = 10;
        bool StrictLimit = true;

        bool Taunts = true;
        u32 TauntBotMs = 30000, TauntTargetMs = 15000, TauntsPerSecond = 6, TeasePct = 15;

        u32 GrudgeS = 3600;
        u32 BountyKills = 10, BountyNewsMs = 120000, BountyRepeatS = 600, BountyCopper = 100;   // copper per level and kill of the streak

        bool Reports = true;
        std::string Webhook;

        double MemoryLimitMb = 0, TickLimitMs = 150;
        u32 GuardHoldMs = 60000;
    };

    // Runs on the world thread, once a second. Commands and hooks only take the lock and leave a job or a kill behind.
    class Director
    {
    public:
        static Director& Get();

        void LoadConfig();
        void Update(u32 diff);
        void Shutdown();

        void OnKill(Player* killer, Player* killed);
        void Post(std::function<void()> job);           // runs in the next Update

        std::vector<std::string> Status(bool german) const;
        // For the tab in the add-on ForeverCore Hub: "key=value ...", empty while the module is off.
        std::string HubState(Player const* player) const;
        std::string HubBounties() const;                // "name:kills:a,name:kills:h"
        void Join(ObjectGuid player);
        void Leave(ObjectGuid player);
        std::string StartWarAt(std::string const& theatre);   // "" = started
        void StopAll();

    private:
        enum class JoinCheck { Ok, NoWar, Level, Group, Full };
        JoinCheck CheckJoin(Player const* player) const;

        struct Actor;
        struct Squad;
        struct Fight;
        struct Campaign;
        struct Kill { u64 Killer, Victim, KillerGuild, VictimGuild; bool KillerReal, VictimReal; };
        struct Recruit { u64 Bot; u32 Side; u32 Until; };

        Director();
        ~Director();

        void Collect();
        void Guard(u32 diff);
        void HandleKills();
        void StepSquads();
        void FormSquad();
        void Dissolve(Squad& squad);
        void StepHunts();
        void FindFights();
        void StepFights();
        void EndFight(Fight& fight, Side winner);
        void PlanWar();
        std::string BeginWar(u32 theatre, float const* at);
        void StepWar();
        void StepArmies(std::array<std::vector<Actor*>, 2>& sides, std::array<u32, 2> const& alive);
        void ShowTowers();
        void DraftRecruits();
        void AskReserve();
        void TakeRecruit(Player* bot, u32 side);
        void EndWar();
        void StepTowers(float seconds);
        void ChatterRound();

        void AssignTargets(std::array<std::vector<Actor*>, 2>& sides, float const* rally);
        bool MayAttack(Actor const& bot, Actor const& enemy) const;
        void Taunt(Player* bot, Player* target, Mood mood);
        void Announce(std::string const& en, std::string const& de, bool discord);
        void Release(u64 bot);
        void SetFlag(Player* bot) const;
        bool InPlay(Actor const& actor) const;     // near enough to a player for a group to be worth it
        bool SeenByPlayer(u32 map, float x, float y, float yards) const;
        Actor* Find(u64 id);

        mutable std::recursive_mutex _mutex;
        std::mutex _inboxMutex;
        std::vector<Kill> _kills;
        std::vector<std::function<void()>> _jobs;

        Settings _cfg;
        u32 _now = 0, _timer = 0, _nextForm = 0, _nextHunt = 0;
        double _tickAverage = 0;
        u32 _windowMs = 0, _windowTicks = 0;
        double _ownAverage = 0, _ownMax = 0;    // what the director itself costs
        u32 _bountyNews = 0;
        bool _full = false;                     // the bot limit is reached
        u32 _over = 0;                          // bots above it
        LoadGuard _guard;
        GroupPlan _plan;
        double _memoryMb = 0;

        std::vector<Actor> _actors;
        std::unordered_map<u64, std::size_t> _index;
        std::vector<std::unique_ptr<Squad>> _squads;
        std::vector<std::unique_ptr<Fight>> _fights;
        std::unique_ptr<Campaign> _war;
        std::vector<Recruit> _recruits;             // logging in
        std::array<std::vector<u64>, 2> _reserve;   // offline bots a war may log in
        u32 _lastWar = 0, _lastPlaguelands = 0;
        u32 _warSerial = 0;

        std::unordered_map<u64, u32> _rest, _grace, _hunted;    // until (ms)
        GrudgeBook _grudges;
        BountyBoard _bounties;
        GuildBook _guilds;
        TauntLimiter _limiter;
        std::array<Tower, 4> _towers;
        QueryCallbackProcessor _queries;
    };

    // Posts a line to a Discord webhook from a thread of its own. An empty address does nothing.
    void PostToDiscord(std::string const& webhook, std::string const& text);
    void StopDiscord();
}

#endif
