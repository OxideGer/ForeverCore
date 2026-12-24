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

// Dungeon Ascension: dungeons get harder with the size of the group.
//
// Threads: maps update in parallel, so everything the hooks share (the runs and the settings) is behind s_lock. The hooks only
// read a run, start it, lock it or end it. Counting members, telling them and changing the creatures' stats happens on the world thread
// before the maps update (OnBeforeMapsUpdate), and never with the lock held: a stat update asks OverrideCreatureRates again.

#include "../ForeverCoreHub/HubProtocol.h"
#include "AscensionRules.h"
#include "AscensionTexts.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "Config.h"
#include "Creature.h"
#include "Formulas.h"
#include "DB2Structure.h"
#include "DungeonAscension.h"
#include "GameTime.h"
#include "Group.h"
#include "Log.h"
#include "Map.h"
#include "MapManager.h"
#include "Player.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "StringConvert.h"
#include "StringFormat.h"
#include "TemporarySummon.h"
#include "Util.h"
#include "WorldSession.h"
#include <atomic>
#include <chrono>
#include <mutex>
#include <shared_mutex>
#include <unordered_map>
#include <unordered_set>
#include <vector>

using namespace Ascension;
using namespace Trinity::ChatCommands;

namespace
{
    constexpr uint32 UpdateIntervalMs = 250;

    // The last boss of each dungeon, or of each wing where a dungeon has several.
    std::unordered_set<uint32> const DefaultFinalBosses =
    {
        11519, 11520,           // Ragefire Chasm: Bazzalan, Taragaman
        639,                    // The Deadmines: Edwin VanCleef
        3654,                   // Wailing Caverns: Mutanus
        4275,                   // Shadowfang Keep: Archmage Arugal
        4829,                   // Blackfathom Deeps: Aku'mai
        1716,                   // The Stockade: Bazil Thredd
        7800,                   // Gnomeregan: Mekgineer Thermaplugg
        4421,                   // Razorfen Kraul: Charlga Razorflank
        4543, 6487, 3975, 3977, // Scarlet Monastery: Bloodmage Thalnos, Arcanist Doan, Herod, Whitemane
        7358,                   // Razorfen Downs: Amnennar
        2748,                   // Uldaman: Archaedas
        7267,                   // Zul'Farrak: Chief Ukorz Sandscalp
        12201,                  // Maraudon: Princess Theradras
        5709,                   // Sunken Temple: Shade of Eranikus
        9019,                   // Blackrock Depths: Emperor Thaurissan
        9568, 10363,            // Blackrock Spire: Wyrmthalak, Drakkisath
        11492, 11486, 11501,    // Dire Maul: Alzzin, Prince Tortheldrin, King Gordok
        1853,                   // Scholomance: Darkmaster Gandling
        10813, 10440            // Stratholme: Balnazzar, Baron Rivendare
    };

    struct RunData
    {
        Run State;
        Factors Applied;                        // what the living creatures were last computed with
        bool Rescale = true;
        std::vector<Event> Events;              // from the map threads, told on the next world update
        std::unordered_set<ObjectGuid> Told;    // players who have seen the difficulty of this copy
    };

    // Every player has it, and the bot commands use it too. A permission of its own would need a database change.
    constexpr rbac::RBACPermissions PlayerPermission = rbac::RBAC_PERM_JOIN_NORMAL_BG;

    constexpr std::string_view HubModule = "ascension";

    std::atomic<bool> s_enabled = false;
    std::atomic<uint32> s_maxPlayersDungeon = 0;   // DungeonAscension.MaxPlayers.*, 0 = the map's own count
    std::atomic<uint32> s_maxPlayersRaid = 0;
    std::shared_mutex s_lock;
    Balance s_balance;                          // behind s_lock
    std::unordered_set<uint32> s_finalBosses;   // behind s_lock
    std::unordered_map<uint32, RunData> s_runs; // behind s_lock, by instance id
    std::vector<Extension*> s_extensions;       // filled while the scripts are loaded, then never changed

    uint64 NowMs()
    {
        return uint64(std::chrono::duration_cast<std::chrono::milliseconds>(GameTime::Now().time_since_epoch()).count());
    }

