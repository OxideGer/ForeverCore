// SPDX-License-Identifier: GPL-2.0-or-later
// GroupOrders - see GroupOrders.h for the wire format and the rules.

#include "GroupOrders.h"

#include "AddonRemoteAccess.h"
#include "Api/BotItemScorer.h"
#include "Api/BotTradeShop.h"
#include "Api/RemoteGetRules.h"
#include "Api/RemoteInventoryRules.h"
#include "Api/RemoteProfessionRules.h"
#include "Bot/BotAI.h"
#include "Bot/BotIntent.h"
#include "Bot/BotIntentEmitter.h"
#include "Bot/BotRegistry.h"
#include "Bot/FishRules.h"
#include "Bot/SelfCareRules.h"
#include "Api/ClassicSupplies.h"
#include "Fleet/FishJobs.h"
#include "Fleet/GoLoot.h"
#include "Fleet/GuildBankStock.h"
#include "Fleet/GuildOrders.h"
#include "EnchantDesk.h"
#include "Services.h"
#include "Session/BotSessionMgr.h"
#include "Threading/IntentQueue.h"
#include "Util/ConfigReader.h"

#include "Bag.h"
#include "CharacterCache.h"
#include "Config.h"
#include "Creature.h"
#include "GameObject.h"
#include "Guild.h"
#include "GameTime.h"
#include "Group.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "TradeData.h"
#include "TradePackets.h"
#include "WorldSession.h"

#include <fmt/format.h>

#include <algorithm>
#include <list>
#include <limits>
#include <map>
#include <set>
#include <sstream>

namespace Playerbot::V2::GroupOrders {

namespace {

namespace RI = ::Playerbot::V2::RemoteInventory;
namespace RG = ::Playerbot::V2::RemoteGet;
namespace RP = ::Playerbot::V2::RemoteProfession;
using AddonRemote::Access;

constexpr char const* kCapsReq    = "GROUP_CAPS_REQ";
constexpr char const* kCapsResp   = "GROUP_CAPS_RESP";
constexpr char const* kLoot       = "GROUP_LOOT";
constexpr char const* kLootResp   = "GROUP_LOOT_RESP";
constexpr char const* kFish       = "GROUP_FISH";
constexpr char const* kFishResp   = "GROUP_FISH_RESP";
constexpr char const* kInvReq     = "GROUP_INV_REQ";
constexpr char const* kInvResp    = "GROUP_INV_RESP";
constexpr char const* kPlan       = "GROUP_PLAN";
constexpr char const* kPlanResp   = "GROUP_PLAN_RESP";
constexpr char const* kRun        = "GROUP_RUN";
constexpr char const* kRunResp    = "GROUP_RUN_RESP";
constexpr char const* kStatus     = "GROUP_STATUS";
constexpr char const* kStatusResp = "GROUP_STATUS_RESP";
constexpr char const* kCancel     = "GROUP_CANCEL";
constexpr char const* kCancelResp = "GROUP_CANCEL_RESP";

constexpr uint32 kProtocol      = 1;
constexpr uint32 kMaxIds        = 32;
constexpr uint32 kPlanValidMs   = 60000;
constexpr uint32 kTaskTimeoutMs = 120000;   // one bot's walk and work
constexpr float  kMeetYd        = 60.0f;    // a hand-over begins this close; further off both go on following you until they are
constexpr uint32 kMeetWaitMs    = 300000;   // ... for at most this long
constexpr uint32 kTradeWaitMs   = 15000;    // a hand-over trade
constexpr uint32 kOwnerTradeMs  = 60000;    // you have this long to accept a Get Items trade
constexpr float  kOutsiderYd    = 60.0f;    // a trade with a player outside the group: only this close to you
constexpr uint32 kMailWaitMs    = 5000;     // for the mail intents to go through
constexpr uint64 kPostage       = 30;       // API::mail_send_item: 30 copper for each item, paid by the bot
constexpr uint32 kMaxMails      = 50;       // stacks mailed by one plan (the inbox shows 100)
constexpr uint32 kSellWaitMs    = 2500;     // for the sale intents to go through
constexpr uint32 kMoveRepeatMs  = 2500;
constexpr float  kVendorSearch  = 200.0f;   // as the whisper "sell": same map, the nearest friendly vendor within 200 yards
constexpr size_t kMaxJobs       = 4;        // per account
constexpr uint32 kAutoGapMs     = 15000;
constexpr uint32 kAutoQuietMs   = 2000;

constexpr uint32 FLAG_NOT_GREY = 1, FLAG_SOULBOUND = 2, FLAG_BOE = 4, FLAG_RARE = 8;

RI::TokenLedger g_tokens(64);
RI::RateGate    g_req_gate(4, 1000);
RI::RateGate    g_act_gate(4, 1000);
AddonRemote::Wire g_wire;

// ---- switches ------------------------------------------------------------------------------------------------------------
bool On() { return Services::Initialized() && Services::Config().remote_enable(); }
bool SellOneOn() { return On() && Services::Config().remote_sales_enable() && Services::Config().remote_sales_single(); }
bool SellAllOn() { return On() && Services::Config().remote_sales_enable() && Services::Config().remote_sales_all(); }
bool GearOn() { return On() && Services::Config().remote_gearshare_enable(); }
bool QuestShareOn() { return On() && Services::Config().remote_questshare_enable(); }
bool DeleteOn() { return On() && Services::Config().remote_delete_enable(); }
bool GetOn() { return On() && Services::Config().remote_getitems_enable(); }
bool SupplyShareOn() { return Services::Initialized() && sConfigMgr->GetBoolDefault("Playerbot.SelfCare.ShareSupplies", false, true); }
bool SupplyShareAlts() { return sConfigMgr->GetBoolDefault("Playerbot.SelfCare.ShareSuppliesAlts", false, true); }
bool QuestLootOn() { return On() && Services::Config().remote_questloot_enable(); }

bool ActionOn(std::string const& a)
{
    if (a == "SELL_ONE") return SellOneOn();
    if (a == "SELL_ALL") return SellAllOn();
    if (a == "DELETE_ONE" || a == "DELETE_ITEMS") return DeleteOn();
    if (a == "GEAR_SHARE") return GearOn();
    if (a == "QUEST_SHARE") return QuestShareOn();
    if (a == "FISH_HERE") return On() && FishJobs::HereEnabled();
    if (a == "GO_LOOT")   return On() && GoLoot::Enabled();
    if (a == "GET_ITEMS") return GetOn();
    if (a == "BANK_ITEMS") return GetOn() && GuildOrders::GuildBank();   // GET_ITEMS with the mode "bank"
    if (a == "SUPPLY_SHARE") return SupplyShareOn();
    if (a == "DISENCHANT") return EnchantDesk::AutoOn();
    if (a == "DISENCHANT_ALL") return On() && EnchantDesk::CollectOn();
    if (a == "HAND_BACK") return true;   // the enchanter brings back what is the player's
    if (a == "SEND_ITEMS") return GetOn();   // GET_ITEMS takes a receiver and a single bot, SELL_ALL a single bot (the panel asks)
    return false;
}

uint64 ParseU64(std::vector<std::string> const& f, size_t i)
{
    if (i >= f.size() || f[i].empty())
        return 0;
    try { return std::stoull(f[i]); } catch (...) { return 0; }
}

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

void Tell(ObjectGuid owner, uint64 bot, std::string const& detail)
{
    if (!g_wire.push)
        return;
    if (Player* me = ObjectAccessor::FindConnectedPlayer(owner); me && me->GetSession())
        g_wire.push(me->GetSession(), "info", std::to_string(bot), "group", detail);
}

Player* BotByLow(uint64 low)
{
    return ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(low));
}

// ---- who "All Bots" are --------------------------------------------------------------------------------------------------
// `alts`: your own characters played as bots count too (what you see and order by hand: the list, Get Items, Sell All). Distribute
// Gear and Share Quest Items, which also run by themselves, leave your characters' things alone.
std::vector<Player*> GroupBots(WorldSession* sess, bool alts = false)
{
    std::vector<Player*> out;
    Player* me = sess->GetPlayer();
    Group const* g = me ? me->GetGroup() : nullptr;
    if (!g)
        return out;
    for (Access const& a : AddonRemote::OwnOnlineBots(sess))
        if (a.bot && (alts || !a.alt) && a.bot != me && g->IsMember(a.bot->GetGUID()))
            out.push_back(a.bot);
    std::sort(out.begin(), out.end(), [](Player* x, Player* y) { return x->GetGUID().GetCounter() < y->GetGUID().GetCounter(); });
    return out;
}

bool StillGroupBot(ObjectGuid owner, Player* bot)
{
    Player* me = ObjectAccessor::FindConnectedPlayer(owner);
    Group const* g = me ? me->GetGroup() : nullptr;
    return g && bot && g->IsMember(bot->GetGUID()) && Services::SessionMgr().IsHeadless(bot->GetGUID());
}

// ---- items ---------------------------------------------------------------------------------------------------------------
// The bag stacks of a bot (backpack and worn bags, special bags too): never worn gear, bank or key ring.
template <class F>
void ForEachBagItem(Player* bot, F&& fn)
{
    uint8 const pack = bot->GetInventorySlotCount();
    for (uint8 s = 0; s < pack; ++s)
        if (Item* it = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, uint8(INVENTORY_SLOT_ITEM_START + s)))
            fn(it);
    for (uint8 b = INVENTORY_SLOT_BAG_START; b < INVENTORY_SLOT_BAG_END; ++b)
        if (Bag* bag = bot->GetBagByPos(b))
            for (uint32 s = 0; s < bag->GetBagSize(); ++s)
                if (Item* it = bag->GetItemByPos(uint8(s)))
                    fn(it);
}

RI::Place PlaceOf(Item const* it)
{
    std::optional<RI::Place> p = RI::FromEngine(RI::EnginePos{ it->GetBagSlot(), it->GetSlot() });
    return p ? *p : RI::Place{ 0xFFFF, 0 };
}

// What the bot's open quests (not yet turned in) still hold of this item: every open quest's whole amount, so a quest ready to be
// turned in keeps its items too (conservative when two quests want the same item).
uint32 QuestNeed(Player* bot, uint32 entry)
{
    uint32 need = 0;
    for (uint16 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const qid = bot->GetQuestSlotQuestId(slot);
        if (!qid)
            continue;
        QuestStatus const st = bot->GetQuestStatus(qid);
        if (st != QUEST_STATUS_INCOMPLETE && st != QUEST_STATUS_COMPLETE)
            continue;
        Quest const* q = sObjectMgr->GetQuestTemplate(qid);
        if (!q)
            continue;
        for (QuestObjective const& o : q->GetObjectives())
            if (o.Type == QUEST_OBJECTIVE_ITEM && uint32(o.ObjectID) == entry && o.Amount > 0)
                need += uint32(o.Amount);
    }
    return need;
}

// What the bot's quests still miss of this item (the need minus what it carries).
uint32 QuestMissing(Player* bot, uint32 entry)
{
    uint32 const need = QuestNeed(bot, entry);
    uint32 const have = bot->GetItemCount(entry, true);
    return need > have ? need - have : 0;
}

bool Tradeable(Item const* it)
{
    return !it->IsSoulBound() && it->CanBeTraded(false, true) && !it->IsInTrade() && !it->IsNotEmptyBag();
}

