// SPDX-License-Identifier: GPL-2.0-or-later
// OldSupplies - see OldSupplies.h.

#include "OldSupplies.h"

#include "../Bot/AhLive.h"
#include "../Bot/BotAI.h"
#include "../Bot/BotIntent.h"
#include "../Bot/BotIntentEmitter.h"
#include "../Bot/BotRegistry.h"
#include "../Bot/RecipeDifficulty.h"
#include "../Bot/SelfCareRules.h"
#include "../Services.h"
#include "../Session/BotSessionMgr.h"
#include "../Threading/IntentQueue.h"
#include "BotAccountMgr.h"
#include "GuildOrders.h"
#include "SelfCare.h"

#include "AuctionHouseMgr.h"
#include "Config.h"
#include "Creature.h"
#include "Group.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "World.h"
#include "WorldSession.h"

#include <algorithm>
#include <list>
#include <map>
#include <set>
#include <unordered_map>

namespace Playerbot::V2::OldSupplies {
namespace {

namespace SR = ::Playerbot::V2::SelfCareRules;

constexpr uint32 kLookEveryMs = 5000;                // which bots have something to sell
constexpr uint32 kAgainMs = 10u * 60u * 1000u;       // one bot's visits
constexpr uint32 kNothingMs = 60000;                 // nothing to sell: it may brew or learn something meanwhile
constexpr uint32 kVisitMs = 90000;                   // walk and sale together
constexpr uint32 kSaleGapMs = 1500, kMoveRepeatMs = 2500;
constexpr float kSearch = 60.0f, kPlayerAway = 60.0f;
constexpr uint32 kMostSales = 8;                     // stacks a visit

struct Visit
{
    ObjectGuid npc;
    bool auction = false;
    uint32 started_ms = 0, moved_ms = 0, sold_ms = 0;
    ObjectGuid last;                 // the stack the last order was about
    uint32 last_count = 0, last_entry = 0;
    uint64 last_worth = 0;
    std::set<ObjectGuid> tried;
    uint32 sold = 0;
    uint64 worth = 0;
};

std::map<uint64, Visit> g_visits;
std::unordered_map<uint64, uint32> g_next_ms;        // bot -> when it looks again

int32 Mode() { return sConfigMgr->GetIntDefault("Playerbot.SelfCare.SellOldSupplies", 0, true); }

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

bool Supply(ItemTemplate const* t)
{
    if (!t || t->GetClass() != ITEM_CLASS_CONSUMABLE || t->HasFlag(ITEM_FLAG_CONJURED))
        return false;
    uint32 const sub = t->GetSubClass();
    return sub == ITEM_SUBCLASS_POTION || sub == ITEM_SUBCLASS_ELIXIR || sub == ITEM_SUBCLASS_FLASK || sub == ITEM_SUBCLASS_BANDAGE;
}

// What using the item does. Item templates never change at runtime: read once.
std::vector<SR::Effect> const& UseOf(ItemTemplate const* t)
{
    static std::unordered_map<uint32, std::vector<SR::Effect>> cache;
    auto [it, fresh] = cache.try_emplace(t->GetId());
    if (fresh)
        for (ItemEffectEntry const* eff : t->Effects)
        {
            if (!eff || eff->TriggerType != ITEM_SPELLTRIGGER_ON_USE || eff->SpellID <= 0)
                continue;
            if (SpellInfo const* si = sSpellMgr->GetSpellInfo(uint32(eff->SpellID), DIFFICULTY_NONE))
                for (SpellEffectInfo const& e : si->GetEffects())
                    if (e.IsEffect())
                        it->second.push_back({ uint32(e.Effect), uint32(e.ApplyAuraName), e.MiscValue, int32(e.CalcBaseValue(nullptr, nullptr, 0, -1)) });   // CalcValue rolls the dice each time
            break;   // the first on-use spell is the one the item casts
        }
    return it->second;
}

struct Made { ItemTemplate const* t; };

// The supplies it knows a recipe for and may use itself, and what its recipes that still teach it something take.
void Recipes(Player* bot, std::vector<Made>& makes, std::set<uint32>& parts)
{
    for (auto const& [spell, state] : bot->GetSpellMap())
    {
        if (state.state == PLAYERSPELL_REMOVED || state.disabled)
            continue;
        RecipeMeta const* meta = FindRecipeMeta(spell);
        SpellInfo const* si = meta ? sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE) : nullptr;
        if (!si)
            continue;
        if (ResolveRecipeColor(spell, bot->GetSkillValue(meta->skill_line_id)) != RecipeColor::Gray)
            for (size_t i = 0; i < si->Reagent.size(); ++i)
                if (si->Reagent[i] > 0 && si->ReagentCount[i] > 0)
                    parts.insert(uint32(si->Reagent[i]));
        for (SpellEffectInfo const& eff : si->GetEffects())
            if (eff.Effect == SPELL_EFFECT_CREATE_ITEM && eff.ItemType)
                if (ItemTemplate const* t = sObjectMgr->GetItemTemplate(eff.ItemType); Supply(t) && bot->CanUseItem(t) == EQUIP_ERR_OK)
                    makes.push_back({ t });
    }
}

struct Sale { Item* item = nullptr; uint32 count = 0; };

// The next stack to sell: the weakest first, and of each kind enough stays until the better ones are made. `kept` (log): why each of the
// others stays.
Sale Next(Player* bot, std::set<ObjectGuid> const& tried, bool auction, std::string* kept = nullptr)
{
    std::vector<Item*> bags;
    bot->ForEachItem(ItemSearchLocation::Inventory, [&](Item* it)
    {
        if (Supply(it->GetTemplate()) && !UseOf(it->GetTemplate()).empty())
            bags.push_back(it);
        return ItemSearchCallbackResult::Continue;
    });
    if (bags.empty())
        return {};
    std::vector<Made> makes;
    std::set<uint32> parts;
    Recipes(bot, makes, parts);
    if (makes.empty())
        return {};
    std::sort(bags.begin(), bags.end(), [](Item const* a, Item const* b)
    {
        return std::pair(a->GetTemplate()->GetBaseItemLevel(), a->GetEntry()) < std::pair(b->GetTemplate()->GetBaseItemLevel(), b->GetEntry());
    });
    uint64 const low = bot->GetGUID().GetCounter();
    for (Item* it : bags)
    {
        ItemTemplate const* t = it->GetTemplate();
        std::vector<SR::Effect> const& use = UseOf(t);
        char const* why = nullptr;
        if (tried.contains(it->GetGUID()) || it->IsInTrade())
            why = "tried";
        else if (parts.contains(t->GetId()))
            why = "material";
        else if (bot->HasQuestForItem(t->GetId()) || t->GetStartQuest())
            why = "quest";
        else if (GuildOrders::Holds(low, t->GetId()))
            why = "order";
        else if ((auction && !it->CanBeTraded()) || (!auction && !t->GetSellPrice()))
            why = "bound";
        else if (std::none_of(makes.begin(), makes.end(), [&](Made const& m) { return SR::Better(UseOf(m.t), use); }))
            why = "no better recipe";
        if (why)
        {
            if (kept)
                *kept += fmt::format("{}{} x{} {}", kept->empty() ? "" : ", ", t->GetId(), it->GetCount(), why);
            continue;
        }
        uint32 same = 0;   // this kind in the bags, whatever its strength, as far as the bot can use it
        for (Item const* o : bags)
            if (SR::SameKind(UseOf(o->GetTemplate()), use) && bot->CanUseItem(o->GetTemplate()) == EQUIP_ERR_OK)
                same += o->GetCount();
        if (uint32 const n = SR::OldToSell(it->GetCount(), same))
            return { it, n };
        if (kept)
            *kept += fmt::format("{}{} x{} reserve", kept->empty() ? "" : ", ", t->GetId(), it->GetCount());
    }
    return {};
}

// Copper for one: the live market, else the cheapest one on the shelf, else four times what a vendor pays.
uint64 PriceFor(AuctionHouseObject* house, ItemTemplate const* t, ObjectGuid self)
{
    uint64 lowest = 0;
    for (auto it = house->GetAuctionsBegin(); it != house->GetAuctionsEnd(); ++it)
    {
        AuctionPosting const& a = it->second;
        if (a.Items.empty() || a.Owner == self || !a.BuyoutOrUnitPrice || a.Items.front()->GetEntry() != t->GetId())
            continue;
        if (!lowest || a.BuyoutOrUnitPrice < lowest)
            lowest = a.BuyoutOrUnitPrice;
    }
    uint64 const vendor = t->GetSellPrice();
    if (uint64 const ask = AhLive::AskPrice(sScriptMgr->GetAuctionMarketPrice(t), lowest, vendor, rand_norm()))
        return ask;
    return std::max<uint64>({ AhLive::SilverDown(lowest), AhLive::SilverDown(vendor * 4 + 99), 100 });
}

Creature* FindSeller(Player* bot, bool auction)
{
    std::list<Creature*> found;
    FindCreatureOptions opt;
    opt.IgnorePhases = false;
    bot->GetCreatureListWithOptionsInGrid(found, kSearch, opt);
    Creature* best = nullptr;
    for (Creature* c : found)
        if (c->IsAlive() && c->HasNpcFlag(auction ? UNIT_NPC_FLAG_AUCTIONEER : UNIT_NPC_FLAG_VENDOR) && !c->IsHostileTo(bot)
            && (!best || bot->GetDistance(c) < bot->GetDistance(best)))
            best = c;
    return best;
}

// A player in its group went on, or fights.
bool PlayerLeft(Player* bot)
{
    if (Group const* g = bot->GetGroup())
        for (GroupReference const& ref : g->GetMembers())
            if (Player* p = ref.GetSource(); p && p != bot && !Services::SessionMgr().IsHeadless(p->GetGUID()) && p->IsInMap(bot)
                && (p->IsInCombat() || !p->IsWithinDistInMap(bot, kPlayerAway)))
                return true;
    return false;
}

void Settle(Player* bot, Visit& v)
{
    if (v.last.IsEmpty())
        return;
    Item const* it = bot->GetItemByGuid(v.last);
    uint32 const left = it ? it->GetCount() : 0;
    if (left < v.last_count)
    {
        ++v.sold;
        v.worth += v.last_worth * (v.last_count - left);
        TC_LOG_INFO("playerbot.v2", "[old_supplies] {} {} item {} x{} at {} copper each", bot->GetName(), v.auction ? "lists" : "sells",
                    v.last_entry, v.last_count - left, v.last_worth);
    }
    else
        TC_LOG_INFO("playerbot.v2", "[old_supplies] {} could not {} item {} (money {})", bot->GetName(), v.auction ? "list" : "sell", v.last_entry,
                    bot->GetMoney());
    v.last.Clear();
}

// True when the visit is over.
bool Step(Player* bot, Visit& v, uint32 now)
{
    if (!bot->IsAlive() || bot->IsInCombat() || bot->IsInFlight() || bot->IsBeingTeleported() || bot->GetTradeData() || now - v.started_ms > kVisitMs
        || GuildOrders::HasOrder(bot->GetGUID().GetCounter()) || PlayerLeft(bot))
        return true;
    Creature* npc = ObjectAccessor::GetCreature(*bot, v.npc);
    if (!npc || !npc->IsAlive())
        return true;
    if (!bot->IsWithinDistInMap(npc, INTERACTION_DISTANCE - 0.5f))
    {
        if (!v.moved_ms || now - v.moved_ms >= kMoveRepeatMs)
        {
            v.moved_ms = std::max(now, 1u);
            Push(bot, MoveToIntent{ npc->GetPositionX(), npc->GetPositionY(), npc->GetPositionZ(), /*run=*/true });
        }
        return false;
    }
    if (bot->IsMounted())
        Push(bot, DismountIntent{});
    if (bot->isMoving() || (v.sold_ms && now - v.sold_ms < kSaleGapMs))
        return false;
    Settle(bot, v);
    if (v.tried.size() >= kMostSales)
        return true;
    Sale const s = Next(bot, v.tried, v.auction);
    if (!s.item)
        return true;
    ItemTemplate const* t = s.item->GetTemplate();
    v.tried.insert(s.item->GetGUID());
    if (v.auction)
    {
        AuctionHouseObject* house = sAuctionMgr->GetAuctionsMap(npc->GetFaction());
        if (!house)
            return true;
        v.last_worth = PriceFor(house, t, bot->GetGUID());
        if (!Push(bot, AuctionIntent{ AuctionSellCommodityIntent{ v.npc, s.item->GetGUID(), s.count, v.last_worth, 24 * 60 } }))
            return true;
    }
    else
    {
        v.last_worth = t->GetSellPrice();
        if (!Push(bot, VendorSellIntent{ v.npc, s.item->GetBagSlot(), s.item->GetSlot(), uint8(s.count >= s.item->GetCount() ? 0 : std::min(s.count, 255u)) }))
            return true;
    }
    v.last = s.item->GetGUID();
    v.last_count = s.item->GetCount();
    v.last_entry = t->GetId();
    v.sold_ms = std::max(now, 1u);
    return false;
}

void End(uint64 low, Player* bot, Visit& v)
{
    if (bot)
    {
        Settle(bot, v);
        std::string kept;
        Next(bot, {}, v.auction, &kept);
        TC_LOG_INFO("playerbot.v2", "[old_supplies] {} is done: {} stacks, {} copper; keeps {}", bot->GetName(), v.sold, v.worth,
                    kept.empty() ? "nothing" : kept);
    }
    if (BotAI* ai = Services::Registry().ai(BotId(low)))
        ai->exit_manual();
}

} // namespace

