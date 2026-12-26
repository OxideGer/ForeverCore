// SPDX-License-Identifier: GPL-2.0-or-later
// RidingShare - see RidingShare.h.

#include "RidingShare.h"

#include "../Api/PlayerbotAPI.h"
#include "../Bot/BotRegistry.h"
#include "../Services.h"
#include "../Session/BotSessionMgr.h"
#include "BotAccountMgr.h"
#include "BotPool.h"
#include "OwnerRegistry.h"

#include "Config.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "SharedDefines.h"
#include "WorldSession.h"

#include <algorithm>
#include <unordered_map>
#include <vector>

namespace Playerbot::V2::RidingShare {
namespace {

constexpr uint32 kEveryMs = 5000;

// The account whose bot this is: the owner of a companion, the account itself of a player's own character. 0 = a free world bot.
uint32 AccountOf(Player const* bot)
{
    uint32 const owner = Services::Owners().GetOwner(bot->GetGUID().GetCounter()).account_id;
    if (owner)
        return owner;
    uint32 const own = bot->GetSession() ? bot->GetSession()->GetAccountId() : 0;
    return own && !Services::Accounts().is_pool_account(own) ? own : 0;
}

} // namespace

bool Enabled()
{
    return Services::Initialized() && sConfigMgr->GetBoolDefault("Playerbot.Riding.ShareWithBots", false, true);
}

uint16 KeptSkill(Player const* bot)
{
    return bot && Enabled() && AccountOf(bot) ? std::min<uint16>(bot->GetSkillValue(SKILL_RIDING), 150) : 0;
}

void Tick(uint32 now_ms)
{
    static uint32 last = 0;
    if (last && now_ms - last < kEveryMs)
        return;
    last = std::max(now_ms, 1u);
    if (!Enabled())
        return;
    std::unordered_map<uint32, std::pair<uint16, Player*>> riders;   // account -> the player's skill
    std::vector<Player*> bots;
    for (auto const& [guid, p] : ObjectAccessor::GetPlayers())
    {
        if (!p || !p->IsInWorld() || !p->GetSession())
            continue;
        if (Services::SessionMgr().IsHeadless(guid))
        {
            if (Services::Registry().has(guid.GetCounter()))
                bots.push_back(p);
        }
        else if (uint16 const skill = p->GetSkillValue(SKILL_RIDING))
            riders[p->GetSession()->GetAccountId()] = { std::min<uint16>(skill, 150), p };
    }
    if (riders.empty())
        return;
    for (Player* bot : bots)
    {
        auto const it = riders.find(AccountOf(bot));
        if (it == riders.end() || bot->GetSkillValue(SKILL_RIDING) >= it->second.first || bot->IsInCombat())
            continue;
        uint32 const changed = ::Playerbot::API(bot).learn_riding_free(it->second.first);
        TC_LOG_INFO("playerbot.v2", "[riding] {} (level {}, race {}) learns riding {} with {}: {} change(s)", bot->GetName(), uint32(bot->GetLevel()),
                    uint32(bot->GetRace()), it->second.first, it->second.second->GetName(), changed);
    }
}

} // namespace Playerbot::V2::RidingShare
