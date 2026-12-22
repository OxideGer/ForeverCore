/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */


// Dungeon Ascension, extra loot: bigger groups and higher tiers find more on bosses and ordinary enemies.
//
// The hook runs after the core rolled a corpse's loot and before it decides who may take what, so the extra items follow the
// group's loot method like every other item. Extra items are rolled in a loot of their own and then moved over: that keeps their
// conditions and random properties, and leaves out what must not come twice (quest items).
//
// Threads: corpses are looted on the map threads. The settings and what is known about the loot tables are behind s_lock.

#include "../DungeonAscension/DungeonAscension.h"
#include "AscensionLootRules.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "Config.h"
#include "Creature.h"
#include "DB2Stores.h"
#include "Formulas.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Loot.h"
#include "LootMgr.h"
#include "Map.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "RBAC.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "Timer.h"
#include <atomic>
#include <mutex>
#include <set>
#include <shared_mutex>
#include <unordered_map>
#include <vector>

using namespace Ascension;
using namespace Trinity::ChatCommands;

namespace
{
    // An extra item may be this much better than the best one of the boss's own table: the first boss of a dungeon does not drop
    // the last one's weapon, and a wing does not drop what belongs to a much harder wing on the same map.
    constexpr uint32 MaxItemLevelAbove = 2;
    constexpr uint32 MaxFailedRolls = 60;
    constexpr uint32 TableSamples = 100;

    struct TableInfo
    {
        bool Boss = false;          // the table gives equipment on at least half of all kills
        uint32 MaxItemLevel = 0;    // of that equipment
    };

    std::atomic<bool> s_enabled = false;
    std::atomic<bool> s_requireLevel = true;
    std::shared_mutex s_lock;
    LootBalance s_balance;                                          // behind s_lock
    std::unordered_map<uint32, TableInfo> s_tables;                 // behind s_lock, by loot id
    std::unordered_map<uint32, std::vector<uint32>> s_bossTables;   // behind s_lock, loot ids by map id

    ItemTemplate const* GetProto(LootItem const& item)
    {
        return item.type == LootItemType::Item ? sObjectMgr->GetItemTemplate(item.itemid) : nullptr;
    }

    bool IsQuestItem(LootItem const& item, ItemTemplate const* proto)
    {
        return item.needs_quest || proto->GetClass() == ITEM_CLASS_QUEST || proto->GetBonding() == BIND_QUEST || proto->GetStartQuest();
    }

    bool IsEquipment(LootItem const& item)
    {
        ItemTemplate const* proto = GetProto(item);
        return proto && (proto->IsWeapon() || proto->IsArmor()) && proto->GetQuality() >= ITEM_QUALITY_UNCOMMON
            && proto->GetQuality() < ITEM_QUALITY_LEGENDARY && !IsQuestItem(item, proto);
    }

    uint32 CountEquipment(Loot const& loot)
    {
        return uint32(std::count_if(loot.items.begin(), loot.items.end(), IsEquipment));
    }

    // Rolls a table into `scratch`, which no player ever sees.
    void Roll(Loot& scratch, uint32 lootId, bool rate, uint16 lootMode)
    {
        scratch.items.clear();
        if (LootTemplate const* table = LootTemplates_Creature.GetLootFor(lootId))
            table->Process(scratch, rate, lootMode, 0);
    }

    void MoveInto(Loot& loot, LootItem const& item)
    {
        loot.items.push_back(item);
        loot.items.back().LootListId = uint32(loot.items.size() - 1);
    }

    // The database does not say who is a boss: hardly any dungeon boss has the boss classification. The loot does, because a boss
    // always leaves equipment and an ordinary enemy rarely does. That also covers rare enemies and new dungeons.
    TableInfo GetTableInfo(uint32 lootId)
    {
        {
            std::shared_lock<std::shared_mutex> guard(s_lock);
            if (auto const itr = s_tables.find(lootId); itr != s_tables.end())
                return itr->second;
        }

        TableInfo info;
        uint32 hits = 0;
        Loot scratch(nullptr, ObjectGuid::Empty, LOOT_CORPSE, nullptr);
        for (uint32 i = 0; i < TableSamples; ++i)
        {
            Roll(scratch, lootId, false, LOOT_MODE_DEFAULT);
            bool hit = false;
            for (LootItem const& item : scratch.items)
                if (IsEquipment(item))
                {
                    hit = true;
                    info.MaxItemLevel = std::max(info.MaxItemLevel, GetProto(item)->GetBaseItemLevel());
                }
            hits += hit;
        }
        info.Boss = hits * 2 >= TableSamples;

        std::unique_lock<std::shared_mutex> guard(s_lock);
        return s_tables.emplace(lootId, info).first->second;
    }