    bool IsManaged(Map const* map)
    {
        return s_enabled && map && map->IsNonRaidDungeon();
    }

    // A player, or what one owns or controls. Not Unit::IsCharmedOwnedByPlayerOrPlayer: WorldObject::GetCharmerOrOwnerOrOwnGUID has its
    // condition the wrong way round and returns an empty guid for a player.
    bool IsOnPlayerSide(Unit const* unit)
    {
        return unit->IsPlayer() || unit->GetCharmerOrOwnerGUID().IsPlayer();
    }

    bool IsRealPlayer(Player const* player)
    {
        return player && player->GetSession() && !player->GetSession()->IsBot();
    }

    template<typename... Args>
    std::string Format(LocaleTexts const& texts, Text text, Args&&... args)
    {
        return Trinity::StringVFormat(texts.Texts[std::size_t(text)], Trinity::MakeFormatArgs(args...));
    }

    std::string TierList(LocaleTexts const& texts)
    {
        std::string list;
        for (std::size_t i = 0; i < TierCount; ++i)
            list += Trinity::StringFormat("{}{} ({})", i ? ", " : "", texts.Tiers[i], i + 1);
        return list;
    }

    // A tier by number (1-6), by its English name or by its name in the player's language; a unique beginning is enough.
    Optional<Tier> ParseTier(std::string_view word, LocaleTexts const& texts)
    {
        if (Optional<uint32> number = Trinity::StringTo<uint32>(word))
            return *number >= 1 && *number <= TierCount ? Tier(*number - 1) : Optional<Tier>();

        for (LocaleTexts const* names : { &texts, &AllTexts[0] })
        {
            Optional<Tier> found;
            std::size_t matches = 0;
            for (std::size_t i = 0; i < TierCount; ++i)
            {
                std::string_view const name = names->Tiers[i];
                if (StringEqualI(name, word))
                    return Tier(i);
                if (name.size() > word.size() && StringEqualI(name.substr(0, word.size()), word))
                {
                    found = Tier(i);
                    ++matches;
                }
            }
            if (matches == 1)
                return found;
        }
        return {};
    }

    std::string DungeonName(Map const* map, LocaleConstant locale)
    {
        char const* name = map->GetEntry()->MapName[locale];
        return name && *name ? name : map->GetMapName();
    }

    void Describe(Player const* player, Map const* map, std::vector<std::string>& lines)
    {
        for (Extension const* extension : s_extensions)
            extension->Describe(player, map, lines);
    }

    void Tell(Player* player, std::string const& message, bool onScreen)
    {
        ChatHandler(player->GetSession()).SendSysMessage(message);
        if (onScreen)
            player->GetSession()->SendNotification("%s", message.c_str());
    }

    std::string InfoFor(Player const* player, Map const* map, Tier tier, uint32 members, Factors const& factors)
    {
        LocaleConstant const locale = player->GetSession()->GetSessionDbcLocale();
        LocaleTexts const& texts = TextsFor(locale);
        return Format(texts, Text::Info, DungeonName(map, locale), texts.Tiers[std::size_t(tier)], members,
            Trinity::StringFormat("{:.2f}", factors.Health), Trinity::StringFormat("{:.2f}", factors.Damage));
    }

    // The living creatures get the stats of the current tier and keep their share of health. A creature in a fight keeps its old
    // stats until the fight is over: a new maximum would also reset who has earned its loot. Returns false if one was left out.
    bool RescaleCreatures(Map* map)
    {
        std::vector<Creature*> creatures;
        for (auto const& [guid, creature] : map->GetObjectsStore().Data.FindContainer<Creature>())
            if (creature && creature->IsInWorld() && creature->IsAlive() && !creature->IsGuardian() && !BelongsToPlayer(creature))
                creatures.push_back(creature);

        bool complete = true;
        for (Creature* creature : creatures)
        {
            if (creature->IsInCombat() || creature->IsInEvadeMode())
            {
                complete = false;
                continue;
            }

            double const share = creature->GetMaxHealth() ? double(creature->GetHealth()) / double(creature->GetMaxHealth()) : 1.0;
            creature->UpdateLevelDependantStats();
            creature->UpdateAllStats();
            creature->SetHealth(std::max<uint64>(1, uint64(double(creature->GetMaxHealth()) * share)));
            creature->ResetPlayerDamageReq();
            if (creature->GetPowerType() == POWER_MANA)
                creature->SetPower(POWER_MANA, creature->GetMaxPower(POWER_MANA));
        }
        return complete;
    }