bool Equippable(ItemTemplate const* t)
{
    InventoryType const inv = t->GetInventoryType();
    return inv != INVTYPE_NON_EQUIP && inv != INVTYPE_BAG && inv != INVTYPE_QUIVER && inv != INVTYPE_BODY && inv != INVTYPE_TABARD &&
           inv != INVTYPE_AMMO;
}

// The bot's gear score gain if it wore this piece instead of what sits in the slot the game would put it in (0 = no upgrade).
int32 UpgradeGain(Player* bot, Item* it)
{
    ItemTemplate const* t = it->GetTemplate();
    if (!t || !Equippable(t) || bot->CanUseItem(t) != EQUIP_ERR_OK)
        return 0;
    if (!TradeShop::IsUpgrade(bot, t))
        return 0;
    uint8 const slot = bot->FindEquipSlot(it, NULL_SLOT, true);
    if (slot == NULL_SLOT)
        return 0;
    uint16 dest = 0;
    if (bot->CanEquipItem(slot, dest, it, true, false) != EQUIP_ERR_OK)
        return 0;
    int32 const cand = Gear::ScoreItemForBot(t, bot);
    Item const* worn = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot);
    int32 const now = worn ? Gear::ScoreItemForBot(worn->GetTemplate(), bot) : 0;
    return cand > now ? cand - now : 0;
}

// Average item level over the combat slots (missing pieces count 0; shirt and tabard left out; a two-hander fills both hands).
float AverageIlvl(Player* bot, std::map<uint8, uint32> const& overrides = {})
{
    uint32 sum = 0, slots = 0;
    bool two_hand = false;
    for (uint8 s = EQUIPMENT_SLOT_START; s < EQUIPMENT_SLOT_END; ++s)
    {
        if (s == EQUIPMENT_SLOT_BODY || s == EQUIPMENT_SLOT_TABARD)
            continue;
        uint32 ilvl = 0;
        if (auto o = overrides.find(s); o != overrides.end())
            ilvl = o->second;
        else if (Item const* it = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, s))
        {
            ilvl = it->GetItemLevel(bot);
            if (s == EQUIPMENT_SLOT_MAINHAND && it->GetTemplate()->GetInventoryType() == INVTYPE_2HWEAPON)
                two_hand = true;
        }
        if (s == EQUIPMENT_SLOT_OFFHAND && two_hand)
            continue;
        sum += ilvl;
        ++slots;
    }
    return slots ? float(sum) / float(slots) : 0.0f;
}

// Why a copy is kept back from a sale ("" = it may be sold).
std::string SaleBlock(Player* bot, Item* it, std::vector<Player*> const& group, bool check_upgrades)
{
    ItemTemplate const* t = it->GetTemplate();
    if (!t)
        return "changed";
    if (it->IsInTrade())
        return "trade";
    if (it->IsBag() || it->IsNotEmptyBag())
        return "container";
    if (t->GetClass() == ITEM_CLASS_QUEST || t->GetStartQuest() || t->GetBonding() == BIND_QUEST)
        return "quest";
    if (t->GetSellPrice() == 0)
        return "noprice";
    if (Busy(bot->GetGUID().GetCounter()))
        return "reserved";
    if (check_upgrades && Equippable(t))
        for (Player* p : group)
            if ((p == bot || Tradeable(it)) && UpgradeGain(p, it) > 0)
                return "upgrade";
    return "";
}

