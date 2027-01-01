#include "SelfPlayPull.h"

#include "RaidEncounters.h"
#include "SelfPlay.h"

#include "../BotAI.h"
#include "../BotCommandParser.h"
#include "../BotRegistry.h"
#include "../../Fleet/BotIdentityRegistry.h"
#include "../../Services.h"
#include "../../Util/ConfigReader.h"

#include "GameTime.h"
#include "Group.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "Unit.h"

#include <unordered_map>

namespace Playerbot::Raid::SelfPlay {

namespace {

constexpr uint32_t kGiveUpMs = 180000;   // the tank stops waiting and says so
constexpr uint32_t kRemindMs = 30000;    // it repeats what is still missing
constexpr float kHereYd = 60.0f;         // from the tank

struct HeldPull
{
    ObjectGuid sender, tank, target;
    uint32_t sinceMs = 0, saidMs = 0;
};
std::unordered_map<uint64_t, HeldPull> g_held;   // group low -> the pull its main tank holds

SelfPlayRule const* RuleFor(Unit const* target)
{
    if (!Services::Config().raid_self_play())
        return nullptr;
    if (RaidRules const* rules = RulesForMap(target->GetMapId()))
        for (SelfPlayRule const& rule : rules->selfPlay)
            if (rule.boss == target->GetEntry())
                return &rule;
    return nullptr;
}

// The bots only: a player decides for himself when to stand where, and may only be watching.
Readiness Look(Group* group, Player* tank)
{
    Readiness r;
    uint32_t mana = 0, healers = 0;
    for (Group::MemberSlot const& slot : group->GetMemberSlots())
    {
        if (!Services::Lifecycle().is_bot(slot.guid.GetCounter()))
            continue;
        Player* p = ObjectAccessor::FindConnectedPlayer(slot.guid);
        if (p && !p->IsAlive())
        {
            r.dead.push_back(slot.name);
            continue;
        }
        if (!p || !p->IsInWorld() || p->GetMap() != tank->GetMap() || p->GetDistance(tank) > kHereYd)
        {
            r.away.push_back(slot.name);
            continue;
        }
        if (BotCommandParser::BotRole(p) == Role::Healer && p->GetMaxPower(POWER_MANA) > 0)
        {
            mana += uint32_t(uint64_t(p->GetPower(POWER_MANA)) * 100 / uint64_t(p->GetMaxPower(POWER_MANA)));
            ++healers;
        }
    }
    if (healers)
        r.healerManaPct = int(mana / healers);
    return r;
}

} // namespace

bool HoldPull(Player* sender, Player* tank, Unit* target, std::string& say)
{
    Group* group = tank->GetGroup();
    if (!group || target->IsInCombat())
        return false;
    SelfPlayRule const* rule = RuleFor(target);
    if (!rule)
        return false;
    uint64_t const key = group->GetGUID().GetCounter();
    // The second pull on the same boss is the leader's "go anyway".
    if (auto it = g_held.find(key); it != g_held.end())
    {
        bool const again = it->second.target == target->GetGUID();
        g_held.erase(it);
        if (again)
            return false;
    }
    Readiness const r = Look(group, tank);
    if (Ready(*rule, r))
        return false;
    uint32_t const now = GameTime::GetGameTimeMS();
    g_held[key] = { sender->GetGUID(), tank->GetGUID(), target->GetGUID(), now, now };
    std::string const missing = MissingText(*rule, r);
    say = "Tank: I pull when everyone is ready - " + missing + ". Say pull again to go now.";
    TC_LOG_INFO("playerbot.v2.raid", "[raid_selfplay] group={} {} holds the pull on {}: {}", key, tank->GetName(), target->GetName(), missing);
    return true;
}

void TickPulls(uint32_t now_ms)
{
    for (auto it = g_held.begin(); it != g_held.end();)
    {
        HeldPull& held = it->second;
        Player* sender = ObjectAccessor::FindConnectedPlayer(held.sender);
        Player* tank = ObjectAccessor::FindConnectedPlayer(held.tank);
        Unit* target = tank && tank->IsInWorld() ? ObjectAccessor::GetUnit(*tank, held.target) : nullptr;
        Group* group = tank ? tank->GetGroup() : nullptr;
        BotAI* ai = tank ? Services::Registry().ai(tank->GetGUID().GetCounter()) : nullptr;
        SelfPlayRule const* rule = target ? RuleFor(target) : nullptr;
        // Over: the boss is gone or fights already, the tank left or died, or its owner gave it another order since.
        if (!sender || !group || group->GetGUID().GetCounter() != it->first || !ai || !rule || !tank->IsAlive() || !target->IsAlive() ||
            target->IsInCombat() || int32_t(ai->last_owner_command_ms() - held.sinceMs) > 0)
        {
            TC_LOG_INFO("playerbot.v2.raid", "[raid_selfplay] group={} the held pull is dropped", it->first);
            it = g_held.erase(it);
            continue;
        }
        Readiness const r = Look(group, tank);
        if (Ready(*rule, r))
        {
            TC_LOG_INFO("playerbot.v2.raid", "[raid_selfplay] group={} ready after {} s: {} pulls {}", it->first,
                        (now_ms - held.sinceMs) / 1000, tank->GetName(), target->GetName());
            it = g_held.erase(it);
            BotCommandParser::StartTankPull(sender, tank, target);
            continue;
        }
        if (now_ms - held.sinceMs >= kGiveUpMs)
        {
            BotCommandParser::WhisperTo(sender, tank, "Tank: still not ready (" + MissingText(*rule, r) + "). I stop waiting, say pull again.");
            TC_LOG_INFO("playerbot.v2.raid", "[raid_selfplay] group={} gave up waiting: {}", it->first, MissingText(*rule, r));
            it = g_held.erase(it);
            continue;
        }
        if (now_ms - held.saidMs >= kRemindMs)
        {
            held.saidMs = now_ms;
            BotCommandParser::WhisperTo(sender, tank, "Tank: waiting - " + MissingText(*rule, r) + ".");
        }
        ++it;
    }
}

} // namespace Playerbot::Raid::SelfPlay