    bool IsFighting(Map const* map)
    {
        for (MapReference const& ref : map->GetPlayers())
            if (Player const* player = ref.GetSource(); player && !player->IsGameMaster() && player->IsInCombat())
                return true;
        return false;
    }

    bool MayChoose(Player const* player)
    {
        Group const* group = player->GetGroup();
        return !group || group->IsLeader(player->GetGUID()) || player->IsGameMaster();
    }

    // What the tab in the add-on ForeverCore Hub shows. Outside of a dungeon: the tiers for the size of the player's group.
    void SendHubState(Player* player, std::string_view id)
    {
        Map const* map = player->FindMap();
        bool const inside = IsManaged(map);
        Balance balance;
        Run run;
        {
            std::shared_lock<std::shared_mutex> guard(s_lock);
            balance = s_balance;
            if (inside)
                if (auto const itr = s_runs.find(map->GetInstanceId()); itr != s_runs.end())
                    run = itr->second.State;
        }

        Group const* group = player->GetGroup();
        uint32 const members = inside ? run.GetMembers() : group ? group->GetMembersCount() : 1;
        std::string least, health, damage;
        for (std::size_t i = 0; i < TierCount; ++i)
        {
            Factors const factors = balance.For(Tier(i), members);
            char const* comma = i ? "," : "";
            least += Trinity::StringFormat("{}{}", comma, balance.Tiers[i].MinMembers);
            health += Trinity::StringFormat("{}{:.2f}", comma, factors.Health);
            damage += Trinity::StringFormat("{}{:.2f}", comma, factors.Damage);
        }
        std::string state = Trinity::StringFormat("dungeon={} tier={} lowest={} members={} active={} locked={} fighting={} leader={} gm={}",
            inside ? 1 : 0, uint32(run.GetTier()) + 1, uint32(balance.MinimumTier(members)) + 1, members, run.IsActive() ? 1 : 0,
            run.IsLocked() ? 1 : 0, inside && IsFighting(map) ? 1 : 0, MayChoose(player) ? 1 : 0, player->IsGameMaster() ? 1 : 0);
        for (Extension const* extension : s_extensions)
            extension->AppendHubState(map, state);

        player->WhisperAddon(Hub::Answer(HubModule, "tiers", id, "least=" + least + " health=" + health + " damage=" + damage), Hub::Prefix, false, player);
        player->WhisperAddon(Hub::Answer(HubModule, "state", id, state), Hub::Prefix, false, player);
    }