    // Which bosses live in which dungeon: from the spawns. Bosses that only a script summons are missing here, their own table is
    // still used when they die.
    void FindBosses()
    {
        uint32 const start = getMSTime();
        std::unordered_map<uint32, std::set<uint32>> tables;
        for (auto const& [spawnId, data] : sObjectMgr->GetAllCreatureData())
        {
            MapEntry const* map = sMapStore.LookupEntry(data.mapId);
            if (!map || !map->IsNonRaidDungeon())
                continue;
            if (CreatureTemplate const* creature = sObjectMgr->GetCreatureTemplate(data.id))
                if (uint32 const lootId = creature->GetDifficulty(DIFFICULTY_NONE)->LootID)
                    tables[data.mapId].insert(lootId);
        }

        std::unordered_map<uint32, std::vector<uint32>> bosses;
        std::size_t count = 0;
        for (auto const& [mapId, lootIds] : tables)
            for (uint32 const lootId : lootIds)
                if (GetTableInfo(lootId).Boss)
                {
                    bosses[mapId].push_back(lootId);
                    ++count;
                }

        TC_LOG_INFO("scripts.dungeonascension", "Extra loot: {} bosses in {} dungeons found in {} ms", count, bosses.size(),
            GetMSTimeDiffToNow(start));
        std::unique_lock<std::shared_mutex> guard(s_lock);
        s_bossTables = std::move(bosses);
    }

    // Adds equipment to a boss's loot, from its own table and from the other bosses of the dungeon. Returns how many pieces.
    uint32 AddBossLoot(Loot& loot, uint32 mapId, uint32 lootId, uint16 lootMode, Tier tier, uint32 members)
    {
        LootBalance balance;
        std::vector<uint32> others;
        {
            std::shared_lock<std::shared_mutex> guard(s_lock);
            balance = s_balance;
            if (auto const itr = s_bossTables.find(mapId); itr != s_bossTables.end())
                others = itr->second;
        }

        uint32 const missing = ExtraItems(balance.WantedItems(tier, members), CountEquipment(loot), uint32(loot.items.size()), MAX_NR_LOOT_ITEMS);
        if (!missing)
            return 0;

        uint32 const maxItemLevel = GetTableInfo(lootId).MaxItemLevel + MaxItemLevelAbove;
        Loot scratch(nullptr, ObjectGuid::Empty, LOOT_CORPSE, nullptr);
        scratch.SetItemContext(loot.GetItemContext());

        // one piece of equipment, half of the time from the boss's own table; empty when this roll had nothing
        auto const draw = [&]() -> Optional<LootItem>
        {
            bool const own = others.empty() || roll_chance(50.0f);
            Roll(scratch, own ? lootId : others[urand(0, uint32(others.size() - 1))], LootTemplates_Creature.IsRatesAllowed(),
                own ? lootMode : uint16(LOOT_MODE_DEFAULT));
            std::erase_if(scratch.items, [&](LootItem const& item) { return !IsEquipment(item) || GetProto(item)->GetBaseItemLevel() > maxItemLevel; });
            if (scratch.items.empty())
                return {};
            return scratch.items[urand(0, uint32(scratch.items.size() - 1))];
        };
        auto const isBetter = [](LootItem const& left, LootItem const& right)
        {
            ItemTemplate const* a = GetProto(left);
            ItemTemplate const* b = GetProto(right);
            return std::pair(a->GetQuality(), a->GetBaseItemLevel()) > std::pair(b->GetQuality(), b->GetBaseItemLevel());
        };

        uint32 added = 0;
        uint32 failed = 0;
        while (added < missing && failed < MaxFailedRolls)
        {
            auto const mayAdd = [&](LootItem const& item)
            {
                return MayAddCopy(uint32(std::count_if(loot.items.begin(), loot.items.end(),
                    [&](LootItem const& other) { return other.type == LootItemType::Item && other.itemid == item.itemid; })), failed);
            };

            Optional<LootItem> item = draw();
            if (item && !mayAdd(*item))
                item.reset();
            if (roll_chance(balance.For(tier).BetterChance))
                if (Optional<LootItem> second = draw(); second && mayAdd(*second) && (!item || isBetter(*second, *item)))
                    item = std::move(second);

            if (!item)
            {
                ++failed;
                continue;
            }
            MoveInto(loot, *item);
            ++added;
        }
        return added;
    }

