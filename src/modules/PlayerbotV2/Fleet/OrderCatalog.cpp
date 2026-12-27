// OrderCatalog - see OrderCatalog.h.

#include "OrderCatalog.h"

#include "ProfessionTrainer.h"
#include "../Bot/GuildOrder.h"
#include "../Bot/ProfessionTraining.h"

#include "DB2Stores.h"
#include "DatabaseEnv.h"
#include "GameObjectData.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "Util.h"

#include <fmt/format.h>

#include <algorithm>
#include <array>
#include <map>
#include <unordered_map>
#include <unordered_set>

namespace Playerbot::V2::OrderCatalog {
namespace {

namespace pt = ::Playerbot::V2::ProfessionTraining;

struct Entry
{
    std::uint32_t skill = 0;
    bool trainer = false;
    std::vector<std::uint32_t> spells;   // recipes that make it
};
struct List { std::map<std::uint32_t, Entry> made, material; };   // item -> entry

std::unordered_map<std::uint32_t, List> g_lists;   // skill line -> its items
bool g_loaded = false;

// What a bot can hand over: the order refuses the rest anyway.
bool Orderable(ItemTemplate const* t)
{
    return t && t->GetBonding() != BIND_ON_ACQUIRE && t->GetBonding() != BIND_QUEST && t->GetClass() != ITEM_CLASS_QUEST
        && !t->HasFlag(ITEM_FLAG_CONJURED);
}

void Add(std::map<std::uint32_t, Entry>& to, std::uint32_t item, std::uint32_t skill, bool trainer, std::uint32_t spell)
{
    if (!Orderable(sObjectMgr->GetItemTemplate(item)))
        return;
    auto [it, fresh] = to.try_emplace(item);
    Entry& e = it->second;
    e.skill = fresh ? skill : std::min(e.skill, skill);
    e.trainer = e.trainer || trainer;
    if (spell)
        e.spells.push_back(spell);
}

// Herbs and ores: what the nodes standing in Kalimdor and the Eastern Kingdoms hold.
void LoadNodes()
{
    std::unordered_set<std::uint32_t> standing;
    for (auto const& [low, d] : sObjectMgr->GetAllGameObjectData())
        if (d.mapId <= 1)
            standing.insert(d.id);
    std::unordered_map<std::uint32_t, std::pair<std::uint32_t, std::uint32_t>> loot;   // loot id -> profession, skill
    std::string ids;
    for (std::uint32_t const entry : standing)
    {
        GameObjectTemplate const* gt = sObjectMgr->GetGameObjectTemplate(entry);
        LockEntry const* lock = gt && gt->type == GAMEOBJECT_TYPE_CHEST ? sLockStore.LookupEntry(gt->GetLockId()) : nullptr;
        if (!lock || !gt->GetLootId())
            continue;
        for (std::uint8_t i = 0; i < MAX_LOCK_CASE; ++i)
        {
            if (lock->Type[i] != LOCK_KEY_SKILL)
                continue;
            std::uint32_t const skill = std::uint32_t(SkillByLockType(LockType(lock->Index[i])));
            if (skill != SKILL_HERBALISM && skill != SKILL_MINING)
                continue;
            if (loot.emplace(gt->GetLootId(), std::make_pair(skill, std::uint32_t(lock->Skill[i]))).second)
                ids += (ids.empty() ? "" : ",") + std::to_string(gt->GetLootId());
            break;
        }
    }
    if (ids.empty())
        return;
    if (QueryResult r = WorldDatabase.Query(fmt::format("SELECT CAST(Entry AS UNSIGNED), CAST(Item AS UNSIGNED) FROM gameobject_loot_template "
            "WHERE ItemType = 0 AND Entry IN ({})", ids).c_str()))
        do
        {
            Field* f = r->Fetch();
            auto const it = loot.find(std::uint32_t(f[0].GetUInt64()));
            std::uint32_t const item = std::uint32_t(f[1].GetUInt64());
            ItemTemplate const* t = sObjectMgr->GetItemTemplate(item);
            if (it != loot.end() && t && t->GetClass() == ITEM_CLASS_TRADE_GOODS)
                Add(g_lists[it->second.first].material, item, it->second.second, false, 0);
        } while (r->NextRow());
}

// Leather, hides and scales of the creatures standing there.
void LoadSkins()
{
    if (QueryResult r = WorldDatabase.Query("SELECT DISTINCT CAST(s.Item AS UNSIGNED) FROM skinning_loot_template s "
            "JOIN creature_template_difficulty d ON d.SkinLootID = s.Entry JOIN creature c ON c.id = d.Entry "
            "WHERE c.map IN (0, 1) AND s.ItemType = 0"))
        do
        {
            std::uint32_t const item = std::uint32_t(r->Fetch()[0].GetUInt64());
            ItemTemplate const* t = sObjectMgr->GetItemTemplate(item);
            if (t && t->GetClass() == ITEM_CLASS_TRADE_GOODS)
                Add(g_lists[SKILL_SKINNING].material, item, 0, false, 0);
        } while (r->NextRow());
}

// Fish, and what else the water gives that a recipe or an order can use.
void LoadFish()
{
    if (QueryResult r = WorldDatabase.Query("SELECT DISTINCT CAST(Item AS UNSIGNED) FROM fishing_loot_template WHERE ItemType = 0"))
        do
        {
            std::uint32_t const item = std::uint32_t(r->Fetch()[0].GetUInt64());
            ItemTemplate const* t = sObjectMgr->GetItemTemplate(item);
            if (t && (t->GetClass() == ITEM_CLASS_TRADE_GOODS || t->GetClass() == ITEM_CLASS_CONSUMABLE))
                Add(g_lists[SKILL_FISHING].material, item, 0, false, 0);
        } while (r->NextRow());
}

} // namespace

void Load()
{
    if (g_loaded)
        return;
    g_loaded = true;
    // The recipes that can be learned: from a trainer standing in the world, or from a recipe item. The rest of the skill's spells are
    // left-overs of tests and other versions.
    std::unordered_map<std::uint32_t, std::uint32_t> const taught = ProfessionTrainer::TaughtSpells();
    std::unordered_map<std::uint32_t, std::uint32_t> scrolls;   // spell -> skill the recipe item asks for
    for (auto const& [entry, t] : sObjectMgr->GetItemTemplateStore())
        if (t.GetClass() == ITEM_CLASS_RECIPE)
            for (ItemEffectEntry const* e : t.Effects)
                if (e && e->SpellID > 0)
                {
                    auto const [it, fresh] = scrolls.try_emplace(std::uint32_t(e->SpellID), t.GetRequiredSkillRank());
                    if (!fresh)
                        it->second = std::min(it->second, t.GetRequiredSkillRank());
                }

    // Bolt of Linen Cloth, Smelt Copper, Minor Healing Potion ...: they come with the profession, no trainer has them.
    auto const with_skill = [](SkillLineAbilityEntry const& row)
    {
        return row.GetAcquireMethod() == SkillLineAbilityAcquireMethod::AutomaticSkillRank
            || row.GetAcquireMethod() == SkillLineAbilityAcquireMethod::AutomaticCharLevel;
    };
    for (SkillLineAbilityEntry const* row : sSkillLineAbilityStore)
    {
        std::uint32_t const spell = std::uint32_t(std::max(row->Spell, 0));
        std::uint32_t const line = pt::MainLine(row->SkillLine);
        if (!pt::Find(line) || (!taught.count(spell) && !scrolls.count(spell) && !with_skill(*row)))
            continue;
        SpellInfo const* si = sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE);
        if (!si)
            continue;
        std::uint32_t made = 0;
        bool recipe = false;
        for (SpellEffectInfo const& eff : si->GetEffects())
        {
            if (eff.Effect == SPELL_EFFECT_CREATE_ITEM && eff.ItemType)
                made = eff.ItemType;
            recipe = recipe || eff.Effect == SPELL_EFFECT_CREATE_ITEM || eff.Effect == SPELL_EFFECT_ENCHANT_ITEM;
        }
        if (!recipe)
            continue;
        List& list = g_lists[line];
        // What the trainer or the recipe item asks for; the spell's own number is 1 for many recipes and only the last resort.
        auto const by_trainer = taught.find(spell);
        auto const by_item = scrolls.find(spell);
        std::uint32_t const skill = std::max<std::uint32_t>({ 1u, std::uint32_t(std::max<std::int32_t>(row->MinSkillLineRank, 0)),
            by_trainer != taught.end() ? by_trainer->second : by_item != scrolls.end() ? by_item->second : 0u });
        bool parts = false;
        for (std::size_t i = 0; i < si->Reagent.size(); ++i)
            if (si->Reagent[i] > 0 && si->ReagentCount[i] > 0)
            {
                Add(list.material, std::uint32_t(si->Reagent[i]), skill, false, 0);
                parts = true;
            }
        if (made && parts)
            Add(list.made, made, skill, taught.count(spell) != 0 || with_skill(*row), spell);
    }
    LoadNodes();
    LoadSkins();
    LoadFish();
    std::string text;
    for (auto const& [skill, list] : g_lists)
    {
        std::array<std::uint32_t, 5> tiers{};
        for (auto const& [item, e] : list.made)
            ++tiers[GuildOrder::TierOf(e.skill)];
        text += fmt::format(" {}:{}/{} (ranks {}, {}, {}, {})", skill, list.made.size(), list.material.size(), tiers[1], tiers[2], tiers[3], tiers[4]);
    }
    TC_LOG_INFO("playerbot.v2", "[order_catalog] items per profession (made/materials):{}", text);
}