    void UpdateInstance(InstanceMap* map)
    {
        uint32 inside = 0;
        uint32 alive = 0;
        std::vector<Player*> listeners;
        for (MapReference const& ref : map->GetPlayers())
        {
            Player* player = ref.GetSource();
            if (!player)
                continue;
            if (IsRealPlayer(player))
                listeners.push_back(player);
            if (player->IsGameMaster())
                continue;
            ++inside;
            if (player->IsAlive())
                ++alive;
        }

        std::vector<Event> events;
        std::vector<Player*> newcomers;
        Tier tier;
        uint32 members;
        Factors factors;
        bool rescale;
        bool changed = false;
        {
            std::unique_lock<std::shared_mutex> guard(s_lock);
            RunData& run = s_runs[map->GetInstanceId()];
            events.swap(run.Events);
            if (Event const event = run.State.Update(s_balance, inside, alive); event != Event::None)
                events.push_back(event);

            tier = run.State.GetTier();
            members = run.State.GetMembers();
            factors = run.State.GetFactors(s_balance);
            if (!(factors == run.Applied))
            {
                run.Applied = factors;
                run.Rescale = true;
                changed = true;
            }
            rescale = run.Rescale;
            run.Rescale = false;

            for (Player* player : listeners)
                if (run.Told.insert(player->GetGUID()).second)
                    newcomers.push_back(player);
            if (listeners.empty())
                run.Told.clear();
        }

        if (rescale && !RescaleCreatures(map))
        {
            std::unique_lock<std::shared_mutex> guard(s_lock);
            s_runs[map->GetInstanceId()].Rescale = true;
        }

        for (Event event : events)
        {
            TC_LOG_INFO("scripts.dungeonascension", "Map {} instance {}: event {}, tier {}, members {}, health x{:.2f}, damage x{:.2f}",
                map->GetId(), map->GetInstanceId(), uint32(event), uint32(tier) + 1, members, factors.Health, factors.Damage);

            for (Player* player : listeners)
            {
                LocaleConstant const locale = player->GetSession()->GetSessionDbcLocale();
                LocaleTexts const& texts = TextsFor(locale);
                char const* tierName = texts.Tiers[std::size_t(tier)];
                switch (event)
                {
                    case Event::TierRaised:
                        Tell(player, Format(texts, Text::TierRaised, DungeonName(map, locale), members, tierName), true);
                        break;
                    case Event::Locked:
                        Tell(player, Format(texts, Text::Locked, tierName), false);
                        break;
                    case Event::Finished:
                        Tell(player, Format(texts, Text::Finished, DungeonName(map, locale), tierName), true);
                        break;
                    default:
                        break;
                }
            }
        }

        for (Player* player : newcomers)
        {
            std::vector<std::string> lines = { InfoFor(player, map, tier, members, factors) };
            Describe(player, map, lines);
            for (std::string const& line : lines)
                Tell(player, line, false);
        }

        for (Player* player : changed || !events.empty() ? listeners : newcomers)
            SendHubState(player, "0");
    }

    void LoadSettings()
    {
        static constexpr std::array<char const*, TierCount> Names = { "Casual", "Challenging", "Hard", "Heroic", "VeryHard", "Mythic" };

        Balance balance;
        for (std::size_t i = 0; i < TierCount; ++i)
        {
            std::string const key = Trinity::StringFormat("DungeonAscension.{}.", Names[i]);
            TierValues& values = balance.Tiers[i];
            if (i)
                values.MinMembers = uint32(std::max(0, sConfigMgr->GetIntDefault(key + "MinMembers", int32(values.MinMembers))));
            values.Health = sConfigMgr->GetFloatDefault(key + "Health", values.Health);
            values.Damage = sConfigMgr->GetFloatDefault(key + "Damage", values.Damage);
        }
        balance.HealthExponent = sConfigMgr->GetFloatDefault("DungeonAscension.Group.HealthExponent", balance.HealthExponent);
        balance.DamageExponent = sConfigMgr->GetFloatDefault("DungeonAscension.Group.DamageExponent", balance.DamageExponent);
        balance.MaxHealth = sConfigMgr->GetFloatDefault("DungeonAscension.MaxHealth", balance.MaxHealth);
        balance.MaxDamage = sConfigMgr->GetFloatDefault("DungeonAscension.MaxDamage", balance.MaxDamage);
        balance.LateJoinMs = uint32(std::clamp(sConfigMgr->GetIntDefault("DungeonAscension.LateJoinSeconds", 60), 0, 600)) * 1000;
        if (!balance.IsValid())
        {
            TC_LOG_ERROR("scripts.dungeonascension", "dungeon_ascension.conf: the tiers need rising MinMembers, factors above 0 and exponents "
                "from 0 to 1. The default balance is used.");
            balance = Balance();
        }

        std::unordered_set<uint32> finalBosses = DefaultFinalBosses;
        std::string const extra = sConfigMgr->GetStringDefault("DungeonAscension.ExtraFinalBosses", "");
        for (std::string_view word : Trinity::Tokenize(extra, ' ', false))
        {
            if (Optional<uint32> entry = Trinity::StringTo<uint32>(word))
                finalBosses.insert(*entry);
            else
                TC_LOG_ERROR("scripts.dungeonascension", "DungeonAscension.ExtraFinalBosses: '{}' is not a creature entry.", word);
        }

        s_maxPlayersDungeon = uint32(std::clamp(sConfigMgr->GetIntDefault("DungeonAscension.MaxPlayers.Dungeon", 0), 0, int32(MaxGroupSize)));
        s_maxPlayersRaid = uint32(std::clamp(sConfigMgr->GetIntDefault("DungeonAscension.MaxPlayers.Raid", 0), 0, int32(MaxGroupSize)));

        std::unique_lock<std::shared_mutex> guard(s_lock);
        s_balance = balance;
        s_finalBosses = std::move(finalBosses);
        s_enabled = sConfigMgr->GetBoolDefault("DungeonAscension.Enable", false);
    }
}