    // Rolls an ordinary enemy's table a second time, without what belongs to quests.
    uint32 AddTrashLoot(Loot& loot, uint32 lootId, uint16 lootMode, Tier tier)
    {
        float chance;
        {
            std::shared_lock<std::shared_mutex> guard(s_lock);
            chance = s_balance.For(tier).TrashChance;
        }
        if (!roll_chance(chance))
            return 0;

        Loot scratch(nullptr, ObjectGuid::Empty, LOOT_CORPSE, nullptr);
        scratch.SetItemContext(loot.GetItemContext());
        Roll(scratch, lootId, LootTemplates_Creature.IsRatesAllowed(), lootMode);

        uint32 added = 0;
        for (LootItem const& item : scratch.items)
        {
            if (loot.items.size() >= MAX_NR_LOOT_ITEMS)
                break;
            ItemTemplate const* proto = GetProto(item);
            if (!proto || IsQuestItem(item, proto) || proto->GetClass() == ITEM_CLASS_KEY)
                continue;
            if (proto->GetMaxCount() == 1 && std::any_of(loot.items.begin(), loot.items.end(),
                [&](LootItem const& other) { return other.type == LootItemType::Item && other.itemid == item.itemid; }))
                continue;
            MoveInto(loot, item);
            ++added;
        }
        return added;
    }

    // Extra loot only from enemies that still give experience to the highest member, or a level 60 would farm low dungeons.
    bool IsWorthy(Creature const* creature)
    {
        uint8 highest = 0;
        for (MapReference const& ref : creature->GetMap()->GetPlayers())
            if (Player const* player = ref.GetSource(); player && !player->IsGameMaster())
                highest = std::max<uint8>(highest, player->GetLevel());
        return creature->GetLevel() > Trinity::XP::GetGrayLevel(highest);
    }

    void LoadSettings()
    {
        static constexpr std::array<char const*, TierCount> Names = { "Casual", "Challenging", "Hard", "Heroic", "VeryHard", "Mythic" };

        LootBalance balance;
        balance.ItemsPerMember = sConfigMgr->GetFloatDefault("DungeonAscension.Loot.ItemsPerMember", balance.ItemsPerMember);
        for (std::size_t i = 1; i < TierCount; ++i)
        {
            std::string const key = Trinity::StringFormat("DungeonAscension.Loot.{}.", Names[i]);
            LootTierValues& values = balance.Tiers[i];
            values.BonusItems = uint32(std::clamp(sConfigMgr->GetIntDefault(key + "BonusItems", int32(values.BonusItems)), 0, MAX_NR_LOOT_ITEMS));
            values.TrashChance = sConfigMgr->GetFloatDefault(key + "TrashChance", values.TrashChance);
            values.BetterChance = sConfigMgr->GetFloatDefault(key + "BetterChance", values.BetterChance);
        }
        if (!balance.IsValid())
        {
            TC_LOG_ERROR("scripts.dungeonascension", "dungeon_ascension_loot.conf: ItemsPerMember goes from 0 to 1 and the chances from 0 to "
                "100. The default values are used.");
            balance = LootBalance();
        }

        {
            std::unique_lock<std::shared_mutex> guard(s_lock);
            s_balance = balance;
        }
        s_requireLevel = sConfigMgr->GetBoolDefault("DungeonAscension.Loot.RequireLevel", true);
        s_enabled = sConfigMgr->GetBoolDefault("DungeonAscension.Loot.Enable", false);
    }
}

class dungeon_ascension_loot_world : public WorldScript
{
public:
    dungeon_ascension_loot_world() : WorldScript("dungeon_ascension_loot_world") { }

    void OnConfigLoad(bool reload) override
    {
        LoadSettings();
        if (reload && s_enabled && !_searched)
            Search();
    }

    void OnStartup() override
    {
        if (s_enabled)
            Search();
    }

private:
    void Search()
    {
        _searched = true;
        FindBosses();
    }

