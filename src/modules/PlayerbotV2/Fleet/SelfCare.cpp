// SPDX-License-Identifier: GPL-2.0-or-later
// SelfCare - see SelfCare.h.

#include "SelfCare.h"

#include "../Api/ClassicSupplies.h"
#include "../Bot/BotIntent.h"
#include "../Bot/BotIntentEmitter.h"
#include "../Bot/BotRegistry.h"
#include "../Bot/RecipeDifficulty.h"
#include "../Bot/SelfCareRules.h"
#include "../Services.h"
#include "../Session/BotSessionMgr.h"
#include "../Session/GroupOrders.h"
#include "../Threading/IntentQueue.h"
#include "BotAccountMgr.h"
#include "BotPool.h"
#include "FishJobs.h"
#include "GuildOrders.h"
#include "OldSupplies.h"
#include "OwnerRegistry.h"

#include "CellImpl.h"
#include "Config.h"
#include "GameObject.h"
#include "GridNotifiersImpl.h"
#include "Group.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "SpellHistory.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "WorldSession.h"

#include <algorithm>
#include <map>
#include <unordered_map>

namespace Playerbot::V2::SelfCare {
namespace {

namespace CS = ::Playerbot::Classic;
namespace SR = ::Playerbot::V2::SelfCareRules;

constexpr uint32 kSkillFirstAid = 129;               // the core's SkillType does not name it
constexpr uint32 kEveryMs = 3500;                    // a bandage takes 3 s to make
constexpr uint32 kCampfire = 818, kCampfireGapMs = 5u * 60u * 1000u;
constexpr uint32 kRecentlyBandaged = 11196;
constexpr float kBandageReach = 15.0f, kHealerReach = 40.0f, kLeaderReach = 40.0f;

std::unordered_map<uint64, uint32> g_campfire_ms;

bool FirstAid() { return sConfigMgr->GetBoolDefault("Playerbot.SelfCare.FirstAid", false, true); }
bool Cooking() { return sConfigMgr->GetBoolDefault("Playerbot.SelfCare.Cooking", false, true); }

template <class T>
bool Push(Player const* bot, T body)
{
    BotId const id = bot->GetGUID().GetCounter();
    IntentQueue* q = Services::Registry().intents(id);
    IntentId* next = Services::Registry().next_intent_id(id);
    if (!q || !next)
        return false;
    BotIntentEmitter emit(q, id, /*source*/ 0, next);
    return emit.emit(WrapForIntentBody(std::move(body)));
}

struct Dish { uint32 spell = 0, item = 0, focus = 0; int32 rank = 0; };

// Nothing of what the recipe takes is meant for a quest, a guild order or another use.
bool HasParts(Player* bot, SpellInfo const* si)
{
    bool any = false;
    for (size_t i = 0; i < si->Reagent.size(); ++i)
        if (si->Reagent[i] > 0 && si->ReagentCount[i] > 0)
        {
            uint32 const item = uint32(si->Reagent[i]);
            if (!bot->HasItemCount(item, si->ReagentCount[i], false) || bot->HasQuestForItem(item) || GuildOrders::Holds(bot->GetGUID().GetCounter(), item))
                return false;
            any = true;
        }
    for (uint16 const category : si->TotemCategory)
        if (category && !bot->HasItemTotemCategory(category))
            return false;
    return any;
}

// The hardest recipe of the profession it knows and has everything for.
Dish BestRecipe(Player* bot, uint32 skill)
{
    Dish best;
    for (auto const& [spell, state] : bot->GetSpellMap())
    {
        if (state.state == PLAYERSPELL_REMOVED || state.disabled)
            continue;
        RecipeMeta const* meta = FindRecipeMeta(spell);
        if (!meta || meta->skill_line_id != skill || (best.spell && meta->min_skill_line_rank <= best.rank))
            continue;
        SpellInfo const* si = sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE);
        if (!si || bot->GetSpellHistory()->HasCooldown(spell) || !HasParts(bot, si))
            continue;
        for (SpellEffectInfo const& eff : si->GetEffects())
            if (eff.Effect == SPELL_EFFECT_CREATE_ITEM && eff.ItemType)
            {
                ItemPosCountVec dest;
                if (bot->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, eff.ItemType, 1) == EQUIP_ERR_OK)
                    best = { spell, eff.ItemType, si->RequiresSpellFocus, meta->min_skill_line_rank };
                break;
            }
    }
    return best;
}