// An open quest gave the bot this item, or its goal is made with it: neither is among the quest's own item goals (QuestNeed).
bool QuestUses(Player* bot, uint32 entry)
{
    for (uint16 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
        if (uint32 const qid = bot->GetQuestSlotQuestId(slot))
            if (Quest const* q = sObjectMgr->GetQuestTemplate(qid))
                if (q->GetSrcItemId() == entry || std::find(q->ItemDrop.begin(), q->ItemDrop.end(), entry) != q->ItemDrop.end())
                    return true;
    return false;
}

// Why a stack is kept from "Delete" ("" = it may go).
std::string DeleteBlock(Player* bot, Item* it, std::vector<Player*> const& group, bool check_upgrades)
{
    constexpr uint32 kHearthstone = 6948;
    ItemTemplate const* t = it->GetTemplate();
    if (!t)
        return "changed";
    RG::Discard d;
    d.in_trade = it->IsInTrade();
    d.full_bag = it->IsNotEmptyBag();
    d.indestructible = t->HasFlag(ITEM_FLAG_NO_USER_DESTROY);
    d.quest_uses = QuestUses(bot, it->GetEntry());
    d.hearthstone = it->GetEntry() == kHearthstone;
    d.busy = Busy(bot->GetGUID().GetCounter());
    if (check_upgrades && Equippable(t))
        d.upgrade = std::any_of(group.begin(), group.end(), [&](Player* p) { return (p == bot || Tradeable(it)) && UpgradeGain(p, it) > 0; });
    return RG::KeptFromDelete(d);
}

uint32 Flags(Item const* it)
{
    uint32 f = 0;
    if (it->GetQuality() > ITEM_QUALITY_POOR)
        f |= FLAG_NOT_GREY;
    if (it->IsSoulBound())
        f |= FLAG_SOULBOUND;
    if (!it->IsSoulBound() && it->GetTemplate()->GetBonding() == BIND_ON_EQUIP)
        f |= FLAG_BOE;
    if (it->GetQuality() >= ITEM_QUALITY_RARE)
        f |= FLAG_RARE;
    return f;
}

// ---- plans ---------------------------------------------------------------------------------------------------------------
struct Line
{
    uint32 line = 0;
    uint64 bot = 0;
    uint64 item = 0;
    uint32 entry = 0;
    uint32 count = 0;
    uint32 stack = 0;
    uint16 container = 0;
    uint8 slot = 0;
    uint64 target = 0;
    int64 value = 0;
    uint32 flags = 0;
    bool run = false;
    std::string reason;
    std::string variant;
};

struct Plan
{
    uint32 id = 0;
    uint32 account = 0;
    ObjectGuid owner;
    std::string request;
    std::string action;
    uint32 created_ms = 0;
    bool used = false;
    uint32 bots = 0;
    bool mail = false;   // GET_ITEMS by mail, else by trade
    bool bank = false;   // GET_ITEMS into the guild bank
    ObjectGuid to;       // GET_ITEMS: who gets the things (the owner himself unless he named somebody)
    std::string to_name;
    bool to_bot = false; // ... one of his own bots in the group: the bots trade it over among themselves
    std::vector<Line> lines;
};

uint32 g_next_plan = 1;
std::map<uint32, Plan> g_plans;

Line MakeLine(Player* bot, Item* it, uint32 count)
{
    Line l;
    l.bot = bot->GetGUID().GetCounter();
    l.item = it->GetGUID().GetCounter();
    l.entry = it->GetEntry();
    l.count = count;
    l.stack = it->GetCount();
    RI::Place const p = PlaceOf(it);
    l.container = p.container;
    l.slot = p.slot;
    l.flags = Flags(it);
    return l;
}

std::vector<uint32> ParseIds(std::string const& s, bool& bad)
{
    std::vector<uint32> out;
    std::stringstream ss(s);
    std::string part;
    while (std::getline(ss, part, ','))
    {
        if (part.empty())
            continue;
        try
        {
            uint32 const id = uint32(std::stoul(part));
            if (id && std::find(out.begin(), out.end(), id) == out.end())
                out.push_back(id);
        }
        catch (...) { bad = true; }
    }
    return out;
}

// SELL_ONE, DELETE_ONE (`del`): exactly that stack of that bot, `count` of it.
char const* PlanOne(WorldSession* sess, std::vector<std::string> const& f, Plan& plan, bool del)
{
    if (!(del ? DeleteOn() : SellOneOn()))
        return "noaction";
    uint64 const bot_low = ParseU64(f, 3);
    uint64 const item_low = ParseU64(f, 4);
    uint32 const count = uint32(ParseU64(f, 7));
    Access const a = AddonRemote::ResolveBot(sess, bot_low);
    if (a.answer)
        return a.answer;
    if (!a.bot)
        return RI::Answer::Offline;
    Item* it = a.bot->GetItemByGuid(ObjectGuid::Create<HighGuid::Item>(item_low));
    if (!it)
        return RI::Answer::Changed;
    RI::Place const p = PlaceOf(it);
    if (p.container != uint16(ParseU64(f, 5)) || p.slot != uint8(ParseU64(f, 6)) || RI::AreaOf(p.container) != RI::Area::Bags ||
        p.container == RI::Wire::EQUIPMENT)
        return RI::Answer::Changed;
    plan.bots = 1;
    Line l = MakeLine(a.bot, it, count);
    if (count == 0 || count > it->GetCount())
        l.reason = "amount";
    else
    {
        l.reason = del ? DeleteBlock(a.bot, it, {}, false) : SaleBlock(a.bot, it, {}, false);
        if (l.reason.empty())
        {
            uint32 const need = QuestNeed(a.bot, it->GetEntry());
            uint32 const have = a.bot->GetItemCount(it->GetEntry(), true);
            if (need && have - count < need)
                l.reason = "need";
        }
    }
    l.run = l.reason.empty();
    if (l.run)
    {
        l.reason = del ? "delete" : "sell";
        l.value = del ? 0 : int64(it->GetTemplate()->GetSellPrice()) * count;
    }
    plan.lines.push_back(std::move(l));
    return nullptr;
}

// SELL_ALL: every copy of the picked items in the group bots' bags that may be sold; the quest need is kept first.
// DELETE_ITEMS (`del`): the same for good, "<entry>:<count>" deletes so many over all bots.
char const* PlanAll(WorldSession* sess, std::vector<std::string> const& f, Plan& plan, bool del)
{
    if (!(del ? DeleteOn() : SellAllOn()))
        return "noaction";
    bool bad = false;
    std::vector<uint32> ids;
    std::map<uint32, uint32> left;   // DELETE_ITEMS: how many of each still go
    if (!del)
        ids = ParseIds(f.size() > 3 ? f[3] : std::string(), bad);
    else if (std::optional<std::vector<RG::Want>> const wants = RG::ParseWants(f.size() > 3 ? std::string_view(f[3]) : std::string_view()))
        for (RG::Want const& w : *wants)
        {
            ids.push_back(w.entry);
            left[w.entry] = w.count ? w.count : std::numeric_limits<uint32>::max();
        }
    else
        bad = true;
    if (bad)
        return RI::Answer::BadArgs;
    if (ids.empty())
        return "empty";
    if (ids.size() > kMaxIds)
        return "toomany";
    std::vector<Player*> const group = GroupBots(sess, true);
    if (group.empty())
        return "nogroup";
    plan.bots = uint32(group.size());
    uint64 const only = ParseU64(f, 4);   // just this bot's things (0 = all bots)
    for (Player* bot : group)
        for (uint32 entry : ids)
        {
            if (only && bot->GetGUID().GetCounter() != only)
                continue;
            std::vector<Item*> stacks;
            ForEachBagItem(bot, [&](Item* it) { if (it->GetEntry() == entry) stacks.push_back(it); });
            if (stacks.empty())
                continue;
            uint32 keep = QuestNeed(bot, entry);   // kept from the smallest stacks first, so whole bigger stacks go
            std::sort(stacks.begin(), stacks.end(), [](Item* x, Item* y) { return x->GetCount() < y->GetCount(); });
            for (Item* it : stacks)
            {
                if (del && !left[entry])
                    break;
                std::string why = del ? DeleteBlock(bot, it, group, true) : SaleBlock(bot, it, group, true);
                uint32 n = it->GetCount();
                if (why.empty() && keep)
                {
                    uint32 const kept = std::min(keep, n);
                    keep -= kept;
                    if (kept)
                    {
                        Line k = MakeLine(bot, it, kept);
                        k.reason = "need";
                        plan.lines.push_back(std::move(k));
                    }
                    n -= kept;
                    if (!n)
                        continue;
                }
                if (del && why.empty())
                {
                    n = std::min(n, left[entry]);
                    left[entry] -= n;
                }
                Line l = MakeLine(bot, it, n);
                l.run = why.empty();
                l.reason = !l.run ? why : del ? "delete" : "sell";
                if (l.run && !del)
                    l.value = int64(it->GetTemplate()->GetSellPrice()) * n;
                plan.lines.push_back(std::move(l));
            }
        }
    return nullptr;
}

// GEAR_SHARE: the weakest geared bot first gets its best upgrade among the pieces the others carry in their bags.
char const* PlanGear(WorldSession* sess, Plan& plan)
{
    if (!GearOn())
        return "noaction";
    std::vector<Player*> const group = GroupBots(sess);
    if (group.empty())
        return "nogroup";
    plan.bots = uint32(group.size());
    struct Cand { Player* holder; Item* item; bool used = false; };
    std::vector<Cand> cands;
    for (Player* holder : group)
        ForEachBagItem(holder, [&](Item* it)
        {
            ItemTemplate const* t = it->GetTemplate();
            if (!t || !Equippable(t) || !Tradeable(it) || t->GetClass() == ITEM_CLASS_QUEST)
                return;
            if (UpgradeGain(holder, it) > 0)   // its own upgrade stays with it
                return;
            cands.push_back({ holder, it });
        });
    std::map<uint64, std::map<uint8, uint32>> sim;   // bot -> slot -> item level after the planned pieces
    std::set<std::pair<uint64, uint8>> taken;         // a slot gets one piece per run
    for (size_t round = 0; round < 32; ++round)
    {
        std::vector<std::pair<float, Player*>> order;
        for (Player* b : group)
            order.emplace_back(AverageIlvl(b, sim[b->GetGUID().GetCounter()]), b);
        std::sort(order.begin(), order.end(), [](auto const& x, auto const& y)
        {
            return x.first != y.first ? x.first < y.first : x.second->GetGUID().GetCounter() < y.second->GetGUID().GetCounter();
        });
        bool placed = false;
        for (auto const& [avg, bot] : order)
        {
            Cand* best = nullptr;
            int32 best_gain = 0;
            uint8 best_slot = NULL_SLOT;
            for (Cand& c : cands)
            {
                if (c.used || c.holder == bot)
                    continue;
                int32 const gain = UpgradeGain(bot, c.item);
                if (gain <= 0)
                    continue;
                uint8 const slot = bot->FindEquipSlot(c.item, NULL_SLOT, true);
                if (taken.count({ bot->GetGUID().GetCounter(), slot }))
                    continue;
                if (gain > best_gain || (gain == best_gain && best && c.item->GetGUID().GetCounter() < best->item->GetGUID().GetCounter()))
                {
                    best = &c;
                    best_gain = gain;
                    best_slot = slot;
                }
            }
            if (!best)
                continue;
            best->used = true;
            uint64 const low = bot->GetGUID().GetCounter();
            taken.insert({ low, best_slot });
            float const before = AverageIlvl(bot, sim[low]);
            sim[low][best_slot] = best->item->GetItemLevel(bot);
            float const after = AverageIlvl(bot, sim[low]);
            Line l = MakeLine(best->holder, best->item, best->item->GetCount());
            l.target = low;
            l.value = best_gain;
            l.run = true;
            l.reason = "trade";
            l.variant = fmt::format("slot{}:{:.1f}>{:.1f}", best_slot, before, after);
            plan.lines.push_back(std::move(l));
            placed = true;
            break;   // the order changes after each piece
        }
        if (!placed)
            break;
    }
    return plan.lines.empty() ? "empty" : nullptr;
}

// SUPPLY_SHARE: a bot without bandages, healing or mana potions it can use gets some from the bot that has the most.
char const* PlanSupplies(WorldSession* sess, Plan& plan)
{
    std::vector<Player*> const group = GroupBots(sess, SupplyShareAlts());
    plan.bots = uint32(group.size());
    for (char const* kind : { "Bandage", "Healing Potion", "Mana Potion" })
    {
        ::Playerbot::Classic::SupplyFamily const* fam = ::Playerbot::Classic::FindSupplyFamily(kind);
        if (!fam)
            continue;
        auto count = [&](Player* holder, Player* user)   // of what `user` can use
        {
            uint32 n = 0;
            for (auto const& r : fam->ranks)
                if (ItemTemplate const* t = sObjectMgr->GetItemTemplate(r.item); t && user->CanUseItem(t) == EQUIP_ERR_OK)
                    n += holder->GetItemCount(r.item, false);
            return n;
        };
        for (Player* taker : group)
        {
            if (!::Playerbot::Classic::SupplyFamilyForClass(*fam, taker->GetClass()) || count(taker, taker))
                continue;
            Player* giver = nullptr;
            uint32 most = 0;
            for (Player* g : group)
                if (uint32 const n = g != taker ? count(g, taker) : 0; n > most)
                {
                    giver = g;
                    most = n;
                }
            uint32 left = SelfCareRules::Share(most, 0);
            if (!giver || !left)
                continue;
            Item* best = nullptr;   // the biggest stack of the best rank the taker can use
            for (auto const& r : fam->ranks)
                if (ItemTemplate const* t = sObjectMgr->GetItemTemplate(r.item); t && taker->CanUseItem(t) == EQUIP_ERR_OK)
                    ForEachBagItem(giver, [&](Item* it)
                    {
                        if (it->GetEntry() == r.item && Tradeable(it) && !GuildOrders::Holds(giver->GetGUID().GetCounter(), r.item)
                            && (!best || best->GetEntry() != r.item || it->GetCount() > best->GetCount()))
                            best = it;
                    });
            if (!best)
                continue;
            Line l = MakeLine(giver, best, std::min(left, best->GetCount()));
            l.target = taker->GetGUID().GetCounter();
            l.run = true;
            l.reason = "trade";
            plan.lines.push_back(std::move(l));
        }
    }
    return plan.lines.empty() ? "empty" : nullptr;
}

// DISENCHANT: the gear no bot and not the player would wear goes to the group's best enchanter.
char const* PlanDisenchant(WorldSession* sess, Plan& plan)
{
    std::vector<Player*> const all = GroupBots(sess, true);
    Player* best = nullptr;
    for (Player* b : all)
        if (EnchantDesk::CanDisenchant(b) && (!best || b->GetSkillValue(SKILL_ENCHANTING) > best->GetSkillValue(SKILL_ENCHANTING)))
            best = b;
    if (!best)
        return "empty";
    plan.bots = uint32(all.size());
    std::vector<Player*> users = all;
    users.push_back(sess->GetPlayer());
    uint32 room = best->GetFreeInventorySlotCount(ItemSearchLocation::Inventory);
    room = room > 4 ? room - 4 : 0;
    for (Player* b : GroupBots(sess))   // your own characters keep their things
        if (b != best)
            ForEachBagItem(b, [&](Item* it)
            {
                if (plan.lines.size() >= std::min<size_t>(room, 8) || !Tradeable(it) || !EnchantDesk::Spare(it, users, best->GetSkillValue(SKILL_ENCHANTING), true))
                    return;
                Line l = MakeLine(b, it, 1);
                l.target = best->GetGUID().GetCounter();
                l.run = true;
                l.reason = "trade";
                plan.lines.push_back(std::move(l));
            });
    return plan.lines.empty() ? "empty" : nullptr;
}

// DISENCHANT_ALL: the same at the player's word, to the enchanter he picked. He sees the list first, so his own characters played as bots
// take part. What the enchanter carries itself stands in it too (it goes from him to him). What finds no room waits for the next time.
char const* PlanCollect(WorldSession* sess, std::vector<std::string> const& f, Plan& plan)
{
    if (!ActionOn("DISENCHANT_ALL"))
        return "noaction";
    std::vector<Player*> const all = GroupBots(sess, true);
    if (all.empty())
        return "nogroup";
    uint64 const low = ParseU64(f, 3);
    auto const found = std::find_if(all.begin(), all.end(), [&](Player* b) { return b->GetGUID().GetCounter() == low; });
    if (found == all.end())
        return "notmine";
    Player* enchanter = *found;
    if (!EnchantDesk::CanDisenchant(enchanter))
        return "noenchanter";
    if (EnchantDesk::Busy(low))
        return RI::Answer::State;
    plan.bots = uint32(all.size());
    std::vector<Player*> users = all;
    users.push_back(sess->GetPlayer());
    uint32 const skill = enchanter->GetSkillValue(SKILL_ENCHANTING);
    uint32 room = SelfCareRules::Room(enchanter->GetFreeInventorySlotCount(ItemSearchLocation::Inventory));
    for (Player* b : all)
        ForEachBagItem(b, [&](Item* it)
        {
            if (!Tradeable(it) || GuildOrders::Holds(b->GetGUID().GetCounter(), it->GetEntry()) || !EnchantDesk::Spare(it, users, skill, true))
                return;
            Line l = MakeLine(b, it, 1);
            l.target = low;
            l.run = b == enchanter || room > 0;
            l.reason = l.run ? "trade" : "room";
            if (l.run && b != enchanter)
                --room;
            plan.lines.push_back(std::move(l));
        });
    return plan.lines.empty() ? "nospare" : nullptr;
}

// QUEST_SHARE: what a bot carries over its own quest need goes to the bots whose quests still miss it (smallest gap first).
char const* PlanQuestShare(WorldSession* sess, Plan& plan)
{
    if (!QuestShareOn())
        return "noaction";
    std::vector<Player*> const group = GroupBots(sess);
    if (group.empty())
        return "nogroup";
    plan.bots = uint32(group.size());
    std::set<uint32> entries;
    for (Player* b : group)
        for (uint16 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
            if (Quest const* q = sObjectMgr->GetQuestTemplate(b->GetQuestSlotQuestId(slot)))
                for (QuestObjective const& o : q->GetObjectives())
                    if (o.Type == QUEST_OBJECTIVE_ITEM && o.ObjectID > 0)
                        entries.insert(uint32(o.ObjectID));
    for (uint32 entry : entries)
    {
        std::map<uint64, uint32> missing, surplus;
        std::map<uint64, std::vector<Item*>> free_stacks;
        for (Player* b : group)
        {
            uint64 const low = b->GetGUID().GetCounter();
            uint32 const need = QuestNeed(b, entry), have = b->GetItemCount(entry, true);
            if (need > have)
                missing[low] = need - have;
            uint32 tradeable = 0;
            ForEachBagItem(b, [&](Item* it) { if (it->GetEntry() == entry && Tradeable(it)) { tradeable += it->GetCount(); free_stacks[low].push_back(it); } });
            uint32 const over = have > need ? have - need : 0;
            if (std::min(over, tradeable))
                surplus[low] = std::min(over, tradeable);
        }
        while (!missing.empty() && !surplus.empty())
        {
            auto taker = std::min_element(missing.begin(), missing.end(), [](auto const& x, auto const& y)
                { return x.second != y.second ? x.second < y.second : x.first < y.first; });
            auto giver = std::max_element(surplus.begin(), surplus.end(), [](auto const& x, auto const& y)
                { return x.second != y.second ? x.second < y.second : x.first > y.first; });
            Player* tb = BotByLow(taker->first);
            Player* gb = BotByLow(giver->first);
            uint32 n = std::min(taker->second, giver->second);
            if (tb)
            {
                ItemPosCountVec dest;
                uint32 no_space = 0;
                if (tb->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, entry, n, &no_space) != EQUIP_ERR_OK)
                    n = n > no_space ? n - no_space : 0;
            }
            if (!tb || !gb || !n)
            {
                missing.erase(taker);
                continue;
            }
            uint32 left = n;
            for (Item* it : free_stacks[giver->first])
            {
                if (!left)
                    break;
                uint32 const take = std::min(left, it->GetCount());
                Line l = MakeLine(gb, it, take);
                l.target = taker->first;
                l.run = true;
                l.reason = "trade";
                plan.lines.push_back(std::move(l));
                left -= take;
            }
            free_stacks[giver->first].clear();   // one giver's stacks are named once per taker round
            taker->second -= n;
            giver->second -= n;
            if (!taker->second)
                missing.erase(taker);
            if (!giver->second)
                surplus.erase(giver);
        }
    }
    return plan.lines.empty() ? "empty" : nullptr;
}

// Why a stack cannot be handed to its owner ("" = it can).
std::string GetBlock(Player* bot, Item* it, bool mail)
{
    if (it->IsInTrade())
        return "trade";
    if (it->IsNotEmptyBag())
        return "container";
    if (!Tradeable(it))
        return "bound";
    if (mail && (it->GetTemplate()->HasFlag(ITEM_FLAG_CONJURED) || *it->m_itemData->Expiration))
        return "nomail";
    if (Busy(bot->GetGUID().GetCounter()))
        return "reserved";
    return "";
}

// Who gets the things of a GET_ITEMS order: `name` as the player typed it. By mail any character of your faction; by trade a player of your
// group, one who stands near you, or one of your own bots in the group.
char const* FindReceiver(WorldSession* sess, std::string name, bool mail, Plan& plan)
{
    Player* me = sess->GetPlayer();
    if (!normalizePlayerName(name))
        return "noname";
    CharacterCacheEntry const* info = sCharacterCache->GetCharacterCacheByName(name);
    if (!info)
        return "noname";
    plan.to = info->Guid;
    plan.to_name = name;
    if (plan.to == me->GetGUID())
        return nullptr;
    if (me->GetTeam() != Player::TeamForRace(info->Race))
        return "faction";
    if (mail)
        return nullptr;
    Player* p = ObjectAccessor::FindConnectedPlayer(plan.to);
    if (!p || !p->IsInWorld())
        return "tooffline";
    if (Services::SessionMgr().IsHeadless(plan.to))
    {
        std::vector<Player*> const mine = GroupBots(sess, true);
        plan.to_bot = true;
        return std::find(mine.begin(), mine.end(), p) != mine.end() ? nullptr : "notmine";
    }
    Group const* g = me->GetGroup();
    if (!(g && g->IsMember(plan.to)) && !(p->GetMap() == me->GetMap() && me->IsWithinDistInMap(p, kOutsiderYd)))
        return "notnear";
    return nullptr;
}

// GET_ITEMS <entry[:count],...>|<trade/mail>|<name, empty = the asking player>|<only this bot's, 0 = all>: the picked items go to that player. What a bot's own quests need stays with it;
// of a wanted count the bot with the most gives first (the fewest trades).
char const* PlanGet(WorldSession* sess, std::vector<std::string> const& f, Plan& plan)
{
    if (!GetOn())
        return "noaction";
    std::optional<std::vector<RG::Want>> const wants = RG::ParseWants(f.size() > 3 ? f[3] : std::string());
    std::optional<RG::Mode> const mode = RG::ParseMode(f.size() > 4 ? f[4] : std::string());
    if (!wants || !mode)
        return RI::Answer::BadArgs;
    if (wants->empty())
        return "empty";
    if (wants->size() > kMaxIds)
        return "toomany";
    std::vector<Player*> const group = GroupBots(sess, true);
    if (group.empty())
        return "nogroup";
    plan.bots = uint32(group.size());
    plan.mail = *mode == RG::Mode::Mail;
    plan.bank = *mode == RG::Mode::Bank;
    Player* const me = sess->GetPlayer();
    if (plan.bank)
    {
        if (!GuildOrders::GuildBank())
            return "noaction";
        if (!me->GetGuildId())
            return "noguild";
        GuildBankStock::Refresh(me, true);
        if (GuildBankStock::Known(me) && !GuildBankStock::HasTab(me))
            return "nobanktab";
    }
    plan.to = sess->GetPlayer()->GetGUID();
    plan.to_name = sess->GetPlayer()->GetName();
    if (!plan.bank && f.size() > 5 && !f[5].empty())
        if (char const* why = FindReceiver(sess, f[5].substr(0, 48), plan.mail, plan))
            return why;
    uint64 const only = ParseU64(f, 6);
    uint64 const to = plan.to.GetCounter();
    uint32 mails = 0;
    std::map<uint64, uint64> postage;   // bot -> what its planned mails cost
    for (RG::Want const& want : *wants)
    {
        struct Held { Player* bot = nullptr; std::vector<Item*> stacks; };
        std::map<uint64, Held> held;
        std::vector<RP::Holder> holders;
        uint64 all = 0;
        for (Player* bot : group)
        {
            uint64 const low = bot->GetGUID().GetCounter();
            if ((!plan.bank && low == to) || (only && low != only))
                continue;   // what the receiver itself carries stays there
            uint32 in_bags = 0, free = 0;
            std::vector<Item*> stacks;
            ForEachBagItem(bot, [&](Item* it)
            {
                if (it->GetEntry() != want.entry)
                    return;
                in_bags += it->GetCount();
                std::string why = GetBlock(bot, it, plan.mail);
                if (why.empty() && plan.bank && bot->GetGuildId() != me->GetGuildId())
                    why = "noguild";
                if (why.empty())
                {
                    free += it->GetCount();
                    stacks.push_back(it);
                }
                else
                {
                    Line l = MakeLine(bot, it, it->GetCount());
                    l.reason = why;
                    plan.lines.push_back(std::move(l));
                }
            });
            uint32 const give = RG::Givable(in_bags, free, QuestNeed(bot, want.entry));
            if (give < free)
            {
                Line l = MakeLine(bot, stacks.front(), free - give);
                l.reason = "need";
                plan.lines.push_back(std::move(l));
            }
            if (!give)
                continue;
            all += give;
            holders.push_back(RP::Holder{ low, give });
            held[low] = { bot, std::move(stacks) };
        }
        for (RP::Take const& take : RP::Allocate(want.count ? want.count : all, holders).takes)
        {
            Held const& h = held[take.bot];
            std::vector<uint32> counts;
            for (Item const* it : h.stacks)
                counts.push_back(it->GetCount());
            std::vector<uint32> const picked = RG::PickStacks(uint32(take.count), counts);
            for (size_t i = 0; i < picked.size(); ++i)
            {
                if (!picked[i])
                    continue;
                Line l = MakeLine(h.bot, h.stacks[i], picked[i]);
                l.target = plan.bank ? 0 : to;
                l.reason = plan.mail ? "mail" : plan.bank ? "bank" : "trade";
                l.run = true;
                if (plan.mail)
                {
                    uint64& cost = postage[take.bot];
                    if (mails >= kMaxMails)
                    {
                        l.run = false;
                        l.reason = "mails";
                    }
                    else if (!h.bot->HasEnoughMoney(cost + kPostage))
                    {
                        l.run = false;
                        l.reason = "postage";
                    }
                    else
                    {
                        cost += kPostage;
                        ++mails;
                    }
                }
                plan.lines.push_back(std::move(l));
            }
        }
    }
    return plan.lines.empty() ? "empty" : nullptr;
}

// ---- runs ----------------------------------------------------------------------------------------------------------------
enum class Kind : uint8 { Sell, Delete, Give, Hand, Mail, Bank };   // Hand and Mail: GET_ITEMS, to a player (the owner or whom he named)

struct Task
{
    uint32 id = 0;
    Kind kind = Kind::Sell;
    uint64 bot = 0;
    uint64 partner = 0;
    uint32 entry = 0;
    uint32 planned = 0;
    uint32 done = 0;
    uint64 copper = 0;
    std::string state = "planned";
    std::string reason;
    std::vector<Line> lines;
    bool equip = false;
    bool plain = false;      // Give: the player's own wish (GET_ITEMS to a bot), whether the taker needs it or not
    uint32 started_ms = 0;
    uint32 wait_until = 0;
    uint32 last_move = 0;
    uint32 apart_ms = 0;     // waits since for the two to come together (0 = does not)
    ObjectGuid vendor;
    uint64 copper_before = 0;
    uint32 count_before = 0;
    uint64 handed = 0;       // the item guid in the trade
    bool over() const { return state == "done" || state == "skipped" || state == "failed" || state == "cancelled"; }
};

struct Job
{
    uint32 plan = 0;
    uint32 account = 0;
    ObjectGuid owner;
    ObjectGuid to;             // GET_ITEMS: who gets the things
    std::string to_name;
    std::string action;
    std::vector<Task> tasks;
    bool told_end = false;
    bool sequential = false;   // hand-overs: one after the other
    bool automatic = false;
    bool over() const { return std::all_of(tasks.begin(), tasks.end(), [](Task const& t) { return t.over(); }); }
};

std::map<uint32, Job> g_jobs;   // by plan id
std::map<uint32, uint32> g_last_plan;   // account -> the plan its last run came from

bool BotInJobs(uint64 low)
{
    for (auto const& [id, job] : g_jobs)
        for (Task const& t : job.tasks)
            if (!t.over() && t.state != "planned" && (t.bot == low || t.partner == low))
                return true;
    return false;
}

void Hold(uint64 low, uint32 now)
{
    if (BotAI* ai = Services::Registry().ai(BotId(low)))
        ai->enter_manual(BotAI::OwnerCommand::Stay, ObjectGuid::Empty, now, kTaskTimeoutMs + 10000);
}

void Release(uint64 low)
{
    if (BotAI* ai = Services::Registry().ai(BotId(low)))
        ai->exit_manual();
}

void Finish(Job& job, Task& t, char const* state, std::string reason)
{
    t.state = state;
    t.reason = std::move(reason);
    if (t.kind == Kind::Give)
    {
        RI::DisarmTransfer(t.bot);
        if (Player* g = BotByLow(t.bot); g && g->GetTradeData())
            g->TradeCancel(true);
        Release(t.partner);
    }
    if (t.kind == Kind::Hand && t.state != "skipped")
        if (Player* b = BotByLow(t.bot); b && b->GetTradeData() && b->GetTradeData()->GetTrader() &&
            b->GetTradeData()->GetTrader()->GetGUID() == job.to)
            b->TradeCancel(true);
    if (t.kind != Kind::Mail && t.kind != Kind::Delete)   // neither held the bot
        Release(t.bot);
    Tell(job.owner, t.bot, fmt::format("{}:{}:{}:{}:{}", job.plan, t.id, t.state, t.done, t.reason));
    TC_LOG_INFO("playerbot.v2", "[group_orders] plan {} task {} bot {} -> {} {} ({}/{})", job.plan, t.id, t.bot, t.state, t.reason, t.done,
        t.planned);
}

void SetState(Job& job, Task& t, char const* state)
{
    if (t.state == state)
        return;
    t.state = state;
    Tell(job.owner, t.bot, fmt::format("{}:{}:{}:{}:", job.plan, t.id, t.state, t.done));
}

char const* StateBlock(Player* bot)
{
    if (!bot->IsAlive()) return "dead";
    if (bot->IsInCombat()) return "combat";
    if (bot->IsInFlight()) return "flight";
    return nullptr;
}

Creature* FindVendor(Player* bot)
{
    std::list<Creature*> found;
    FindCreatureOptions opt;
    opt.IgnorePhases = false;
    bot->GetCreatureListWithOptionsInGrid(found, kVendorSearch, opt);
    Creature* best = nullptr;
    for (Creature* c : found)
        if (c->IsAlive() && c->HasNpcFlag(UNIT_NPC_FLAG_VENDOR) && !c->IsHostileTo(bot) && (!best || bot->GetDistance(c) < bot->GetDistance(best)))
            best = c;
    return best;
}

// The item of a line as the plan saw it, or null when it moved, changed or shrank.
Item* LineItem(Player* bot, Line const& l)
{
    Item* it = bot->GetItemByGuid(ObjectGuid::Create<HighGuid::Item>(l.item));
    if (!it || it->GetEntry() != l.entry || it->GetCount() < l.count || it->IsInTrade())
        return nullptr;
    RI::Place const p = PlaceOf(it);
    if (RI::AreaOf(p.container) != RI::Area::Bags || p.container == RI::Wire::EQUIPMENT)
        return nullptr;
    return it;
}

void StepSell(Job& job, Task& t, Player* bot, uint32 now)
{
    if (t.state == "planned")
    {
        Creature* v = FindVendor(bot);
        if (!v)
            return Finish(job, t, "skipped", "novendor");
        t.vendor = v->GetGUID();
        t.started_ms = now;
        Hold(t.bot, now);
        SetState(job, t, "moving");
    }
    if (t.state == "moving")
    {
        Creature* v = ObjectAccessor::GetCreature(*bot, t.vendor);
        if (!v || !v->IsAlive())
            return Finish(job, t, "failed", "novendor");
        if (!bot->IsWithinDistInMap(v, INTERACTION_DISTANCE - 0.5f))
        {
            if (now - t.last_move >= kMoveRepeatMs)
            {
                t.last_move = now;
                Push(bot, MoveToIntent{ v->GetPositionX(), v->GetPositionY(), v->GetPositionZ(), /*run=*/true });
            }
            return;
        }
        if (bot->IsMounted())
            Push(bot, DismountIntent{});
        t.copper_before = bot->GetMoney();
        t.count_before = 0;
        uint32 queued = 0;
        for (Line const& l : t.lines)
        {
            Item* it = LineItem(bot, l);
            if (!it)
                continue;
            t.count_before += it->GetCount();
            uint8 const n = l.count >= it->GetCount() ? 0 : uint8(std::min<uint32>(l.count, 255));   // 0 = the whole stack
            Push(bot, VendorSellIntent{ t.vendor, it->GetBagSlot(), it->GetSlot(), n });
            ++queued;
        }
        if (!queued)
            return Finish(job, t, "skipped", "changed");
        t.wait_until = now + kSellWaitMs;
        SetState(job, t, "working");
        return;
    }
    if (t.state == "working" && now >= t.wait_until)
    {
        uint32 sold = 0;
        for (Line const& l : t.lines)
        {
            Item* it = bot->GetItemByGuid(ObjectGuid::Create<HighGuid::Item>(l.item));
            uint32 const left = it && it->GetEntry() == l.entry ? it->GetCount() : 0;
            uint32 const before = std::min(l.stack, std::max(l.count, left));
            sold += before > left ? std::min(before - left, l.count) : 0;
        }
        uint64 const money = bot->GetMoney();
        t.copper = money > t.copper_before ? money - t.copper_before : 0;
        t.done = sold;
        if (!sold)
            return Finish(job, t, "failed", "refused");
        Finish(job, t, "done", sold < t.planned ? fmt::format("partial:{}:changed", sold) : std::string());
    }
}

// Destroys the items of the plan where the bot stands, as a player does who drops them out of the bags. Every one is looked at again
// first: a quest taken since the preview keeps what it needs. The log names each of them, there is no other trace.
void StepDelete(Job& job, Task& t, Player* bot)
{
    uint32 gone = 0;
    for (Line const& l : t.lines)
    {
        Item* it = LineItem(bot, l);
        if (!it || !DeleteBlock(bot, it, {}, false).empty())
            continue;
        uint32 const need = QuestNeed(bot, l.entry);
        if (need && bot->GetItemCount(l.entry, true) < need + l.count)
            continue;
        TC_LOG_INFO("playerbot.v2", "[group_orders] plan {}: {} deletes {} x{} (entry {}, quality {}, guid {}) for player {}", job.plan, bot->GetName(),
            it->GetTemplate()->GetName(DEFAULT_LOCALE), l.count, l.entry, uint32(it->GetQuality()), l.item, job.owner.ToString());
        uint32 n = l.count;
        bot->DestroyItemCount(it, n, true);
        gone += l.count;
    }
    t.done = gone;
    if (!gone)
        return Finish(job, t, "skipped", "changed");
    Finish(job, t, "done", gone < t.planned ? fmt::format("partial:{}:changed", gone) : std::string());
}

// Splits exactly `count` of a stack into an empty bag slot of its owner; the new stack, or null and why ("room", "mismatch").
Item* SplitOff(Player* bot, Item* it, uint32 count, char const*& why)
{
    uint32 const entry = it->GetEntry();
    uint16 dst = 0;
    bool found = false;
    uint8 const pack = bot->GetInventorySlotCount();
    for (uint8 s = 0; s < pack && !found; ++s)
        if (!bot->GetItemByPos(INVENTORY_SLOT_BAG_0, uint8(INVENTORY_SLOT_ITEM_START + s)))
        {
            dst = uint16((INVENTORY_SLOT_BAG_0 << 8) | (INVENTORY_SLOT_ITEM_START + s));
            found = true;
        }
    for (uint8 b = INVENTORY_SLOT_BAG_START; b < INVENTORY_SLOT_BAG_END && !found; ++b)
        if (Bag* bag = bot->GetBagByPos(b))
            for (uint32 s = 0; s < bag->GetBagSize() && !found; ++s)
                if (!bag->GetItemByPos(uint8(s)))
                {
                    dst = uint16((uint16(b) << 8) | s);
                    found = true;
                }
    if (!found)
    {
        why = "room";
        return nullptr;
    }
    bot->SplitItem(it->GetPos(), dst, count);
    Item* part = bot->GetItemByPos(dst);
    if (!part || part->GetEntry() != entry || part->GetCount() != count)
    {
        why = "mismatch";
        return nullptr;
    }
    return part;
}

// The two are close enough to begin. Else neither is held: they follow the player and meet at him. Walking to one far off, whom the job
// itself kept standing, ran a giver up and down at a mine the pathfinder found no way into (Rosalie and Freya, 860 yards, 2026-12-27).
// False: not yet, or the task is over.
bool Together(Job& job, Task& t, Player* giver, Player* taker, uint32 now)
{
    if (giver->GetMap() == taker->GetMap() && giver->IsWithinDistInMap(taker, kMeetYd))
        return true;
    if (!t.apart_ms)
    {
        t.apart_ms = std::max(now, 1u);
        TC_LOG_INFO("playerbot.v2", "[group_orders] plan {} task {}: {} waits for {} to come near", job.plan, t.id, giver->GetName(), taker->GetName());
    }
    else if (now - t.apart_ms > kMeetWaitMs)
        Finish(job, t, "skipped", "far");
    return false;
}

void StepGive(Job& job, Task& t, Player* giver, uint32 now)
{
    if (t.partner == t.bot)   // DISENCHANT_ALL: the enchanter's own piece is where it shall be
    {
        Item* it = LineItem(giver, t.lines.front());
        if (!it || !Tradeable(it))
            return Finish(job, t, "skipped", "changed");
        t.handed = it->GetGUID().GetCounter();
        t.done = it->GetCount();
        return Finish(job, t, "done", "");
    }
    Player* taker = BotByLow(t.partner);
    if (!taker || !StillGroupBot(job.owner, taker))
        return Finish(job, t, "skipped", "left");
    if (char const* b = StateBlock(taker))
        return Finish(job, t, "skipped", b);
    Line const& l = t.lines.front();
    if (t.state == "planned")
    {
        if (BotInJobs(t.partner))
            return;   // the taker is still busy with another hand-over
        Item* it = LineItem(giver, l);
        if (!it || !Tradeable(it))
            return Finish(job, t, "skipped", it ? "bound" : "changed");
        // still wanted?
        if (!t.plain && (t.equip ? UpgradeGain(taker, it) <= 0 : QuestMissing(taker, l.entry) == 0))
            return Finish(job, t, "skipped", t.equip ? "noupgrade" : "nothing");
        if (!t.plain && !t.equip && UpgradeGain(giver, it) > 0)
            return Finish(job, t, "skipped", "own");
        if (!Together(job, t, giver, taker, now))
            return;
        t.started_ms = now;
        Hold(t.bot, now);
        Hold(t.partner, now);
        SetState(job, t, "moving");
    }
    if (t.state == "moving")
    {
        if (giver->GetMap() != taker->GetMap())
            return Finish(job, t, "skipped", "far");
        if (!giver->IsWithinDistInMap(taker, TRADE_DISTANCE - 2.0f))
        {
            if (now - t.last_move >= kMoveRepeatMs)
            {
                t.last_move = now;
                Push(giver, MoveToIntent{ taker->GetPositionX(), taker->GetPositionY(), taker->GetPositionZ(), /*run=*/true });
            }
            return;
        }
        if (giver->GetTradeData() || taker->GetTradeData())
            return;   // wait for another trade to end (the timeout covers a stuck one)
        Item* it = LineItem(giver, l);
        if (!it || !Tradeable(it))
            return Finish(job, t, "skipped", "changed");
        uint32 const count = std::min(l.count, it->GetCount());
        {
            ItemPosCountVec dest;
            if (taker->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, l.entry, count) != EQUIP_ERR_OK)
                return Finish(job, t, "skipped", "room");
        }
        if (count < it->GetCount())
        {
            char const* why = nullptr;
            it = SplitOff(giver, it, count, why);
            if (!it)
                return Finish(job, t, std::string(why) == "room" ? "skipped" : "failed", why);
        }
        t.handed = it->GetGUID().GetCounter();
        t.count_before = taker->GetItemCount(l.entry, false);
        RI::ArmTransfer(t.bot, t.partner, now);
        TradeShop::StoreGift(giver, taker->GetGUID(), { it->GetGUID() });
        WorldPacket packet(CMSG_INITIATE_TRADE);
        WorldPackets::Trade::InitiateTrade init(std::move(packet));
        init.Guid = taker->GetGUID();
        giver->GetSession()->HandleInitiateTradeOpcode(init);
        if (!giver->GetTradeData())
            return Finish(job, t, "failed", "refused");
        t.wait_until = now + kTradeWaitMs;
        SetState(job, t, "working");
        return;
    }
    if (t.state == "working")
    {
        uint32 const now_count = taker->GetItemCount(l.entry, false);
        uint32 const got = now_count > t.count_before ? now_count - t.count_before : 0;
        if (got < std::min(l.count, 1u))
        {
            if (now >= t.wait_until)
                return Finish(job, t, "failed", "refused");
            return;
        }
        t.done = got;
        RI::DisarmTransfer(t.bot);
        if (job.action == "DISENCHANT")
            EnchantDesk::Mark(t.partner, t.handed);
        if (!t.equip)
            return Finish(job, t, "done", "");
        // put it on: the game's own equip, into the slot it would choose
        Item* it = taker->GetItemByGuid(ObjectGuid::Create<HighGuid::Item>(t.handed));
        if (!it)
            ForEachBagItem(taker, [&](Item* x) { if (!it && x->GetEntry() == l.entry) it = x; });
        if (!it)
            return Finish(job, t, "failed", "equip");
        uint8 const slot = taker->FindEquipSlot(it, NULL_SLOT, true);
        uint16 dest = 0;
        if (slot == NULL_SLOT || taker->CanEquipItem(slot, dest, it, true) != EQUIP_ERR_OK)
            return Finish(job, t, "failed", "equip");
        Push(taker, EquipItemIntent{ it->GetBagSlot(), it->GetSlot(), slot });
        t.state = "equipping";
        t.entry = l.entry;
        t.wait_until = now + 2000;
        t.count_before = slot;
        return;
    }
    if (t.state == "equipping" && now >= t.wait_until)
    {
        Item const* worn = taker->GetItemByPos(INVENTORY_SLOT_BAG_0, uint8(t.count_before));
        if (worn && worn->GetEntry() == l.entry)
            return Finish(job, t, "done", "");
        Finish(job, t, "failed", "equip");
    }
}

