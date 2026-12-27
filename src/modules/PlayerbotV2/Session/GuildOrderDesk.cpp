// SPDX-License-Identifier: GPL-2.0-or-later
// GuildOrderDesk - see GuildOrderDesk.h.

#include "GuildOrderDesk.h"

#include "AddonRemoteAccess.h"
#include "Api/RemoteInventoryRules.h"
#include "Bot/BotRegistry.h"
#include "Bot/GuildOrder.h"
#include "Fleet/GuildOrders.h"
#include "Fleet/OrderCatalog.h"
#include "Fleet/OwnerRegistry.h"
#include "Services.h"
#include "Util/ConfigReader.h"

#include "DB2Stores.h"
#include "GameTime.h"
#include "Group.h"
#include "Guild.h"
#include "ItemTemplate.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "WorldSession.h"

#include <fmt/format.h>

#include <algorithm>
#include <utility>

namespace Playerbot::V2::GuildOrderDesk {
namespace {

namespace RI = ::Playerbot::V2::RemoteInventory;

constexpr uint32 kProtocol = 1;
constexpr size_t kMaxBots = 200;   // of a big guild the panel lists this many

RI::TokenLedger g_tokens(64);
RI::RateGate    g_req_gate(6, 1000);
RI::RateGate    g_act_gate(3, 1000);
AddonRemote::Wire g_wire;

uint64 ParseU64(std::vector<std::string> const& f, size_t i)
{
    return i < f.size() ? std::strtoull(f[i].c_str(), nullptr, 10) : 0;
}

bool On()
{
    return Services::Initialized() && Services::Config().remote_enable() && GuildOrders::Enabled();
}

void PushLog(ObjectGuid player, GuildOrders::LogRow const& r)
{
    if (!g_wire.push)
        return;
    if (Player* p = ObjectAccessor::FindConnectedPlayer(player); p && p->GetSession() && !p->GetSession()->IsBot())
        g_wire.push(p->GetSession(), "info", std::to_string(r.bot), "order", fmt::format("{}:{}:{}:{}", r.event, r.item, r.have, r.want));
}

// "skill:value:max;..." of every profession, First Aid, Cooking and Fishing too.
std::string Professions(Player const* bot)
{
    std::string out;
    for (SkillLineEntry const* line : sSkillLineStore)
        if (line && !line->ParentSkillLineID && (line->CategoryID == SKILL_CATEGORY_PROFESSION || line->CategoryID == SKILL_CATEGORY_SECONDARY)
            && bot->HasSkill(line->ID))
            out += fmt::format("{}{}:{}:{}", out.empty() ? "" : ";", line->ID, bot->GetSkillValue(line->ID), bot->GetMaxSkillValue(line->ID));
    return out;
}

// Bots that would take an order of the player: of the guild or the group, not another player's, not in another group.
std::vector<std::string> Candidates(Player* me)
{
    struct Row { bool grouped; std::string name, rec; };
    std::vector<Row> rows;
    Group const* mine = me->GetGroup();
    uint32 const account = me->GetSession()->GetAccountId();
    Services::Registry().for_each([&](BotId id, BotRegistryEntry const&)
    {
        Player* bot = ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(id));
        if (!bot || bot == me || !bot->IsInWorld() || !bot->GetSession() || !bot->GetSession()->IsBot())
            return;
        bool const grouped = mine && bot->GetGroup() == mine;
        bool const guild = me->GetGuildId() && bot->GetGuildId() == me->GetGuildId();
        uint32 const owner = Services::Owners().GetOwner(id).account_id;
        if ((!grouped && !guild) || (bot->GetGroup() && !grouped) || (owner && owner != account))
            return;
        rows.push_back({ grouped, bot->GetName(), fmt::format("C,{},{},{},{},{},{},{}", id, bot->GetName(), uint32(bot->GetClass()),
            uint32(bot->GetLevel()), guild ? 1 : 0, grouped ? 1 : 0, Professions(bot)) });
    });
    std::sort(rows.begin(), rows.end(), [](Row const& a, Row const& b) { return a.grouped != b.grouped ? a.grouped : a.name < b.name; });
    if (rows.size() > kMaxBots)
        rows.resize(kMaxBots);
    std::vector<std::string> out;
    for (Row& r : rows)
        out.push_back(std::move(r.rec));
    return out;
}

void HandleCaps(WorldSession* sess, uint32 seq, AddonRemote::Wire const& wire)
{
    Player* me = sess->GetPlayer();
    Guild const* guild = me ? me->GetGuild() : nullptr;
    bool may = false;
    if (guild)
        if (Guild::Member const* m = guild->GetMember(me->GetGUID()))
            may = guild->HasAnyRankRight(m->GetRankId(), GR_RIGHT_INVITE);
    wire.send(sess, seq, "ORDER_CAPS_RESP", { std::to_string(kProtocol), On() ? RI::Answer::Ok : RI::Answer::Off,
        std::to_string(GuildOrders::MaxCount()), wire.escape(guild ? guild->GetName() : std::string()), may ? "1" : "0", "2", GuildOrders::GuildBank() ? "1" : "0" });   // last: version of ORDER_ITEMS_REQ
}

void HandleList(WorldSession* sess, uint32 seq, uint32 page, AddonRemote::Wire const& wire)
{
    Player* me = sess->GetPlayer();
    std::vector<std::string> recs;
    for (GuildOrders::View const& v : GuildOrders::OrdersOf(me->GetGUID()))
        recs.push_back(wire.escape(fmt::format("O,{},{},{},{},{},{},{},{},{},{},{}", v.bot, v.bot_name, v.item, v.have, v.want, v.state,
            v.away ? 1 : 0, v.spot, v.spots, v.seconds, v.zone)));
    for (std::string const& c : Candidates(me))
        recs.push_back(wire.escape(c));
    AddonRemote::SendPaged(sess, seq, wire, "ORDER_LIST_RESP", { RI::Answer::Ok }, {}, page, recs);
}

void HandleLog(WorldSession* sess, uint32 seq, uint32 page, AddonRemote::Wire const& wire)
{
    std::vector<std::string> recs;
    for (GuildOrders::LogRow const& r : GuildOrders::LogOf(sess->GetPlayer()->GetGUID()))
        recs.push_back(wire.escape(fmt::format("L,{},{},{},{},{},{},{},{}", r.at, r.bot, r.bot_name, r.event, r.item, r.have, r.want, r.detail)));
    AddonRemote::SendPaged(sess, seq, wire, "ORDER_LOG_RESP", { RI::Answer::Ok }, {}, page, recs);
}

// ORDER_ITEMS_REQ <bot, 0 = none>|<skill, 0 = every item by name>|<made/mat>|<page>|<page size>|<text>|<rank 1..4, 0 = all>
//   -> state|page|pages|found|records "entry,quality,skill,flags,level,name" (flags: 1 the bot knows the recipe, 2 a trainer teaches it)
void HandleItems(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    uint64 const low = ParseU64(f, 0);
    std::string const text = f.size() > 5 ? f[5].substr(0, 64) : std::string();
    std::vector<OrderCatalog::Row> const rows = OrderCatalog::Find(uint32(ParseU64(f, 1)),
        f.size() > 2 && f[2] == "mat" ? OrderCatalog::Kind::Material : OrderCatalog::Kind::Made, uint32(std::min<uint64>(ParseU64(f, 6), 4)), text, sess->GetSessionDbcLocale(),
        low ? ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(low)) : nullptr);
    GuildOrder::Page const p = GuildOrder::PageOf(uint32(rows.size()), uint32(std::min<uint64>(ParseU64(f, 3), 1000)),
        uint32(std::min<uint64>(ParseU64(f, 4), 1000)));
    std::vector<std::string> out = { RI::Answer::Ok, std::to_string(p.page), std::to_string(p.pages), std::to_string(rows.size()) };
    for (uint32 i = p.from; i < p.to; ++i)
        out.push_back(wire.escape(fmt::format("{},{},{},{},{},{}", rows[i].item->GetId(), uint32(rows[i].item->GetQuality()), rows[i].skill,
            (rows[i].known ? 1 : 0) | (rows[i].trainer ? 2 : 0), std::max(rows[i].item->GetBaseRequiredLevel(), 0), rows[i].name)));
    wire.send(sess, seq, "ORDER_ITEMS_RESP", out);
}

