// SPDX-License-Identifier: GPL-2.0-or-later
// EnchantDesk - see EnchantDesk.h.

#include "EnchantDesk.h"

#include "AddonRemoteAccess.h"
#include "Api/BotTradeShop.h"
#include "Api/RemoteInventoryRules.h"
#include "Bot/BotAI.h"
#include "Bot/BotIntent.h"
#include "Bot/BotIntentEmitter.h"
#include "Bot/BotRegistry.h"
#include "Bot/SelfCareRules.h"
#include "Fleet/BotPool.h"
#include "Fleet/GuildOrders.h"
#include "Fleet/OwnerRegistry.h"
#include "Fleet/SelfCare.h"
#include "Services.h"
#include "Session/GroupOrders.h"
#include "Session/RemoteSupply.h"
#include "Threading/IntentQueue.h"
#include "Util/ConfigReader.h"

#include "Bag.h"
#include "Config.h"
#include "DB2Stores.h"
#include "GameObject.h"
#include "GameTime.h"
#include "Group.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "TradeData.h"
#include "WorldSession.h"

#include <fmt/format.h>

#include <algorithm>
#include <map>
#include <optional>
#include <set>
#include <unordered_map>

namespace Playerbot::V2::EnchantDesk {
namespace {

namespace RI = ::Playerbot::V2::RemoteInventory;
namespace SR = ::Playerbot::V2::SelfCareRules;
using AddonRemote::Access;

constexpr uint32 kDisenchant = 13262;
constexpr uint32 kComeMs = 45000;            // to walk up to the player
constexpr uint32 kWindowMs = 120000;         // the player's time in the window
constexpr uint32 kMoveRepeatMs = 2500;
constexpr uint32 kWorkMs = 3500;             // between two pieces taken apart
constexpr uint32 kMailGapMs = 60000;
constexpr float kFarthest = 100.0f;

RI::TokenLedger g_tokens(64);
RI::RateGate    g_req_gate(6, 1000);
RI::RateGate    g_act_gate(3, 1000);
AddonRemote::Wire g_wire;

enum class Step : uint8 { Shopping, Coming, Window, Work };

// What a player asked one bot for.
struct Service
{
    ObjectGuid player;
    uint32 spell = 0;                        // the enchant; 0 = take things apart
    Step step = Step::Coming;
    uint32 since_ms = 0, moved_ms = 0;
    std::set<uint64> pieces;                 // handed over to be taken apart
    std::map<uint64, uint32> tries;          // casts on each of them so far
    std::map<uint32, uint32> stuck;          // entry -> pieces the game would not take apart
    uint32 total = 0;                        // pieces when it began
    bool keep = false;                       // the materials stay with the bot
    std::map<uint32, uint32> before;         // the bot's own enchanting materials when it began
};
std::unordered_map<uint64, Service> g_services;            // bot
std::unordered_map<uint64, std::set<uint64>> g_marked;     // bot -> pieces the others handed over
std::unordered_map<uint64, uint32> g_mailed_ms;

bool RemoteOn() { return Services::Initialized() && Services::Config().remote_enable(); }
bool BuyOn() { return sConfigMgr->GetBoolDefault("Playerbot.Enchanter.BuyReagents", false, true); }
bool ServiceOn() { return RemoteOn() && sConfigMgr->GetBoolDefault("Playerbot.Enchanter.Service", false, true); }
uint32 MaxQuality() { return uint32(std::clamp(sConfigMgr->GetIntDefault("Playerbot.Enchanter.MaxQuality", 4, true), 2, 4)); }

uint64 ParseU64(std::vector<std::string> const& f, size_t i)
{
    return i < f.size() ? std::strtoull(f[i].c_str(), nullptr, 10) : 0;
}

Player* ByLow(uint64 low)
{
    return ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(low));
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

void Tell(ObjectGuid player, uint64 bot, std::string const& detail)
{
    if (Player* me = ObjectAccessor::FindConnectedPlayer(player); me && me->GetSession() && g_wire.push)
        g_wire.push(me->GetSession(), "info", std::to_string(bot), "enchant", detail);
}

void Hold(uint64 low, uint32 now)
{
    if (BotAI* ai = Services::Registry().ai(BotId(low)))
        ai->enter_manual(BotAI::OwnerCommand::Stay, ObjectGuid::Empty, now, kComeMs + kWindowMs);
}

void Release(uint64 low)
{
    if (BotAI* ai = Services::Registry().ai(BotId(low)))
        ai->exit_manual();
}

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

// Dusts, essences, shards and crystals in the bags. They are what every disenchant gives.
std::map<uint32, uint32> Materials(Player* bot)
{
    std::map<uint32, uint32> out;
    ForEachBagItem(bot, [&](Item* it)
    {
        ItemTemplate const* t = it->GetTemplate();
        if (t && t->GetClass() == ITEM_CLASS_TRADE_GOODS && (t->GetSubClass() == ITEM_SUBCLASS_ENCHANTING || t->GetSubClass() == ITEM_SUBCLASS_MATERIAL
            || t->GetSubClass() == ITEM_SUBCLASS_TRADE_GOODS || t->GetSubClass() == ITEM_SUBCLASS_TRADE_GOODS_OTHER))
            out[it->GetEntry()] += it->GetCount();
    });
    return out;
}

ItemDisenchantLootEntry const* LootOf(Item* it, Player const* holder)
{
    ItemTemplate const* t = it->GetTemplate();
    return t ? Item::GetBaseDisenchantLoot(t, it->GetQuality(), it->GetItemLevel(holder)) : nullptr;
}

bool IsEnchant(SpellInfo const* si)
{
    return si && si->HasEffect(SPELL_EFFECT_ENCHANT_ITEM) && std::any_of(si->Reagent.begin(), si->Reagent.end(), [](int32 r) { return r > 0; });
}

// Where the bot buys an item: the nearest vendor it can walk to within Playerbot.Remote.Supply.VendorYards, asked once per request.
class Sellers
{
public:
    explicit Sellers(Player* bot) : _bot(bot) { }
    std::optional<RemoteSupply::Stop> const& For(uint32 item)
    {
        auto it = _stops.find(item);
        if (it == _stops.end())
            it = _stops.emplace(item, RemoteSupply::VendorStop(_bot, item, 100000.0f)).first;   // a limited stock is as good here
        return it->second;
    }
private:
    Player* _bot;
    std::unordered_map<uint32, std::optional<RemoteSupply::Stop>> _stops;
};

// The rods (and other tools) that serve as `category`.
std::vector<uint32> const& ToolsFor(uint32 category)
{
    static std::unordered_map<uint32, std::vector<uint32>> tools;
    auto const [it, fresh] = tools.try_emplace(category);
    if (fresh)
        for (auto const& [id, t] : sObjectMgr->GetItemTemplateStore())
            if (t.GetTotemCategory() && DB2Manager::IsTotemCategoryCompatibleWith(t.GetTotemCategory(), category))
                it->second.push_back(id);
    return it->second;
}

struct Buy { uint32 item = 0, count = 0; RemoteSupply::Stop stop; };

// A vendor near the bot has all `count` of it.
std::optional<Buy> BuyFor(Sellers& sellers, uint32 item, uint32 count)
{
    std::optional<RemoteSupply::Stop> const& stop = sellers.For(item);
    if (!stop || (stop->stock && stop->stock < count))
        return std::nullopt;
    return Buy{ item, count, *stop };
}

// parts: "<item (0 = the rod)>:<need>:<have>[:1]", 1 = missing and a vendor near the bot sells it.
struct Recipe { uint32 spell = 0; bool ready = true; std::string parts; bool can_buy = true; std::vector<Buy> buys; };

Recipe ReadRecipe(Player* bot, SpellInfo const* si, Sellers* sellers)
{
    Recipe r{ si->Id };
    auto missing = [&](std::optional<Buy> buy)
    {
        r.ready = false;
        if (buy)
        {
            r.parts += ":1";
            r.buys.push_back(std::move(*buy));
        }
        else
            r.can_buy = false;
    };
    for (size_t i = 0; i < si->Reagent.size(); ++i)
        if (si->Reagent[i] > 0 && si->ReagentCount[i] > 0)
        {
            uint32 const have = bot->GetItemCount(uint32(si->Reagent[i]), false), need = uint32(si->ReagentCount[i]);
            r.parts += fmt::format("{}{}:{}:{}", r.parts.empty() ? "" : ";", si->Reagent[i], need, std::min(have, 9999u));
            if (have < need)
                missing(sellers ? BuyFor(*sellers, uint32(si->Reagent[i]), need - have) : std::nullopt);
        }
    for (uint16 const category : si->TotemCategory)   // the rod
        if (category && !bot->HasItemTotemCategory(category))
        {
            r.parts += fmt::format("{}0:1:0", r.parts.empty() ? "" : ";");
            std::optional<Buy> rod;
            if (sellers)
                for (uint32 const tool : ToolsFor(category))
                    if (ItemTemplate const* t = sObjectMgr->GetItemTemplate(tool); t && bot->CanUseItem(t) == EQUIP_ERR_OK)
                        if (std::optional<Buy> b = BuyFor(*sellers, tool, 1); b && (!rod || b->stop.yards < rod->stop.yards))
                            rod = std::move(b);
            missing(std::move(rod));
            break;
        }
    return r;
}

void HandleCaps(WorldSession* sess, uint32 seq, AddonRemote::Wire const& wire)
{
    std::vector<std::string> out = { RemoteOn() ? RI::Answer::Ok : RI::Answer::Off, ServiceOn() ? "1" : "0", std::to_string((AutoOn() ? 1 : 0) + (CollectOn() ? 2 : 0)) };
    if (ServiceOn())
        for (Access const& a : AddonRemote::OwnOnlineBots(sess))
            if (a.bot->HasSkill(SKILL_ENCHANTING))
                out.push_back(wire.escape(fmt::format("{},{},{},{},{}", a.guid.GetCounter(), a.bot->GetName(), uint32(a.bot->GetClass()),
                    a.bot->GetSkillValue(SKILL_ENCHANTING), a.bot->GetMaxSkillValue(SKILL_ENCHANTING))));
    wire.send(sess, seq, "ENCH_CAPS_RESP", out);
}

void HandleList(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    if (!ServiceOn())
        return wire.send(sess, seq, "ENCH_LIST_RESP", { RI::Answer::Off });
    if (!g_req_gate.Allow(sess->GetAccountId(), GameTime::GetGameTimeMS()))
        return wire.send(sess, seq, "ENCH_LIST_RESP", { RI::Answer::Busy });
    Access const a = AddonRemote::ResolveBot(sess, ParseU64(f, 0));
    if (a.answer || !a.bot)
        return wire.send(sess, seq, "ENCH_LIST_RESP", { a.answer ? a.answer : RI::Answer::Offline });
    std::vector<Recipe> all;
    Sellers sellers(a.bot);
    for (auto const& [spell, state] : a.bot->GetSpellMap())
        if (state.state != PLAYERSPELL_REMOVED && !state.disabled)
            if (SpellInfo const* si = sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE); IsEnchant(si))
                all.push_back(ReadRecipe(a.bot, si, BuyOn() ? &sellers : nullptr));
    std::sort(all.begin(), all.end(), [](Recipe const& x, Recipe const& y) 
    {
        auto const rank = [](Recipe const& r) { return r.ready ? 0 : r.can_buy ? 1 : 2; };
        return rank(x) != rank(y) ? rank(x) < rank(y) : x.spell < y.spell;
    });
    std::vector<std::string> recs;
    for (Recipe const& r : all)
        recs.push_back(wire.escape(fmt::format("{},{},{}", r.spell, r.ready ? 1 : 0, r.parts)));
    AddonRemote::SendPaged(sess, seq, wire, "ENCH_LIST_RESP", { RI::Answer::Ok }, {}, std::max<uint32>(1, uint32(ParseU64(f, 1))), recs);
}

char const* Start(WorldSession* sess, std::vector<std::string> const& f, std::string& detail)
{
    Player* me = sess->GetPlayer();
    uint32 const spell = uint32(ParseU64(f, 2));
    Access const a = AddonRemote::ResolveBot(sess, ParseU64(f, 1));
    if (a.answer)
        return a.answer;
    if (!a.bot)
        return RI::Answer::Offline;
    Player* bot = a.bot;
    uint64 const low = bot->GetGUID().GetCounter();
    if (!bot->HasSkill(SKILL_ENCHANTING) || (!spell && !CanDisenchant(bot)))
        return "noenchanter";
    std::vector<Buy> buys;
    if (spell)
    {
        SpellInfo const* si = sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE);
        if (!IsEnchant(si) || !bot->HasActiveSpell(spell))
            return "unknown";
        Sellers sellers(bot);
        if (Recipe r = ReadRecipe(bot, si, BuyOn() ? &sellers : nullptr); !r.ready)
        {
            detail = r.parts;
            if (!r.can_buy)
                return "reagents";   // it buys nothing when a part would still be missing
            uint64 cost = 0;
            for (Buy const& b : r.buys)
                if (ItemTemplate const* t = sObjectMgr->GetItemTemplate(b.item))
                    cost += (uint64(t->GetBuyPrice()) * b.count + std::max<uint32>(t->GetBuyCount(), 1) - 1) / std::max<uint32>(t->GetBuyCount(), 1);
            if (!bot->HasEnoughMoney(cost))
                return "money";
            buys = std::move(r.buys);
        }
    }
    if (bot->GetTradeData() || me->GetTradeData())
        return "trading";
    if (AddonRemote::BotStateBlock(bot) || me->IsInCombat() || !me->IsAlive() || GroupOrders::Busy(low) || GuildOrders::HasOrder(low)
        || RemoteSupply::Running(low))
        return RI::Answer::State;
    if (bot->GetMap() != me->GetMap() || !bot->IsWithinDistInMap(me, kFarthest))
        return "far";
    if (auto it = g_services.find(low); it != g_services.end() && it->second.step == Step::Work)
        return RI::Answer::State;   // still taking apart what it got
    uint32 const now = GameTime::GetGameTimeMS();
    Service s;
    s.player = me->GetGUID();
    s.spell = spell;
    s.since_ms = now;
    if (!buys.empty())
    {
        std::vector<RemoteSupply::Stop> stops;
        for (Buy& b : buys)
        {
            b.stop.items = { { b.item, b.count } };
            stops.push_back(std::move(b.stop));
        }
        if (char const* no = RemoteSupply::StartErrand(me, sess->GetAccountId(), bot, std::move(stops), "supply"))
            return no;
        s.step = Step::Shopping;
        detail = "shop";
    }
    else
        Hold(low, now);
    g_services[low] = std::move(s);
    TC_LOG_INFO("playerbot.v2", "[enchant] {} asks {} for {}", me->GetName(), bot->GetName(), spell ? fmt::format("enchant {}", spell) : "disenchanting");
    return RI::Answer::Ok;
}