bool Busy(uint64 bot_low)
{
    return g_visits.contains(bot_low);
}

void Tick(uint32 now_ms)
{
    if (!Services::Initialized())
        return;
    for (auto it = g_visits.begin(); it != g_visits.end();)
    {
        Player* bot = ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(it->first));
        if (bot && bot->IsInWorld() && !Step(bot, it->second, now_ms))
        {
            ++it;
            continue;
        }
        End(it->first, bot, it->second);
        it = g_visits.erase(it);
    }

    static uint32 last = 0;
    if (last && now_ms - last < kLookEveryMs)
        return;
    last = std::max(now_ms, 1u);
    int32 const mode = Mode();
    if (mode <= 0)
        return;
    for (Player* bot : SelfCare::PlayersBots())
    {
        uint64 const low = bot->GetGUID().GetCounter();
        // a player's own characters keep what they have, unless the realm says otherwise
        if (g_visits.contains(low) || (SelfCare::OwnCharacter(bot) && !sConfigMgr->GetBoolDefault("Playerbot.SelfCare.SellOldSuppliesAlts", false, true)))
            continue;
        if (auto const n = g_next_ms.find(low); n != g_next_ms.end() && int32(now_ms - n->second) < 0)
            continue;
        BotAI* ai = Services::Registry().ai(BotId(low));
        if (!ai || ai->is_manual_mode(now_ms) || !SelfCare::Idle(bot))
            continue;
        Creature* npc = FindSeller(bot, true);
        bool const auction = npc != nullptr;
        if (!npc && mode >= 2)
            npc = FindSeller(bot, false);
        if (!npc)
            continue;
        bool const something = Next(bot, {}, auction).item != nullptr;
        g_next_ms[low] = now_ms + (something ? kAgainMs : kNothingMs);
        if (!something)
            continue;
        Visit v;
        v.npc = npc->GetGUID();
        v.auction = auction;
        v.started_ms = now_ms;
        ai->enter_manual(BotAI::OwnerCommand::Stay, ObjectGuid::Empty, now_ms, kVisitMs + 10000);
        TC_LOG_INFO("playerbot.v2", "[old_supplies] {} goes to {} with old supplies", bot->GetName(), npc->GetName());
        g_visits.emplace(low, std::move(v));
    }
}

} // namespace Playerbot::V2::OldSupplies
