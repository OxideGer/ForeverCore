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

// Dungeon Ascension: who is a boss. The database does not say it: hardly any dungeon boss has the boss classification. The loot does,
// because a boss always leaves equipment and an ordinary enemy rarely does. That also covers rare enemies and new dungeons.

#include "DungeonAscension.h"
#include "CreatureData.h"
#include "DB2Stores.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Loot.h"
#include "LootMgr.h"
#include "ObjectMgr.h"
#include "Timer.h"
#include <mutex>
#include <set>
#include <shared_mutex>
#include <unordered_map>

namespace
{
    constexpr uint32 TableSamples = 100;

    std::shared_mutex s_tablesLock;
    std::unordered_map<uint32, Ascension::LootTableInfo> s_tables;  // behind s_tablesLock, by loot id

    std::map<uint32, std::vector<uint32>> FindBosses()
    {
        uint32 const start = getMSTime();
        std::map<uint32, std::set<uint32>> tables;
        for (auto const& [spawnId, data] : sObjectMgr->GetAllCreatureData())
        {
            MapEntry const* map = sMapStore.LookupEntry(data.mapId);
            if (!map || !map->IsNonRaidDungeon())
                continue;
            if (CreatureTemplate const* creature = sObjectMgr->GetCreatureTemplate(data.id))
                if (uint32 const lootId = creature->GetDifficulty(DIFFICULTY_NONE)->LootID)
                    tables[data.mapId].insert(lootId);
        }

        std::map<uint32, std::vector<uint32>> bosses;
        std::size_t count = 0;
        for (auto const& [mapId, lootIds] : tables)
            for (uint32 const lootId : lootIds)
                if (Ascension::GetLootTableInfo(lootId).Boss)
                {
                    bosses[mapId].push_back(lootId);
                    ++count;
                }

        TC_LOG_INFO("scripts.dungeonascension", "Dungeon Ascension: {} bosses in {} dungeons found in {} ms", count, bosses.size(),
            GetMSTimeDiffToNow(start));
        return bosses;
    }
}

bool Ascension::IsEquipment(LootItem const& item)
{
    if (item.type != LootItemType::Item || item.needs_quest)
        return false;
    ItemTemplate const* proto = sObjectMgr->GetItemTemplate(item.itemid);
    return proto && (proto->IsWeapon() || proto->IsArmor()) && proto->GetQuality() >= ITEM_QUALITY_UNCOMMON
        && proto->GetQuality() < ITEM_QUALITY_LEGENDARY && proto->GetBonding() != BIND_QUEST && !proto->GetStartQuest();
}

Ascension::LootTableInfo Ascension::GetLootTableInfo(uint32 lootId)
{
    {
        std::shared_lock<std::shared_mutex> guard(s_tablesLock);
        if (auto const itr = s_tables.find(lootId); itr != s_tables.end())
            return itr->second;
    }

    LootTableInfo info;
    if (LootTemplate const* table = LootTemplates_Creature.GetLootFor(lootId))
    {
        uint32 hits = 0;
        Loot scratch(nullptr, ObjectGuid::Empty, LOOT_CORPSE, nullptr);
        for (uint32 i = 0; i < TableSamples; ++i)
        {
            scratch.items.clear();
            table->Process(scratch, false, LOOT_MODE_DEFAULT, 0);
            bool hit = false;
            for (LootItem const& item : scratch.items)
                if (IsEquipment(item))
                {
                    hit = true;
                    info.MaxItemLevel = std::max(info.MaxItemLevel, sObjectMgr->GetItemTemplate(item.itemid)->GetBaseItemLevel());
                }
            hits += hit;
        }
        info.Boss = hits * 2 >= TableSamples;
    }

    std::unique_lock<std::shared_mutex> guard(s_tablesLock);
    return s_tables.emplace(lootId, info).first->second;
}

std::map<uint32, std::vector<uint32>> const& Ascension::GetBossTables()
{
    static std::map<uint32, std::vector<uint32>> const bosses = FindBosses();
    return bosses;
}