uint32 Bandages(Player* bot, uint32* best = nullptr)
{
    CS::SupplyFamily const* fam = CS::FindSupplyFamily("Bandage");
    uint32 n = 0;
    if (fam)
        for (CS::SupplyRank const& r : fam->ranks)   // ascending: the last one found is the best
            if (uint32 const c = bot->GetItemCount(r.item, false))
                if (ItemTemplate const* t = sObjectMgr->GetItemTemplate(r.item); t && bot->CanUseItem(t) == EQUIP_ERR_OK)
                {
                    n += c;
                    if (best)
                        *best = r.item;
                }
    return n;
}

bool FireHere(Player* bot, uint32 focus)
{
    GameObject* fire = nullptr;
    Trinity::GameObjectFocusCheck check(bot, focus);
    Trinity::GameObjectSearcher<Trinity::GameObjectFocusCheck> searcher(bot, fire, check);
    Cell::VisitGridObjects(bot, searcher, 20.0f);
    return fire != nullptr;
}

bool HealerNear(Player* bot, Group const* g)
{
    for (GroupReference const& ref : g->GetMembers())
    {
        Player* p = ref.GetSource();
        if (!p || !p->IsAlive() || !p->IsInMap(bot) || !p->IsWithinDistInMap(bot, kHealerReach))
            continue;
        uint8 const c = p->GetClass();
        if ((c == CLASS_PRIEST || c == CLASS_PALADIN || c == CLASS_SHAMAN || c == CLASS_DRUID) && p->GetPowerPct(POWER_MANA) > 15.0f)
            return true;
    }
    return false;
}

// Bandages the member of the group that is worst off. A wounded bot itself has its own rule (idle:ooc_bandage).
bool BandageOther(Player* bot)
{
    Group const* g = bot->GetGroup();
    uint32 bandage = 0;
    if (!g || !Bandages(bot, &bandage) || HealerNear(bot, g))
        return false;
    Player* worst = nullptr;
    for (GroupReference const& ref : g->GetMembers())
    {
        Player* p = ref.GetSource();
        if (!p || p == bot || !p->IsAlive() || !p->IsInMap(bot) || p->IsInCombat() || p->isMoving() || !p->IsWithinDistInMap(bot, kBandageReach)
            || p->GetHealthPct() >= float(SR::kBandageBelow) || p->HasAura(kRecentlyBandaged) || !p->IsWithinLOSInMap(bot))
            continue;
        if (!worst || p->GetHealthPct() < worst->GetHealthPct())
            worst = p;
    }
    if (!worst || !Push(bot, UseItemByEntryIntent{ bandage, worst->GetGUID() }))
        return false;
    TC_LOG_INFO("playerbot.v2", "[selfcare] {} bandages {} ({:.0f}% health)", bot->GetName(), worst->GetName(), worst->GetHealthPct());
    return true;
}

bool Make(Player* bot, Dish const& d)
{
    if (!d.spell || !Push(bot, CastSpellIntent{ d.spell, ObjectGuid::Empty, true }))
        return false;
    TC_LOG_DEBUG("playerbot.v2", "[selfcare] {} makes item {} (spell {})", bot->GetName(), d.item, d.spell);
    return true;
}

} // namespace

std::vector<Player*> PlayersBots()
{
    std::vector<Player*> out;
    Services::Registry().for_each([&](BotId id, BotRegistryEntry const&)
    {
        Player* bot = ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(id));
        if (!bot || !bot->IsInWorld() || !bot->GetSession() || !Services::SessionMgr().IsHeadless(bot->GetGUID()))
            return;
        if (Services::Owners().GetOwner(id).account_id || !Services::Accounts().is_pool_account(bot->GetSession()->GetAccountId()))
            out.push_back(bot);
    });
    return out;
}

