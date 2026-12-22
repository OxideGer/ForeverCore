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

// Dungeon Ascension, level 60: a dungeon copy in this mode has enemies around level 60, and its bosses leave pre-raid equipment.
//
// The core computes health, hits and flat spell values for the new level (AllCreatureScript::OverrideCreatureLevel). This module only
// chooses the level, makes up for the weaker multipliers of low dungeons and swaps the equipment.
//
// Threads: creatures spawn and die on the map threads. The modes are behind s_lock. Switching happens on the world thread, the
// creatures that are already there follow before the next map update.

#include "../DungeonAscension/DungeonAscension.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "Config.h"
#include "Creature.h"
#include "DB2Stores.h"
#include "DatabaseEnv.h"
#include "ItemTemplate.h"
#include "Level60Rules.h"
#include "Level60Texts.h"
#include "Log.h"
#include "Loot.h"
#include "LootMgr.h"
#include "Map.h"
#include "MapManager.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "RBAC.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "TemporarySummon.h"
#include "Timer.h"
#include "Util.h"
#include "WorldSession.h"
#include <atomic>
#include <mutex>
#include <set>
#include <shared_mutex>
#include <tuple>
#include <unordered_map>
#include <unordered_set>

using namespace Ascension;
using namespace Trinity::ChatCommands;

namespace
{
    constexpr uint32 UpdateIntervalMs = 250;
    constexpr std::size_t OwnListSize = 20;     // a dungeon with this many pre-raid items of its own keeps them

    std::atomic<bool> s_enabled = false;
    std::atomic<uint32> s_minLevel = 60;
    std::atomic<float> s_health = 1.0f;
    std::atomic<float> s_damage = 1.0f;
    std::shared_mutex s_lock;
    std::unordered_set<uint32> s_active;        // behind s_lock: the dungeon copies in level 60 mode, by instance id
    std::unordered_set<uint32> s_changed;       // behind s_lock: the copies whose creatures have to follow

    bool IsActive(Map const* map)
    {
        if (!s_enabled || !map || !map->IsNonRaidDungeon())
            return false;
        std::shared_lock<std::shared_mutex> guard(s_lock);
        return s_active.contains(map->GetInstanceId());
    }

    Rank GetRank(Creature const* creature)
    {
        if (GetLootTableInfo(creature->GetCreatureDifficulty()->LootID).Boss)
            return Rank::Boss;
        switch (creature->GetCreatureTemplate()->Classification)
        {
            case CreatureClassifications::Elite:
            case CreatureClassifications::RareElite:
            case CreatureClassifications::Obsolete:     // the old "world boss"
                return Rank::Elite;
            default:
                return Rank::Normal;
        }
    }

    template<typename... Args>
    std::string TextFor(Player const* player, Level60Text text, Args&&... args)
    {
        return Trinity::StringVFormat(Level60TextsFor(player->GetSession()->GetSessionDbcLocale()).Texts[std::size_t(text)],
            Trinity::MakeFormatArgs(args...));
    }

    struct ItemLists
    {
        std::set<uint32> All;
        std::map<uint32, std::vector<uint32>> ByMap;
    };

    // The items in the loot tables of these bosses, without what they drop only as part of the world's loot
    std::set<uint32> FindItems(std::vector<uint32> const& lootIds)
    {
        std::set<uint32> items;
        std::set<uint32> known;
        std::set<uint32> next(lootIds.begin(), lootIds.end());
        char const* table = "creature_loot_template";
        while (!next.empty())
        {
            std::string ids;
            for (uint32 id : next)
                ids += Trinity::StringFormat("{}{}", ids.empty() ? "" : ",", id);
            next.clear();

            QueryResult result = WorldDatabase.Query(Trinity::StringFormat("SELECT ItemType, Item FROM {} WHERE Entry IN ({}) AND QuestRequired = 0 "
                "AND ((ItemType = 0 AND (Chance >= 1 OR GroupId > 0)) OR (ItemType = 1 AND (Chance >= 20 OR GroupId > 0)))", table, ids).c_str());
            table = "reference_loot_template";
            if (!result)
                break;
            do
            {
                Field* fields = result->Fetch();
                uint32 const id = fields[1].GetUInt32();
                if (fields[0].GetInt8() == 0)
                    items.insert(id);
                else if (known.insert(id).second)
                    next.insert(id);
            } while (result->NextRow());
        }
        return items;
    }

