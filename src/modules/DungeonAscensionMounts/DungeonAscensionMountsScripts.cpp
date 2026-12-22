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

// Dungeon Ascension, mounts: a finished run on a high tier has a small chance of a rare mount for one of the players.
//
// The mount goes straight to the winner and not into the boss's loot: there the bots of the group would roll for it.

#include "../DungeonAscension/DungeonAscension.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "CollectionMgr.h"
#include "Config.h"
#include "Creature.h"
#include "DB2Stores.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Map.h"
#include "MountRules.h"
#include "MountTexts.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "RBAC.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "StringConvert.h"
#include "StringFormat.h"
#include "Util.h"
#include "WorldSession.h"
#include <atomic>
#include <mutex>
#include <shared_mutex>

using namespace Ascension;
using namespace Trinity::ChatCommands;

namespace
{
    // Mounts the client knows and nothing on the server gives (22 December 2026)
    char const* const DefaultMounts =
        "12325 12326 12327 18768 "          // Alliance: Primal Leopard, Tawny Sabercat, Golden Sabercat, Swift Dawnsaber
        "265838 265839 265840 277960 "      // Horde: green, dark and purple Skeletal Horse, Lavender Kodo
        "13325 23193 269673";               // everyone: Fluorescent Green Mechanostrider, Skeletal Steed, Swift Regal Galestrider

    std::atomic<bool> s_enabled = false;
    std::atomic<bool> s_requireLevel = true;
    std::shared_mutex s_lock;
    MountChances s_chances;             // behind s_lock
    std::vector<uint32> s_mounts;       // behind s_lock, item entries

    template<typename... Args>
    std::string TextFor(Player const* player, MountText text, Args&&... args)
    {
        return Trinity::StringVFormat(MountTextsFor(player->GetSession()->GetSessionDbcLocale()).Texts[std::size_t(text)],
            Trinity::MakeFormatArgs(args...));
    }

    // The spell of the mount that this item teaches, or 0
    uint32 GetMountSpell(ItemTemplate const* proto)
    {
        for (ItemEffectEntry const* effect : proto->Effects)
            if (effect->SpellID > 0 && sDB2Manager.GetMount(effect->SpellID))
                return effect->SpellID;
        return 0;
    }

    bool IsRealPlayer(Player const* player)
    {
        return player && player->GetSession() && !player->GetSession()->IsBot() && !player->IsGameMaster();
    }

    std::vector<uint32> GetUsableMounts(Player const* player, std::vector<uint32> const& mounts)
    {
        std::vector<uint32> usable;
        for (uint32 const id : mounts)
        {
            ItemTemplate const* proto = sObjectMgr->GetItemTemplate(id);
            if (!proto || !proto->GetAllowableRace().HasRace(player->GetRace()) || !(proto->GetAllowableClass() & player->GetClassMask()))
                continue;
            uint32 const spell = GetMountSpell(proto);
            if (!spell || player->HasSpell(spell) || player->GetSession()->GetCollectionMgr()->GetAccountMounts().contains(spell)
                || player->HasItemCount(id, 1, true))
                continue;
            usable.push_back(id);
        }
        return usable;
    }