// How many of the task's items the bot carries in its bags now.
uint32 CountOf(Player* bot, Task const& t)
{
    std::set<uint32> entries;
    for (Line const& l : t.lines)
        entries.insert(l.entry);
    uint32 n = 0;
    for (uint32 e : entries)
        n += bot->GetItemCount(e, false);
    return n;
}

void FinishGet(Job& job, Task& t, uint32 now_count, char const* nothing)
{
    t.done = std::min(t.planned, t.count_before > now_count ? t.count_before - now_count : 0u);
    if (!t.done)
        return Finish(job, t, "failed", nothing);
    Finish(job, t, "done", t.done < t.planned ? fmt::format("partial:{}:changed", t.done) : std::string());
}

// The bot brings up to six stacks to its owner, or the player he named, and opens a trade; nothing changes hands until he accepts.
void StepHand(Job& job, Task& t, Player* bot, uint32 now)
{
    if (!ObjectAccessor::FindConnectedPlayer(job.owner))
        return Finish(job, t, "cancelled", "logout");
    bool const mine = job.to == job.owner;
    Player* me = ObjectAccessor::FindConnectedPlayer(job.to);   // who gets it
    if (!me || !me->IsInWorld())
        return Finish(job, t, t.state == "planned" ? "skipped" : "failed", "tooffline");
    if (t.state == "planned")
    {
        if (BotInJobs(t.bot) || !Together(job, t, bot, me, now))
            return;
        t.started_ms = now;
        Hold(t.bot, now);
        SetState(job, t, "moving");
    }
    if (t.state == "moving")
    {
        if (bot->GetMap() != me->GetMap())
            return Finish(job, t, "skipped", "far");
        if (!bot->IsWithinDistInMap(me, TRADE_DISTANCE - 2.0f))
        {
            if (now - t.last_move >= kMoveRepeatMs)
            {
                t.last_move = now;
                Push(bot, MoveToIntent{ me->GetPositionX(), me->GetPositionY(), me->GetPositionZ(), /*run=*/true });
            }
            return;
        }
        if (bot->GetTradeData() || me->GetTradeData() || StateBlock(me))
            return;   // when you are free again (the timeout covers the rest)
        std::vector<ObjectGuid> gift;
        char const* why = "changed";
        for (Line const& l : t.lines)
        {
            Item* it = LineItem(bot, l);
            if (!it || !Tradeable(it))
                continue;
            ItemPosCountVec dest;
            if (me->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, l.entry, l.count) != EQUIP_ERR_OK)
            {
                why = mine ? "yourroom" : "room";
                continue;
            }
            if (l.count < it->GetCount())
                it = SplitOff(bot, it, l.count, why);
            if (it)
                gift.push_back(it->GetGUID());
        }
        if (gift.empty())
            return Finish(job, t, "skipped", why);
        t.count_before = CountOf(bot, t);
        TradeShop::StoreGift(bot, me->GetGUID(), std::move(gift));
        WorldPacket packet(CMSG_INITIATE_TRADE);
        WorldPackets::Trade::InitiateTrade init(std::move(packet));
        init.Guid = me->GetGUID();
        bot->GetSession()->HandleInitiateTradeOpcode(init);
        if (!bot->GetTradeData())
            return Finish(job, t, "failed", "refused");
        t.wait_until = now + kOwnerTradeMs;
        SetState(job, t, "working");
        return;
    }
    if (t.state == "working")
    {
        if (bot->GetTradeData() && now < t.wait_until)
            return;   // the window is still open
        FinishGet(job, t, CountOf(bot, t), mine ? "declined" : "notaccepted");
    }
}