    // Pre-raid equipment: what the bosses of all dungeons leave, rare or better, in the item levels below the raids. A dungeon that
    // was made for level 60 keeps its own, all others get a list of their own from everything.
    ItemLists BuildLists()
    {
        uint32 const start = getMSTime();
        uint32 const minItemLevel = uint32(std::max(1, sConfigMgr->GetIntDefault("DungeonAscension.Level60.MinItemLevel", 57)));
        uint32 const maxItemLevel = uint32(std::max(1, sConfigMgr->GetIntDefault("DungeonAscension.Level60.MaxItemLevel", 66)));

        ItemLists lists;
        for (auto const& [mapId, lootIds] : GetBossTables())
        {
            std::vector<uint32>& own = lists.ByMap[mapId];
            for (uint32 const id : FindItems(lootIds))
            {
                ItemTemplate const* proto = sObjectMgr->GetItemTemplate(id);
                if (!proto || !(proto->IsWeapon() || proto->IsArmor()) || proto->GetInventoryType() == INVTYPE_NON_EQUIP
                    || proto->GetQuality() < ITEM_QUALITY_RARE || proto->GetQuality() > ITEM_QUALITY_EPIC
                    || proto->GetBaseItemLevel() < minItemLevel || proto->GetBaseItemLevel() > maxItemLevel
                    || proto->GetBaseRequiredLevel() > 60 || proto->GetBonding() == BIND_QUEST || proto->GetStartQuest())
                    continue;
                own.push_back(id);
                lists.All.insert(id);
            }
        }

        std::vector<uint32> items(lists.All.begin(), lists.All.end());
        std::sort(items.begin(), items.end(), [](uint32 left, uint32 right)
        {
            auto const key = [](uint32 id)
            {
                ItemTemplate const* proto = sObjectMgr->GetItemTemplate(id);
                return std::tuple(uint32(proto->GetInventoryType()), proto->GetClass(), proto->GetSubClass(), id);
            };
            return key(left) < key(right);
        });

        std::vector<uint32> dungeons;
        for (auto const& [mapId, own] : lists.ByMap)
            if (own.size() < OwnListSize)
                dungeons.push_back(mapId);

        for (auto const& [mapId, dealt] : DealItems(items, dungeons))
        {
            std::vector<uint32>& list = lists.ByMap[mapId];
            list.insert(list.end(), dealt.begin(), dealt.end());
            std::sort(list.begin(), list.end());
            list.erase(std::unique(list.begin(), list.end()), list.end());
        }

        TC_LOG_INFO("scripts.dungeonascension", "Level 60 mode: {} pre-raid items for {} dungeons ({} keep their own) in {} ms", items.size(),
            lists.ByMap.size(), lists.ByMap.size() - dungeons.size(), GetMSTimeDiffToNow(start));
        return lists;
    }

    // Built once, by the first call: from OnStartup, before any player is here.
    ItemLists const& GetLists()
    {
        static ItemLists const lists = BuildLists();
        return lists;
    }

    void LoadSettings()
    {
        s_minLevel = uint32(std::clamp(sConfigMgr->GetIntDefault("DungeonAscension.Level60.MinLevel", 60), 1, 60));
        s_health = std::clamp(sConfigMgr->GetFloatDefault("DungeonAscension.Level60.Health", 1.0f), 0.1f, 10.0f);
        s_damage = std::clamp(sConfigMgr->GetFloatDefault("DungeonAscension.Level60.Damage", 1.0f), 0.1f, 10.0f);
        s_enabled = sConfigMgr->GetBoolDefault("DungeonAscension.Level60.Enable", false);
    }

    // The creatures that are already there take their new level. Returns false if one was in a fight and has to wait.
    bool ChangeLevels(Map* map)
    {
        std::vector<Creature*> creatures;
        std::vector<Guardian*> guardians;   // of creatures
        for (auto const& [guid, creature] : map->GetObjectsStore().Data.FindContainer<Creature>())
            if (creature && creature->IsInWorld() && creature->IsAlive() && !creature->IsTotem() && !BelongsToPlayer(creature))
            {
                if (creature->IsGuardian())
                    guardians.push_back(static_cast<Guardian*>(creature));
                else
                    creatures.push_back(creature);
            }

        bool complete = true;
        for (Creature* creature : creatures)
        {
            if (creature->IsInCombat() || creature->IsInEvadeMode())
            {
                complete = false;
                continue;
            }
            creature->SelectLevel();
            creature->UpdateAllStats();
            creature->SetFullHealth();
            creature->ResetPlayerDamageReq();
            if (creature->GetPowerType() == POWER_MANA)
                creature->SetPower(POWER_MANA, creature->GetMaxPower(POWER_MANA));
        }

        // they have the level of their summoner
        for (Guardian* guardian : guardians)
        {
            Unit const* owner = guardian->GetOwner();
            if (!owner || guardian->IsInCombat())
                continue;
            guardian->SelectLevel();
            guardian->InitStatsForLevel(owner->GetLevel());
            guardian->SetFullHealth();
        }
        return complete;
    }

