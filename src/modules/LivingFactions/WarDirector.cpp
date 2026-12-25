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

#include "WarDirector.h"

#include "Bot/BotAI.h"
#include "Bot/BotArchetype.h"
#include "Bot/BotRegistry.h"
#include "Bot/World/ZonePicker.h"
#include "Fleet/BotIdentityRegistry.h"
#include "Fleet/BotPool.h"
#include "Fleet/BotPopulationManager.h"
#include "Fleet/OwnerRegistry.h"
#include "Fleet/SoakAnchors.h"
#include "Fleet/WarBoard.h"
#include "PlayerbotMovement.h"
#include "Services.h"
#include "Session/BotSessionMgr.h"

#include "Chat.h"
#include "ChatPackets.h"
#include "Config.h"
#include "DB2Stores.h"
#include "DatabaseEnv.h"
#include "GameObject.h"
#include "GameTime.h"
#include "Group.h"
#include "GroupMgr.h"
#include "Guild.h"
#include "GuildMgr.h"
#include "Log.h"
#include "Map.h"
#include "MapManager.h"
#include "ObjectAccessor.h"
#include "PathGenerator.h"
#include "PhasingHandler.h"
#include "Player.h"
#include "Random.h"
#include "SpellMgr.h"
#include "Containers.h"
#include "StringConvert.h"
#include "StringFormat.h"
#include "Timer.h"
#include "UpdateTime.h"
#include "Util.h"
#include "World.h"
#include "WorldSession.h"

#include <cmath>
#include <limits>
#include <set>

#ifdef _WIN32
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <Windows.h>
#include <Psapi.h>
#undef near
#undef far
#else
#include <unistd.h>
#include <fstream>
#endif

namespace LivingFactions
{
namespace
{
    namespace War = ::Playerbot::V2::War;
    namespace Services = ::Playerbot::Services;

    constexpr float SightYards = 45.f;          // a fight starts at this distance
    constexpr float FightYards = 90.f;          // and holds enemies this far from its centre
    constexpr float HiddenYards = 130.f;        // nobody sees a bot come or go beyond this
    constexpr u32 PlaguelandsZone = 139;

    struct Theatre
    {
        char const* Name;       // for .war start
        u32 Zone;
        u32 Map;
        float X, Y;
        char const* En;         // the place in the reports, null = the zone's own name
        char const* De;
    };

    // The first four are the towers of the Eastern Plaguelands, in the order of Director::_towers.
    constexpr std::array<Theatre, 7> Theatres =
    {{
        { "crownguard", PlaguelandsZone, 0, 1864.4f, -3675.7f, "Crown Guard Tower",  "Turm der Kronenwache" },
        { "eastwall",   PlaguelandsZone, 0, 2521.7f, -4756.5f, "Eastwall Tower",     "Ostwallturm" },
        { "northpass",  PlaguelandsZone, 0, 3162.6f, -4323.1f, "Northpass Tower",    "Nordpassturm" },
        { "plaguewood", PlaguelandsZone, 0, 3032.2f, -3058.3f, "Plaguewood Tower",   "Pestwaldturm" },
        { "silithus",   1377,            1, -7426.9f, 1005.3f, nullptr, nullptr },
        { "winterspring", 618,           1, 6500.0f, -4250.0f, nullptr, nullptr },
        { "burningsteppes", 46,          0, -8118.5f, -1633.8f, nullptr, nullptr },
    }};
    constexpr u32 TowerCount = 4;
    constexpr std::array<u32, TowerCount> TowerAreas = { 2263, 2271, 2275, 2277 };     // AreaTable: the client knows the names in its language

    // The capture banner of each tower, in the same order, and the small flags beside it. The world data has them all in place.
    constexpr std::array<u32, TowerCount> CaptureBanners = { 182096, 182097, 181899, 182098 };
    constexpr u32 TowerFlag = 182106;
    constexpr u32 ArtHorde = 1, ArtAlliance = 2, ArtNeutral = 21;       // as the capture points of Hellfire Peninsula

    // Echoes of Lordaeron, by towers held.
    constexpr std::array<std::array<u32, 4>, 2> TowerBuffs = {{ { 11413, 11414, 11415, 1386 }, { 30880, 30683, 30682, 29520 } }};

    // Contested between both factions: Badlands, Blasted Lands, Dustwallow, Azshara, Hillsbrad, Arathi, Hinterlands, Stranglethorn,
    // Ashenvale, Felwood, Thousand Needles, Desolace, Stonetalon, Tanaris, Un'Goro, Western Plaguelands, Searing Gorge.
    constexpr char const* DefaultZones = "3 4 15 16 267 45 47 33 331 361 400 405 406 440 490 28 51";
    constexpr char const* DefaultWarZones = "139 1377 618 46";

    double ProcessMemoryMb()
    {
#ifdef _WIN32
        PROCESS_MEMORY_COUNTERS counters{};
        if (K32GetProcessMemoryInfo(GetCurrentProcess(), &counters, sizeof(counters)))
            return double(counters.WorkingSetSize) / 1048576.0;
        return 0;
#else
        std::ifstream statm("/proc/self/statm");
        u64 size = 0, resident = 0;
        statm >> size >> resident;
        return double(resident) * double(sysconf(_SC_PAGESIZE)) / 1048576.0;
#endif
    }

    double MachineMemoryMb()
    {
#ifdef _WIN32
        MEMORYSTATUSEX status{};
        status.dwLength = sizeof(status);
        return GlobalMemoryStatusEx(&status) ? double(status.ullTotalPhys) / 1048576.0 : 0;
#else
        return double(sysconf(_SC_PHYS_PAGES)) * double(sysconf(_SC_PAGESIZE)) / 1048576.0;
#endif
    }

    Player* Online(u64 id) { return ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(id)); }

    enum class Role { Tank, Healer, Damage };

    Role RoleOf(u64 id)
    {
        if (::Playerbot::BotAI* ai = Services::Registry().ai(id))
        {
            auto const& affinity = ai->archetype().role_affinity;
            if (affinity[0] > affinity[1] && affinity[0] > affinity[2]) return Role::Tank;
            if (affinity[1] > affinity[0] && affinity[1] > affinity[2]) return Role::Healer;
        }
        return Role::Damage;
    }

    std::string ZoneName(u32 zone, bool german)
    {
        AreaTableEntry const* area = sAreaTableStore.LookupEntry(zone);
        if (!area)
            return "?";
        if (!german)        // the client data of a server may hold its own language only
            for (auto const& [id, en] : { std::pair(139u, "Eastern Plaguelands"), std::pair(1377u, "Silithus"), std::pair(618u, "Winterspring"),
                std::pair(46u, "Burning Steppes") })
                if (id == zone)
                    return en;
        std::string_view name = area->AreaName[german ? LOCALE_deDE : LOCALE_enUS];
        if (name.empty())
            name = area->AreaName[sWorld->GetDefaultDbcLocale()];
        return std::string(name);
    }

    std::string PlaceName(Theatre const& t, bool german)
    {
        return t.En ? Trinity::StringFormat("{}, {}", german ? t.De : t.En, ZoneName(t.Zone, german)) : ZoneName(t.Zone, german);
    }

    char const* SideName(Side side, bool german)
    {
        return side == Side::Alliance ? (german ? "Allianz" : "Alliance") : side == Side::Horde ? "Horde" : (german ? "niemand" : "nobody");
    }

    std::string GuildName(u64 id)
    {
        Guild* guild = id ? sGuildMgr->GetGuildById(id) : nullptr;
        return guild ? guild->GetName() : std::string();
    }

    float Dist(float ax, float ay, float bx, float by) { return std::hypot(ax - bx, ay - by); }

    bool GroundAt(Map* map, float x, float y, float& z)
    {
        z = map->GetHeight(PhasingHandler::GetEmptyPhaseShift(), x, y, MAX_HEIGHT);
        return z > INVALID_HEIGHT && !map->IsInWater(PhasingHandler::GetEmptyPhaseShift(), x, y, z);
    }

    std::unordered_set<u32> ReadZones(char const* key, char const* standard)
    {
        std::unordered_set<u32> zones;
        std::string const list = sConfigMgr->GetStringDefault(key, standard);
        for (std::string_view word : Trinity::Tokenize(list, ' ', false))
            if (Optional<u32> zone = Trinity::StringTo<u32>(word))
                zones.insert(*zone);
        return zones;
    }

    void SendText(Player* player, std::string const& en, std::string const& de)
    {
        ChatHandler(player->GetSession()).SendSysMessage(player->GetSession()->GetSessionDbcLocale() == LOCALE_deDE ? de : en);
    }
}

// Somebody in the open world, as this second found him.
struct Director::Actor
{
    Player* Who = nullptr;
    u64 Id = 0;
    bool Real = false;          // a player; an anchor of a soak test counts for "a player is near" only
    bool Anchor = false;
    bool Free = false;          // a world bot nobody uses
    bool Busy = false;          // in combat
    u8 SideIndex = 0;
    u32 MapId = 0, Zone = 0, Level = 0;
    float X = 0, Y = 0, Z = 0;
    bool Alive = false;
    Squad* Group = nullptr;
    Fight* In = nullptr;
    bool InWar = false;
};

struct Director::Squad
{
    ObjectGuid Party;
    u32 SideIndex = 0;
    u32 Size = 0;
    u32 Until = 0, AloneSince = 0;
    std::vector<u64> Bots;      // the leader first
    u64 Prey = 0;               // the player it hunts
    u32 HuntUntil = 0;
};

struct Director::Fight
{
    u32 MapId = 0, Zone = 0;
    float X = 0, Y = 0, Z = 0;
    u32 Since = 0, Contact = 0;
    std::array<std::set<u64>, 2> Bots;
    std::array<u32, 2> FleeUntil{};
};

struct Director::Campaign
{
    u32 TheatreIndex = 0;
    bool Custom = false;                    // grew out of a fight at another spot
    u32 MapId = 0, Zone = 0;
    float X = 0, Y = 0, Z = 0;
    std::array<std::array<float, 3>, 2> Camp{};
    std::array<std::vector<u64>, 2> Bots;
    std::array<std::unordered_set<u64>, 2> Fallen;
    std::array<ObjectGuid, 2> Raid;
    std::array<u64, 2> GuildId{};
    std::array<u32, 2> Wanted{};
    bool Drafted = false;                   // the reserve was asked for more bots
    u32 Serial = 0;
    WarClock Clock;

    // A war over all four towers
    bool Rolling = false;
    std::array<std::array<float, 3>, TowerCount> Field{};
    std::array<Army, 2> Armies;
    std::array<u32, 2> LastTarget{};
    std::array<std::unordered_map<u64, u32>, 2> Guards;     // bot, its tower
};

Director::Director() = default;
Director::~Director() = default;

Director& Director::Get()
{
    static Director director;
    return director;
}