// The bot mails each stack to its owner, or the character he named, from where it stands, as a guild order does, and pays the postage.
void StepMail(Job& job, Task& t, Player* bot, uint32 now)
{
    if (t.state == "planned")
    {
        if (!ObjectAccessor::FindConnectedPlayer(job.owner))
            return Finish(job, t, "cancelled", "logout");
        t.started_ms = now;
        t.count_before = CountOf(bot, t);
        uint32 queued = 0;
        for (Line const& l : t.lines)
            if (Item* it = LineItem(bot, l); it && Tradeable(it))
                if (Push(bot, MailSendItemIntent{ job.to_name, it->GetGUID(), l.count < it->GetCount() ? l.count : 0, 0, 0,
                        "Your items", "From the raid inventory." }))
                    ++queued;
        if (!queued)
            return Finish(job, t, "skipped", "changed");
        t.wait_until = now + kMailWaitMs;
        SetState(job, t, "working");
        return;
    }
    uint32 const left = CountOf(bot, t);
    if (now >= t.wait_until || t.count_before >= left + t.planned)
        FinishGet(job, t, left, "refused");
}

// GET_ITEMS into the guild bank: the bot walks to a vault near it and puts its stacks in, one after the other. The bank says nothing
// back; the bags tell what went in. The rank's right to put things in is the game's own check, read before for the reason.
void StepBank(Job& job, Task& t, Player* bot, uint32 now)
{
    if (t.state == "planned")
    {
        GameObject const* vault = bot->FindNearestGameObjectOfType(GAMEOBJECT_TYPE_GUILD_BANK, kVendorSearch);
        if (!vault)
            return Finish(job, t, "skipped", "novault");
        GuildBankStock::Refresh(bot, true);
        t.vendor = vault->GetGUID();
        t.started_ms = now;
        Hold(t.bot, now);
        SetState(job, t, "moving");
    }
    if (t.state == "moving")
    {
        GameObject const* vault = ObjectAccessor::GetGameObject(*bot, t.vendor);
        if (!vault)
            return Finish(job, t, "failed", "novault");
        if (!bot->IsWithinDistInMap(vault, INTERACTION_DISTANCE - 0.5f))
        {
            if (now - t.last_move >= kMoveRepeatMs)
            {
                t.last_move = now;
                Push(bot, MoveToIntent{ vault->GetPositionX(), vault->GetPositionY(), vault->GetPositionZ(), /*run=*/true });
            }
            return;
        }
        if (!GuildBankStock::Known(bot))
            return;
        int const tab = GuildBankStock::TabFor(bot, uint32(t.lines.size()));
        if (tab < 0)
            return Finish(job, t, "skipped", GuildBankStock::HasTab(bot) ? "bankright" : "nobanktab");
        if (bot->IsMounted())
            Push(bot, DismountIntent{});
        t.count_before = CountOf(bot, t);
        uint32 queued = 0;
        for (Line const& l : t.lines)
            if (Item* it = LineItem(bot, l); it && Tradeable(it))
                if (Push(bot, GuildBankDepositItemIntent{ t.vendor, uint8(tab), NULL_SLOT, it->GetBagSlot(), it->GetSlot(), std::min(l.count, it->GetCount()) }))
                    ++queued;
        if (!queued)
            return Finish(job, t, "skipped", "changed");
        t.wait_until = now + kMailWaitMs;
        SetState(job, t, "working");
        return;
    }
    uint32 const left = CountOf(bot, t);
    if (now >= t.wait_until || t.count_before >= left + t.planned)
    {
        GuildBankStock::Refresh(bot, true);
        FinishGet(job, t, left, "refused");
    }
}

