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

#include "Shop.h"
#include "Creature.h"
#include "GameTime.h"
#include "Group.h"
#include "Map.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "World.h"
#include "WorldSession.h"
#include <unordered_map>

class ingame_shop_packets : public ShopScript
{
public:
    ingame_shop_packets() : ShopScript("ingame_shop_packets") { }

    // The module is the shop while it is on; switched off, the core's shop is back at once.
    bool IsShopReplaced() override { return Shop::Cfg().Enabled; }

    bool OnShopProductList(WorldSession* session) override
    {
        if (!Shop::Cfg().Enabled)
            return false;
        Shop::SendProductList(session);
        return true;
    }

    bool OnShopStartPurchase(WorldSession* session, WorldPackets::BattlePay::StartPurchase const& packet) override
    {
        if (!Shop::Cfg().Enabled)
            return false;
        Shop::StartPurchase(session, packet);
        return true;
    }

    bool OnShopStartServicePurchase(WorldSession* session, WorldPackets::BattlePay::StartVasPurchase const& packet) override
    {
        if (!Shop::Cfg().Enabled)
            return false;
        Shop::StartServicePurchase(session, packet);
        return true;
    }

    bool OnShopConfirmPurchase(WorldSession* session, WorldPackets::BattlePay::ConfirmPurchaseResponse const& packet) override
    {
        if (!Shop::Cfg().Enabled)
            return false;
        Shop::ConfirmPurchase(session, packet);
        return true;
    }

    void OnShopReload() override
    {
        if (Shop::Cfg().Enabled)
            Shop::LoadOffers();
    }
};

class ingame_shop_world : public WorldScript
{
public:
    ingame_shop_world() : WorldScript("ingame_shop_world") { }

    void OnConfigLoad(bool reload) override
    {
        Shop::LoadConfig();
        if (reload)
            Open();
    }

    void OnWorldInitialized() override { Open(); }

    void OnUpdate(uint32 diff) override
    {
        _timer += diff;
        if (_timer < MINUTE * IN_MILLISECONDS)
            return;
        _timer = 0;
        CountPlaytime();
    }

private:
    void Open()
    {
        if (!Shop::Cfg().Enabled)
            return;
        Shop::PrepareTables();
        Shop::LoadOffers();
    }

    void CountPlaytime()
    {
        Shop::Config const& config = Shop::Cfg();
        if (!config.Enabled || !config.Earn)
            return;

        int64 const today = Shop::Points::Today();
        for (auto const& [id, session] : sWorld->GetAllSessions())
        {
            Player* player = session->GetPlayer();
            if (!player || !player->IsInWorld() || session->IsBot())
                continue;

            // here and not at login, so a player who stays over midnight gets the new day's bonus too
            uint32 const accountId = session->GetAccountId();
            if (config.EarnLogin && player->GetLevel() >= config.EarnMinLevel && _loginDay[accountId] != today)
            {
                _loginDay[accountId] = today;
                if (!Shop::Points::LoggedToday(accountId, "earned: daily login"))
                    Shop::Points::Earn(player, config.EarnLogin, "daily login", "playing today");
            }

            if (!config.EarnPlaytime || player->isAFK())
                continue;
            uint32& minutes = _minutes[accountId];
            if (++minutes >= config.EarnPlaytimeMinutes)
            {
                minutes = 0;
                Shop::Points::Earn(player, config.EarnPlaytime, "playtime", "your time in the game");
            }
        }
    }

    uint32 _timer = 0;
    std::unordered_map<uint32 /*account*/, int64> _loginDay;
    std::unordered_map<uint32 /*account*/, uint32> _minutes;
};

class ingame_shop_rewards : public PlayerScript
{
public:
    ingame_shop_rewards() : PlayerScript("ingame_shop_rewards") { }

    void OnLevelChanged(Player* player, uint8 oldLevel) override
    {
        // one level at a time: a bought level or a boost is no reward
        if (player->GetLevel() != uint32(oldLevel) + 1)
            return;
        Shop::Config const& config = Shop::Cfg();
        if (config.EarnMaxLevel && player->IsMaxLevel())
            Shop::Points::Earn(player, config.EarnMaxLevel, "maximum level", "reaching the maximum level");
        else
            Shop::Points::Earn(player, config.EarnLevel, "level", "a new level");
    }

    void OnAchievementCompleted(Player* player, AchievementEntry const* /*achievement*/) override
    {
        Shop::Points::Earn(player, Shop::Cfg().EarnAchievement, "achievement", "an achievement");
    }

    // called for the player with the killing blow: everyone of the group who is there gets the points
    void OnCreatureKill(Player* killer, Creature* killed) override
    {
        Shop::Config const& config = Shop::Cfg();
        if (!config.Enabled || !config.Earn)
            return;

        uint32 points = 0;
        std::string_view reason;
        if (killed->IsDungeonBoss() && killed->GetMap()->IsRaid())
        {
            points = config.EarnRaidBoss;
            reason = "raid boss";
        }
        else if (killed->IsDungeonBoss() && killed->GetMap()->IsDungeon())
        {
            points = config.EarnDungeonBoss;
            reason = "dungeon boss";
        }
        else if (killed->isWorldBoss() && !killed->GetMap()->IsDungeon())
        {
            points = config.EarnWorldBoss;
            reason = "world boss";
        }
        if (!points)
            return;

        auto reward = [&](Player* player)
        {
            if (Shop::Rules::BossCounts(killed->GetLevel(), player->GetLevel()))
                Shop::Points::Earn(player, points, reason, "defeating " + killed->GetName());
        };
        if (Group* group = killer->GetGroup())
        {
            for (GroupReference const& member : group->GetMembers())
                if (member.GetSource()->IsInMap(killed) && member.GetSource()->IsAtGroupRewardDistance(killed))
                    reward(member.GetSource());
        }
        else
            reward(killer);
    }
};

void AddSC_ingame_shop_commands();
void AddSC_ingame_shop_hub();

void AddSC_ingame_shop()
{
    new ingame_shop_packets();
    new ingame_shop_world();
    new ingame_shop_rewards();
    AddSC_ingame_shop_commands();
    AddSC_ingame_shop_hub();
}