std::vector<Row> Find(std::uint32_t skill, Kind kind, std::uint32_t tier, std::string const& text, LocaleConstant locale, Player const* bot)
{
    Load();
    std::vector<Row> out;
    std::wstring want;
    if (!Utf8toWStr(text, want))
        return out;
    wstrToLower(want);

    auto const name_of = [locale](ItemTemplate const& t)
    {
        std::string n = t.GetName(locale);
        return n.empty() ? std::string(t.GetName(LOCALE_enUS)) : n;
    };
    if (skill)
    {
        auto const it = g_lists.find(skill);
        if (it == g_lists.end())
            return out;
        for (auto const& [item, e] : kind == Kind::Made ? it->second.made : it->second.material)
        {
            if (tier && GuildOrder::TierOf(e.skill) != tier)
                continue;
            ItemTemplate const* t = sObjectMgr->GetItemTemplate(item);
            std::string name = name_of(*t);
            if (name.empty() || (!want.empty() && !Utf8FitTo(name, want)))
                continue;
            bool const known = bot && std::any_of(e.spells.begin(), e.spells.end(), [bot](std::uint32_t s) { return bot->HasSpell(s); });
            out.push_back({ t, std::move(name), e.skill, known, e.trainer });
        }
        std::sort(out.begin(), out.end(), [](Row const& a, Row const& b)
        {
            if (a.skill != b.skill)
                return a.skill < b.skill;
            if (a.item->GetBaseItemLevel() != b.item->GetBaseItemLevel())   // leather has no skill of its own: light before rugged
                return a.item->GetBaseItemLevel() < b.item->GetBaseItemLevel();
            return a.name != b.name ? a.name < b.name : a.item->GetId() < b.item->GetId();
        });
        return out;
    }

    if (want.size() < GuildOrder::kMinSearch)
        return out;
    struct Hit { std::uint32_t rank; Row row; };
    std::vector<Hit> hits;
    for (auto const& [entry, t] : sObjectMgr->GetItemTemplateStore())
    {
        std::string name = name_of(t);
        if (name.empty() || !Utf8FitTo(name, want) || !Orderable(&t))
            continue;
        std::wstring lower;
        if (!Utf8toWStr(name, lower))
            continue;
        wstrToLower(lower);
        hits.push_back({ GuildOrder::NameRank(lower, want), { &t, std::move(name) } });
    }
    std::sort(hits.begin(), hits.end(), [](Hit const& a, Hit const& b)
    {
        return a.rank != b.rank ? a.rank < b.rank : a.row.name != b.row.name ? a.row.name < b.row.name : a.row.item->GetId() < b.row.item->GetId();
    });
    out.reserve(hits.size());
    for (Hit& h : hits)
        out.push_back(std::move(h.row));
    return out;
}

} // namespace Playerbot::V2::OrderCatalog