Optional<RunInfo> Ascension::GetRunInfo(Map const* map)
{
    if (!IsManaged(map))
        return {};

    std::shared_lock<std::shared_mutex> guard(s_lock);
    auto const itr = s_runs.find(map->GetInstanceId());
    if (itr == s_runs.end())
        return RunInfo();
    Run const& run = itr->second.State;
    return RunInfo{ run.GetTier(), run.GetMembers(), run.IsActive(), run.IsLocked() };
}

// Pets, guardians and summons of a player keep the server's rates.
bool Ascension::BelongsToPlayer(Creature const* creature)
{
    if (creature->IsPet() || IsOnPlayerSide(creature))
        return true;
    TempSummon const* summon = creature->ToTempSummon();
    return summon && summon->GetSummonerGUID().IsPlayer();
}

bool Ascension::IsWorthwhile(Creature const* creature)
{
    uint8 highest = 0;
    for (MapReference const& ref : creature->GetMap()->GetPlayers())
        if (Player const* player = ref.GetSource(); player && !player->IsGameMaster())
            highest = std::max<uint8>(highest, player->GetLevel());
    return creature->GetLevel() > Trinity::XP::GetGrayLevel(highest);
}

void Ascension::RegisterExtension(Extension* extension)
{
    s_extensions.push_back(extension);
}

uint32 Ascension::DrawEquipment(Map const* map)
{
    for (Extension const* extension : s_extensions)
        if (uint32 const item = extension->DrawEquipment(map))
            return item;
    return 0;
}

class dungeon_ascension_world : public WorldScript
{
public:
    dungeon_ascension_world() : WorldScript("dungeon_ascension_world") { }

    void OnConfigLoad(bool /*reload*/) override
    {
        LoadSettings();
    }

    void OnBeforeMapsUpdate(uint32 diff) override
    {
        if (!s_enabled)
            return;

        _elapsed += diff;
        if (_elapsed < UpdateIntervalMs)
            return;
        _elapsed = 0;

        std::vector<InstanceMap*> maps;
        sMapMgr->DoForAllMaps([&maps](Map* map)
        {
            if (IsManaged(map))
                maps.push_back(map->ToInstanceMap());
        });

        // instance ids are used again: forget the copies that are gone
        {
            std::unordered_set<uint32> ids;
            for (InstanceMap const* map : maps)
                ids.insert(map->GetInstanceId());
            std::unique_lock<std::shared_mutex> guard(s_lock);
            std::erase_if(s_runs, [&ids](auto const& run) { return !ids.contains(run.first); });
        }

        for (InstanceMap* map : maps)
            UpdateInstance(map);
    }

    bool CanEnterInstance(InstanceMap const* map, Player const* /*player*/) override
    {
        if (!IsManaged(map))
            return true;

        uint32 const inside = map->GetPlayersCountExceptGMs();
        bool const bossFight = const_cast<InstanceMap*>(map)->IsEncounterInProgress();
        std::shared_lock<std::shared_mutex> guard(s_lock);
        auto const itr = s_runs.find(map->GetInstanceId());
        return itr == s_runs.end() || itr->second.State.CanEnter(s_balance, inside, bossFight, NowMs());
    }

    // Raids too, although they have no tiers. Asked from any thread, also by the bots.
    void OnGetInstancePlayerCapacity(InstanceMap const* map, uint32& capacity) override
    {
        capacity = PlayerCapacity(s_enabled, capacity, map->IsRaid() ? s_maxPlayersRaid : s_maxPlayersDungeon);
    }

private:
    uint32 _elapsed = 0;
};

class dungeon_ascension_creature : public AllCreatureScript
{
public:
    dungeon_ascension_creature() : AllCreatureScript("dungeon_ascension_creature") { }