    bool _searched = false;
};

class dungeon_ascension_loot_creature : public AllCreatureScript
{
public:
    dungeon_ascension_loot_creature() : AllCreatureScript("dungeon_ascension_loot_creature") { }

    void OnCreatureLootRolled(Creature* creature, Loot& loot, uint32 lootId, uint16 lootMode) override
    {
        if (!s_enabled)
            return;
        Optional<RunInfo> const run = GetRunInfo(creature->GetMap());
        if (!run || !run->Active || run->Difficulty == Tier::Casual)
            return;
        if (s_requireLevel && !IsWorthy(creature))
            return;

        if (!GetTableInfo(lootId).Boss)
        {
            AddTrashLoot(loot, lootId, lootMode, run->Difficulty);
            return;
        }

        uint32 const before = CountEquipment(loot);
        uint32 const added = AddBossLoot(loot, creature->GetMapId(), lootId, lootMode, run->Difficulty, run->Members);
        TC_LOG_INFO("scripts.dungeonascension", "Extra loot: {} (entry {}, instance {}), tier {}, members {}: {} + {} pieces of equipment",
            creature->GetName(), creature->GetEntry(), creature->GetInstanceId(), uint32(run->Difficulty) + 1, run->Members, before, added);
    }
};

class dungeon_ascension_loot_command : public CommandScript
{
public:
    dungeon_ascension_loot_command() : CommandScript("dungeon_ascension_loot_command") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable commandTable =
        {
            { "ascensionloot", HandlePreview, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
        };
        return commandTable;
    }

    // Shows what a boss would leave, without killing it: one example and the average of many kills. Nobody receives anything.
    static bool HandlePreview(ChatHandler* handler, uint32 entry, uint32 tierNumber, uint32 members)
    {
        CreatureTemplate const* creature = sObjectMgr->GetCreatureTemplate(entry);
        uint32 const lootId = creature ? creature->GetDifficulty(DIFFICULTY_NONE)->LootID : 0;
        if (!lootId || !LootTemplates_Creature.GetLootFor(lootId) || !tierNumber || tierNumber > TierCount || !members || members > 40)
        {
            handler->SendSysMessage("Usage: .ascensionloot <creature entry with loot> <tier 1-6> <members 1-40>");
            handler->SetSentErrorMessage(true);
            return false;
        }

        uint32 mapId = 0;
        {
            std::shared_lock<std::shared_mutex> guard(s_lock);
            for (auto const& [id, lootIds] : s_bossTables)
                if (std::find(lootIds.begin(), lootIds.end(), lootId) != lootIds.end())
                    mapId = id;
        }

        constexpr uint32 Kills = 200;
        Tier const tier = Tier(tierNumber - 1);
        bool const boss = GetTableInfo(lootId).Boss;
        uint32 items = 0;
        uint32 equipment = 0;
        Loot loot(nullptr, ObjectGuid::Empty, LOOT_CORPSE, nullptr);
        for (uint32 i = 0; i < Kills; ++i)
        {
            Roll(loot, lootId, LootTemplates_Creature.IsRatesAllowed(), LOOT_MODE_DEFAULT);
            if (boss)
                AddBossLoot(loot, mapId, lootId, LOOT_MODE_DEFAULT, tier, members);
            else
                AddTrashLoot(loot, lootId, LOOT_MODE_DEFAULT, tier);
            items += uint32(loot.items.size());
            equipment += CountEquipment(loot);
        }

        handler->SendSysMessage(Trinity::StringFormat("{} ({}): {}, map {}, average of {} kills: {:.1f} items, {:.1f} of them equipment. Example:",
            creature->Name, entry, boss ? "boss" : "ordinary enemy", mapId, Kills, float(items) / Kills, float(equipment) / Kills));
        for (LootItem const& item : loot.items)
            if (ItemTemplate const* proto = GetProto(item))
                handler->SendSysMessage(Trinity::StringFormat("  {} x{} ({}), quality {}, item level {}", proto->GetName(LOCALE_enUS), item.count,
                    item.itemid, proto->GetQuality(), proto->GetBaseItemLevel()));
        return true;
    }
};

void AddSC_dungeon_ascension_loot()
{
    new dungeon_ascension_loot_world();
    new dungeon_ascension_loot_creature();
    new dungeon_ascension_loot_command();
}