void Director::LoadConfig()
{
    std::lock_guard<std::recursive_mutex> lock(_mutex);
    auto number = [](char const* key, int32 standard, int32 low, int32 high)
    {
        return u32(std::clamp(sConfigMgr->GetIntDefault(key, standard), low, high));
    };
    Settings c;
    c.Enable = sConfigMgr->GetBoolDefault("LivingFactions.Enable", false);

    std::string const profile = sConfigMgr->GetStringDefault("LivingFactions.Profile", "Medium");
    u32 const biggest = profile == "Small" ? 10 : profile == "Large" || profile == "Custom" ? 40 : 25;
    c.MaxGroupSize = std::min(number("LivingFactions.Groups.MaxSize", 40, 1, 40), biggest);
    c.Share.Party = number("LivingFactions.Groups.PartyPct", 25, 0, 100);
    c.Share.Raid10 = number("LivingFactions.Groups.Raid10Pct", 15, 0, 100);
    c.Share.Raid25 = number("LivingFactions.Groups.Raid25Pct", 8, 0, 100);
    c.Share.Raid40 = number("LivingFactions.Groups.Raid40Pct", 12, 0, 100);
    if (c.Share.Party + c.Share.Raid10 + c.Share.Raid25 + c.Share.Raid40 > 100)
    {
        TC_LOG_ERROR("scripts.livingfactions", "LivingFactions.Groups.*Pct add up to more than 100: the standard values are used.");
        c.Share = Shares{};
    }
    c.MinLevel = number("LivingFactions.Groups.MinLevel", 10, 1, 60);
    c.KeepYards = float(number("LivingFactions.Groups.PlayerYards", 2000, 0, 20000));
    c.FormYards = float(number("LivingFactions.Groups.GatherYards", 400, 50, 2000));
    c.LifeMs = number("LivingFactions.Groups.LifeMin", 45, 5, 600) * 60000;

    c.Pvp = sConfigMgr->GetBoolDefault("LivingFactions.Pvp.Enable", true);
    c.AttackPlayers = sConfigMgr->GetBoolDefault("LivingFactions.Pvp.AttackPlayers", true);
    c.Zones = ReadZones("LivingFactions.Pvp.Zones", DefaultZones);
    c.WarZones = ReadZones("LivingFactions.War.Zones", DefaultWarZones);
    c.SoloPct = number("LivingFactions.Pvp.SoloPct", 35, 0, 100);
    c.SoloAttackPct = number("LivingFactions.Pvp.SoloAttackPct", 40, 0, 100);
    c.GroupAttackPct = number("LivingFactions.Pvp.GroupAttackPct", 80, 0, 100);
    c.LevelsBelow = number("LivingFactions.Pvp.LevelsBelow", 5, 0, 60);
    c.LevelsAbove = number("LivingFactions.Pvp.LevelsAbove", 3, 0, 60);
    c.EscalateMs = number("LivingFactions.Pvp.EscalateSec", 20, 5, 600) * 1000;
    c.FightMaxPerSide = number("LivingFactions.Pvp.MaxPerSide", 10, 1, 20);
    c.RestMs = number("LivingFactions.Pvp.RestSec", 60, 5, 3600) * 1000;
    c.PlayerGraceMs = number("LivingFactions.Pvp.PlayerGraceSec", 120, 0, 3600) * 1000;
    c.Hunt = sConfigMgr->GetBoolDefault("LivingFactions.Hunt.Enable", true);
    c.HuntMs = number("LivingFactions.Hunt.IntervalMin", 10, 1, 1440) * 60000;

    c.War = sConfigMgr->GetBoolDefault("LivingFactions.War.Enable", true);
    c.WarNeedsPlayer = sConfigMgr->GetBoolDefault("LivingFactions.War.NeedsPlayer", true);
    c.WarMinLevel = number("LivingFactions.War.MinLevel", 58, 10, 60);
    c.WarMaxPerSide = number("LivingFactions.War.MaxPerSide", 40, 5, 40);
    c.WarIntervalMs = number("LivingFactions.War.IntervalMin", 120, 1, 1440) * 60000;
    c.PlaguelandsIntervalMs = number("LivingFactions.War.PlaguelandsIntervalMin", 8, 1, 1440) * 60000;
    c.Times.BattleMs = number("LivingFactions.War.DurationMin", 20, 2, 120) * 60000;
    c.WinnerHonor = number("LivingFactions.War.WinnerHonor", 100, 0, 10000);
    c.TowerBuff = sConfigMgr->GetBoolDefault("LivingFactions.War.TowerBuff", true);
    c.RollingTowers = sConfigMgr->GetBoolDefault("LivingFactions.Towers.Rolling", true);
    c.TowerBanners = sConfigMgr->GetBoolDefault("LivingFactions.Towers.Banners", true);
    c.Times.TowersMs = number("LivingFactions.Towers.DurationMin", 35, 5, 180) * 60000;
    c.GuardPct = number("LivingFactions.Towers.GuardPct", 10, 0, 25);
    c.Armies.MaxRouts = number("LivingFactions.Towers.MaxRouts", 3, 1, 20);
    c.Armies.RallyMs = number("LivingFactions.Towers.RallySec", 150, 10, 1200) * 1000;
    c.StrictLimit = sConfigMgr->GetBoolDefault("LivingFactions.Guard.StrictLimit", true);
    War::Board::Get().SetStrict(c.Enable && c.StrictLimit);

    c.Taunts = sConfigMgr->GetBoolDefault("LivingFactions.Taunts.Enable", true);
    c.TauntBotMs = number("LivingFactions.Taunts.BotCooldownSec", 30, 1, 3600) * 1000;
    c.TauntTargetMs = number("LivingFactions.Taunts.TargetCooldownSec", 15, 1, 3600) * 1000;
    c.TauntsPerSecond = number("LivingFactions.Taunts.PerSecond", 6, 1, 50);
    c.TeasePct = number("LivingFactions.Taunts.TeasePct", 15, 0, 100);

    c.GrudgeS = number("LivingFactions.Grudge.Minutes", 60, 0, 1440) * 60;
    c.BountyKills = number("LivingFactions.Bounty.Kills", 10, 0, 1000);
    c.BountyNewsMs = number("LivingFactions.Bounty.NewsSec", 120, 0, 86400) * 1000;
    c.BountyRepeatS = number("LivingFactions.Bounty.SameVictimMin", 10, 0, 1440) * 60;
    c.BountyCopper = number("LivingFactions.Bounty.CopperPerLevel", 100, 0, 100000);

    c.Reports = sConfigMgr->GetBoolDefault("LivingFactions.Reports.Chat", true);
    c.Webhook = sConfigMgr->GetStringDefault("LivingFactions.Reports.DiscordWebhook", "");

    int32 const memory = sConfigMgr->GetIntDefault("LivingFactions.Guard.MaxMemoryMb", -1);
    c.MemoryLimitMb = memory < 0 ? MachineMemoryMb() * 0.6 : double(memory);
    c.TickLimitMs = double(number("LivingFactions.Guard.MaxTickMs", 150, 0, 10000));
    c.GuardHoldMs = number("LivingFactions.Guard.HoldSec", 60, 5, 3600) * 1000;

    std::unordered_set<u32> mixed = c.Zones;
    mixed.insert(c.WarZones.begin(), c.WarZones.end());
    War::Board::Get().SetMix(c.Enable && c.Pvp ? number("LivingFactions.Pvp.FriendlyPct", 50, 20, 100) : 100, std::move(mixed));

    if (_cfg.Enable && !c.Enable)
        StopAll();
    if (c.Enable != _cfg.Enable)
        TC_LOG_INFO("scripts.livingfactions", "Living Factions is {} (profile {}, groups up to {}, memory limit {:.0f} MB, tick limit {:.0f} ms).",
            c.Enable ? "on" : "off", profile, c.MaxGroupSize, c.MemoryLimitMb, c.TickLimitMs);
    _cfg = std::move(c);
}

void Director::Post(std::function<void()> job)
{
    std::lock_guard<std::mutex> lock(_inboxMutex);
    _jobs.push_back(std::move(job));
}

// Runs on a map thread.
void Director::OnKill(Player* killer, Player* killed)
{
    if (!killer || !killed || killer == killed || killer->InBattleground() || killer->GetTeamId() == killed->GetTeamId())
        return;
    Kill const kill{ killer->GetGUID().GetCounter(), killed->GetGUID().GetCounter(), killer->GetGuildId(), killed->GetGuildId(),
        !killer->GetSession()->IsBot(), !killed->GetSession()->IsBot() };
    std::lock_guard<std::mutex> lock(_inboxMutex);
    if (_kills.size() < 1000)
        _kills.push_back(kill);
}

void Director::Update(u32 diff)
{
    // The mean over about a minute: one slow second while bots log in is no overload, nor is the loading of the maps after a start.
    ++_windowTicks;
    if ((_windowMs += diff) >= 10000)
    {
        double const mean = double(_windowMs) / _windowTicks;
        if (GameTime::GetUptime() > 180)
            _tickAverage += (mean - _tickAverage) * (_tickAverage > 0 ? 0.2 : 1.0);
        _windowMs = _windowTicks = 0;
    }
    _timer += diff;
    if (_timer < 1000)
        return;
    float const seconds = float(std::min(_timer, 5000u)) / 1000.f;
    u32 const passed = _timer;
    _timer = 0;

    std::vector<std::function<void()>> jobs;
    {
        std::lock_guard<std::mutex> lock(_inboxMutex);
        jobs.swap(_jobs);
        if (!_cfg.Enable)
            _kills.clear();
    }

    std::lock_guard<std::recursive_mutex> lock(_mutex);
    _queries.ProcessReadyCallbacks();
    if (!_cfg.Enable || !Services::Initialized())
        return;

    auto const begin = std::chrono::steady_clock::now();
    _now = getMSTime();
    if (!_lastWar)
        _lastWar = _now;    // no war in the first minutes after a start
    Collect();
    Guard(passed);
    for (auto const& job : jobs)
        job();
    HandleKills();
    StepSquads();
    FormSquad();
    if (_cfg.Pvp)
    {
        StepHunts();
        FindFights();
        StepFights();
    }
    if (_cfg.War)
        PlanWar();
    StepWar();
    StepTowers(seconds);
    if (_cfg.Taunts)
        ChatterRound();
    double const own = std::chrono::duration<double, std::milli>(std::chrono::steady_clock::now() - begin).count();
    _ownAverage += (own - _ownAverage) * 0.05;
    _ownMax = std::max(_ownMax * 0.99, own);
}

Director::Actor* Director::Find(u64 id)
{
    auto it = _index.find(id);
    return it == _index.end() ? nullptr : &_actors[it->second];
}

void Director::Collect()
{
    _actors.clear();
    _index.clear();
    std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
    for (auto const& [guid, player] : ObjectAccessor::GetPlayers())
    {
        if (!player || !player->IsInWorld() || player->IsBeingTeleported() || !player->GetMap() || player->GetMap()->Instanceable())
            continue;
        Actor a;
        a.Who = player;
        a.Id = guid.GetCounter();
        bool const bot = player->GetSession()->IsBot();
        a.Real = !bot && !player->IsGameMaster();
        a.Anchor = !bot || ::Playerbot::V2::Fleet::IsSoakAnchor(player->GetName());
        a.SideIndex = player->GetTeamId() == TEAM_HORDE ? 1 : 0;
        a.MapId = player->GetMapId();
        a.Zone = player->GetZoneId();
        a.Level = player->GetLevel();
        a.X = player->GetPositionX(); a.Y = player->GetPositionY(); a.Z = player->GetPositionZ();
        a.Alive = player->IsAlive();
        _actors.push_back(a);
    }
    lock.unlock();
    for (std::size_t i = 0; i < _actors.size(); ++i)
        _index[_actors[i].Id] = i;

    for (Actor& a : _actors)
        if (a.Who->GetSession()->IsBot() && !a.Anchor)
        {
            // A bot at work on a wolf is free too: most of them fight something most of the time.
            ::Playerbot::Pool::FreeFacts facts = ::Playerbot::Pool::FreeFactsOf(a.Who, a.Id);
            a.Busy = facts.in_combat;
            facts.in_combat = false;
            a.Free = ::Playerbot::Pool::CheckDraftableForWorldBoss(facts) == ::Playerbot::Pool::Verdict::Free
                && !::Playerbot::V2::World::IsVanillaCapitalZone(a.Zone) && !a.Who->IsInFlight() && !a.Who->InBattlegroundQueue()
                && a.Level >= _cfg.MinLevel && !War::Board::Get().Owns(a.Id);
        }

    for (auto const& squad : _squads)
        for (u64 bot : squad->Bots)
            if (Actor* a = Find(bot))
                a->Group = squad.get();
    for (auto const& fight : _fights)
        for (auto const& side : fight->Bots)
            for (u64 bot : side)
                if (Actor* a = Find(bot))
                    a->In = fight.get();
    if (_war)
        for (auto const& side : _war->Bots)
            for (u64 bot : side)
                if (Actor* a = Find(bot))
                    a->InWar = true;
}