void End(uint64 low, Service const& s, std::string const& word)
{
    Tell(s.player, low, word);
    TC_LOG_INFO("playerbot.v2", "[enchant] bot {}: {}", low, word);
    Release(low);
}

// False: it is over.
bool StepService(uint64 low, Service& s, uint32 now)
{
    Player* bot = ByLow(low);
    Player* me = ObjectAccessor::FindConnectedPlayer(s.player);
    if (!bot || !bot->IsInWorld())
        return false;
    if (s.step == Step::Shopping)
    {
        if (RemoteSupply::Running(low))
            return true;   // it walks, buys and comes back (RemoteSupply has the time limits)
        SpellInfo const* si = sSpellMgr->GetSpellInfo(s.spell, DIFFICULTY_NONE);
        if (!me || !me->IsInWorld() || !si || !ReadRecipe(bot, si, nullptr).ready)
        {
            End(low, s, "nobuy");
            return false;
        }
        s.step = Step::Coming;
        s.since_ms = now;
        Hold(low, now);
        return true;
    }
    if (s.step != Step::Work && (!me || !me->IsInWorld() || !bot->IsAlive() || bot->IsInCombat() || me->IsInCombat()))
    {
        if (bot->GetTradeData())
            bot->TradeCancel(true);
        End(low, s, "left");
        return false;
    }
    if (s.step == Step::Coming)
    {
        if (now - s.since_ms > kComeMs || bot->GetMap() != me->GetMap())
        {
            End(low, s, "far");
            return false;
        }
        if (!bot->IsWithinDistInMap(me, TRADE_DISTANCE - 2.0f))
        {
            if (now - s.moved_ms >= kMoveRepeatMs)
            {
                s.moved_ms = now;
                Push(bot, MoveToIntent{ me->GetPositionX(), me->GetPositionY(), me->GetPositionZ(), /*run=*/true });
            }
            return true;
        }
        if (bot->GetTradeData() || me->GetTradeData() || bot->IsNonMeleeSpellCast(false))
            return true;
        if (TradeShop::BeginService(bot, me, s.spell) != TradeShop::EnchantStart::Ok)
        {
            End(low, s, "far");
            return false;
        }
        s.step = Step::Window;
        s.since_ms = now;
        Tell(s.player, low, "open");
        return true;
    }
    if (s.step == Step::Window)
    {
        if (bot->GetTradeData() && now - s.since_ms < kWindowMs)
            return true;
        TradeShop::ServiceResult r = TradeShop::TakeServiceResult(low);
        if (bot->GetTradeData())
            bot->TradeCancel(true);
        if (s.spell || r.items.empty())
        {
            End(low, s, r.done ? "done" : r.wrong ? "wrong" : "left");
            return false;
        }
        for (ObjectGuid const& g : r.items)
            if (Item* it = bot->GetItemByGuid(g))
                if (ItemDisenchantLootEntry const* de = LootOf(it, bot); de && de->SkillRequired <= bot->GetSkillValue(SKILL_ENCHANTING))
                    s.pieces.insert(g.GetCounter());
        s.before = Materials(bot);
        s.total = uint32(s.pieces.size());
        s.step = Step::Work;
        s.since_ms = now;
        Release(low);   // it follows again, and works whenever everybody stands
        Tell(s.player, low, fmt::format("took:{}", s.pieces.size()));
        return true;
    }
    // Work: one piece after the other
    if (now - s.since_ms < kWorkMs)
        return true;
    s.since_ms = now;
    for (auto it = s.pieces.begin(); it != s.pieces.end();)
        it = bot->GetItemByGuid(ObjectGuid::Create<HighGuid::Item>(*it)) ? std::next(it) : s.pieces.erase(it);
    if (!SelfCare::Idle(bot))
        return true;
    if (!s.pieces.empty())
    {
        uint64 const piece = *s.pieces.begin();
        if (++s.tries[piece] > SR::kApartTries)
        {
            Item const* it = bot->GetItemByGuid(ObjectGuid::Create<HighGuid::Item>(piece));
            TC_LOG_INFO("playerbot.v2", "[enchant] {} gives up on item {}: not taken apart in {} tries", bot->GetName(), it->GetEntry(), SR::kApartTries);
            ++s.stuck[it->GetEntry()];
            s.pieces.erase(piece);
            return true;
        }
        Push(bot, CastSpellOnItemIntent{ kDisenchant, ObjectGuid::Create<HighGuid::Item>(piece) });
        return true;
    }
    uint32 stuck = 0;
    for (auto const& [entry, n] : s.stuck)
        stuck += n;
    if (s.keep)
    {
        TC_LOG_INFO("playerbot.v2", "[enchant] {} took {} of {} pieces apart and keeps the materials", bot->GetName(), s.total - std::min(stuck, s.total), s.total);
        if (stuck)
            Tell(s.player, low, fmt::format("stuck:{}", stuck));
        Tell(s.player, low, fmt::format("kept:{}", s.total - std::min(stuck, s.total)));
        return false;
    }
    if (!me || !me->IsInWorld() || me->GetMap() != bot->GetMap())
        return true;   // it keeps the materials until the player is there
    std::map<uint32, uint32> gained;
    for (auto const& [item, n] : Materials(bot))
        if (uint32 const had = s.before.count(item) ? s.before[item] : 0; n > had)
            gained[item] = n - had;
    for (auto const& [entry, n] : s.stuck)   // the player's pieces that stayed whole go back too
        gained[entry] += n;
    if (!gained.empty() && !GroupOrders::HandOver(me, bot, gained))
        return true;   // busy with something else: again on the next step
    TC_LOG_INFO("playerbot.v2", "[enchant] {} took {} of {} pieces apart", bot->GetName(), s.total - std::min(stuck, s.total), s.total);
    if (stuck)
        Tell(s.player, low, fmt::format("stuck:{}", stuck));
    Tell(s.player, low, gained.empty() ? "apart" : "back");
    return false;
}