void StepJob(Job& job, uint32 now)
{
    bool const enabled = ActionOn(job.action);
    for (Task& t : job.tasks)
    {
        if (t.over())
            continue;
        if (!enabled)
        {
            Finish(job, t, "cancelled", "off");
            continue;
        }
        Player* bot = BotByLow(t.bot);
        if (!bot || !StillGroupBot(job.owner, bot))
        {
            Finish(job, t, "skipped", "left");
            continue;
        }
        if (char const* b = StateBlock(bot))
        {
            Finish(job, t, t.state == "planned" ? "skipped" : "failed", b);
            continue;
        }
        if (t.state != "planned" && now - t.started_ms > kTaskTimeoutMs)
        {
            Finish(job, t, "failed", "timeout");
            continue;
        }
        if (t.state == "planned" && (t.kind == Kind::Sell || t.kind == Kind::Delete || t.kind == Kind::Mail || t.kind == Kind::Bank) && BotInJobs(t.bot))
            continue;   // its earlier task first
        if (t.kind == Kind::Sell)
            StepSell(job, t, bot, now);
        else if (t.kind == Kind::Delete)
            StepDelete(job, t, bot);
        else if (t.kind == Kind::Hand)
            StepHand(job, t, bot, now);
        else if (t.kind == Kind::Mail)
            StepMail(job, t, bot, now);
        else if (t.kind == Kind::Bank)
            StepBank(job, t, bot, now);
        else
            StepGive(job, t, bot, now);
        if (job.sequential && !t.over())
            break;   // hand-overs one at a time: the next one sees the result of this one
    }
    if (job.over() && !job.told_end)
    {
        job.told_end = true;
        // Everything is there: he begins. Not after "Stop" or a logout: a piece taken apart is gone for good.
        if (job.action == "DISENCHANT_ALL" && std::none_of(job.tasks.begin(), job.tasks.end(), [](Task const& t) { return t.state == "cancelled"; }))
        {
            std::set<uint64> pieces;
            for (Task const& t : job.tasks)
                if (t.state == "done" && t.handed)
                    pieces.insert(t.handed);
            if (Player* enchanter = BotByLow(job.tasks.front().partner))
                EnchantDesk::TakeApart(enchanter, job.owner, std::move(pieces));
        }
        Tell(job.owner, 0, fmt::format("{}:end", job.plan));
    }
}