char const* New(Player* me, std::vector<std::string> const& f)
{
    Player* bot = ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(ParseU64(f, 1)));
    uint32 const item = uint32(ParseU64(f, 2));
    uint32 const count = uint32(std::clamp<uint64>(ParseU64(f, 3), 1, GuildOrders::MaxCount()));
    if (!bot || bot == me || !Services::Registry().has(bot->GetGUID().GetCounter()))
        return RI::Answer::Offline;
    char const* const bank = ParseU64(f, 5) == 1 && GuildOrders::GuildBank() ? "bank " : "";   // where it goes: the guild bank, else the mail
    if (!item)   // named, not linked: the bot looks the name up, as for a whispered order
    {
        std::string name = f.size() > 4 ? f[4].substr(0, 80) : std::string();
        std::erase_if(name, [](unsigned char c) { return c == '|' || c < 32; });
        if (name.find_first_not_of(' ') == std::string::npos)
            return RI::Answer::BadArgs;
        GuildOrders::Submit(me->GetGUID(), bot->GetGUID(), fmt::format("order {}{} x{}", bank, name, count));
        return RI::Answer::Ok;
    }
    if (!sObjectMgr->GetItemTemplate(item))
        return RI::Answer::BadArgs;
    // The same words a player whispers: every check and the bot's reply are the order's own.
    GuildOrders::Submit(me->GetGUID(), bot->GetGUID(), fmt::format("order {}|Hitem:{}::::|h[x]|h x{}", bank, item, count));
    return RI::Answer::Ok;
}

} // namespace