// The enchanter takes apart what it was handed, and its own pieces nobody can use. A player's own character only what was handed over.
void WorkAuto(Player* bot, std::vector<Player*> const& users)
{
    uint64 const low = bot->GetGUID().GetCounter();
    std::set<uint64>& marked = g_marked[low];
    uint32 const skill = bot->GetSkillValue(SKILL_ENCHANTING);
    bool const alt = SelfCare::OwnCharacter(bot);
    Item* next = nullptr;
    std::set<uint64> still;
    ForEachBagItem(bot, [&](Item* it)
    {
        uint64 const g = it->GetGUID().GetCounter();
        bool const mine = marked.count(g) != 0;
        if (mine)
            still.insert(g);
        if (!next && (mine || !alt) && Spare(it, users, skill, false))
            next = it;
    });
    marked = std::move(still);
    if (next && Push(bot, CastSpellOnItemIntent{ kDisenchant, next->GetGUID() }))
        TC_LOG_INFO("playerbot.v2", "[enchant] {} takes apart {} (item {})", bot->GetName(), next->GetTemplate()->GetName(DEFAULT_LOCALE), next->GetEntry());
}

// A companion that is not with the enchanter mails what nobody can use when it stands at a mailbox.
void MailSpare(Player* bot, Player* enchanter, std::vector<Player*> const& users, uint32 now)
{
    uint32& last = g_mailed_ms[bot->GetGUID().GetCounter()];
    if ((last && now - last < kMailGapMs) || !bot->FindNearestGameObjectOfType(GAMEOBJECT_TYPE_MAILBOX, 10.0f))
        return;
    last = std::max(now, 1u);
    uint32 sent = 0;
    ForEachBagItem(bot, [&](Item* it)
    {
        if (sent >= 5 || !it->CanBeTraded(true) || it->IsNotEmptyBag() || !Spare(it, users, enchanter->GetSkillValue(SKILL_ENCHANTING), true)
            || !bot->HasEnoughMoney(uint64(30 * (sent + 1))))
            return;
        if (Push(bot, MailIntent{ MailSendItemIntent{ enchanter->GetName(), it->GetGUID(), 0, 0, 0, "Disenchant", "" } }))
        {
            Mark(enchanter->GetGUID().GetCounter(), it->GetGUID().GetCounter());
            ++sent;
        }
    });
    if (sent)
        TC_LOG_INFO("playerbot.v2", "[enchant] {} mails {} piece(s) to {} to be taken apart", bot->GetName(), sent, enchanter->GetName());
}

} // namespace

