// A second target for a dot: bosses that share one health pool (RaidRules::sharedPool, the Council of Thorns). The raids that kill them
// keep dots on all of them, each tick counts in full wherever it lands.

#pragma once

#include "../ApRotation.h"
#include "Bot/BotIntentEmitter.h"
#include "Bot/BotSnapshotView.h"
#include "Bot/Raid/RaidEncounters.h"

#include <algorithm>
#include <mutex>
#include <unordered_map>
#include <vector>

namespace Playerbot::Combat::PoolDots {

// The snapshot lists the auras of the bot's victim only, so the bot remembers what it cast on the others.
struct Memory
{
    std::mutex mx;
    std::unordered_map<uint64, uint32> until;   // bot, target -> end of the dot
};
inline Memory& Mem()
{
    static Memory m;
    return m;
}
inline uint64 Key(ObjectGuid bot, ObjectGuid target, uint32 spell)
{
    return (uint64(uint32(bot.GetCounter())) << 32) ^ (uint64(spell) << 20) ^ uint64(uint32(target.GetCounter()));
}

// Another living pool member in range without the bot's dot; nullptr when the bot's victim is no pool member (the adds go first).
inline NearbyUnit const* Target(BotSnapshotView const& s, uint32 spell)
{
    if (!s.is_in_raid() || !s.in_combat() || !s.is_ready(spell) || !s.knows_spell(spell))
        return nullptr;
    NearbyUnit const* v = s.victim_info();
    if (!v || !Raid::SharesPool(s.map_id(), v->entry))
        return nullptr;
    std::vector<ObjectGuid> const& forbidden = s.raw().raid_order.forbidden_targets;
    uint32 const now = s.published_at_ms();
    std::lock_guard<std::mutex> lock(Mem().mx);
    for (NearbyUnit const& u : s.nearby_enemies())
    {
        if (u.guid == v->guid || u.hp <= 0 || !u.unit_in_combat || u.untargetable || !Raid::SharesPool(s.map_id(), u.entry))
            continue;
        if (!s.in_spell_range(spell, u) || std::find(forbidden.begin(), forbidden.end(), u.guid) != forbidden.end())
            continue;
        auto const it = Mem().until.find(Key(s.guid(), u.guid, spell));
        if (it == Mem().until.end() || int32(now - it->second) >= 0)
            return &u;
    }
    return nullptr;
}

inline void Cast(BotSnapshotView const& s, BotIntentEmitter& e, uint32 spell, uint32 lastsMs)
{
    NearbyUnit const* u = Target(s, spell);
    if (!u || !e.cast(spell, u->guid))
        return;
    std::lock_guard<std::mutex> lock(Mem().mx);
    if (Mem().until.size() > 4096)
        Mem().until.clear();
    Mem().until[Key(s.guid(), u->guid, spell)] = s.published_at_ms() + lastsMs;
}

} // namespace Playerbot::Combat::PoolDots