    bool OverrideCreatureRates(Creature const* creature, CreatureRates& rates) override
    {
        if (!s_enabled)
            return false;
        Map const* map = creature->FindMap();
        if (!IsManaged(map) || BelongsToPlayer(creature))
            return false;

        Factors factors;
        {
            std::shared_lock<std::shared_mutex> guard(s_lock);
            auto const itr = s_runs.find(map->GetInstanceId());
            factors = itr != s_runs.end() ? itr->second.State.GetFactors(s_balance) : s_balance.For(Tier::Casual, 0);
        }
        rates.Health = factors.Health;
        rates.MeleeDamage = factors.Damage;
        rates.SpellDamage = factors.Damage;
        for (Extension const* extension : s_extensions)
            extension->ModifyRates(creature, rates);
        return true;
    }

    // Health is computed on every respawn, the melee damage is not: the tier may have changed while the creature was dead.
    void OnCreatureAppear(Creature* creature) override
    {
        if (!IsManaged(creature->FindMap()) || creature->IsGuardian() || BelongsToPlayer(creature))
            return;
        creature->UpdateAttackPowerAndDamage(false);
        creature->UpdateAttackPowerAndDamage(true);
    }

    void OnCreatureEngage(Creature* creature, Unit* target) override
    {
        Map const* map = creature->FindMap();
        if (!IsManaged(map) || !target || !IsOnPlayerSide(target) || BelongsToPlayer(creature) || creature->IsCritter())
            return;

        std::unique_lock<std::shared_mutex> guard(s_lock);
        s_runs[map->GetInstanceId()].State.Engage(NowMs());
    }

    void OnCreatureJustDied(Creature* creature, Unit* /*killer*/) override
    {
        Map const* map = creature->FindMap();
        if (!IsManaged(map) || BelongsToPlayer(creature))
            return;

        // whatever leaves the loot of a boss counts as one: that is what the difficulty may not be changed for afterwards
        bool const boss = creature->IsDungeonBoss() || GetLootTableInfo(creature->GetCreatureDifficulty()->LootID).Boss;

        RunInfo finished;
        {
            std::unique_lock<std::shared_mutex> guard(s_lock);
            RunData& run = s_runs[map->GetInstanceId()];
            if (!s_finalBosses.contains(creature->GetEntry()))
            {
                if (boss)
                    if (Event const event = run.State.BossKilled(); event != Event::None)
                        run.Events.push_back(event);
                return;
            }
            finished = { run.State.GetTier(), run.State.GetMembers(), true, true };
            Event const event = run.State.Finish(s_balance);
            if (event == Event::None)
                return;
            run.Events.push_back(event);
        }
        for (Extension* extension : s_extensions)
            extension->OnRunFinished(creature, finished);
    }
};