bool AutoOn()
{
    return Services::Initialized() && sConfigMgr->GetBoolDefault("Playerbot.Enchanter.AutoDisenchant", false, true);
}

bool CollectOn()
{
    return ServiceOn() && sConfigMgr->GetBoolDefault("Playerbot.Enchanter.Collect", false, true);
}

bool CanDisenchant(Player* bot)
{
    if (!bot || !bot->HasSkill(SKILL_ENCHANTING))
        return false;
    if (!bot->HasSpell(kDisenchant))
    {
        bot->LearnSpell(kDisenchant, false);
        TC_LOG_INFO("playerbot.v2", "[enchant] {} has Enchanting without Disenchant: {}", bot->GetName(), bot->HasSpell(kDisenchant) ? "learned" : "NOT learned");
    }
    return bot->HasSpell(kDisenchant);
}

bool Busy(uint64 bot_low)
{
    return g_services.count(bot_low) != 0;
}

void TakeApart(Player* bot, ObjectGuid player, std::set<uint64> pieces)
{
    uint64 const low = bot->GetGUID().GetCounter();
    if (pieces.empty() || Busy(low))
    {
        TC_LOG_INFO("playerbot.v2", "[enchant] {}: {} collected pieces stay whole ({})", bot->GetName(), pieces.size(), pieces.empty() ? "nothing came" : "busy");
        return;
    }
    Service s;
    s.player = player;
    s.step = Step::Work;
    s.since_ms = GameTime::GetGameTimeMS();
    s.keep = true;
    s.total = uint32(pieces.size());
    s.pieces = std::move(pieces);
    TC_LOG_INFO("playerbot.v2", "[enchant] {} has all it was brought and takes {} pieces apart", bot->GetName(), s.total);
    Tell(player, low, fmt::format("took:{}", s.total));
    g_services[low] = std::move(s);
}