    // Returns false if it went to the mailbox
    bool GiveMount(Player* player, uint32 item)
    {
        ItemPosCountVec dest;
        if (player->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, item, 1) == EQUIP_ERR_OK && player->AddItem(item, 1))
            return true;
        player->SendItemRetrievalMail(item, 1, ItemContext::NONE);
        return false;
    }

    void Award(std::vector<Player*> const& present, std::vector<uint32> const& mounts, uint32 instanceId)
    {
        std::vector<Player*> players;
        std::vector<std::vector<uint32>> usable;
        for (Player* player : present)
            if (IsRealPlayer(player))
            {
                players.push_back(player);
                usable.push_back(GetUsableMounts(player, mounts));
            }

        auto const draw = DrawMount(usable, [](uint32 max) { return urand(0, max); });
        if (!draw)
        {
            TC_LOG_INFO("scripts.dungeonascension", "Rare mounts: nobody in instance {} has a mount left to win", instanceId);
            return;
        }

        Player* winner = players[draw->first];
        ItemTemplate const* proto = sObjectMgr->GetItemTemplate(draw->second);
        bool const inBags = GiveMount(winner, draw->second);
        TC_LOG_INFO("scripts.dungeonascension", "Rare mounts: {} receives {} ({}){}", winner->GetGUID().ToString(), proto->GetName(LOCALE_enUS),
            draw->second, inBags ? "" : " by mail");

        for (Player* player : players)
        {
            std::string const message = TextFor(player, MountText::Won, winner->GetName(), proto->GetName(player->GetSession()->GetSessionDbcLocale()));
            ChatHandler(player->GetSession()).SendSysMessage(message);
            player->GetSession()->SendNotification("%s", message.c_str());
        }
        if (!inBags)
            ChatHandler(winner->GetSession()).SendSysMessage(TextFor(winner, MountText::Mailed, proto->GetName(winner->GetSession()->GetSessionDbcLocale())));
    }

    // Settings are read before the item templates are loaded: the mounts are checked in OnStartup.
    void LoadSettings()
    {
        static constexpr std::array<char const*, TierCount> Names = { "Casual", "Challenging", "Hard", "Heroic", "VeryHard", "Mythic" };

        MountChances chances;
        for (std::size_t i = 0; i < TierCount; ++i)
            chances.Percent[i] = sConfigMgr->GetFloatDefault(Trinity::StringFormat("DungeonAscension.Mounts.{}.Chance", Names[i]), chances.Percent[i]);
        if (!chances.IsValid())
        {
            TC_LOG_ERROR("scripts.dungeonascension", "dungeon_ascension_mounts.conf: the chances go from 0 to 100. The default values are used.");
            chances = MountChances();
        }

        std::vector<uint32> mounts;
        std::string const list = sConfigMgr->GetStringDefault("DungeonAscension.Mounts.Items", DefaultMounts);
        for (std::string_view word : Trinity::Tokenize(list, ' ', false))
        {
            if (Optional<uint32> id = Trinity::StringTo<uint32>(word))
                mounts.push_back(*id);
            else
                TC_LOG_ERROR("scripts.dungeonascension", "DungeonAscension.Mounts.Items: '{}' is not an item entry.", word);
        }

        std::unique_lock<std::shared_mutex> guard(s_lock);
        s_chances = chances;
        s_mounts = std::move(mounts);
        s_requireLevel = sConfigMgr->GetBoolDefault("DungeonAscension.Mounts.RequireLevel", true);
        s_enabled = sConfigMgr->GetBoolDefault("DungeonAscension.Mounts.Enable", false);
    }

    void CheckMounts()
    {
        std::unique_lock<std::shared_mutex> guard(s_lock);
        std::erase_if(s_mounts, [](uint32 id)
        {
            ItemTemplate const* proto = sObjectMgr->GetItemTemplate(id);
            if (proto && GetMountSpell(proto))
                return false;
            TC_LOG_ERROR("scripts.dungeonascension", "DungeonAscension.Mounts.Items: item {} does not exist or teaches no mount.", id);
            return true;
        });
        TC_LOG_INFO("scripts.dungeonascension", "Rare mounts: {} mounts", s_mounts.size());
    }

    class MountExtension : public Extension
    {
    public:
        void Describe(Player const* player, Map const* map, std::vector<std::string>& lines) const override
        {
            Optional<RunInfo> const run = GetRunInfo(map);
            if (!s_enabled || !run)
                return;
            float chance;
            {
                std::shared_lock<std::shared_mutex> guard(s_lock);
                chance = s_chances.For(run->Difficulty);
            }
            if (chance > 0.0f)
                lines.push_back(TextFor(player, MountText::Chance, chance));
        }

        void AppendHubState(Map const* map, std::string& state) const override
        {
            if (!s_enabled)
                return;
            Optional<RunInfo> const run = GetRunInfo(map);
            std::shared_lock<std::shared_mutex> guard(s_lock);
            state += Trinity::StringFormat(" mount={:.2f}", run ? s_chances.For(run->Difficulty) : 0.0f);
        }

        void OnRunFinished(Creature* boss, RunInfo const& run) override
        {
            if (!s_enabled)
                return;

            float chance;
            std::vector<uint32> mounts;
            {
                std::shared_lock<std::shared_mutex> guard(s_lock);
                chance = s_chances.For(run.Difficulty);
                mounts = s_mounts;
            }
            if (chance <= 0.0f || (s_requireLevel && !IsWorthwhile(boss)))
                return;

            bool const won = roll_chance(chance);
            TC_LOG_INFO("scripts.dungeonascension", "Rare mounts: {} (entry {}, instance {}), tier {}, chance {}%: {}", boss->GetName(), boss->GetEntry(),
                boss->GetInstanceId(), uint32(run.Difficulty) + 1, chance, won ? "won" : "nothing");
            if (!won)
                return;

            std::vector<Player*> present;
            for (MapReference const& ref : boss->GetMap()->GetPlayers())
                present.push_back(ref.GetSource());
            Award(present, mounts, boss->GetInstanceId());
        }
    };
}

class dungeon_ascension_mounts_world : public WorldScript
{
public:
    dungeon_ascension_mounts_world() : WorldScript("dungeon_ascension_mounts_world") { }

    void OnConfigLoad(bool reload) override
    {
        LoadSettings();
        if (reload && s_enabled)
            CheckMounts();
    }

    void OnStartup() override
    {
        if (s_enabled)
            CheckMounts();
    }
};

class dungeon_ascension_mounts_command : public CommandScript
{
public:
    dungeon_ascension_mounts_command() : CommandScript("dungeon_ascension_mounts_command") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable commandTable =
        {
            { "ascensionmounts", HandleList, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
        };
        return commandTable;
    }

    // The chances and the mounts. Nobody receives anything.
    static bool HandleList(ChatHandler* handler)
    {
        std::shared_lock<std::shared_mutex> guard(s_lock);
        for (std::size_t i = 0; i < TierCount; ++i)
            handler->SendSysMessage(Trinity::StringFormat("Tier {}: {}%", i + 1, s_chances.Percent[i]));
        for (uint32 const id : s_mounts)
            if (ItemTemplate const* proto = sObjectMgr->GetItemTemplate(id))
            {
                Trinity::RaceMask const races = proto->GetAllowableRace();
                bool const alliance = races.HasRace(RACE_HUMAN);
                bool const horde = races.HasRace(RACE_ORC);
                handler->SendSysMessage(Trinity::StringFormat("  {} ({}), needs level {}, {}", proto->GetName(LOCALE_enUS), id,
                    proto->GetBaseRequiredLevel(), alliance && horde ? "everyone" : alliance ? "Alliance" : horde ? "Horde" : "some races"));
            }
        return true;
    }
};

void AddSC_dungeon_ascension_mounts()
{
    static MountExtension extension;
    RegisterExtension(&extension);
    new dungeon_ascension_mounts_world();
    new dungeon_ascension_mounts_command();
}