void Director::Guard(u32 /*diff*/)
{
    _memoryMb = ProcessMemoryMb();
    Load const before = _guard.Level();
    Load const now = _guard.Update(LoadGuard::Rate(_memoryMb, _cfg.MemoryLimitMb, _tickAverage, _cfg.TickLimitMs), _now, _cfg.GuardHoldMs);
    if (now != before)
        TC_LOG_INFO("scripts.livingfactions", "Load guard: {} -> {} (memory {:.0f} of {:.0f} MB, world tick {:.0f} of {:.0f} ms).",
            LoadNames[std::size_t(before)], LoadNames[std::size_t(now)], _memoryMb, _cfg.MemoryLimitMb, _tickAverage, _cfg.TickLimitMs);

    // More bots than the limit allows: it was lowered while they were online. The spawner does not send them away, the guard does.
    ::Playerbot::V2::Fleet::WorldLoadFacts const load = Services::Population().WorldLoad();
    u32 const held = War::Board::Get().SlotHold();
    u32 const awake = load.awake > held ? load.awake - held : 0;
    _full = load.cap && load.awake + 5 >= load.cap;
    _over = load.cap && awake > load.cap ? awake - load.cap : 0;

    if (now >= Load::Orange || _over)
        for (auto const& squad : _squads)
            if (squad->Size > 5 || now == Load::Red || _over > 20)
                squad->Until = _now;            // broken up by StepSquads once out of combat
    if (now != Load::Red && !_over)
        return;

    // A few free bots a second go, the ones farthest from every player first. Never one a player can see.
    std::size_t const leaving = std::max<std::size_t>(now == Load::Red ? 2 : 0, std::min(_over, 5u));
    std::vector<std::pair<float, u64>> far;
    for (Actor const& a : _actors)
    {
        if (!a.Free || a.Busy || SeenByPlayer(a.MapId, a.X, a.Y, HiddenYards))
            continue;
        float nearest = 1e9f;
        for (Actor const& p : _actors)
            if (p.Anchor && p.MapId == a.MapId)
                nearest = std::min(nearest, Dist(a.X, a.Y, p.X, p.Y));
        far.emplace_back(-nearest, a.Id);
    }
    std::ranges::sort(far);
    for (std::size_t i = 0; i < far.size() && i < leaving; ++i)
        Services::SessionMgr().LogoutBot(ObjectGuid::Create<HighGuid::Player>(far[i].second));
}

bool Director::InPlay(Actor const& a) const
{
    return SeenByPlayer(a.MapId, a.X, a.Y, _cfg.KeepYards);
}

bool Director::SeenByPlayer(u32 map, float x, float y, float yards) const
{
    return std::ranges::any_of(_actors, [&](Actor const& a) { return a.Anchor && a.MapId == map && Dist(a.X, a.Y, x, y) < yards; });
}

void Director::SetFlag(Player* bot) const
{
    if (!bot->GetSession()->IsBot() || (bot->IsPvP() && bot->HasPlayerFlag(PLAYER_FLAGS_IN_PVP)))
        return;
    bot->SetPlayerFlag(PLAYER_FLAGS_IN_PVP);
    bot->RemovePlayerFlag(PLAYER_FLAGS_PVP_TIMER);
    bot->UpdatePvP(true, true);
}

void Director::Release(u64 bot)
{
    War::Board::Get().Clear(bot);
    Services::Population().ProtectFromKick(bot, 0);
}

// ---- kills: grudges, bounties, guilds --------------------------------------------------------------------------------------------

void Director::HandleKills()
{
    std::vector<Kill> kills;
    {
        std::lock_guard<std::mutex> lock(_inboxMutex);
        kills.swap(_kills);
    }
    u32 const nowS = _now / 1000;
    for (Kill const& k : kills)
    {
        Player* killer = Online(k.Killer);
        Player* victim = Online(k.Victim);
        bool const revenge = _cfg.GrudgeS && _grudges.EnemyOf(k.Killer) == k.Victim;
        if (_cfg.GrudgeS)
            _grudges.Killed(k.Killer, k.Victim, nowS);
        _guilds.Kill(k.KillerGuild, k.VictimGuild);
        if (k.VictimReal)
            _grace[k.Victim] = _now + _cfg.PlayerGraceMs;
        if (killer && victim && !k.KillerReal)
            Taunt(killer, victim, revenge ? Mood::Revenge : Mood::Kill);

        if (!_cfg.BountyKills)
            continue;
        BountyBoard::Result const bounty = _bounties.Killed(k.Killer, k.Victim, nowS, _cfg.BountyKills, _cfg.BountyRepeatS);
        // Bots hunting bots make the news now and then only. A player in it always does.
        bool const news = k.KillerReal || k.VictimReal || !_bountyNews || _now - _bountyNews >= _cfg.BountyNewsMs;
        if (news && killer && ((bounty.Claimed && victim) || bounty.Posted))
            _bountyNews = _now;
        if (bounty.Claimed && killer && victim && news)
        {
            u32 const reward = k.KillerReal ? std::min(bounty.Claimed, 50u) * victim->GetLevel() * _cfg.BountyCopper : 0;
            if (reward)
                killer->ModifyMoney(int64(reward));
            std::string const money = Trinity::StringFormat("{}g {}s", reward / 10000, reward / 100 % 100);
            Announce(Trinity::StringFormat("[Bounty] {} brought down {} ({} kills).{}", killer->GetName(), victim->GetName(), bounty.Claimed, reward ? " Reward: " + money : ""),
                Trinity::StringFormat("[Kopfgeld] {} hat {} zur Strecke gebracht ({} Siege).{}", killer->GetName(), victim->GetName(), bounty.Claimed, reward ? " Belohnung: " + money : ""), true);
        }
        if (bounty.Posted && killer && news)
            Announce(Trinity::StringFormat("[Bounty] {} of the {} has killed {} enemies. There is a price on that head!", killer->GetName(),
                    SideName(Side(killer->GetTeamId() == TEAM_HORDE), false), _cfg.BountyKills),
                Trinity::StringFormat("[Kopfgeld] {} ({}) hat {} Gegner getötet. Auf diesen Kopf ist ein Preis ausgesetzt!", killer->GetName(),
                    SideName(Side(killer->GetTeamId() == TEAM_HORDE), true), _cfg.BountyKills), true);
    }
    if (nowS % 60 == 0)
    {
        _grudges.Forget(nowS, std::max(1u, _cfg.GrudgeS));
        auto over = [this](auto const& entry) { return int32(entry.second - _now) <= 0; };
        std::erase_if(_rest, over);
        std::erase_if(_grace, over);
        std::erase_if(_hunted, over);
    }
}

// ---- roaming groups --------------------------------------------------------------------------------------------------------------

void Director::Dissolve(Squad& squad)
{
    for (u64 bot : squad.Bots)
        Release(bot);
    if (Group* group = sGroupMgr->GetGroupByGUID(squad.Party))
    {
        bool const onlyOurs = std::ranges::all_of(group->GetMemberSlots(),
            [&](Group::MemberSlot const& slot) { return std::ranges::find(squad.Bots, slot.guid.GetCounter()) != squad.Bots.end(); });
        if (onlyOurs)
            group->Disband();
    }
    squad.Bots.clear();
}

void Director::StepSquads()
{
    for (auto const& squad : _squads)
    {
        bool fighting = false, near = false;
        std::erase_if(squad->Bots, [&](u64 bot)
        {
            Player* p = Online(bot);
            Group* group = p ? p->GetGroup() : nullptr;
            if (group && group->GetGUID() == squad->Party)
            {
                fighting = fighting || p->IsInCombat();
                if (Actor* a = Find(bot))
                    near = near || a->In || InPlay(*a);
                return false;
            }
            Release(bot);
            return true;
        });
        squad->AloneSince = near ? 0 : squad->AloneSince ? squad->AloneSince : _now;
        bool const over = int32(squad->Until - _now) <= 0 || squad->Bots.size() * 2 < squad->Size
            || (_full && squad->AloneSince && _now - squad->AloneSince > 120000);
        if (over && (!fighting || squad->Bots.size() < 2))
            Dissolve(*squad);
    }
    // a squad that is gone may still be named by an actor of this second
    for (Actor& a : _actors)
        if (a.Group && a.Group->Bots.empty())
            a.Group = nullptr;
    std::erase_if(_squads, [](auto const& squad) { return squad->Bots.empty(); });
}

void Director::FormSquad()
{
    u32 world = 0, parties = 0, tens = 0;
    std::vector<Actor*> free, seeds;
    for (Actor& a : _actors)
    {
        if (a.Free || a.Group || a.InWar)
            ++world;
        if (!a.Free || a.In || _rest.contains(a.Id))
            continue;
        free.push_back(&a);
        if (InPlay(a))
            seeds.push_back(&a);
    }
    // Every other group starts near a player. With the bot limit reached all of them do.
    if (seeds.empty() || (!_full && urand(0, 1)))
        seeds = free;
    _plan = PlanGroups(world, _cfg.Share, _cfg.Size, _cfg.MaxGroupSize);
    for (auto const& squad : _squads)
        ++(squad->Size > 5 ? tens : parties);
    if (_guard.Level() >= Load::Orange || _over || int32(_nextForm - _now) > 0 || free.empty())
        return;
    _nextForm = _now + 2000;

    u32 const size = tens < _plan.Raid10 && (parties >= _plan.Party || urand(0, 2) == 0) ? _cfg.Size.Raid10 : parties < _plan.Party ? _cfg.Size.Party : 0;
    if (!size)
        return;

    Actor const& seed = *Trinity::Containers::SelectRandomContainerElement(seeds);
    u32 const levels = size > 5 ? 5 : 3;
    u64 const guild = seed.Who->GetGuildId();
    // The ones near walk to the leader. From farther off a bot joins only when nobody sees it go or come.
    bool const hidden = !SeenByPlayer(seed.MapId, seed.X, seed.Y, HiddenYards);
    std::vector<std::pair<float, Actor*>> near;
    for (Actor* a : free)
        if (a->SideIndex == seed.SideIndex && a->MapId == seed.MapId && u32(std::abs(int32(a->Level) - int32(seed.Level))) <= levels)
            if (float const d = Dist(a->X, a->Y, seed.X, seed.Y); d <= _cfg.FormYards
                || (hidden && !a->Busy && !SeenByPlayer(a->MapId, a->X, a->Y, HiddenYards)))
                near.emplace_back(guild && a->Who->GetGuildId() == guild ? d * 0.3f : d, a);      // guild mates first
    TC_LOG_DEBUG("scripts.livingfactions", "Group of {} around {} (level {}, zone {}{}): {} of {} free bots fit. Plan {}/{}, there are {}/{}.", size,
        seed.Who->GetName(), seed.Level, seed.Zone, hidden ? "" : ", seen", near.size(), free.size(), _plan.Party, _plan.Raid10, parties, tens);
    if (near.size() < size)
        return;
    std::ranges::sort(near, {}, &std::pair<float, Actor*>::first);

    std::vector<Actor*> members{ const_cast<Actor*>(&seed) };
    std::erase_if(near, [&](auto const& entry) { return entry.second == &seed; });
    auto take = [&](Role role, std::size_t count)
    {
        for (auto& [d, a] : near)
            if (count && a && RoleOf(a->Id) == role)
            {
                members.push_back(a);
                a = nullptr;
                --count;
            }
    };
    take(Role::Tank, RoleOf(seed.Id) == Role::Tank ? 0 : 1);
    take(Role::Healer, size / 5 - (RoleOf(seed.Id) == Role::Healer ? 1 : 0));
    take(Role::Damage, size - members.size());
    for (auto& [d, a] : near)
        if (a && members.size() < size)
            members.push_back(a);

    Group* group = new Group();
    if (!group->Create(members[0]->Who))
    {
        delete group;
        return;
    }
    sGroupMgr->AddGroup(group);
    if (size > 5)
        group->ConvertToRaid();

    auto squad = std::make_unique<Squad>();
    squad->Party = group->GetGUID();
    squad->SideIndex = seed.SideIndex;
    squad->Size = size;
    squad->Until = _now + _cfg.LifeMs * urand(70, 130) / 100;
    for (Actor* a : members)
    {
        if (a != members[0] && !group->AddMember(a->Who))
            continue;
        if (Dist(a->X, a->Y, seed.X, seed.Y) > _cfg.FormYards)
            ::Playerbot::BotMovement::SafeTeleport(a->Who, seed.MapId, seed.X + frand(-4.f, 4.f), seed.Y + frand(-4.f, 4.f), seed.Z + 0.5f, 0.f, 0);
        squad->Bots.push_back(a->Id);
        a->Group = squad.get();
        a->Free = false;
        War::Order order;
        order.map = a->MapId;
        War::Board::Get().Set(a->Id, order);
    }
    TC_LOG_DEBUG("scripts.livingfactions", "Group of {} ({}, level {}) formed: {}.", squad->Bots.size(), SideName(Side(squad->SideIndex), false),
        seed.Level, ZoneName(seed.Zone, false));
    _squads.push_back(std::move(squad));
}