bool Spare(Item* it, std::vector<Player*> const& users, uint32 enchanter_skill, bool handed)
{
    ItemTemplate const* t = it ? it->GetTemplate() : nullptr;
    if (!t || it->IsInTrade())
        return false;
    SR::Piece p;
    p.quality = it->GetQuality();
    p.gear = t->GetClass() == ITEM_CLASS_WEAPON || t->GetClass() == ITEM_CLASS_ARMOR;
    p.bound = it->IsSoulBound();
    p.quest = t->GetBonding() == BIND_QUEST || t->GetStartQuest();
    if (!p.gear)
        return false;
    if (ItemDisenchantLootEntry const* de = LootOf(it, it->GetOwner()))
    {
        p.can_be = true;
        p.skill_needed = de->SkillRequired;
    }
    if (!SR::ToDisenchant(p, enchanter_skill, MaxQuality(), handed))
        return false;
    for (Player* u : users)   // the dear part last
        if ((!p.bound || u == it->GetOwner()) && (TradeShop::IsUpgrade(u, t) || TradeShop::IsForLater(u, t)))
            return false;
    return true;
}

void Mark(uint64 bot_low, uint64 item_low)
{
    g_marked[bot_low].insert(item_low);
}

bool Handles(std::string const& mtype)
{
    return mtype == "ENCH_CAPS_REQ" || mtype == "ENCH_LIST_REQ" || mtype == "ENCH_START" || mtype == "ENCH_STOP";
}

