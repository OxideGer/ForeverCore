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
#include "../ForeverCoreHub/HubCommand.h"
#include "DatabaseEnv.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "WorldSession.h"

// The shop in the tab "Economy" of the add-on ForeverCore Hub: "hello", "state", "history", "run redeem <code>" and
// "run gift <character> <points>". The same as .shop mine, history, redeem and gift, so IngameShop.PlayerCommands = 0 closes this way too.
// Buying stays in the client's Store window.
class ingame_shop_hub : public PlayerScript
{
public:
    ingame_shop_hub() : PlayerScript("ingame_shop_hub") { }

    void OnAddonMessageSent(Player* player, uint32 /*type*/, std::string const& prefix, std::string const& text, Player* receiver) override
    {
        Hub::Request request;
        if (receiver != player || prefix != Hub::Prefix || !Shop::Cfg().Enabled || !Shop::Cfg().PlayerCommands
            || !Hub::ParseRequest(text, Module, request) || !player->GetSession()->HasPermission(rbac::RBAC_PERM_JOIN_NORMAL_BG))
            return;

        if (request.Words == "hello")
            return Hub::Tell(player, Module, "hello", request.Id, "1");
        if (request.Words == "history")
            return SendHistory(player, request.Id);
        if (request.Words.starts_with("run redeem ") || request.Words.starts_with("run gift "))
            Hub::RunCommand(player, Module, request.Id, "shop " + request.Words.substr(4));
        SendState(player, request.Id);
    }

private:
    static constexpr std::string_view Module = "shop";

    static void SendState(Player* player, std::string const& id)
    {
        Shop::Config const& config = Shop::Cfg();
        uint32 const accountId = player->GetSession()->GetAccountId();
        Hub::Tell(player, Module, "name", id, config.PointsName);
        Hub::Tell(player, Module, "earn", id, Trinity::StringFormat("on={} login={} playtime={} minutes={} level={} maxlevel={} dungeon={} raid={} world={} achievement={}",
            config.Earn ? 1 : 0, config.EarnLogin, config.EarnPlaytime, config.EarnPlaytimeMinutes, config.EarnLevel, config.EarnMaxLevel,
            config.EarnDungeonBoss, config.EarnRaidBoss, config.EarnWorldBoss, config.EarnAchievement));
        Hub::Tell(player, Module, "state", id, Trinity::StringFormat("points={} today={} cap={} minlevel={} vouchers={} gifts={} giftmax={}",
            Shop::Points::Get(accountId), Shop::Points::LoggedToday(accountId, "earned: %"), config.EarnDailyCap, config.EarnMinLevel,
            config.Vouchers ? 1 : 0, config.Gifts ? 1 : 0, config.GiftDailyMax));
    }

    // one message for each entry: "<number>;<points>;<time>;<reason>", number 0 = nothing yet
    static void SendHistory(Player* player, std::string const& id)
    {
        QueryResult result = LoginDatabase.PQuery("SELECT Points, Reason, FROM_UNIXTIME(Time, '%Y-%m-%d %H:%i') FROM shop_points_log WHERE AccountID = {} ORDER BY ID DESC LIMIT 10",
            player->GetSession()->GetAccountId());
        if (!result)
            return Hub::Tell(player, Module, "history", id, "0");
        uint32 number = 0;
        do
        {
            Field* fields = result->Fetch();
            Hub::Tell(player, Module, "history", id, Trinity::StringFormat("{};{};{};{}", ++number, fields[0].GetInt32(), fields[2].GetString(), fields[1].GetString()));
        } while (result->NextRow());
    }
};

void AddSC_ingame_shop_hub()
{
    new ingame_shop_hub();
}