bool OwnCharacter(Player const* bot)
{
    return bot && bot->GetSession() && !Services::Accounts().is_pool_account(bot->GetSession()->GetAccountId());
}

bool Idle(Player* bot)
{
    uint64 const low = bot->GetGUID().GetCounter();
    if (!bot->IsAlive() || bot->IsInCombat() || bot->isMoving() || bot->IsMounted() || bot->IsInFlight() || bot->GetTradeData()
        || bot->IsNonMeleeSpellCast(false) || bot->IsBeingTeleported() || !bot->GetLootGUID().IsEmpty() || bot->IsInWater()
        || bot->InBattleground() || GuildOrders::HasOrder(low) || FishJobs::Has(low) || GroupOrders::Busy(low)
        || OldSupplies::Busy(low))
        return false;
    // with a player in the group only while that player stands there too, so the bot never stays behind
    if (Group const* g = bot->GetGroup())
        for (GroupReference const& ref : g->GetMembers())
            if (Player* p = ref.GetSource(); p && p != bot && p->IsInMap(bot))
            {
                if (p->IsInCombat() && p->IsWithinDistInMap(bot, 60.0f))
                    return false;
                if (!Services::SessionMgr().IsHeadless(p->GetGUID()) && (p->isMoving() || p->IsMounted() || !p->IsWithinDistInMap(bot, kLeaderReach)))
                    return false;
            }
    return true;
}

void Tick(uint32 now_ms)
{
    static uint32 last = 0;
    if (last && now_ms - last < kEveryMs)
        return;
    last = std::max(now_ms, 1u);
    if (!Services::Initialized())
        return;
    bool const aid = FirstAid(), cook = Cooking();
    if (!aid && !cook)
        return;
    std::map<uint64, bool> bandaged;   // group -> somebody is at it: one at a time, a second bandage on the same one is wasted
    for (Player* bot : PlayersBots())
    {
        bool const helps = aid && bot->HasSkill(kSkillFirstAid), cooks = cook && bot->HasSkill(SKILL_COOKING);
        if ((!helps && !cooks) || !Idle(bot))
            continue;
        if (helps)
        {
            if (Group const* g = bot->GetGroup(); g && !bandaged[g->GetGUID().GetCounter()] && BandageOther(bot))
            {
                bandaged[g->GetGUID().GetCounter()] = true;
                continue;
            }
            if (Bandages(bot) < SR::kBandageStock && Make(bot, BestRecipe(bot, kSkillFirstAid)))
                continue;
        }
        if (!cooks)
            continue;
        Dish const dish = BestRecipe(bot, SKILL_COOKING);
        if (!dish.spell)
            continue;
        if (!dish.focus || FireHere(bot, dish.focus))
        {
            Make(bot, dish);
            continue;
        }
        uint32& lit = g_campfire_ms[bot->GetGUID().GetCounter()];
        SpellInfo const* fire = sSpellMgr->GetSpellInfo(kCampfire, DIFFICULTY_NONE);
        if (!fire || !bot->HasSpell(kCampfire) || bot->GetSpellHistory()->HasCooldown(kCampfire) || (lit && now_ms - lit < kCampfireGapMs))
            continue;
        bool parts = true;
        for (size_t i = 0; i < fire->Reagent.size(); ++i)
            parts = parts && (fire->Reagent[i] <= 0 || bot->HasItemCount(uint32(fire->Reagent[i]), fire->ReagentCount[i], false));
        if (parts && Push(bot, CastSpellIntent{ kCampfire, ObjectGuid::Empty, true }))
        {
            lit = std::max(now_ms, 1u);
            TC_LOG_INFO("playerbot.v2", "[selfcare] {} lights a campfire to cook (spell {})", bot->GetName(), dish.spell);
        }
    }
}

} // namespace Playerbot::V2::SelfCare