uint32 StartJob(Plan& plan, bool automatic)
{
    Job job;
    job.plan = plan.id;
    job.account = plan.account;
    job.owner = plan.owner;
    job.to = plan.to;
    job.to_name = plan.to_name;
    job.action = plan.action;
    job.automatic = automatic;
    bool const del = plan.action == "DELETE_ONE" || plan.action == "DELETE_ITEMS";
    bool const get = plan.action == "GET_ITEMS" || plan.action == "HAND_BACK";
    bool const hand = get && !plan.mail && !plan.bank && !plan.to_bot;   // one trade window after the other, up to six stacks in each
    bool const plain = plan.action == "SUPPLY_SHARE" || plan.action == "DISENCHANT" || plan.action == "DISENCHANT_ALL";
    job.sequential = plain || plan.action == "GEAR_SHARE" || plan.action == "QUEST_SHARE" || (get && !plan.mail && !plan.bank);
    uint32 next = 1;
    if (!job.sequential || hand)
    {
        std::map<uint64, size_t> by_bot;
        for (Line const& l : plan.lines)
        {
            if (!l.run)
                continue;
            auto it = by_bot.find(l.bot);
            if (it == by_bot.end() || (hand && job.tasks[it->second].lines.size() >= RG::kTradeSlots))
            {
                Task t;
                t.id = next++;
                t.kind = del ? Kind::Delete : !get ? Kind::Sell : hand ? Kind::Hand : plan.bank ? Kind::Bank : Kind::Mail;
                t.bot = l.bot;
                t.entry = l.entry;
                by_bot[l.bot] = job.tasks.size();
                job.tasks.push_back(std::move(t));
                it = by_bot.find(l.bot);
            }
            Task& t = job.tasks[it->second];
            t.planned += l.count;
            t.lines.push_back(l);
        }
    }
    else
        for (Line const& l : plan.lines)
        {
            if (!l.run)
                continue;
            Task t;
            t.id = next++;
            t.kind = Kind::Give;
            t.bot = l.bot;
            t.partner = l.target;
            t.entry = l.entry;
            t.planned = l.count;
            t.equip = plan.action == "GEAR_SHARE";
            t.plain = get || plain;
            t.lines.push_back(l);
            job.tasks.push_back(std::move(t));
        }
    uint32 const n = uint32(job.tasks.size());
    g_last_plan[plan.account] = plan.id;
    g_jobs[plan.id] = std::move(job);
    return n;
}

// ---- handlers ------------------------------------------------------------------------------------------------------------
void HandleCaps(WorldSession* sess, uint32 seq, AddonRemote::Wire const& wire)
{
    auto reply = [&](char const* state, uint32 bots, std::string const& actions)
    {
        wire.send(sess, seq, kCapsResp, { std::to_string(kProtocol), state, std::to_string(bots), actions, QuestLootOn() ? "1" : "0",
            std::to_string(kMaxIds) });
    };
    if (!On())
        return reply(RI::Answer::Off, 0, "");
    std::string actions;
    for (char const* a : { "SELL_ONE", "SELL_ALL", "GEAR_SHARE", "QUEST_SHARE", "DELETE_ONE", "DELETE_ITEMS", "GET_ITEMS", "SEND_ITEMS", "GO_LOOT", "FISH_HERE", "BANK_ITEMS", "DISENCHANT_ALL" })
        if (ActionOn(a))
            actions += (actions.empty() ? "" : ",") + std::string(a);
    std::vector<Player*> const group = GroupBots(sess, true);
    reply(group.empty() ? "nogroup" : RI::Answer::Ok, uint32(group.size()), actions);
}

// GROUP_LOOT <token>|<once/on/off/state>
void HandleLoot(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    std::string const token = !f.empty() ? f[0].substr(0, 32) : std::string();
    std::string const what = f.size() > 1 ? f[1] : std::string();
    Player* me = sess->GetPlayer();
    char const* answer = RI::Answer::Ok;
    if (!On() || !GoLoot::Enabled())
        answer = RI::Answer::Off;
    else if (!me || !me->IsInWorld() || (what != "once" && what != "on" && what != "off" && what != "state"))
        answer = RI::Answer::BadArgs;
    else if (!g_act_gate.Allow(sess->GetAccountId(), GameTime::GetGameTimeMS()))
        answer = RI::Answer::Busy;
    else if (what == "off")
        GoLoot::Stop(me->GetGUID());
    else if (what != "state")
        if (char const* why = GoLoot::Start(me, what == "on"); why && *why)
            answer = why;
    GoLoot::Info const i = me ? GoLoot::Get(me->GetGUID()) : GoLoot::Info{};
    wire.send(sess, seq, kLootResp, { wire.escape(token), answer, i.on ? "1" : "0", std::to_string(i.running), std::to_string(i.corpses) });
}

void PushFish(ObjectGuid player, char const* why, uint32 caught, uint32 want)
{
    if (Player* me = ObjectAccessor::FindConnectedPlayer(player); me && me->GetSession() && g_wire.push)
        g_wire.push(me->GetSession(), "info", "0", "fish", fmt::format("{}:{}:{}", why, caught, want));
}

void HandleFish(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    std::string const token = !f.empty() ? f[0].substr(0, 32) : std::string();
    std::string const what = f.size() > 1 ? f[1] : std::string();
    Player* me = sess->GetPlayer();
    char const* answer = RI::Answer::Ok;
    FishJobs::OnOver(&PushFish);
    if (!On() || !FishJobs::HereEnabled())
        answer = RI::Answer::Off;
    else if (!me || !me->IsInWorld() || (what != "on" && what != "off" && what != "state"))
        answer = RI::Answer::BadArgs;
    else if (!g_act_gate.Allow(sess->GetAccountId(), GameTime::GetGameTimeMS()))
        answer = RI::Answer::Busy;
    else if (what == "off")
        FishJobs::Stop(me->GetGUID(), "stopped");
    else if (what == "on")
        if (char const* why = FishJobs::Start(me, uint32(std::min<uint64>(ParseU64(f, 2), FishRules::kMaxWant))); why && *why)
            answer = why;
    FishJobs::Info const i = me ? FishJobs::State(me->GetGUID()) : FishJobs::Info{};
    wire.send(sess, seq, kFishResp, { wire.escape(token), answer, i.on ? "1" : "0", std::to_string(i.bots), std::to_string(i.caught), std::to_string(i.want) });
}

void HandleInv(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    uint32 const page = std::max<uint32>(1, uint32(ParseU64(f, 0)));
    if (!g_req_gate.Allow(sess->GetAccountId(), GameTime::GetGameTimeMS()))
        return wire.send(sess, seq, kInvResp, { RI::Answer::Busy });
    if (!On())
        return wire.send(sess, seq, kInvResp, { RI::Answer::Off });
    std::vector<Player*> const group = GroupBots(sess, true);
    if (group.empty())
        return wire.send(sess, seq, kInvResp, { "nogroup" });
    struct Agg
    {
        uint32 quality = 0, ilvl = 0, total = 0, sellable = 0, givable = 0;
        std::set<std::string> reasons;
        std::map<uint64, std::pair<uint32, uint32>> per;   // bot -> count, sellable
    };
    std::map<uint32, Agg> items;
    std::vector<std::string> recs;
    for (Player* bot : group)
    {
        uint64 const low = bot->GetGUID().GetCounter();
        recs.push_back(wire.escape(fmt::format("B,{},{},{},{},{}", low, bot->GetName(), bot->GetClass(), bot->GetLevel(),
            bot->GetFreeInventorySlotCount(ItemSearchLocation::Inventory))));
        std::map<uint32, uint32> kept;
        std::map<uint32, std::pair<uint32, uint32>> mine;   // entry -> in the bags, of it tradeable
        ForEachBagItem(bot, [&](Item* it)
        {
            Agg& a = items[it->GetEntry()];
            a.quality = it->GetQuality();
            a.ilvl = std::max(a.ilvl, it->GetItemLevel(bot));
            a.total += it->GetCount();
            auto& own = mine[it->GetEntry()];
            own.first += it->GetCount();
            if (Tradeable(it))
                own.second += it->GetCount();
            auto& per = a.per[low];
            per.first += it->GetCount();
            std::string const why = SaleBlock(bot, it, group, true);
            uint32 sell = 0;
            if (why.empty())
            {
                if (!kept.count(it->GetEntry()))
                    kept[it->GetEntry()] = QuestNeed(bot, it->GetEntry());
                uint32& keep = kept[it->GetEntry()];
                uint32 const k = std::min(keep, it->GetCount());
                keep -= k;
                if (k)
                    a.reasons.insert("need");
                sell = it->GetCount() - k;
            }
            else
                a.reasons.insert(why);
            per.second += sell;
            a.sellable += sell;
        });
        for (auto const& [entry, own] : mine)
            items[entry].givable += RG::Givable(own.first, own.second, QuestNeed(bot, entry));
    }
    for (auto const& [entry, a] : items)
    {
        std::string reasons, per;
        for (std::string const& r : a.reasons)
            reasons += (reasons.empty() ? "" : ":") + r;
        for (auto const& [b, cs] : a.per)
            per += fmt::format("{}{}:{}:{}", per.empty() ? "" : ";", b, cs.first, cs.second);
        recs.push_back(wire.escape(fmt::format("I,{},{},{},{},{},{},{},{},{}", entry, a.quality, a.ilvl, a.total, a.per.size(), a.sellable,
            reasons, per, a.givable)));
    }
    AddonRemote::SendPaged(sess, seq, wire, kInvResp, { RI::Answer::Ok }, { std::to_string(group.size()) }, page, recs);
}

void SendPlan(WorldSession* sess, uint32 seq, AddonRemote::Wire const& wire, Plan const& plan, uint32 page)
{
    std::vector<std::string> recs;
    for (Line const& l : plan.lines)
        recs.push_back(wire.escape(fmt::format("L,{},{},{},{},{},{},{},{},{},{},{},{},{},{}", l.line, l.bot, l.item, l.entry, l.count,
            l.stack, l.container, l.slot, l.target, l.value, l.flags, l.run ? 1 : 0, l.reason, l.variant)));
    uint32 const age = GameTime::GetGameTimeMS() - plan.created_ms;
    AddonRemote::SendPaged(sess, seq, wire, kPlanResp, { wire.escape(plan.request), RI::Answer::Ok, plan.action, std::to_string(plan.id),
        std::to_string(age < kPlanValidMs ? kPlanValidMs - age : 0), std::to_string(plan.bots) }, {}, page, recs);
}

void HandlePlan(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    std::string const request = !f.empty() ? f[0].substr(0, 40) : std::string();
    std::string const action = f.size() > 1 ? f[1] : std::string();
    uint32 const page = std::max<uint32>(1, uint32(ParseU64(f, 2)));
    uint32 const account = sess->GetAccountId();
    uint32 const now = GameTime::GetGameTimeMS();
    auto refuse = [&](char const* answer) { wire.send(sess, seq, kPlanResp, { wire.escape(request), answer }); };
    // the next page of a plan already made for this request
    if (page > 1 || !request.empty())
        for (auto const& [id, p] : g_plans)
            if (p.account == account && p.request == request && !request.empty() && now - p.created_ms < kPlanValidMs)
                return SendPlan(sess, seq, wire, p, page);
    if (!g_req_gate.Allow(account, now))
        return refuse(RI::Answer::Busy);
    if (!On())
        return refuse(RI::Answer::Off);
    if (!sess->GetPlayer())
        return refuse(RI::Answer::BadArgs);
    Plan plan;
    plan.account = account;
    plan.owner = sess->GetPlayer()->GetGUID();
    plan.request = request;
    plan.action = action;
    plan.created_ms = now;
    char const* why = nullptr;
    if (action == "SELL_ONE")
        why = PlanOne(sess, f, plan, false);
    else if (action == "SELL_ALL")
        why = PlanAll(sess, f, plan, false);
    else if (action == "DELETE_ONE")
        why = PlanOne(sess, f, plan, true);
    else if (action == "DELETE_ITEMS")
        why = PlanAll(sess, f, plan, true);
    else if (action == "GEAR_SHARE")
        why = PlanGear(sess, plan);
    else if (action == "QUEST_SHARE")
        why = PlanQuestShare(sess, plan);
    else if (action == "GET_ITEMS")
        why = PlanGet(sess, f, plan);
    else if (action == "DISENCHANT_ALL")
        why = PlanCollect(sess, f, plan);
    else
        why = "noaction";
    if (why)
    {
        TC_LOG_INFO("playerbot.v2", "[group_orders] {}: no plan {}: {}", sess->GetPlayer()->GetName(), action.substr(0, 20), why);
        return refuse(why);
    }
    for (size_t i = 0; i < plan.lines.size(); ++i)
        plan.lines[i].line = uint32(i);
    // forget old plans of this account
    for (auto it = g_plans.begin(); it != g_plans.end();)
        it = (now - it->second.created_ms >= kPlanValidMs * 2) ? g_plans.erase(it) : std::next(it);
    plan.id = g_next_plan++;
    Plan const& stored = g_plans[plan.id] = std::move(plan);
    SendPlan(sess, seq, wire, stored, 1);
}