// A group goes after a player with the PvP flag on, or after enemy bots in reach. The leader walks, the others follow it.
void Director::StepHunts()
{
    if (int32(_nextHunt - _now) <= 0)
    {
        _nextHunt = _now + 15000;
        for (Actor& target : _actors)
        {
            bool const contested = _cfg.Zones.contains(target.Zone) || _cfg.WarZones.contains(target.Zone);
            if (!target.Alive || !contested || _hunted.contains(target.Id) || target.In)
                continue;
            if (target.Real ? !_cfg.Hunt || !_cfg.AttackPlayers || !target.Who->IsPvP() || _grace.contains(target.Id) : !target.Group || target.InWar)
                continue;
            Actor* best = nullptr;
            float bestDist = target.Real ? 800.f : 400.f;
            for (Actor& a : _actors)
            {
                if (!a.Group || a.Group->Bots.front() != a.Id || a.Group->Prey || a.In || a.InWar || !a.Alive || a.SideIndex == target.SideIndex
                    || a.MapId != target.MapId || a.Who->IsInCombat() || _rest.contains(a.Id))
                    continue;
                if (target.Level + _cfg.LevelsBelow < a.Level || target.Level > a.Level + _cfg.LevelsAbove)
                    continue;
                float d = Dist(a.X, a.Y, target.X, target.Y);
                if (_grudges.EnemyOf(a.Id) == target.Id)
                    d *= 0.5f;
                if (d < bestDist)
                {
                    bestDist = d;
                    best = &a;
                }
            }
            if (!best)
                continue;
            best->Group->Prey = target.Id;
            best->Group->HuntUntil = _now + 180000;
            _hunted[target.Id] = _now + (target.Real ? _cfg.HuntMs : 300000);
            if (target.Real)
            {
                std::string const guild = GuildName(best->Who->GetGuildId());
                SendText(target.Who, Trinity::StringFormat("You are being hunted{}...", guild.empty() ? "" : " by <" + guild + ">"),
                    Trinity::StringFormat("Du wirst gejagt{}...", guild.empty() ? "" : " von <" + guild + ">"));
            }
        }
    }

    for (auto const& squad : _squads)
    {
        if (!squad->Prey)
            continue;
        Actor* leader = Find(squad->Bots.front());
        Actor* prey = Find(squad->Prey);
        War::Order order;
        if (!leader || !leader->Alive || !prey || !prey->Alive || prey->MapId != leader->MapId || int32(squad->HuntUntil - _now) <= 0
            || (prey->Real && !prey->Who->IsPvP()) || leader->In)
        {
            squad->Prey = 0;
            if (!leader || leader->In)
                continue;
            order.map = leader->MapId;
        }
        else
        {
            SetFlag(leader->Who);
            order.act = War::Act::Go;
            order.map = prey->MapId;
            order.x = prey->X; order.y = prey->Y; order.z = prey->Z;
            order.arrive = 30.f;
            order.pvp = true;
        }
        War::Board::Get().Set(leader->Id, order);
    }
}

// ---- fights ----------------------------------------------------------------------------------------------------------------------

bool Director::MayAttack(Actor const& bot, Actor const& enemy) const
{
    if (enemy.SideIndex == bot.SideIndex || enemy.MapId != bot.MapId || !enemy.Alive || enemy.Who->IsInFlight())
        return false;
    if (enemy.Real)
        return _cfg.AttackPlayers && enemy.Who->IsPvP() && !_grace.contains(enemy.Id) && enemy.Level + _cfg.LevelsBelow >= bot.Level;
    return enemy.Who->GetSession()->IsBot() && (enemy.In || enemy.InWar || enemy.Group || enemy.Free);
}

void Director::FindFights()
{
    auto zoneOk = [this](Actor const& a) { return _cfg.Zones.contains(a.Zone) || _cfg.WarZones.contains(a.Zone); };
    std::array<std::vector<Actor*>, 2> ready;
    for (Actor& a : _actors)
        if (a.Alive && !a.In && !a.InWar && zoneOk(a) && (a.Real || ((a.Free || a.Group) && !_rest.contains(a.Id))))
            ready[a.SideIndex].push_back(&a);

    u32 const window = _now / 600000;       // one roll per pair in ten minutes
    for (Actor* a : ready[0])
        for (Actor* h : ready[1])
        {
            if (a->In || a->MapId != h->MapId || Dist(a->X, a->Y, h->X, h->Y) > SightYards || std::fabs(a->Z - h->Z) > 20.f)
                continue;
            if (h->In || (a->Real && h->Real))
                continue;
            bool starts = false;
            for (auto const& [bot, enemy] : { std::pair(a, h), std::pair(h, a) })
            {
                if (bot->Real || (bot->Busy && !bot->Group) || !MayAttack(*bot, *enemy) || enemy->Level + _cfg.LevelsBelow < bot->Level || enemy->Level > bot->Level + _cfg.LevelsAbove)
                    continue;
                if (_grudges.EnemyOf(bot->Id) == enemy->Id || (_cfg.BountyKills && _bounties.StreakOf(enemy->Id) >= _cfg.BountyKills)
                    || (bot->Group && bot->Group->Prey == enemy->Id))
                {
                    starts = true;
                    break;
                }
                u64 const key = std::hash<u64>()(bot->Id * 1000003u + enemy->Id * 31u + window);
                if (bot->Group ? key % 100 < _cfg.GroupAttackPct
                    : std::hash<u64>()(bot->Id) % 100 < _cfg.SoloPct && key % 100 < _cfg.SoloAttackPct)
                    starts = true;
            }
            if (!starts)
                continue;

            auto fight = std::make_unique<Fight>();
            fight->MapId = a->MapId;
            fight->Zone = a->Zone;
            fight->X = (a->X + h->X) / 2; fight->Y = (a->Y + h->Y) / 2; fight->Z = (a->Z + h->Z) / 2;
            fight->Since = fight->Contact = _now;
            for (Actor* one : { a, h })
            {
                if (!one->Real)
                {
                    if (one->Group)
                        one->Group->Prey = 0;
                    std::vector<u64> const alone{ one->Id };
                    for (u64 id : one->Group ? one->Group->Bots : alone)
                        if (Actor* mate = Find(id); mate && mate->MapId == fight->MapId && Dist(mate->X, mate->Y, fight->X, fight->Y) < FightYards)
                        {
                            fight->Bots[mate->SideIndex].insert(id);
                            mate->In = fight.get();
                        }
                }
            }
            if (!a->Real) Taunt(a->Who, h->Who, Mood::Sight);
            if (!h->Real) Taunt(h->Who, a->Who, Mood::Sight);
            _fights.push_back(std::move(fight));
        }
}

// Everyone gets the nearest enemy, spread out a little; a healer stays with its side.
// Whoever finds no enemy goes to the rally point, when there is one.
void Director::AssignTargets(std::array<std::vector<Actor*>, 2>& sides, float const* rally)
{
    std::unordered_map<u64, u32> hunters;
    for (u32 s = 0; s < 2; ++s)
    {
        float cx = 0, cy = 0, cz = 0;
        for (Actor* a : sides[s]) { cx += a->X; cy += a->Y; cz += a->Z; }
        if (!sides[s].empty()) { float const n = float(sides[s].size()); cx /= n; cy /= n; cz /= n; }
        for (Actor* a : sides[s])
        {
            if (!a->Who->GetSession()->IsBot() || a->Anchor)
                continue;
            SetFlag(a->Who);
            War::Order order;
            order.act = War::Act::Fight;
            order.map = a->MapId;
            order.pvp = true;
            order.x = cx; order.y = cy; order.z = cz;

            bool const healer = RoleOf(a->Id) == Role::Healer && sides[s].size() > 1;
            if (!healer)
            {
                u64 const grudge = _grudges.EnemyOf(a->Id);
                std::vector<std::pair<float, Actor*>> choice;
                for (Actor* e : sides[1 - s])
                    if (MayAttack(*a, *e))
                        choice.emplace_back(Dist(a->X, a->Y, e->X, e->Y) + 6.f * float(hunters[e->Id]) - (e->Id == grudge ? 30.f : 0.f)
                            - (a->Who->GetVictim() == e->Who ? 15.f : 0.f), e);
                std::ranges::sort(choice, {}, &std::pair<float, Actor*>::first);
                for (std::size_t i = 0; i < choice.size() && i < 5; ++i)
                    if (Actor* e = choice[i].second; a->Who->IsValidAttackTarget(e->Who))
                    {
                        order.target = e->Who->GetGUID();
                        order.x = e->X; order.y = e->Y; order.z = e->Z;
                        ++hunters[e->Id];
                        break;
                    }
                if (rally && order.target.IsEmpty())
                {
                    order.act = War::Act::Go;
                    order.x = rally[0]; order.y = rally[1]; order.z = rally[2];
                    order.arrive = 15.f;
                }
            }
            War::Board::Get().Set(a->Id, order);
        }
    }
}

void Director::StepFights()
{
    for (auto const& fight : _fights)
    {
        std::array<std::vector<Actor*>, 2> sides;
        for (u32 s = 0; s < 2; ++s)
            std::erase_if(fight->Bots[s], [&](u64 bot)
            {
                Actor* a = Find(bot);
                if (a && a->Alive && !a->InWar && a->MapId == fight->MapId && Dist(a->X, a->Y, fight->X, fight->Y) < FightYards * 2)
                {
                    sides[s].push_back(a);
                    return false;
                }
                // fallen or gone: free again, its group keeps it
                if (a && a->Group && !a->InWar)
                {
                    War::Order order;
                    order.map = a->MapId;
                    War::Board::Get().Set(bot, order);
                }
                else if (!a || !a->InWar)
                    Release(bot);
                _rest[bot] = _now + _cfg.RestMs;
                if (a)
                    a->In = nullptr;
                return true;
            });
        for (Actor& a : _actors)        // players with the flag on fight along, on either side
            if (a.Real && a.Alive && a.MapId == fight->MapId && a.Who->IsPvP() && Dist(a.X, a.Y, fight->X, fight->Y) < FightYards)
                sides[a.SideIndex].push_back(&a);

        std::array<Force, 2> force;
        for (u32 s = 0; s < 2; ++s)
        {
            force[s].Alive = u32(sides[s].size());
            float level = 0, health = 0;
            for (Actor* a : sides[s]) { level += float(a->Level); health += a->Who->GetHealthPct(); }
            if (!sides[s].empty()) { force[s].Level = level / float(sides[s].size()); force[s].HealthPct = health / float(sides[s].size()); }
        }
        bool contact = false;
        for (Actor* a : sides[0])
            for (Actor* h : sides[1])
                contact = contact || Dist(a->X, a->Y, h->X, h->Y) < FightYards;
        if (contact)
            fight->Contact = _now;
        if (sides[0].empty() || sides[1].empty() || _now - fight->Contact > 15000 || _now - fight->Since > 600000)
        {
            EndFight(*fight, sides[0].empty() == sides[1].empty() ? Side::None : sides[0].empty() ? Side::Horde : Side::Alliance);
            continue;
        }

        // the centre moves with the fight
        float x = 0, y = 0, z = 0;
        for (auto const& side : sides)
            for (Actor* a : side) { x += a->X; y += a->Y; z += a->Z; }
        float const n = float(sides[0].size() + sides[1].size());
        fight->X = x / n; fight->Y = y / n; fight->Z = z / n;

        // escalation: a duel becomes a group fight, that one a raid, and in a war zone a war
        u32 const wanted = EscalationSize(_now - fight->Since, _cfg.EscalateMs, _cfg.FightMaxPerSide);
        for (u32 s = 0; s < 2 && _guard.Level() < Load::Orange; ++s)
        {
            Stance const stance = Judge(force[s], force[1 - s]);
            u32 have = u32(fight->Bots[s].size());
            if (stance != Stance::Retreat)
                for (Actor& a : _actors)
                {
                    if (have >= wanted)
                        break;
                    if (a.SideIndex != s || a.In || a.InWar || !a.Alive || !(a.Free || a.Group) || _rest.contains(a.Id) || a.MapId != fight->MapId
                        || Dist(a.X, a.Y, fight->X, fight->Y) > FightYards * 1.5f || float(a.Level) + float(_cfg.LevelsBelow) < force[1 - s].Level
                        || float(a.Level) > force[1 - s].Level + 10.f)
                        continue;
                    fight->Bots[s].insert(a.Id);
                    a.In = fight.get();
                    sides[s].push_back(&a);
                    ++have;
                }
        }
        if (_cfg.War && !_war && _guard.Level() == Load::Green && _cfg.WarZones.contains(fight->Zone) && _now - fight->Since > 3 * _cfg.EscalateMs
            && fight->Bots[0].size() >= 8 && fight->Bots[1].size() >= 8)
        {
            float const at[3] = { fight->X, fight->Y, fight->Z };
            for (u32 i = 0; i < Theatres.size(); ++i)
                if (Theatres[i].Zone == fight->Zone && Theatres[i].Map == fight->MapId)
                {
                    if (BeginWar(i, at).empty())
                        _lastWar = _now;
                    break;
                }
        }

        AssignTargets(sides, nullptr);
        for (u32 s = 0; s < 2; ++s)
        {
            if (int32(fight->FleeUntil[s] - _now) <= 0)
            {
                if (_now - fight->Since < 8000 || Judge(force[s], force[1 - s]) != Stance::Retreat)
                    continue;
                fight->FleeUntil[s] = _now + 20000;
                for (Actor* a : sides[s])
                    if (!a->Real)
                        Taunt(a->Who, sides[1 - s].front()->Who, Mood::Flee);
            }
            float ex = 0, ey = 0;
            for (Actor* e : sides[1 - s]) { ex += e->X; ey += e->Y; }
            ex /= float(sides[1 - s].size()); ey /= float(sides[1 - s].size());
            for (Actor* a : sides[s])
            {
                if (a->Real)
                    continue;
                float const angle = std::atan2(a->Y - ey, a->X - ex);
                War::Order order;
                order.act = War::Act::Flee;
                order.map = a->MapId;
                order.x = a->X + 40.f * std::cos(angle); order.y = a->Y + 40.f * std::sin(angle);
                if (!GroundAt(a->Who->GetMap(), order.x, order.y, order.z) || std::fabs(order.z - a->Z) > 25.f)
                    continue;       // no way out there: it fights on
                War::Board::Get().Set(a->Id, order);
            }
        }
    }
    for (Actor& a : _actors)
        if (a.In && a.In->Contact == 0)
            a.In = nullptr;
    std::erase_if(_fights, [](auto const& fight) { return fight->Contact == 0; });
}