bool Handles(std::string const& mtype)
{
    return mtype == "ORDER_CAPS_REQ" || mtype == "ORDER_LIST_REQ" || mtype == "ORDER_LOG_REQ" || mtype == "ORDER_ITEMS_REQ" || mtype == "ORDER_NEW" ||
           mtype == "ORDER_CANCEL" || mtype == "ORDER_RECRUIT";
}

void Dispatch(WorldSession* sess, uint32 seq, std::string const& mtype, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    if (!sess || !wire.send || !wire.escape)
        return;
    g_wire = wire;
    GuildOrders::OnLog(&PushLog);
    if (mtype == "ORDER_CAPS_REQ")
        return HandleCaps(sess, seq, wire);
    Player* me = sess->GetPlayer();
    uint32 const account = sess->GetAccountId();
    uint32 const now = GameTime::GetGameTimeMS();
    if (mtype == "ORDER_LIST_REQ" || mtype == "ORDER_LOG_REQ" || mtype == "ORDER_ITEMS_REQ")
    {
        bool const list = mtype == "ORDER_LIST_REQ", items = mtype == "ORDER_ITEMS_REQ";
        char const* resp = items ? "ORDER_ITEMS_RESP" : list ? "ORDER_LIST_RESP" : "ORDER_LOG_RESP";
        if (!On())
            return wire.send(sess, seq, resp, { RI::Answer::Off });
        if (!me || !me->IsInWorld())
            return wire.send(sess, seq, resp, { RI::Answer::BadArgs });
        if (!g_req_gate.Allow(account, now))
            return wire.send(sess, seq, resp, { RI::Answer::Busy });
        if (items)
            return HandleItems(sess, seq, f, wire);
        uint32 const page = std::max<uint32>(1, uint32(ParseU64(f, 0)));
        return list ? HandleList(sess, seq, page, wire) : HandleLog(sess, seq, page, wire);
    }
    std::string const token = !f.empty() ? f[0].substr(0, 32) : std::string();
    std::string name = f.size() > 1 ? f[1].substr(0, 48) : std::string();
    char const* answer = RI::Answer::Ok;
    if (!On())
        answer = RI::Answer::Off;
    else if (!me || !me->IsInWorld())
        answer = RI::Answer::BadArgs;
    else if (!g_act_gate.Allow(account, now))
        answer = RI::Answer::Busy;
    else if (!g_tokens.Claim(account, token))
        answer = RI::Answer::Dup;
    else if (mtype == "ORDER_NEW")
        answer = New(me, f);
    else if (mtype == "ORDER_CANCEL")
        answer = GuildOrders::Cancel(me->GetGUID(), ParseU64(f, 1)) ? RI::Answer::Ok : RI::Answer::State;
    else
    {
        Player* bot = normalizePlayerName(name) ? ObjectAccessor::FindPlayerByName(name) : nullptr;
        if (char const* why = GuildOrders::TakeIntoGuild(me, bot, false))
            answer = why;
    }
    if (mtype == "ORDER_RECRUIT")
        return wire.send(sess, seq, "ORDER_RECRUIT_RESP", { wire.escape(token), answer, wire.escape(name) });
    wire.send(sess, seq, mtype == "ORDER_NEW" ? "ORDER_NEW_RESP" : "ORDER_CANCEL_RESP", { wire.escape(token), answer });
}

void OnSessionLogout(uint32 account)
{
    g_tokens.Forget(account);
    g_req_gate.Forget(account);
    g_act_gate.Forget(account);
}

} // namespace Playerbot::V2::GuildOrderDesk
