// SPDX-License-Identifier: GPL-2.0-or-later
// GuildBankStock - see GuildBankStock.h.

#include "GuildBankStock.h"

#include "DatabaseEnv.h"
#include "GameTime.h"
#include "Guild.h"
#include "Player.h"
#include "AsyncCallbackProcessor.h"

#include <algorithm>
#include <fmt/format.h>
#include <map>
#include <unordered_map>
#include <utility>

namespace Playerbot::V2::GuildBankStock {
namespace {

struct Right { int32 flags = 0; int32 per_day = 0; };

struct Bank
{
    uint32 asked_ms = 0;
    bool known = false;
    uint8 tabs = 0;
    std::vector<Stack> stacks;
    std::map<std::pair<uint8, uint8>, Right> rights;   // (tab, rank)
};

std::unordered_map<uint64, Bank> g_banks;
QueryCallbackProcessor g_queries;

Bank const* Of(Player const* bot)
{
    auto const it = bot ? g_banks.find(bot->GetGuildId()) : g_banks.end();
    return it != g_banks.end() && it->second.known ? &it->second : nullptr;
}

Right RightOf(Player const* bot, Bank const& b, uint8 tab)
{
    Guild const* g = bot->GetGuild();
    if (!g)
        return {};
    if (g->GetLeaderGUID() == bot->GetGUID())
        return { GUILD_BANK_RIGHT_DEPOSIT_ITEM, 1000000 };
    Guild::Member const* m = g->GetMember(bot->GetGUID());
    if (!m)
        return {};
    auto const it = b.rights.find({ tab, uint8(m->GetRankId()) });
    return it == b.rights.end() ? Right{} : it->second;
}

} // namespace

void Refresh(Player const* bot, bool now)
{
    uint64 const guild = bot ? bot->GetGuildId() : 0;
    if (!guild)
        return;
    uint32 const ms = std::max(GameTime::GetGameTimeMS(), 1u);
    Bank& b = g_banks[guild];
    if (b.asked_ms && ms - b.asked_ms < (now ? 1000u : 20000u))
        return;
    b.asked_ms = ms;
    // one result: tabs (0), rights (1), stacks (2)
    std::string const sql = fmt::format(
        "SELECT 0 AS kind, CAST(TabId AS SIGNED) AS a, 0 AS b, 0 AS c, 0 AS d FROM guild_bank_tab WHERE guildid = {0} "
        "UNION ALL SELECT 1, CAST(TabId AS SIGNED), CAST(rid AS SIGNED), CAST(gbright AS SIGNED), CAST(SlotPerDay AS SIGNED) FROM guild_bank_right WHERE guildid = {0} "
        "UNION ALL SELECT 2, CAST(i.TabId AS SIGNED), CAST(i.SlotId AS SIGNED), CAST(t.itemEntry AS SIGNED), CAST(t.count AS SIGNED) "
        "FROM guild_bank_item i JOIN item_instance t ON t.guid = i.item_guid WHERE i.guildid = {0}", guild);
    g_queries.AddCallback(CharacterDatabase.AsyncQuery(sql.c_str()).WithCallback([guild](QueryResult r)
    {
        Bank& b = g_banks[guild];
        b.known = true;
        b.tabs = 0;
        b.stacks.clear();
        b.rights.clear();
        if (!r)
            return;
        do
        {
            Field* f = r->Fetch();
            int64 const a = f[1].GetInt64(), x = f[2].GetInt64(), y = f[3].GetInt64(), z = f[4].GetInt64();
            switch (f[0].GetInt64())
            {
                case 0: ++b.tabs; break;
                case 1: b.rights[{ uint8(a), uint8(x) }] = { int32(y), int32(z) }; break;
                default: b.stacks.push_back({ uint8(a), uint8(x), uint32(y), uint32(z) }); break;
            }
        } while (r->NextRow());
    }));
}

void Tick()
{
    g_queries.ProcessReadyCallbacks();
}

bool Known(Player const* bot)
{
    return Of(bot) != nullptr;
}

bool HasTab(Player const* bot)
{
    Bank const* b = Of(bot);
    return b && b->tabs > 0;
}

std::vector<Stack> Takeable(Player const* bot, uint32 item)
{
    std::vector<Stack> out;
    if (Bank const* b = Of(bot))
        for (Stack const& s : b->stacks)
            if (s.item == item && s.tab < b->tabs)
                if (Right const r = RightOf(bot, *b, s.tab); (r.flags & GUILD_BANK_RIGHT_VIEW_TAB) && r.per_day != 0)
                    out.push_back(s);
    return out;
}

uint32 CountOf(Player const* bot, uint32 item)
{
    uint32 n = 0;
    for (Stack const& s : Takeable(bot, item))
        n += s.count;
    return n;
}

int TabFor(Player const* bot, uint32 need)
{
    Bank const* b = Of(bot);
    if (!b)
        return -1;
    for (uint8 tab = 0; tab < b->tabs; ++tab)
    {
        if ((RightOf(bot, *b, tab).flags & GUILD_BANK_RIGHT_DEPOSIT_ITEM) != GUILD_BANK_RIGHT_DEPOSIT_ITEM)
            continue;
        auto const used = std::count_if(b->stacks.begin(), b->stacks.end(), [tab](Stack const& s) { return s.tab == tab; });
        if (used + need <= kSlots)
            return tab;
    }
    return -1;
}

} // namespace Playerbot::V2::GuildBankStock