void HandleRun(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    std::string const token = !f.empty() ? f[0].substr(0, 32) : std::string();
    uint32 const plan_id = uint32(ParseU64(f, 1));
    uint32 const account = sess->GetAccountId();
    uint32 const now = GameTime::GetGameTimeMS();
    auto reply = [&](char const* answer, uint32 tasks)
    {
        wire.send(sess, seq, kRunResp, { wire.escape(token), answer, std::to_string(plan_id), std::to_string(tasks) });
    };
    if (!g_act_gate.Allow(account, now))
        return reply(RI::Answer::Busy, 0);
    if (!g_tokens.Claim(account, token))
        return reply(RI::Answer::Dup, 0);
    auto it = g_plans.find(plan_id);
    if (it == g_plans.end() || it->second.account != account)
        return reply("unknown", 0);
    Plan& plan = it->second;
    if (!ActionOn(plan.action))
        return reply("noaction", 0);
    if (plan.used)
        return reply("used", 0);
    if (now - plan.created_ms >= kPlanValidMs)
        return reply("expired", 0);
    size_t mine = 0;
    for (auto const& [id, job] : g_jobs)
        if (job.account == account && !job.over())
            ++mine;
    if (mine >= kMaxJobs)
        return reply("full", 0);
    plan.used = true;
    uint32 const tasks = StartJob(plan, false);
    if (!tasks)
        return reply("empty", 0);
    TC_LOG_INFO("playerbot.v2", "[group_orders] {}: run plan {} {} ({} tasks)", sess->GetPlayer() ? sess->GetPlayer()->GetName() : "?",
        plan_id, plan.action, tasks);
    reply(RI::Answer::Ok, tasks);
}

void HandleStatus(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    uint32 plan_id = uint32(ParseU64(f, 0));
    uint32 const page = std::max<uint32>(1, uint32(ParseU64(f, 1)));
    uint32 const account = sess->GetAccountId();
    if (!plan_id)
        if (auto l = g_last_plan.find(account); l != g_last_plan.end())
            plan_id = l->second;
    auto it = g_jobs.find(plan_id);
    if (it == g_jobs.end() || it->second.account != account)
        return wire.send(sess, seq, kStatusResp, { "unknown" });
    Job const& job = it->second;
    std::vector<std::string> recs;
    for (Task const& t : job.tasks)
        recs.push_back(wire.escape(fmt::format("T,{},{},{},{},{},{},{},{},{}", t.id, t.bot, t.partner,
            t.state == "equipping" ? "working" : t.state, t.entry, t.planned, t.done, t.copper, t.reason)));
    AddonRemote::SendPaged(sess, seq, wire, kStatusResp, { RI::Answer::Ok, std::to_string(job.plan), job.action,
        job.over() ? "done" : "running" }, {}, page, recs);
}

void HandleCancel(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    std::string const token = !f.empty() ? f[0].substr(0, 32) : std::string();
    uint32 const only = uint32(ParseU64(f, 1));
    uint32 const account = sess->GetAccountId();
    if (!g_act_gate.Allow(account, GameTime::GetGameTimeMS()))
        return wire.send(sess, seq, kCancelResp, { wire.escape(token), RI::Answer::Busy, "0" });
    uint32 stopped = 0;
    for (auto& [id, job] : g_jobs)
    {
        if (job.account != account || (only && id != only))
            continue;
        for (Task& t : job.tasks)
            if (!t.over())
            {
                Finish(job, t, "cancelled", "");
                ++stopped;
            }
    }
    wire.send(sess, seq, kCancelResp, { wire.escape(token), stopped ? RI::Answer::Ok : RI::Answer::State, std::to_string(stopped) });
}

// ---- automatic gear and quest item sharing ------------------------------------------------------------------------------
struct AutoState
{
    uint32 last_run = 0;
    uint32 quiet_since = 0;
    std::string last_key;
};
std::map<uint32, AutoState> g_auto;   // account

void AutoTick(uint32 now)
{
    bool const gear = GearOn() && Services::Config().remote_gearshare_auto();
    bool const quest = QuestShareOn() && Services::Config().remote_questshare_auto();
    bool const supply = SupplyShareOn(), dust = EnchantDesk::AutoOn();
    if (!gear && !quest && !supply && !dust)
    {
        g_auto.clear();
        return;
    }
    std::set<uint32> seen;
    for (auto const& [id, job] : g_jobs)
        if (!job.over())
            seen.insert(job.account);   // one at a time per account
    for (auto const& [guid, owner_player] : ObjectAccessor::GetPlayers())
    {
        Player* me = owner_player;
        if (!me || !me->GetSession() || Services::SessionMgr().IsHeadless(me->GetGUID()) || !me->GetGroup())
            continue;
        uint32 const account = me->GetSession()->GetAccountId();
        if (seen.count(account))
            continue;
        AutoState& st = g_auto[account];
        if (now - st.last_run < kAutoGapMs)
            continue;
        std::vector<Player*> const group = GroupBots(me->GetSession(), supply && SupplyShareAlts());   // each plan picks its own bots
        if (group.empty() || me->IsInCombat())
            continue;
        bool calm = true;
        for (Player* b : group)
            calm = calm && !b->IsInCombat() && b->IsAlive() && !b->IsInFlight() && !BotInJobs(b->GetGUID().GetCounter());
        if (!calm)
        {
            st.quiet_since = 0;
            continue;
        }
        if (!st.quiet_since)
        {
            st.quiet_since = now;
            continue;
        }
        if (now - st.quiet_since < kAutoQuietMs)
            continue;
        st.last_run = now;
        for (char const* action : { "QUEST_SHARE", "GEAR_SHARE", "SUPPLY_SHARE", "DISENCHANT" })   // the quest need goes first
        {
            if ((std::string(action) == "SUPPLY_SHARE" && !supply) || (std::string(action) == "DISENCHANT" && !dust))
                continue;
            if ((std::string(action) == "QUEST_SHARE" && !quest) || (std::string(action) == "GEAR_SHARE" && !gear))
                continue;
            Plan plan;
            plan.account = account;
            plan.owner = me->GetGUID();
            plan.action = action;
            plan.created_ms = now;
            char const* why = plan.action == "QUEST_SHARE" ? PlanQuestShare(me->GetSession(), plan) : plan.action == "GEAR_SHARE" ? PlanGear(me->GetSession(), plan)
                : plan.action == "SUPPLY_SHARE" ? PlanSupplies(me->GetSession(), plan) : PlanDisenchant(me->GetSession(), plan);
            if (why)
                continue;
            std::string key = action;
            for (Line const& l : plan.lines)
                key += fmt::format(";{}>{}:{}", l.item, l.target, l.count);
            if (key == st.last_key)
                continue;   // nothing changed since the last try
            st.last_key = key;
            plan.id = g_next_plan++;
            plan.used = true;
            Plan& stored = g_plans[plan.id] = std::move(plan);
            StartJob(stored, true);
            TC_LOG_INFO("playerbot.v2", "[group_orders] {}: automatic {} (plan {})", me->GetName(), action, stored.id);
            break;
        }
    }
}

} // namespace

bool Busy(uint64 bot_low)
{
    return BotInJobs(bot_low);
}

bool HandOver(Player* to, Player* bot, std::map<uint32, uint32> const& items)
{
    if (!to || !to->GetSession() || !bot || BotInJobs(bot->GetGUID().GetCounter()))
        return false;
    Plan plan;
    plan.account = to->GetSession()->GetAccountId();
    plan.owner = plan.to = to->GetGUID();
    plan.to_name = to->GetName();
    plan.action = "HAND_BACK";
    plan.created_ms = GameTime::GetGameTimeMS();
    plan.bots = 1;
    for (auto [entry, left] : items)
        ForEachBagItem(bot, [&, entry = entry](Item* it)
        {
            if (!left || it->GetEntry() != entry || !Tradeable(it))
                return;
            Line l = MakeLine(bot, it, std::min(left, it->GetCount()));
            l.target = to->GetGUID().GetCounter();
            l.run = true;
            l.reason = "trade";
            left -= l.count;
            plan.lines.push_back(std::move(l));
        });
    if (plan.lines.empty())
        return false;
    plan.id = g_next_plan++;
    plan.used = true;
    Plan& stored = g_plans[plan.id] = std::move(plan);
    StartJob(stored, true);
    return true;
}

bool Handles(std::string const& mtype)
{
    return mtype == kFish || mtype == kCapsReq || mtype == kLoot || mtype == kInvReq || mtype == kPlan || mtype == kRun || mtype == kStatus || mtype == kCancel;
}

void Dispatch(WorldSession* sess, uint32 seq, std::string const& mtype, std::vector<std::string> const& fields,
              AddonRemote::Wire const& wire)
{
    if (!sess || !wire.send || !wire.escape)
        return;
    g_wire = wire;
    if (mtype == kCapsReq)
        HandleCaps(sess, seq, wire);
    else if (mtype == kLoot)
        HandleLoot(sess, seq, fields, wire);
    else if (mtype == kFish)
        HandleFish(sess, seq, fields, wire);
    else if (mtype == kInvReq)
        HandleInv(sess, seq, fields, wire);
    else if (mtype == kPlan)
        HandlePlan(sess, seq, fields, wire);
    else if (mtype == kRun)
        HandleRun(sess, seq, fields, wire);
    else if (mtype == kStatus)
        HandleStatus(sess, seq, fields, wire);
    else if (mtype == kCancel)
        HandleCancel(sess, seq, fields, wire);
}

void Tick(uint32 now_ms)
{
    for (auto& [id, job] : g_jobs)
        if (!job.over())
            StepJob(job, now_ms);
    // finished jobs stay readable a while for GROUP_STATUS
    for (auto it = g_jobs.begin(); it != g_jobs.end();)
    {
        bool const old = it->second.over() && g_jobs.size() > 32;
        it = old ? g_jobs.erase(it) : std::next(it);
    }
    static uint32 last_auto = 0;
    if (now_ms - last_auto >= 1000)
    {
        last_auto = now_ms;
        AutoTick(now_ms);
    }
}

void OnSessionLogout(uint32 account)
{
    g_tokens.Forget(account);
    g_req_gate.Forget(account);
    g_act_gate.Forget(account);
    g_auto.erase(account);
    for (auto it = g_plans.begin(); it != g_plans.end();)
        it = it->second.account == account ? g_plans.erase(it) : std::next(it);
    for (auto& [id, job] : g_jobs)
        if (job.account == account)
            for (Task& t : job.tasks)
                if (!t.over())
                    Finish(job, t, "cancelled", "logout");
}

} // namespace Playerbot::V2::GroupOrders