class dungeon_ascension_command : public CommandScript
{
public:
    dungeon_ascension_command() : CommandScript("dungeon_ascension_command") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable commandTable =
        {
            { "ascension", HandleAscension, PlayerPermission, Console::No },
        };
        return commandTable;
    }

    static bool HandleAscension(ChatHandler* handler, Tail args)
    {
        return Run(handler, handler->GetSession()->GetPlayer(), args);
    }

    static bool Run(ChatHandler* handler, Player* player, std::string_view args)
    {
        LocaleTexts const& texts = TextsFor(handler->GetSession()->GetSessionDbcLocale());
        Map* map = player->FindMap();
        if (!IsManaged(map))
            return Refuse(handler, Format(texts, Text::NotInDungeon));

        if (args.empty())
        {
            Tier tier;
            uint32 members;
            Factors factors;
            {
                std::unique_lock<std::shared_mutex> guard(s_lock);
                Ascension::Run const& run = s_runs[map->GetInstanceId()].State;
                tier = run.GetTier();
                members = run.GetMembers();
                factors = run.GetFactors(s_balance);
            }
            std::vector<std::string> lines = { InfoFor(player, map, tier, members, factors) };
            Describe(player, map, lines);
            for (std::string const& line : lines)
                handler->SendSysMessage(line);
            handler->SendSysMessage(Format(texts, Text::Usage, TierList(texts)));
            return true;
        }

        if (!MayChoose(player))
            return Refuse(handler, Format(texts, Text::NotLeader));

        bool const fighting = IsFighting(map);
        bool const gameMaster = player->IsGameMaster();
        ChoiceResult result;
        Tier current;
        {
            std::unique_lock<std::shared_mutex> guard(s_lock);
            Ascension::Run const& run = s_runs[map->GetInstanceId()].State;
            result = run.CanChange(fighting, gameMaster);
            current = run.GetTier();
        }
        if (result == ChoiceResult::Locked)
            return Refuse(handler, Format(texts, Text::StillLocked, texts.Tiers[std::size_t(current)]));
        if (result == ChoiceResult::Fighting)
            return Refuse(handler, Format(texts, Text::Fighting));

        for (Extension* extension : s_extensions)
            if (Optional<bool> const result = extension->HandleOption(handler, player, map, args))
                return *result;

        Optional<Tier> const tier = ParseTier(args, texts);
        if (!tier)
            return Refuse(handler, Format(texts, Text::Usage, TierList(texts)));

        uint32 members;
        Tier minimum;
        {
            std::unique_lock<std::shared_mutex> guard(s_lock);
            Ascension::Run& run = s_runs[map->GetInstanceId()].State;
            result = run.Choose(s_balance, *tier, fighting, gameMaster);
            members = run.GetMembers();
            current = run.GetTier();
            minimum = s_balance.MinimumTier(members);
        }

        switch (result)
        {
            case ChoiceResult::Locked:      // a boss died in this very moment
                return Refuse(handler, Format(texts, Text::StillLocked, texts.Tiers[std::size_t(current)]));
            case ChoiceResult::BelowMinimum:
                return Refuse(handler, Format(texts, Text::BelowMinimum, members, texts.Tiers[std::size_t(minimum)]));
            default:
                break;
        }

        for (MapReference const& ref : map->GetPlayers())
            if (Player* member = ref.GetSource(); IsRealPlayer(member))
            {
                LocaleTexts const& memberTexts = TextsFor(member->GetSession()->GetSessionDbcLocale());
                Tell(member, Format(memberTexts, Text::Chosen, memberTexts.Tiers[std::size_t(current)]), true);
            }
        return true;
    }

private:
    static bool Refuse(ChatHandler* handler, std::string const& message)
    {
        handler->SendSysMessage(message);
        handler->SetSentErrorMessage(true);
        return false;
    }
};

// The tab in the add-on ForeverCore Hub: "hello", "state" and "run <what follows .ascension>"
class dungeon_ascension_hub : public PlayerScript
{
public:
    dungeon_ascension_hub() : PlayerScript("dungeon_ascension_hub") { }

    void OnAddonMessageSent(Player* player, uint32 /*type*/, std::string const& prefix, std::string const& text, Player* receiver) override
    {
        Hub::Request request;
        if (!s_enabled || receiver != player || prefix != Hub::Prefix || !Hub::ParseRequest(text, HubModule, request)
            || !player->GetSession()->HasPermission(PlayerPermission))
            return;

        if (request.Words == "hello")
        {
            player->WhisperAddon(Hub::Answer(HubModule, "hello", request.Id, "1"), Hub::Prefix, false, player);
            return;
        }

        constexpr std::string_view RunWord = "run ";
        if (request.Words.starts_with(RunWord))
        {
            // the same way as the typed command, but a refusal is shown in the window
            Collector collector(player->GetSession());
            if (!dungeon_ascension_command::Run(&collector, player, std::string_view(request.Words).substr(RunWord.size())))
                player->WhisperAddon(Hub::Answer(HubModule, "refused", request.Id, collector.Text), Hub::Prefix, false, player);
        }
        SendHubState(player, request.Id);
    }

private:
    class Collector : public ChatHandler
    {
    public:
        explicit Collector(WorldSession* session) : ChatHandler(session) { }
        using ChatHandler::SendSysMessage;
        void SendSysMessage(std::string_view line, bool /*escapeCharacters*/) override
        {
            if (!Text.empty())
                Text += ' ';
            Text += line;
        }
        std::string Text;
    };
};

void AddSC_dungeon_ascension()
{
    new dungeon_ascension_world();
    new dungeon_ascension_creature();
    new dungeon_ascension_command();
    new dungeon_ascension_hub();
}