void Dispatch(WorldSession* sess, uint32 seq, std::string const& mtype, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    if (!sess || !sess->GetPlayer() || !wire.send || !wire.escape)
        return;
    g_wire = wire;
    if (mtype == "ENCH_CAPS_REQ")
        return HandleCaps(sess, seq, wire);
    if (mtype == "ENCH_LIST_REQ")
        return HandleList(sess, seq, f, wire);
    std::string const token = !f.empty() ? f[0].substr(0, 32) : std::string();
    bool const start = mtype == "ENCH_START";
    std::string detail;
    char const* answer = RI::Answer::Ok;
    if (!ServiceOn())
        answer = RI::Answer::Off;
    else if (!g_act_gate.Allow(sess->GetAccountId(), GameTime::GetGameTimeMS()))
        answer = RI::Answer::Busy;
    else if (!g_tokens.Claim(sess->GetAccountId(), token))
        answer = RI::Answer::Dup;
    else if (start)
        answer = Start(sess, f, detail);
    else if (auto it = g_services.find(ParseU64(f, 1)); it != g_services.end() && it->second.player == sess->GetPlayer()->GetGUID()
        && it->second.step != Step::Work)
    {
        if (it->second.step == Step::Shopping)
            RemoteSupply::CancelErrands(sess->GetAccountId(), it->first, "supply");
        if (Player* bot = ByLow(it->first); bot && bot->GetTradeData())
            bot->TradeCancel(true);
        Release(it->first);
        g_services.erase(it);
    }
    else
        answer = RI::Answer::State;
    if (start && std::string_view(answer) != RI::Answer::Ok)
        TC_LOG_INFO("playerbot.v2", "[enchant] {} asks bot {} for {}: {} {}", sess->GetPlayer()->GetName(), ParseU64(f, 1), ParseU64(f, 2), answer, detail);
    if (start)
        wire.send(sess, seq, "ENCH_START_RESP", { wire.escape(token), answer, wire.escape(detail) });
    else
        wire.send(sess, seq, "ENCH_STOP_RESP", { wire.escape(token), answer });
}