    class Level60Extension : public Extension
    {
    public:
        void ModifyRates(Creature const* creature, CreatureRates& rates) const override
        {
            uint8 const ownLevel = creature->GetLevelBeforeOverride();
            if (!ownLevel)
                return;
            float damage = s_damage;
            float health = s_health;
            // The creatures that Forever added have multipliers of another kind, and their low dungeons are not weaker than the high ones.
            if (ClassicCreatureStats const* stats = sObjectMgr->GetCreatureClassicStats(creature->GetEntry()))
            {
                Rank const rank = GetRank(creature);
                damage *= DamageCorrection(ownLevel, rank, stats->DamageMultiplier);
                health *= HealthCorrection(ownLevel, rank, stats->HealthMultiplier);
            }
            rates.Health *= health;
            rates.MeleeDamage *= damage;
            rates.SpellDamage *= damage;
        }

        uint32 DrawEquipment(Map const* map) const override
        {
            if (!IsActive(map))
                return 0;
            auto const itr = GetLists().ByMap.find(map->GetId());
            if (itr == GetLists().ByMap.end() || itr->second.empty())
                return 0;
            return itr->second[urand(0, uint32(itr->second.size() - 1))];
        }

        void Describe(Player const* player, Map const* map, std::vector<std::string>& lines) const override
        {
            if (!s_enabled)
                return;
            if (IsActive(map))
                lines.push_back(TextFor(player, Level60Text::Active));
            else if (player->GetLevel() >= s_minLevel)
                lines.push_back(TextFor(player, Level60Text::Offer));
        }

        void AppendHubState(Map const* map, std::string& state) const override
        {
            if (s_enabled)
                state += Trinity::StringFormat(" level60={} level60min={}", IsActive(map) ? 1 : 0, s_minLevel.load());
        }

        Optional<bool> HandleOption(ChatHandler* handler, Player* player, Map* map, std::string_view args) override
        {
            bool const on = args == "60";
            if (!s_enabled || (!on && !StringEqualI(args, "60 off")))
                return {};

            auto const refuse = [handler](std::string const& message)
            {
                handler->SendSysMessage(message);
                handler->SetSentErrorMessage(true);
                return false;
            };

            if (on)
            {
                uint32 below = 0;
                for (MapReference const& ref : map->GetPlayers())
                    if (Player const* member = ref.GetSource(); member && !member->IsGameMaster() && member->GetLevel() < s_minLevel)
                        ++below;
                if (below)
                    return refuse(TextFor(player, Level60Text::NeedLevel, s_minLevel.load(), below));
            }

            {
                std::unique_lock<std::shared_mutex> guard(s_lock);
                bool const changed = on ? s_active.insert(map->GetInstanceId()).second : s_active.erase(map->GetInstanceId()) != 0;
                if (changed)
                    s_changed.insert(map->GetInstanceId());
            }
            TC_LOG_INFO("scripts.dungeonascension", "Level 60 mode: {} for map {} instance {}", on ? "on" : "off", map->GetId(), map->GetInstanceId());

            for (MapReference const& ref : map->GetPlayers())
                if (Player* member = ref.GetSource(); member && member->GetSession() && !member->GetSession()->IsBot())
                {
                    std::string const message = TextFor(member, on ? Level60Text::Active : Level60Text::Off);
                    ChatHandler(member->GetSession()).SendSysMessage(message);
                    member->GetSession()->SendNotification("%s", message.c_str());
                }
            return true;
        }
    };
}

class dungeon_ascension_level60_world : public WorldScript
{
public:
    dungeon_ascension_level60_world() : WorldScript("dungeon_ascension_level60_world") { }

    void OnConfigLoad(bool reload) override
    {
        LoadSettings();
        if (reload && s_enabled)
            GetLists();
    }

    void OnStartup() override
    {
        if (s_enabled)
            GetLists();
    }

    void OnBeforeMapsUpdate(uint32 diff) override
    {
        _elapsed += diff;
        if (_elapsed < UpdateIntervalMs)
            return;
        _elapsed = 0;

        std::unordered_set<uint32> changed;
        {
            std::unique_lock<std::shared_mutex> guard(s_lock);
            if (s_active.empty() && s_changed.empty())
                return;
            changed.swap(s_changed);
        }

        std::unordered_set<uint32> ids;
        std::vector<Map*> maps;
        sMapMgr->DoForAllMaps([&](Map* map)
        {
            if (!map->IsNonRaidDungeon())
                return;
            ids.insert(map->GetInstanceId());
            if (changed.contains(map->GetInstanceId()))
                maps.push_back(map);
        });

        std::vector<uint32> waiting;
        for (Map* map : maps)
            if (!ChangeLevels(map))
                waiting.push_back(map->GetInstanceId());

        // instance ids are used again: forget the copies that are gone
        std::unique_lock<std::shared_mutex> guard(s_lock);
        std::erase_if(s_active, [&ids](uint32 id) { return !ids.contains(id); });
        s_changed.insert(waiting.begin(), waiting.end());
    }

