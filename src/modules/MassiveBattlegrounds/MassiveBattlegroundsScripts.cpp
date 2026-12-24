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

// Massive Battlegrounds: bigger teams, set for each battleground. The sizes are asked from any thread (queues, maps, bots), so the
// settings are atomics.

#include "Config.h"
#include "Log.h"
#include "ScriptMgr.h"
#include "SharedDefines.h"
#include "TeamSizeRules.h"
#include <atomic>

namespace
{
    struct Setting
    {
        std::atomic<uint32> Max = 0;    // 0 = the battleground's own
        std::atomic<uint32> Min = 0;
    };

    std::atomic<bool> s_enabled = false;
    Setting s_warsong;
    Setting s_arathi;
    Setting s_alterac;                  // Max stays 0: it already takes 40 a side

    uint32 Load(char const* key, int32 standard)
    {
        return uint32(std::clamp(sConfigMgr->GetIntDefault(key, standard), 0, int32(MassiveBattlegrounds::MaxTeamSize)));
    }

    Setting const* SettingFor(uint32 battlemasterListId)
    {
        switch (battlemasterListId)
        {
            case BATTLEGROUND_WS: return &s_warsong;
            case BATTLEGROUND_AB: return &s_arathi;
            case BATTLEGROUND_AV: return &s_alterac;
            default: return nullptr;
        }
    }
}

class massive_battlegrounds_world : public WorldScript
{
public:
    massive_battlegrounds_world() : WorldScript("massive_battlegrounds_world") { }

    void OnConfigLoad(bool /*reload*/) override
    {
        s_warsong.Max = Load("MassiveBattlegrounds.WarsongGulch.MaxPlayersPerTeam", 40);
        s_warsong.Min = Load("MassiveBattlegrounds.WarsongGulch.MinPlayersPerTeam", 0);
        s_arathi.Max = Load("MassiveBattlegrounds.ArathiBasin.MaxPlayersPerTeam", 40);
        s_arathi.Min = Load("MassiveBattlegrounds.ArathiBasin.MinPlayersPerTeam", 0);
        s_alterac.Min = Load("MassiveBattlegrounds.AlteracValley.MinPlayersPerTeam", 0);
        s_enabled = sConfigMgr->GetBoolDefault("MassiveBattlegrounds.Enable", false);
        if (s_enabled)
            TC_LOG_INFO("server.loading", "Massive Battlegrounds: players per team (max/min, 0 = original): Warsong Gulch {}/{}, "
                "Arathi Basin {}/{}, Alterac Valley 0/{}", s_warsong.Max.load(), s_warsong.Min.load(), s_arathi.Max.load(),
                s_arathi.Min.load(), s_alterac.Min.load());
    }

    void OnGetBattlegroundTeamSize(uint32 battlemasterListId, uint16& minPerTeam, uint16& maxPerTeam) override
    {
        if (!s_enabled)
            return;
        Setting const* setting = SettingFor(battlemasterListId);
        if (!setting)
            return;
        maxPerTeam = MassiveBattlegrounds::ResolveMax(maxPerTeam, setting->Max);
        minPerTeam = MassiveBattlegrounds::ResolveMin(minPerTeam, setting->Min, maxPerTeam);
    }
};

void AddSC_massive_battlegrounds()
{
    new massive_battlegrounds_world();
}