void Director::EndFight(Fight& fight, Side winner)
{
    for (u32 s = 0; s < 2; ++s)
        for (u64 bot : fight.Bots[s])
        {
            Actor* a = Find(bot);
            _rest[bot] = _now + _cfg.RestMs;
            if (a && a->InWar)
                continue;
            if (a && a->Group)
            {
                War::Order order;
                order.map = a->MapId;
                War::Board::Get().Set(bot, order);
            }
            else
                Release(bot);
            if (a && a->Alive && winner == Side(s))
                Taunt(a->Who, nullptr, Mood::Victory);
        }
    TC_LOG_DEBUG("scripts.livingfactions", "Fight in {} ended after {} s: {}.", ZoneName(fight.Zone, false), (_now - fight.Since) / 1000, SideName(winner, false));
    fight.Contact = 0;      // removed by StepFights
}

// ---- wars ------------------------------------------------------------------------------------------------------------------------

void Director::PlanWar()
{
    if (_war || _guard.Level() != Load::Green)
        return;

    // A player in the Eastern Plaguelands: the towers are fought over again and again.
    if (_cfg.WarZones.contains(PlaguelandsZone) && (!_lastPlaguelands || _now - _lastPlaguelands >= _cfg.PlaguelandsIntervalMs))
        for (Actor const& a : _actors)
            if (a.Anchor && a.Zone == PlaguelandsZone && a.Level + 8 >= _cfg.WarMinLevel)
            {
                u32 nearest = 0;
                for (u32 i = 1; i < TowerCount; ++i)
                    if (Dist(a.X, a.Y, Theatres[i].X, Theatres[i].Y) < Dist(a.X, a.Y, Theatres[nearest].X, Theatres[nearest].Y))
                        nearest = i;
                _lastPlaguelands = _lastWar = _now;
                BeginWar(nearest, nullptr);
                return;
            }

    if (_now - _lastWar < _cfg.WarIntervalMs)
        return;
    if (_cfg.WarNeedsPlayer && std::ranges::none_of(_actors, [](Actor const& a) { return a.Anchor; }))
        return;
    std::vector<u32> open;
    for (u32 i = 0; i < Theatres.size(); ++i)
        if (_cfg.WarZones.contains(Theatres[i].Zone))
            open.push_back(i);
    _lastWar = _now;
    if (!open.empty())
        BeginWar(open[urand(0, u32(open.size()) - 1)], nullptr);
}

std::string Director::StartWarAt(std::string const& name)
{
    std::string why = "there is no such theatre";
    for (u32 i = 0; i < Theatres.size(); ++i)
        if (name.empty() ? i == urand(0, u32(Theatres.size()) - 1) || i + 1 == Theatres.size() : name == Theatres[i].Name)
        {
            why = BeginWar(i, nullptr);
            break;
        }
    if (!why.empty())
        TC_LOG_INFO("scripts.livingfactions", "No war: {}.", why);
    return why;
}

std::string Director::BeginWar(u32 index, float const* at)
{
    if (!_cfg.Enable || !_cfg.War)
        return "wars are off";
    if (_war)
        return "a war is running already";
    if (_guard.Level() >= Load::Orange || _over)
        return "the server is too busy";
    u32 size = WarSize(PlanGroups(Services::Population().WorldLoad().cap, _cfg.Share, _cfg.Size, _cfg.MaxGroupSize), _cfg.Size, _cfg.WarMaxPerSide);
    if (size < _cfg.Times.MinPerSide)
        return "the bot limit is too low for a war";
    if (size > 25)          // raids of 30 to 40 and of 20 to 25, no two wars alike
        size = std::min(urand(30, 40), _cfg.WarMaxPerSide);
    else if (size >= 20)
        size = std::min(urand(20, 25), _cfg.WarMaxPerSide);

    Theatre const& t = Theatres[index];
    Map* map = sMapMgr->FindMap(t.Map, 0);
    Actor const* onMap = nullptr;
    for (Actor const& a : _actors)
        if (a.MapId == t.Map)
            onMap = &a;
    if (!map || !onMap)
        return "nobody is on that continent";

    auto war = std::make_unique<Campaign>();
    war->TheatreIndex = index;
    war->Custom = at != nullptr;
    war->MapId = t.Map;
    war->Zone = t.Zone;
    war->X = at ? at[0] : t.X;
    war->Y = at ? at[1] : t.Y;
    map->LoadGrid(war->X, war->Y);
    if (at)
        war->Z = at[2];
    else if (!GroundAt(map, war->X, war->Y, war->Z))
        return Trinity::StringFormat("no ground at {}", t.Name);
    bool freeFirst = false;
    if (!at && index < TowerCount && _cfg.RollingTowers)
    {
        war->Rolling = true;
        for (u32 i = 0; i < TowerCount; ++i)
        {
            war->Field[i] = { Theatres[i].X, Theatres[i].Y, 0.f };
            map->LoadGrid(Theatres[i].X, Theatres[i].Y);
            if (!GroundAt(map, Theatres[i].X, Theatres[i].Y, war->Field[i][2]))
                return Trinity::StringFormat("no ground at {}", Theatres[i].Name);
        }
        for (u32 s = 0; s < 2; ++s)
        {
            war->Armies[s].Begin(index);
            war->LastTarget[s] = index;
        }
        // One side holds them all since the last war: the first tower is open again, or this one would be over at once.
        if (_towers[0].Owner() != Side::None && std::ranges::all_of(_towers, [&](Tower const& tower) { return tower.Owner() == _towers[0].Owner(); }))
            freeFirst = true;
    }

    // The camps: on opposite sides, on dry ground, with a way to the field, out of every player's sight.
    float const base = frand(0.f, 2.f * float(M_PI));
    for (u32 s = 0; s < 2; ++s)
    {
        bool found = false;
        for (float distance : { 170.f, 200.f, 140.f, 240.f, 110.f })
            for (int step = 0; step < 24 && !found; ++step)
            {
                // half circle of its own side only, so the camps never meet
                float const angle = base + float(s) * float(M_PI) + float(step % 2 ? step + 1 : -step) / 2.f * float(M_PI) / 26.f;
                float const x = war->X + distance * std::cos(angle), y = war->Y + distance * std::sin(angle);
                map->LoadGrid(x, y);
                float z = 0;
                if (!GroundAt(map, x, y, z) || std::fabs(z - war->Z) > 45.f || SeenByPlayer(t.Map, x, y, HiddenYards))
                    continue;
                if (s == 1 && Dist(x, y, war->Camp[0][0], war->Camp[0][1]) < 130.f)
                    continue;
                PathGenerator path(onMap->Who);
                if (!path.CalculatePath(x, y, z, war->X, war->Y, war->Z) || (path.GetPathType() & (PATHFIND_NOPATH | PATHFIND_INCOMPLETE))
                    || path.GetPathLength() > distance * 2.5f)
                    continue;
                war->Camp[s] = { x, y, z };
                found = true;
            }
        if (!found)
            return Trinity::StringFormat("no camp for the {} near {}", SideName(Side(s), false), t.Name);
    }

    war->Wanted = { size, size };
    war->Serial = ++_warSerial;
    war->Clock = WarClock(_now);

    // The guild with the most fighters leads its side.
    for (u32 s = 0; s < 2; ++s)
    {
        std::map<u64, u32> fighters;
        for (Actor const& a : _actors)
            if (a.SideIndex == s && a.Free && a.Level >= _cfg.WarMinLevel && a.Who->GetGuildId())
                ++fighters[a.Who->GetGuildId()];
        u32 most = 0;
        for (auto const& [guild, count] : fighters)
            if (count > most)
            {
                war->GuildId[s] = guild;
                most = count;
            }
    }
    if (freeFirst)
        _towers[index] = Tower();
    _reserve = {};
    _war = std::move(war);

    if (at)     // the fight that grew becomes the vanguard
        for (Actor& a : _actors)
            if (a.In && a.In->Zone == t.Zone && Dist(a.X, a.Y, at[0], at[1]) < FightYards * 2 && a.Level + 5 >= _cfg.WarMinLevel)
            {
                if (a.Group)
                {
                    Squad* squad = a.Group;
                    Dissolve(*squad);
                    for (Actor& other : _actors)
                        if (other.Group == squad)
                            other.Group = nullptr;
                }
                if (_war->Bots[a.SideIndex].size() < size)
                    TakeRecruit(a.Who, a.SideIndex);
            }

    Theatre const& place = Theatres[index];
    Announce(Trinity::StringFormat("[War] Alliance and Horde gather their raids: {}. Join with .war join", at ? ZoneName(t.Zone, false) : PlaceName(place, false)),
        Trinity::StringFormat("[Krieg] Allianz und Horde sammeln ihre Raids: {}. Mitkämpfen mit .war join", at ? ZoneName(t.Zone, true) : PlaceName(place, true)), true);
    TC_LOG_INFO("scripts.livingfactions", "War {} at {}: {} a side, camps {:.0f} {:.0f} and {:.0f} {:.0f}.", _war->Serial, t.Name, size,
        _war->Camp[0][0], _war->Camp[0][1], _war->Camp[1][0], _war->Camp[1][1]);
    return {};
}

void Director::TakeRecruit(Player* bot, u32 side)
{
    u64 const id = bot->GetGUID().GetCounter();
    if (std::ranges::find(_war->Bots[side], id) != _war->Bots[side].end() || bot->GetGroup())
        return;

    std::array<float, 3> const& camp = _war->Camp[side];
    bool const near = bot->GetMapId() == _war->MapId && Dist(bot->GetPositionX(), bot->GetPositionY(), _war->X, _war->Y) < 400.f;
    if (!near)
    {
        if (SeenByPlayer(bot->GetMapId(), bot->GetPositionX(), bot->GetPositionY(), HiddenYards) || SeenByPlayer(_war->MapId, camp[0], camp[1], 100.f))
            return;     // later, when nobody looks
        Map* map = sMapMgr->FindMap(_war->MapId, 0);
        float x = camp[0] + frand(-7.f, 7.f), y = camp[1] + frand(-7.f, 7.f), z = camp[2];
        if (!map || !GroundAt(map, x, y, z) || std::fabs(z - camp[2]) > 6.f)
        {
            x = camp[0]; y = camp[1]; z = camp[2];
        }
        if (!::Playerbot::BotMovement::SafeTeleport(bot, _war->MapId, x, y, z + 0.5f, 0.f, 0))
            return;
    }

    Group* group = _war->Raid[side].IsEmpty() ? nullptr : sGroupMgr->GetGroupByGUID(_war->Raid[side]);
    if (!group)
    {
        group = new Group();
        if (!group->Create(bot))
        {
            delete group;
            return;
        }
        sGroupMgr->AddGroup(group);
        group->ConvertToRaid();
        _war->Raid[side] = group->GetGUID();
    }
    else if (!group->AddMember(bot))
        return;

    _war->Bots[side].push_back(id);
    Services::Population().ProtectFromKick(id, 3600000);
    War::Order order;
    order.act = War::Act::Go;
    order.map = _war->MapId;
    order.x = camp[0]; order.y = camp[1]; order.z = camp[2];
    order.arrive = 12.f;
    order.pvp = true;
    War::Board::Get().Set(id, order);
    if (Actor* a = Find(id))
    {
        a->Free = false;
        a->InWar = true;
    }
}