void Tick(uint32 now_ms)
{
    static uint32 last = 0, last_auto = 0;
    if (last && now_ms - last < 500)
        return;
    last = std::max(now_ms, 1u);
    for (auto it = g_services.begin(); it != g_services.end();)
        it = StepService(it->first, it->second, now_ms) ? std::next(it) : g_services.erase(it);

    if ((last_auto && now_ms - last_auto < 4000) || !AutoOn())
        return;
    last_auto = std::max(now_ms, 1u);
    // the bots of one account, and its players online, who may want a piece themselves
    struct House { std::vector<Player*> users, bots; };
    std::map<uint32, House> houses;
    for (Player* bot : SelfCare::PlayersBots())
    {
        uint32 const owner = Services::Owners().GetOwner(BotId(bot->GetGUID().GetCounter())).account_id;
        House& h = houses[owner ? owner : bot->GetSession()->GetAccountId()];
        h.users.push_back(bot);
        h.bots.push_back(bot);
    }
    for (auto const& [guid, p] : ObjectAccessor::GetPlayers())
        if (p && p->IsInWorld() && p->GetSession() && !p->GetSession()->IsBot())
            if (auto it = houses.find(p->GetSession()->GetAccountId()); it != houses.end())
                it->second.users.push_back(p);
    for (auto& [account, h] : houses)
    {
        Player* best = nullptr;
        for (Player* b : h.bots)
            if (CanDisenchant(b) && (!best || b->GetSkillValue(SKILL_ENCHANTING) > best->GetSkillValue(SKILL_ENCHANTING)))
                best = b;
        if (!best)
            continue;
        for (Player* b : h.bots)
            if (CanDisenchant(b) && !g_services.count(b->GetGUID().GetCounter()) && SelfCare::Idle(b))
                WorkAuto(b, h.users);
        for (Player* b : h.bots)
            if (b != best && !SelfCare::OwnCharacter(b)
                && !(b->GetGroup() && b->GetGroup() == best->GetGroup()) && SelfCare::Idle(b))
                MailSpare(b, best, h.users, now_ms);
    }
}

void OnSessionLogout(uint32 account)
{
    g_tokens.Forget(account);
    g_req_gate.Forget(account);
    g_act_gate.Forget(account);
}

} // namespace Playerbot::V2::EnchantDesk