    bool CanEnterInstance(InstanceMap const* map, Player const* player) override
    {
        if (player->GetLevel() >= s_minLevel || !IsActive(map))
            return true;
        if (WorldSession* session = player->GetSession(); session && !session->IsBot())
            ChatHandler(session).SendSysMessage(TextFor(player, Level60Text::EntryRefused, s_minLevel.load()));
        return false;
    }

private:
    uint32 _elapsed = 0;
};

class dungeon_ascension_level60_creature : public AllCreatureScript
{
public:
    dungeon_ascension_level60_creature() : AllCreatureScript("dungeon_ascension_level60_creature") { }

    bool OverrideCreatureLevel(Creature const* creature, uint8& level) override
    {
        Map const* map = creature->FindMap();
        if (!IsActive(map) || !GetRunInfo(map) || creature->IsCritter() || creature->IsTrigger() || BelongsToPlayer(creature))
            return false;
        LevelRange const range = LevelsFor(GetRank(creature));
        level = std::max<uint8>(level, uint8(urand(range.Min, range.Max)));
        return true;
    }

    // Equipment that is too weak for level 60 is swapped for a piece from the dungeon's list. Whichever of the extensions comes first:
    // the extra loot asks for the same list (Ascension::DrawEquipment).
    void OnCreatureLootRolled(Creature* creature, Loot& loot, uint32 lootId, uint16 /*lootMode*/) override
    {
        Map const* map = creature->GetMap();
        if (!IsActive(map) || !GetRunInfo(map) || !GetLootTableInfo(lootId).Boss)
            return;

        Loot scratch(nullptr, ObjectGuid::Empty, LOOT_CORPSE, nullptr);
        scratch.SetItemContext(loot.GetItemContext());
        uint32 swapped = 0;
        for (LootItem& item : loot.items)
        {
            if (!IsEquipment(item) || GetLists().All.contains(item.itemid))
                continue;

            uint32 entry = 0;
            for (uint32 attempt = 0; attempt < 10; ++attempt)
            {
                entry = Ascension::DrawEquipment(map);
                if (std::none_of(loot.items.begin(), loot.items.end(), [entry](LootItem const& other)
                    { return other.type == LootItemType::Item && other.itemid == entry; }))
                    break;
            }
            if (!entry)
                return;

            scratch.items.clear();
            scratch.AddItem(LootStoreItem(entry, LootStoreItem::Type::Item, 100.0f, false, LOOT_MODE_DEFAULT, 0, 1, 1));
            if (scratch.items.empty())
                continue;
            uint32 const position = item.LootListId;
            item = scratch.items.front();
            item.LootListId = position;
            ++swapped;
        }
        TC_LOG_INFO("scripts.dungeonascension", "Level 60 mode: {} (entry {}, instance {}), {} pieces of equipment swapped", creature->GetName(),
            creature->GetEntry(), creature->GetInstanceId(), swapped);
    }
};

class dungeon_ascension_level60_command : public CommandScript
{
public:
    dungeon_ascension_level60_command() : CommandScript("dungeon_ascension_level60_command") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable commandTable =
        {
            { "ascension60", HandleList, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
        };
        return commandTable;
    }

    // The pre-raid items of a dungeon, or all dungeons with the size of their list
    static bool HandleList(ChatHandler* handler, Optional<uint32> mapId)
    {
        ItemLists const& lists = GetLists();
        if (!mapId)
        {
            for (auto const& [id, items] : lists.ByMap)
            {
                MapEntry const* map = sMapStore.LookupEntry(id);
                handler->SendSysMessage(Trinity::StringFormat("{} {}: {} items, {} bosses", id, map ? map->MapName[LOCALE_enUS] : "?", items.size(),
                    GetBossTables().at(id).size()));
            }
            return true;
        }

        auto const itr = lists.ByMap.find(*mapId);
        if (itr == lists.ByMap.end())
        {
            handler->SendSysMessage("Usage: .ascension60 [map id of a dungeon]");
            handler->SetSentErrorMessage(true);
            return false;
        }
        for (uint32 const id : itr->second)
        {
            ItemTemplate const* proto = sObjectMgr->GetItemTemplate(id);
            handler->SendSysMessage(Trinity::StringFormat("  {} ({}), quality {}, item level {}, needs level {}, slot {}", proto->GetName(LOCALE_enUS),
                id, proto->GetQuality(), proto->GetBaseItemLevel(), proto->GetBaseRequiredLevel(), uint32(proto->GetInventoryType())));
        }
        return true;
    }
};

void AddSC_dungeon_ascension_level60()
{
    static Level60Extension extension;
    RegisterExtension(&extension);
    new dungeon_ascension_level60_world();
    new dungeon_ascension_level60_creature();
    new dungeon_ascension_level60_command();
}