void Director::AskReserve()
{
    _war->Drafted = true;
    u32 const serial = _war->Serial;
    _queries.AddCallback(CharacterDatabase.AsyncQuery(Trinity::StringFormat(
        "SELECT c.guid, c.race, IFNULL(g.guildid, 0) FROM playerbot_v2_character pv JOIN characters c ON c.guid = pv.character_guid_low "
        "LEFT JOIN guild_member g ON g.guid = c.guid WHERE c.online = 0 AND pv.distribution_level > 0 AND c.level BETWEEN {} AND 60 "
        "AND c.race BETWEEN 1 AND 8 ORDER BY RAND() LIMIT 400", _cfg.WarMinLevel).c_str())
        .WithCallback([this, serial](QueryResult result)
    {
        if (!result || !_war || _war->Serial != serial)
            return;
        do
        {
            Field* f = result->Fetch();
            u64 const id = f[0].GetUInt64();
            u32 const race = f[1].GetUInt8();
            if (Services::Owners().GetOwner(id).account_id != 0 || ::Playerbot::Pool::IsScenarioBot(id))
                continue;
            u32 const side = race == 2 || race == 5 || race == 6 || race == 8 ? 1 : 0;
            u64 const guild = f[2].GetUInt64();
            if (guild && !_war->GuildId[side])
                _war->GuildId[side] = guild;
            // taken from the back: the leading guild's members go there
            if (guild && guild == _war->GuildId[side])
                _reserve[side].push_back(id);
            else
                _reserve[side].insert(_reserve[side].begin(), id);
        } while (result->NextRow());
    }));
}

void Director::DraftRecruits()
{
    // bots that have logged in for the war
    std::array<u32, 2> coming{};
    std::erase_if(_recruits, [&](Recruit const& r)
    {
        Actor* a = Find(r.Bot);
        if (a && a->Alive && !a->InWar)
            TakeRecruit(a->Who, r.Side);
        if ((a && a->InWar) || int32(r.Until - _now) <= 0)
            return true;
        ++coming[r.Side];
        return false;
    });

    u32 missing = 0;
    for (u32 s = 0; s < 2; ++s)
    {
        std::vector<std::pair<u32, Actor*>> near;
        for (Actor& a : _actors)
            if (a.Free && !a.Busy && !a.In && a.SideIndex == s && a.Level >= _cfg.WarMinLevel)
                near.emplace_back(a.Who->GetGuildId() && a.Who->GetGuildId() == _war->GuildId[s] ? 0 : 1, &a);
        std::ranges::sort(near, {}, &std::pair<u32, Actor*>::first);
        for (std::size_t i = 0; i < near.size() && i < 4 && _war->Bots[s].size() + coming[s] < _war->Wanted[s]; ++i)
            TakeRecruit(near[i].second->Who, s);
        u32 const have = u32(_war->Bots[s].size()) + coming[s];
        missing += have < _war->Wanted[s] ? _war->Wanted[s] - have : 0;
    }

    auto& board = War::Board::Get();
    u32 const heldBefore = board.SlotHold();
    board.SetSlotHold(missing + coming[0] + coming[1]);     // the spawner leaves these places alone
    if (!missing)
        return;
    if (!_war->Drafted)
    {
        AskReserve();
        return;
    }

    ::Playerbot::V2::Fleet::WorldLoadFacts const load = Services::Population().WorldLoad();
    u32 online = (load.awake > heldBefore ? load.awake - heldBefore : 0) + coming[0] + coming[1];
    for (u32 n = 0; n < 6 && missing; ++n)
    {
        u32 const s = _war->Bots[0].size() + coming[0] <= _war->Bots[1].size() + coming[1] ? 0 : 1;
        u32 const side = _war->Bots[s].size() + coming[s] < _war->Wanted[s] && !_reserve[s].empty() ? s : 1 - s;
        if (_reserve[side].empty() || _war->Bots[side].size() + coming[side] >= _war->Wanted[side])
            return;
        if (online >= load.cap)
        {
            // full: a bot nobody sees and the war cannot use makes room, the new one comes when it is gone
            for (Actor& a : _actors)
                if (a.Free && !a.Busy && !a.In && a.Level < _cfg.WarMinLevel && !SeenByPlayer(a.MapId, a.X, a.Y, HiddenYards))
                {
                    Services::SessionMgr().LogoutBot(a.Who->GetGUID());
                    a.Free = false;
                    break;
                }
            continue;
        }
        u64 const id = _reserve[side].back();
        _reserve[side].pop_back();
        if (Online(id) || !Services::SessionMgr().LoginBot(ObjectGuid::Create<HighGuid::Player>(id)).ok)
            continue;
        Services::Population().ProtectFromKick(id, 180000);
        _recruits.push_back({ id, side, _now + 60000 });
        ++coming[side];
        ++online;
        --missing;
    }
}

void Director::StepWar()
{
    if (!_war)
    {
        // In the red every free place is held, or the spawner would fill what the guard just emptied.
        u32 const hold = _guard.Level() == Load::Red ? Services::Population().WorldLoad().cap : 0;
        if (War::Board::Get().SlotHold() != hold)
            War::Board::Get().SetSlotHold(hold);
        return;
    }

    Phase const phase = _war->Clock.Now();
    WarFacts facts;
    std::array<std::vector<Actor*>, 2> sides;
    for (u32 s = 0; s < 2; ++s)
    {
        std::erase_if(_war->Bots[s], [&](u64 bot)
        {
            Player* p = Online(bot);
            if (p && p->GetGroup() && p->GetGroup()->GetGUID() == _war->Raid[s])
                return false;
            Release(bot);
            _war->Fallen[s].erase(bot);
            _war->Guards[s].erase(bot);
            return true;
        });
        facts.Total[s] = u32(_war->Bots[s].size());
        for (u64 bot : _war->Bots[s])
        {
            Actor* a = Find(bot);
            if (a && a->Alive && _war->Rolling)
                _war->Fallen[s].erase(bot);         // back from the graveyard: it fights on
            if (!a || _war->Fallen[s].contains(bot))
                continue;
            if (!a->Alive)
            {
                if (phase >= Phase::March)      // out for the rest of the war; it runs back on its own
                {
                    _war->Fallen[s].insert(bot);
                    _war->Guards[s].erase(bot);
                    War::Order order;
                    order.map = a->MapId;
                    War::Board::Get().Set(bot, order);
                }
                continue;
            }
            ++facts.Alive[s];
            sides[s].push_back(a);
            float const gx = phase <= Phase::Gather ? _war->Camp[s][0] : _war->X, gy = phase <= Phase::Gather ? _war->Camp[s][1] : _war->Y;
            if (a->MapId == _war->MapId && Dist(a->X, a->Y, gx, gy) < 30.f)
                ++facts.Ready[s];
        }
    }
    std::unordered_set<u64> fighters(_war->Bots[0].begin(), _war->Bots[0].end());
    fighters.insert(_war->Bots[1].begin(), _war->Bots[1].end());
    War::Board::Get().SetFighters(std::move(fighters));
    for (Actor* a : sides[0])
        for (Actor* h : sides[1])
            facts.Contact = facts.Contact || (a->MapId == h->MapId && Dist(a->X, a->Y, h->X, h->Y) < SightYards);
    facts.Abort = _guard.Level() == Load::Red;
    if (_war->Rolling)
    {
        facts.Rolling = true;
        for (Tower const& tower : _towers)
            if (tower.Owner() != Side::None)
                ++facts.Held[u32(tower.Owner())];
        for (u32 s = 0; s < 2; ++s)
            facts.Beaten[s] = _war->Armies[s].Routs() >= _cfg.Armies.MaxRouts;
    }

    // every place taken: no need to wait for the rest of the recruiting time
    WarTimes times = _cfg.Times;
    if (phase == Phase::Recruit)
    {
        DraftRecruits();
        if (_war->Bots[0].size() >= _war->Wanted[0] && _war->Bots[1].size() >= _war->Wanted[1])
            times.RecruitMs = 0;
        facts.Total = { u32(_war->Bots[0].size()), u32(_war->Bots[1].size()) };
    }

    Phase const next = _war->Clock.Step(facts, times, _now);
    Theatre const& t = Theatres[_war->TheatreIndex];
    std::string const en = _war->Custom ? ZoneName(t.Zone, false) : PlaceName(t, false);
    std::string const de = _war->Custom ? ZoneName(t.Zone, true) : PlaceName(t, true);
    if (next != phase)
    {
        TC_LOG_INFO("scripts.livingfactions", "War {}: {} -> {} (alive {} : {} of {} : {}, load {}, memory {:.0f} MB, world tick {:.0f} ms).", _war->Serial,
            PhaseNames[std::size_t(phase)], PhaseNames[std::size_t(next)], facts.Alive[0], facts.Alive[1], facts.Total[0], facts.Total[1],
            LoadNames[std::size_t(_guard.Level())], _memoryMb, _tickAverage);
        if (next >= Phase::Gather)
        {
            War::Board::Get().SetSlotHold(0);
            _recruits.clear();
        }
        if (next == Phase::March)
        {
            std::array<std::string, 2> name;
            for (u32 s = 0; s < 2; ++s)
                name[s] = GuildName(_war->GuildId[s]);
            std::string const guilds = name[0].empty() || name[1].empty() ? "" : Trinity::StringFormat(" <{}> vs. <{}>.", name[0], name[1]);
            Announce(Trinity::StringFormat("[War] War breaks out: {}! {} Alliance against {} Horde.{}", en, facts.Alive[0], facts.Alive[1], guilds),
                Trinity::StringFormat("[Krieg] Krieg bricht aus: {}! {} Allianz gegen {} Horde.{}", de, facts.Alive[0], facts.Alive[1], guilds), true);
        }
        if (next == Phase::Battle)
            for (u32 s = 0; s < 2; ++s)
                for (std::size_t i = 0; i < sides[s].size() && i < 4 && !sides[1 - s].empty(); ++i)
                    Taunt(sides[s][i]->Who, sides[1 - s][i % sides[1 - s].size()]->Who, Mood::Sight);
        if (next == Phase::Aftermath)
        {
            Side const winner = _war->Clock.Winner;
            if (winner == Side::None)
                Announce(Trinity::StringFormat("[War] {}: the battle ends in a draw.", en), Trinity::StringFormat("[Krieg] {}: Die Schlacht endet unentschieden.", de), true);
            else
            {
                u32 const w = u32(winner);
                _guilds.War(_war->GuildId[w], _war->GuildId[1 - w]);
                Announce(Trinity::StringFormat("[War] The {} wins: {}. {} still stand.", SideName(winner, false), en, facts.Alive[w]),
                    Trinity::StringFormat("[Krieg] Sieg für die {}: {}. {} stehen noch.", SideName(winner, true), de, facts.Alive[w]), true);
                for (Actor* a : sides[w])
                    Taunt(a->Who, nullptr, Mood::Victory);
                if (_cfg.WinnerHonor)
                    for (Actor& a : _actors)
                        if (a.Real && a.SideIndex == w && a.MapId == _war->MapId && (_war->Rolling ? a.Zone == _war->Zone : Dist(a.X, a.Y, _war->X, _war->Y) < 200.f)
                            && a.Who->GetGroup() && a.Who->GetGroup()->GetGUID() == _war->Raid[w])
                            a.Who->RewardHonor(nullptr, 1, int32(_cfg.WinnerHonor));
            }
        }
        if (next == Phase::Done)
        {
            EndWar();
            return;
        }
    }

    if (_war->Rolling && next >= Phase::Battle)
    {
        StepArmies(sides, facts.Alive);
        return;
    }
    for (u32 s = 0; s < 2; ++s)
        for (Actor* a : sides[s])
        {
            bool const back = next <= Phase::Gather || (next == Phase::Aftermath && _war->Clock.Winner != Side(s) && _war->Clock.Winner != Side::None);
            War::Order order;
            order.act = War::Act::Go;
            order.map = _war->MapId;
            order.pvp = true;
            order.arrive = 14.f;
            order.x = back ? _war->Camp[s][0] : _war->X;
            order.y = back ? _war->Camp[s][1] : _war->Y;
            order.z = back ? _war->Camp[s][2] : _war->Z;
            War::Board::Get().Set(a->Id, order);
            if (next >= Phase::March)
                SetFlag(a->Who);
        }
    if (next == Phase::Battle)
    {
        for (Actor& a : _actors)
            if (a.Real && a.Alive && a.MapId == _war->MapId && a.Who->IsPvP() && Dist(a.X, a.Y, _war->X, _war->Y) < 150.f)
                sides[a.SideIndex].push_back(&a);
        float const rally[3] = { _war->X, _war->Y, _war->Z };
        AssignTargets(sides, rally);
    }
}

