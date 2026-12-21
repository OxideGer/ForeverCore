// WorldBossResponder - the world-thread glue of the world-boss response (docs/playerbot/WORLD_BOSS_RESPONSE.md).
//
// Owns one WorldBoss::Tracker (Fleet/WorldBossResponse.h, the decisions) and carries its decisions into the game:
//   - detection: every 2 s the world-boss spawns of the open world (creature rows whose template has the boss flag, collected
//     once at the first tick) are looked up on their loaded maps; a living one that fights or has stood ready for the standby time
//     is published once per faction as CoordSignal::WorldBossSpotted on the BotCoordinationBus;
//   - group formation is BotGroupBuilder's (OnWorldBossSpotted). It reports the formed group back with OnGroupFormed; the members
//     are reserved here (Pool::CheckFree says Reserved, BotPopulationManager::IsAmbientBot says no, so no filler, spawner pass
//     or other event takes them);
//   - every second each running event is stepped: the members get their BotAI world-boss order (gather, then attack), and an
//     ended event clears the orders and disbands the bot raid groups it formed (never a group with a real player in it).
//
// Threading: Tick, OnGroupFormed, OnFormFailed, Start and Status run on the world thread (Module::OnWorldUpdate, the bus drain,
// the command handler). IsReserved and IsResponseTarget are read by bot workers and other fillers: they take the mutex.

#pragma once

#include "Define.h"
#include "WorldBossResponse.h"

#include <mutex>
#include <string>
#include <vector>

class Creature;
class Player;

namespace Playerbot::V2::Fleet {

class WorldBossResponder
{
public:
    static WorldBossResponder& Get();

    // Every world frame from Module::OnWorldUpdate (world thread, before the maps update). Rate-limits itself.
    void Tick(uint32 now_ms);

    // BotGroupBuilder reports the group it formed for (boss, faction). `members` are guid counters, the leader first.
    // Returns false when the event refuses it (too small, event over): the caller disbands the group.
    bool OnGroupFormed(uint64 boss, uint32 faction, uint64 leader, uint64 group_low, std::vector<uint64> const& members);
    void OnFormFailed(uint64 boss, uint32 faction);

    // Thread-safe reads.
    bool IsReserved(uint64 bot) const;
    bool IsResponseTarget(uint64 creature_low) const;
    WorldBoss::Settings SettingsNow() const;

    // GM: start an event for this creature (no standby, no cooldown). Returns "" on success, else the reason.
    std::string Start(Creature* c);
    // GM: end every running event (Manual). Returns how many ended.
    uint32 StopAll();
    // GM: the status lines.
    std::vector<std::string> Status() const;

    // Module shutdown: ends every event and clears the orders.
    void Shutdown();

private:
    WorldBossResponder() = default;

    struct Spawn { uint64 spawn_id = 0; uint32 map = 0; uint32 entry = 0; };

    void ReloadConfig(uint32 now_ms);
    void CollectSpawns();
    void Detect(uint32 now_ms);
    void StepEvents(uint32 now_ms);
    void Publish(WorldBoss::BossFacts const& b, uint32 factions);
    void ApplyOrders(WorldBoss::Event const& e, uint32 now_ms);
    void ApplyRelease(std::vector<WorldBoss::Release> const& rel, WorldBoss::EndReason why);
    static WorldBoss::BossFacts FactsOf(Creature const* c, uint64 guid_low, uint32 entry, uint32 map);
    static Creature* FindBoss(uint32 map, uint32 entry, uint64 guid_low);

    mutable std::mutex mu_;
    WorldBoss::Tracker tracker_;
    std::vector<Spawn> spawns_;
    bool   spawns_collected_ = false;
    bool   config_loaded_ = false;
    uint32 last_tick_ms_ = 0;
    uint32 last_detect_ms_ = 0;
    uint32 last_config_ms_ = 0;
    uint32 last_prune_ms_ = 0;
};

} // namespace Playerbot::V2::Fleet
