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

// Creature Health: separate health rates for the open world and for raids. The rates are read on the map threads and written when the
// config is loaded, so every value is an atomic of its own.

#include "Config.h"
#include "Creature.h"
#include "CreatureData.h"
#include "Log.h"
#include "Map.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "TemporarySummon.h"
#include "World.h"
#include <algorithm>
#include <array>
#include <atomic>

namespace
{
    enum Rank : uint8 { RANK_NORMAL, RANK_ELITE, RANK_RARE, RANK_RARE_ELITE, RANK_BOSS, RANK_COUNT };
    constexpr std::array<char const*, RANK_COUNT> RankNames = { "Normal", "Elite", "Rare", "RareElite", "Boss" };

    using HealthRates = std::array<std::atomic<float>, RANK_COUNT>;

    std::atomic<bool> s_enabled = false;
    HealthRates s_world;
    HealthRates s_raid;

    void LoadRates(char const* area, HealthRates& rates)
    {
        for (std::size_t i = 0; i < rates.size(); ++i)
            rates[i] = std::clamp(sConfigMgr->GetFloatDefault(Trinity::StringFormat("CreatureHealth.{}.{}", area, RankNames[i]), 1.0f), 0.01f, 1000.0f);
    }

    Rank RankOf(CreatureClassifications classification)
    {
        switch (classification)
        {
            case CreatureClassifications::Elite:     return RANK_ELITE;
            case CreatureClassifications::Rare:      return RANK_RARE;
            case CreatureClassifications::RareElite: return RANK_RARE_ELITE;
            case CreatureClassifications::Obsolete:  return RANK_BOSS;
            default:                                 return RANK_NORMAL;     // Normal, Trivial, MinusMob
        }
    }

    // The server's own rate: Creature::GetSpellDamageMod asks OverrideCreatureRates again and would never return.
    float ServerSpellDamageRate(CreatureClassifications classification)
    {
        switch (classification)
        {
            case CreatureClassifications::Normal:    return sWorld->getRate(RATE_CREATURE_SPELLDAMAGE_NORMAL);
            case CreatureClassifications::RareElite: return sWorld->getRate(RATE_CREATURE_SPELLDAMAGE_RAREELITE);
            case CreatureClassifications::Obsolete:  return sWorld->getRate(RATE_CREATURE_SPELLDAMAGE_OBSOLETE);
            case CreatureClassifications::Rare:      return sWorld->getRate(RATE_CREATURE_SPELLDAMAGE_RARE);
            case CreatureClassifications::Trivial:   return sWorld->getRate(RATE_CREATURE_SPELLDAMAGE_TRIVIAL);
            case CreatureClassifications::MinusMob:  return sWorld->getRate(RATE_CREATURE_SPELLDAMAGE_MINUSMOB);
            default:                                 return sWorld->getRate(RATE_CREATURE_SPELLDAMAGE_ELITE);
        }
    }

    bool BelongsToPlayer(Creature const* creature)
    {
        if (creature->GetCharmerOrOwnerGUID().IsPlayer())
            return true;
        TempSummon const* summon = creature->ToTempSummon();
        return summon && summon->GetSummonerGUID().IsPlayer();
    }
}

class creature_health_world : public WorldScript
{
public:
    creature_health_world() : WorldScript("creature_health_world") { }

    void OnConfigLoad(bool /*reload*/) override
    {
        LoadRates("World", s_world);
        LoadRates("Raid", s_raid);
        s_enabled = sConfigMgr->GetBoolDefault("CreatureHealth.Enable", false);
        if (s_enabled)
            TC_LOG_INFO("server.loading", "Creature Health: Normal / Elite / Boss x{:.2f} / {:.2f} / {:.2f} in the open world, x{:.2f} / {:.2f} / {:.2f} in raids",
                s_world[RANK_NORMAL].load(), s_world[RANK_ELITE].load(), s_world[RANK_BOSS].load(),
                s_raid[RANK_NORMAL].load(), s_raid[RANK_ELITE].load(), s_raid[RANK_BOSS].load());
    }
};

class creature_health_creature : public AllCreatureScript
{
public:
    creature_health_creature() : AllCreatureScript("creature_health_creature") { }

    bool OverrideCreatureRates(Creature const* creature, CreatureRates& rates) override
    {
        if (!s_enabled)
            return false;

        // Dungeons stay with the server's rates: Dungeon Ascension sets its own there, and the first script to answer wins.
        Map const* map = creature->FindMap();
        if (!map || (!map->IsRaid() && !map->IsWorldMap()) || BelongsToPlayer(creature))
            return false;

        CreatureClassifications const classification = creature->GetCreatureTemplate()->Classification;
        rates.Health = (map->IsRaid() ? s_raid : s_world)[RankOf(classification)];
        rates.MeleeDamage = Creature::GetDamageMod(classification);
        rates.SpellDamage = ServerSpellDamageRate(classification);
        return true;
    }
};

void AddSC_creature_health()
{
    new creature_health_world();
    new creature_health_creature();
}