// The war over the towers: each army goes from tower to tower and leaves guards behind, a beaten one gathers at its camp and strikes
// back at another tower. Who has an enemy near fights, wherever that is.
void Director::StepArmies(std::array<std::vector<Actor*>, 2>& sides, std::array<u32, 2> const& alive)
{
    bool const battle = _war->Clock.Now() == Phase::Battle;
    std::array<Side, TowerCount> owners;
    for (u32 i = 0; i < TowerCount; ++i)
        owners[i] = _towers[i].Owner();

    for (u32 s = 0; s < 2 && battle; ++s)
    {
        auto& guards = _war->Guards[s];
        Army& army = _war->Armies[s];
        std::erase_if(guards, [&](auto const& guard) { return owners[guard.second] != Side(s); });      // lost: back to the army

        std::vector<Actor*> marching;
        float x = 0, y = 0;
        for (Actor* a : sides[s])
            if (!guards.contains(a->Id) && a->MapId == _war->MapId)
            {
                marching.push_back(a);
                x += a->X; y += a->Y;
            }
        if (marching.empty()) { x = _war->Camp[s][0]; y = _war->Camp[s][1]; }
        else { x /= float(marching.size()); y /= float(marching.size()); }
        std::array<float, TowerCount> distance;
        for (u32 i = 0; i < TowerCount; ++i)
            distance[i] = Dist(x, y, _war->Field[i][0], _war->Field[i][1]);

        if (_now / 20000 != (_now - 1000) / 20000)
        {
            u32 fighting = 0, there = 0;
            for (Actor* a : marching)
            {
                fighting += a->Who->IsInCombat();
                there += army.Target() < TowerCount && Dist(a->X, a->Y, _war->Field[army.Target()][0], _war->Field[army.Target()][1]) < 60.f;
            }
            TC_LOG_DEBUG("scripts.livingfactions", "Army {}: {} marching around {:.0f} {:.0f}, target {} at {:.0f} yd, {} there, {} in combat, {} guards.", SideName(Side(s), false),
                marching.size(), x, y, army.Target(), army.Target() < TowerCount ? distance[army.Target()] : 0.f, there, fighting, guards.size());
        }
        u32 const before = army.Target();
        ArmyEvent const event = army.Step(alive[s], _war->Clock.Muster[s], owners, distance, Side(s), _war->Armies[1 - s].Target(), _now, _cfg.Armies);
        if (before < TowerCount && owners[before] == Side(s) && event != ArmyEvent::Routed && !army.Rallying()
            && std::ranges::none_of(guards, [&](auto const& guard) { return guard.second == before; }))
        {
            std::ranges::sort(marching, {}, [&](Actor* a) { return Dist(a->X, a->Y, _war->Field[before][0], _war->Field[before][1]); });
            u32 const wanted = GuardsFor(u32(marching.size()), _cfg.GuardPct);
            for (u32 i = 0; i < wanted; ++i)
                guards[marching[i]->Id] = before;
        }
        if (army.Target() < TowerCount)
            _war->LastTarget[s] = army.Target();

        std::string const en = SideName(Side(s), false), de = SideName(Side(s), true);
        if (event == ArmyEvent::Marches && army.Target() < TowerCount)
            Announce(Trinity::StringFormat("[War] The {} marches on {}.", en, Theatres[army.Target()].En),
                Trinity::StringFormat("[Krieg] Vormarsch der {}: {}.", de, Theatres[army.Target()].De), false);
        else if (event == ArmyEvent::Routed && army.Routs() < _cfg.Armies.MaxRouts)
            Announce(Trinity::StringFormat("[War] The {} is beaten back and gathers for a counterattack.", en),
                Trinity::StringFormat("[Krieg] Zurückgeschlagen: Die {} sammelt sich zum Gegenangriff.", de), true);
    }

    for (u32 s = 0; s < 2; ++s)
        for (Actor* a : sides[s])
        {
            auto const guard = _war->Guards[s].find(a->Id);
            bool const camp = battle ? _war->Armies[s].Rallying() && guard == _war->Guards[s].end()
                : _war->Clock.Winner != Side(s) && _war->Clock.Winner != Side::None;
            std::array<float, 3> const& to = camp ? _war->Camp[s] : _war->Field[guard != _war->Guards[s].end() ? guard->second : _war->LastTarget[s]];
            War::Order order;
            order.act = War::Act::Go;
            order.map = _war->MapId;
            order.pvp = true;
            order.arrive = 14.f;
            order.x = to[0]; order.y = to[1]; order.z = to[2];
            War::Board::Get().Set(a->Id, order);
            SetFlag(a->Who);
        }
    if (!battle)
        return;

    // Everybody in contact, clash by clash: two towers may be fought over at once.
    std::array<std::vector<Actor*>, 2> all = sides;
    for (Actor& a : _actors)
        if (a.Real && a.Alive && a.MapId == _war->MapId && a.Zone == _war->Zone && a.Who->IsPvP())
            all[a.SideIndex].push_back(&a);
    std::vector<std::pair<Actor*, u32>> open;
    for (u32 s = 0; s < 2; ++s)
        for (Actor* a : all[s])
            open.emplace_back(a, s);
    while (!open.empty())
    {
        std::vector<std::pair<Actor*, u32>> clash{ open.back() };
        open.pop_back();
        for (std::size_t i = 0; i < clash.size(); ++i)
            std::erase_if(open, [&](std::pair<Actor*, u32> const& other)
            {
                // links between enemies only: a marching column does not stop because its tail is in a fight
                Actor const* a = clash[i].first;
                if (other.second == clash[i].second || a->MapId != other.first->MapId || Dist(a->X, a->Y, other.first->X, other.first->Y) > 60.f)
                    return false;
                clash.push_back(other);
                return true;
            });
        std::array<std::vector<Actor*>, 2> part;
        for (auto const& [a, s] : clash)
            part[s].push_back(a);
        if (!part[0].empty() && !part[1].empty())
            AssignTargets(part, nullptr);
    }
}

void Director::EndWar()
{
    for (u32 s = 0; s < 2; ++s)
    {
        for (u64 bot : _war->Bots[s])
        {
            Release(bot);
            _rest[bot] = _now + _cfg.RestMs;
        }
        if (Group* group = _war->Raid[s].IsEmpty() ? nullptr : sGroupMgr->GetGroupByGUID(_war->Raid[s]))
            group->Disband();
    }
    for (Recruit const& r : _recruits)
        Release(r.Bot);
    _recruits.clear();
    War::Board::Get().SetSlotHold(0);
    War::Board::Get().SetFighters({});
    for (Actor& a : _actors)
        a.InWar = false;
    _war.reset();
    _lastWar = _now;
    if (_lastPlaguelands)
        _lastPlaguelands = _now;
}

Director::JoinCheck Director::CheckJoin(Player const* player) const
{
    u32 const side = player->GetTeamId() == TEAM_HORDE ? 1 : 0;
    Group const* group = _war && !_war->Raid[side].IsEmpty() ? sGroupMgr->GetGroupByGUID(_war->Raid[side]) : nullptr;
    if (!group || _war->Clock.Now() >= Phase::Aftermath)
        return JoinCheck::NoWar;
    if (player->GetLevel() + 5 < _cfg.WarMinLevel)
        return JoinCheck::Level;
    if (player->GetGroup() || player->InBattleground())
        return JoinCheck::Group;
    return group->IsFull() ? JoinCheck::Full : JoinCheck::Ok;
}

void Director::Join(ObjectGuid guid)
{
    Player* player = ObjectAccessor::FindConnectedPlayer(guid);
    if (!player || !player->IsInWorld())
        return;
    JoinCheck check = CheckJoin(player);
    if (check == JoinCheck::Ok && !sGroupMgr->GetGroupByGUID(_war->Raid[player->GetTeamId() == TEAM_HORDE ? 1 : 0])->AddMember(player))
        check = JoinCheck::Full;
    switch (check)
    {
        case JoinCheck::NoWar:
            return SendText(player, "There is no war to join right now.", "Gerade gibt es keinen Krieg zum Mitkämpfen.");
        case JoinCheck::Level:
            return SendText(player, Trinity::StringFormat("You need level {}.", _cfg.WarMinLevel - 5), Trinity::StringFormat("Du brauchst Stufe {}.", _cfg.WarMinLevel - 5));
        case JoinCheck::Group:
            return SendText(player, "Leave your group first.", "Verlasse zuerst deine Gruppe.");
        case JoinCheck::Full:
            return SendText(player, "The raid is full.", "Der Schlachtzug ist voll.");
        case JoinCheck::Ok:
            break;
    }
    player->SetPlayerFlag(PLAYER_FLAGS_IN_PVP);
    player->RemovePlayerFlag(PLAYER_FLAGS_PVP_TIMER);
    player->UpdatePvP(true, true);
    Theatre const& t = Theatres[_war->TheatreIndex];
    SendText(player, Trinity::StringFormat("You fight along: {}. Your PvP flag is on.", PlaceName(t, false)),
        Trinity::StringFormat("Du kämpfst mit: {}. Dein PvP-Status ist aktiv.", PlaceName(t, true)));
}

void Director::Leave(ObjectGuid guid)
{
    Player* player = ObjectAccessor::FindConnectedPlayer(guid);
    Group* group = player ? player->GetGroup() : nullptr;
    if (!group || !_war || (group->GetGUID() != _war->Raid[0] && group->GetGUID() != _war->Raid[1]))
        return;
    group->RemoveMember(guid);
}

void Director::StopAll()
{
    if (_war)
        EndWar();
    for (auto const& fight : _fights)
        for (auto const& side : fight->Bots)
            for (u64 bot : side)
                Release(bot);
    _fights.clear();
    for (auto const& squad : _squads)
        Dissolve(*squad);
    _squads.clear();
    for (Actor& a : _actors)
    {
        a.In = nullptr;
        a.Group = nullptr;
        a.InWar = false;
    }
}

void Director::Shutdown()
{
    {
        std::lock_guard<std::recursive_mutex> lock(_mutex);
        if (Services::Initialized())
            StopAll();
        _cfg.Enable = false;
    }
    StopDiscord();
}

// ---- the towers of the Eastern Plaguelands -----------------------------------------------------------------------------------------

void Director::StepTowers(float seconds)
{
    if (!_cfg.War || !_cfg.WarZones.contains(PlaguelandsZone))
        return;
    std::array<std::array<u32, 2>, TowerCount> at{};
    for (Actor const& a : _actors)
        if (a.Zone == PlaguelandsZone && a.Alive && (a.InWar || a.In || a.Group || (a.Real && a.Who->IsPvP())))
            for (u32 i = 0; i < TowerCount; ++i)
                if (Dist(a.X, a.Y, Theatres[i].X, Theatres[i].Y) < 60.f)
                    ++at[i][a.SideIndex];

    std::array<u32, 2> held{};
    for (u32 i = 0; i < TowerCount; ++i)
    {
        if (_towers[i].Step(at[i][0], at[i][1], seconds) && _towers[i].Owner() != Side::None)
            Announce(Trinity::StringFormat("[War] The {} has taken {}.", SideName(_towers[i].Owner(), false), Theatres[i].En),
                Trinity::StringFormat("[Krieg] Eingenommen durch die {}: {}.", SideName(_towers[i].Owner(), true), Theatres[i].De), true);
        if (_towers[i].Owner() != Side::None)
            ++held[u32(_towers[i].Owner())];
    }

    if (_cfg.TowerBanners)
        ShowTowers();

    for (Actor const& a : _actors)
    {
        if (!a.Real || !a.Alive)
            continue;
        u32 const towers = _cfg.TowerBuff && a.Zone == PlaguelandsZone ? held[a.SideIndex] : 0;
        for (u32 i = 0; i < TowerCount; ++i)
        {
            u32 const spell = TowerBuffs[a.SideIndex][i];
            if (i + 1 != towers)
            {
                if (a.Who->HasAura(spell))
                    a.Who->RemoveAurasDueToSpell(spell);
            }
            else if (!a.Who->HasAura(spell) && sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE))
                a.Who->CastSpell(a.Who, spell, true);
        }
    }
}

// The banners carry the owner's colours and the capture bar of the client follows the tower. Only where a player can see it.
void Director::ShowTowers()
{
    for (u32 i = 0; i < TowerCount; ++i)
    {
        Player* near = nullptr;
        for (Actor const& a : _actors)
            if (a.Anchor && a.Zone == PlaguelandsZone && Dist(a.X, a.Y, Theatres[i].X, Theatres[i].Y) < 300.f)
                near = a.Who;
        if (!near)
            continue;
        Side const owner = _towers[i].Owner();
        u32 const art = owner == Side::Alliance ? ArtAlliance : owner == Side::Horde ? ArtHorde : ArtNeutral;
        std::vector<GameObject*> banners;
        near->GetGameObjectListWithEntryInGrid(banners, CaptureBanners[i], 400.f);
        for (GameObject* banner : banners)
        {
            u32 const value = u32(std::lround(50.f + _towers[i].Bar() / 2.f));
            u32 const state = banner->GetGOInfo()->controlZone.worldstate2;
            banner->HandleCustomTypeCommand(GameObjectType::SetControlZoneValue(value));
            for (Actor const& a : _actors)
                if (a.Anchor && a.MapId == banner->GetMapId() && Dist(a.X, a.Y, banner->GetPositionX(), banner->GetPositionY()) < 80.f)
                    a.Who->SendUpdateWorldState(state, value);
        }
        near->GetGameObjectListWithEntryInGrid(banners, TowerFlag, 400.f);
        for (GameObject* banner : banners)
            if (Dist(banner->GetPositionX(), banner->GetPositionY(), Theatres[i].X, Theatres[i].Y) < 120.f && banner->GetGoArtKit() != art)
            {
                banner->SetGoArtKit(art);
                TC_LOG_DEBUG("scripts.livingfactions", "Banner at {}: {}.", Theatres[i].En, SideName(owner, false));
            }
    }
}

// ---- taunts and reports --------------------------------------------------------------------------------------------------------------

void Director::Taunt(Player* bot, Player* target, Mood mood)
{
    if (!_cfg.Taunts || !bot || !bot->IsInWorld() || !bot->IsAlive() || !bot->GetSession()->IsBot() || bot->IsInFlight())
        return;
    u64 const id = bot->GetGUID().GetCounter();
    if (!SeenByPlayer(bot->GetMapId(), bot->GetPositionX(), bot->GetPositionY(), 60.f))
        return;     // nobody there to enjoy it
    if (!_limiter.Allow(id, target ? target->GetGUID().GetCounter() : 0, _now, _cfg.TauntBotMs, _cfg.TauntTargetMs, _cfg.TauntsPerSecond))
        return;
    u32 const text = PickTaunt(mood, bot->GetRace(), target ? target->GetRace() : 0, urand(0, 9999));
    EmotesTextEntry const* entry = sEmotesTextStore.LookupEntry(text);
    if (!entry)
        return;
    if (target && !bot->IsInCombat() && !bot->isMoving())
        bot->SetFacingToObject(target);
    if (entry->EmoteID && !bot->IsMounted())
        bot->HandleEmoteCommand(Emote(entry->EmoteID));
    WorldPackets::Chat::STextEmote packet;
    packet.SourceGUID = bot->GetGUID();
    packet.SourceAccountGUID = bot->GetSession()->GetAccountGUID();
    if (target)
        packet.TargetGUID = target->GetGUID();
    packet.EmoteID = int32(text);
    TC_LOG_DEBUG("scripts.livingfactions", "{} taunts {} (mood {}, emote {}).", bot->GetName(), target ? target->GetName() : "nobody", u32(mood), text);
    bot->SendMessageToSetInRange(packet.Write(), sWorld->getFloatConfig(CONFIG_LISTEN_RANGE_TEXTEMOTE), true);
}

// A few bots a second look for somebody near to mock: the enemy on sight, now and then one of their own.
void Director::ChatterRound()
{
    if (_actors.empty())
        return;
    for (u32 n = 0; n < 25; ++n)
    {
        Actor const& a = _actors[urand(0, u32(_actors.size()) - 1)];
        if (a.Real || a.Anchor || !a.Alive || !(a.Free || a.Group || a.InWar) || !SeenByPlayer(a.MapId, a.X, a.Y, 60.f))
            continue;
        Actor const* nearest = nullptr;
        float best = 25.f;
        for (Actor const& b : _actors)
        {
            if (b.Id == a.Id || !b.Alive || b.MapId != a.MapId || (b.Who->GetSession()->IsBot() ? false : !b.Real))
                continue;
            float d = Dist(a.X, a.Y, b.X, b.Y);
            if (b.SideIndex != a.SideIndex)
                d *= 0.5f;      // the enemy first
            if (d < best)
            {
                best = d;
                nearest = &b;
            }
        }
        if (!nearest)
            continue;
        if (nearest->SideIndex != a.SideIndex)
        {
            if (roll_chance(35))
                Taunt(a.Who, nearest->Who, Mood::Sight);
        }
        else if (!a.Who->IsInCombat() && urand(0, 99) < _cfg.TeasePct)
            Taunt(a.Who, nearest->Who, Mood::Tease);
    }
}

void Director::Announce(std::string const& en, std::string const& de, bool discord)
{
    TC_LOG_INFO("scripts.livingfactions", "{}", en);
    if (_cfg.Reports)
    {
        std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
        for (auto const& [guid, player] : ObjectAccessor::GetPlayers())
            if (player && player->IsInWorld() && !player->GetSession()->IsBot())
                SendText(player, en, de);
    }
    if (discord && !_cfg.Webhook.empty())
        PostToDiscord(_cfg.Webhook, en);
}

std::string Director::HubState(Player const* player) const
{
    std::lock_guard<std::recursive_mutex> lock(_mutex);
    if (!_cfg.Enable)
        return {};

    static constexpr std::array<char const*, 5> Checks = { "ok", "nowar", "level", "group", "full" };
    static constexpr std::array<char, 3> Sides = { 'a', 'h', 'n' };
    u32 small = 0, big = 0;
    for (auto const& squad : _squads)
        ++(squad->Size > 5 ? big : small);
    std::string areas, towers, bars;
    for (u32 i = 0; i < TowerCount; ++i)
    {
        char const* comma = i ? "," : "";
        areas += Trinity::StringFormat("{}{}", comma, TowerAreas[i]);
        towers += Trinity::StringFormat("{}{}", comma, Sides[std::size_t(_towers[i].Owner())]);
        bars += Trinity::StringFormat("{}{}", comma, int32(_towers[i].Bar()));
    }
    std::string out = Trinity::StringFormat("join={} need={} five={} ten={} fights={} areas={} towers={} bars={}", Checks[std::size_t(CheckJoin(player))],
        _cfg.WarMinLevel > 5 ? _cfg.WarMinLevel - 5 : 1, small, big, _fights.size(), areas, towers, bars);
    if (!_war)
        return out;

    Group const* group = player->GetGroup();
    out += Trinity::StringFormat(" war={} area={} alliance={} horde={} joined={}", PhaseNames[std::size_t(_war->Clock.Now())],
        _war->TheatreIndex < TowerCount ? TowerAreas[_war->TheatreIndex] : Theatres[_war->TheatreIndex].Zone,
        _war->Bots[0].size() - _war->Fallen[0].size(), _war->Bots[1].size() - _war->Fallen[1].size(),
        group && (group->GetGUID() == _war->Raid[0] || group->GetGUID() == _war->Raid[1]) ? 1 : 0);
    if (_war->Rolling && _war->Clock.Now() == Phase::Battle)
        for (u32 s = 0; s < 2; ++s)
        {
            Army const& army = _war->Armies[s];
            out += Trinity::StringFormat(" goal{}={}", Sides[s], army.Rallying() ? "gather" : army.Target() < TowerCount ? std::to_string(army.Target() + 1) : "all");
        }
    return out;
}

std::string Director::HubBounties() const
{
    std::lock_guard<std::recursive_mutex> lock(_mutex);
    std::string out;
    u32 n = 0;
    if (_cfg.Enable && _cfg.BountyKills)
        for (auto const& [who, kills] : _bounties.Wanted(_cfg.BountyKills))
            if (Player const* p = Online(who))
            {
                out += Trinity::StringFormat("{}{}:{}:{}", n ? "," : "", p->GetName(), kills, p->GetTeamId() == TEAM_HORDE ? 'h' : 'a');
                if (++n == 5)
                    break;
            }
    return out;
}

std::vector<std::string> Director::Status(bool german) const
{
    std::lock_guard<std::recursive_mutex> lock(_mutex);
    std::vector<std::string> out;
    if (!_cfg.Enable)
    {
        out.push_back(german ? "Living Factions ist ausgeschaltet." : "Living Factions is off.");
        return out;
    }
    if (_war)
    {
        Theatre const& t = Theatres[_war->TheatreIndex];
        out.push_back(Trinity::StringFormat("{}: {} ({}), {} : {}", german ? "Krieg" : "War", PlaceName(t, german), PhaseNames[std::size_t(_war->Clock.Now())],
            _war->Bots[0].size() - _war->Fallen[0].size(), _war->Bots[1].size() - _war->Fallen[1].size()));
        if (_war->Rolling && _war->Clock.Now() == Phase::Battle)
            for (u32 s = 0; s < 2; ++s)
            {
                Army const& army = _war->Armies[s];
                std::string const goal = army.Rallying() ? (german ? "sammelt sich" : "gathers") : army.Target() < TowerCount
                    ? std::string(german ? Theatres[army.Target()].De : Theatres[army.Target()].En) : std::string(german ? "hält alle Türme" : "holds every tower");
                out.push_back(fmt::format(fmt::runtime(german ? "{}: {}, {} Wachen, {}x zurückgeschlagen" : "{}: {}, {} guards, beaten back {}x"),
                    SideName(Side(s), german), goal, _war->Guards[s].size(), army.Routs()));
            }
    }
    else
        out.push_back(german ? "Gerade kein Krieg." : "No war right now.");
    u32 small = 0, big = 0;
    for (auto const& squad : _squads)
        ++(squad->Size > 5 ? big : small);
    out.push_back(fmt::format(fmt::runtime(german ? "Gruppen: {} zu fünft, {} zu zehnt. Gefechte: {}." : "Groups: {} of five, {} of ten. Fights: {}."), small, big, _fights.size()));
    std::string towers;
    for (u32 i = 0; i < TowerCount; ++i)
        towers += Trinity::StringFormat("{}{}: {}", i ? ", " : "", german ? Theatres[i].De : Theatres[i].En, SideName(_towers[i].Owner(), german));
    out.push_back(towers);
    if (_cfg.BountyKills)
    {
        u32 n = 0;
        for (auto const& [who, kills] : _bounties.Wanted(_cfg.BountyKills))
            if (Player* p = Online(who))
            {
                out.push_back(fmt::format(fmt::runtime(german ? "Kopfgeld: {} ({} Siege)" : "Bounty: {} ({} kills)"), p->GetName(), kills));
                if (++n == 5)
                    break;
            }
    }
    if (_war)
        for (u32 s = 0; s < 2; ++s)
            if (GuildRecord const* record = _guilds.Find(_war->GuildId[s]))
                out.push_back(fmt::format(fmt::runtime(german ? "<{}>: {} Siege, {} Niederlagen, Erzrivale: {}" : "<{}>: {} wins, {} losses, rival: {}"),
                    GuildName(_war->GuildId[s]), record->Wins, record->Losses, GuildName(_guilds.RivalOf(_war->GuildId[s]))));
    out.push_back(fmt::format(fmt::runtime(german ? "Last: {} ({:.0f} von {:.0f} MB, Tick {:.0f} ms)" : "Load: {} ({:.0f} of {:.0f} MB, tick {:.0f} ms)"),
        LoadNames[std::size_t(_guard.Level())], _memoryMb, _cfg.MemoryLimitMb, _tickAverage));
    out.push_back(fmt::format(fmt::runtime(german ? "Eigene Rechenzeit: {:.1f} ms je Sekunde, höchstens {:.1f} ms" : "Own time: {:.1f} ms a second, {:.1f} ms at most"), _ownAverage, _ownMax));
    return out;
}
}
