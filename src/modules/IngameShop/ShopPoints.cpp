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
#include "Chat.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "Log.h"
#include "Player.h"
#include "StringFormat.h"
#include "Util.h"
#include "WorldSession.h"
#include <mutex>
#include <unordered_map>

namespace Shop::Points
{
namespace
{
    // what an account has earned today; every reward goes through Earn, so the database is only asked once a day
    struct Day
    {
        int64 Start = 0;
        uint32 Points = 0;
    };
    std::mutex _lock;
    std::unordered_map<uint32, Day> _earned;
}

int64 Today()
{
    time_t const now = GameTime::GetGameTime();
    tm day;
    localtime_r(&now, &day);
    day.tm_hour = 0;
    day.tm_min = 0;
    day.tm_sec = 0;
    day.tm_isdst = -1;
    return int64(mktime(&day));
}

uint32 Get(uint32 accountId)
{
    if (QueryResult result = LoginDatabase.PQuery("SELECT Points FROM account_shop_points WHERE AccountID = {}", accountId))
        return (*result)[0].GetUInt32();
    return 0;
}

// reason: only fixed texts of the module, never anything a player typed
void Log(uint32 accountId, int32 points, std::string_view reason)
{
    LoginDatabase.PExecute("INSERT INTO shop_points_log (AccountID, Points, Reason, Time) VALUES ({}, {}, '{}', {})", accountId, points, reason,
        uint32(GameTime::GetGameTime()));
}

uint32 LoggedToday(uint32 accountId, std::string_view reasonLike)
{
    QueryResult result = LoginDatabase.PQuery("SELECT CAST(IFNULL(SUM(ABS(Points)), 0) AS UNSIGNED) FROM shop_points_log WHERE AccountID = {} AND Time >= {} AND Reason LIKE '{}'",
        accountId, Today(), reasonLike);
    return result ? uint32((*result)[0].GetUInt64()) : 0;
}

void Add(uint32 accountId, uint32 points, std::string_view reason)
{
    if (!points)
        return;
    LoginDatabase.PExecute("INSERT INTO account_shop_points (AccountID, Points) VALUES ({0}, {1}) ON DUPLICATE KEY UPDATE Points = Points + {1}", accountId, points);
    Log(accountId, int32(points), reason);
}

bool Spend(uint32 accountId, uint32 points, uint64 purchaseId)
{
    if (!points)
        return true;
    LoginDatabase.DirectPExecute("UPDATE account_shop_points SET Points = Points - {0}, LastPurchase = {1} WHERE AccountID = {2} AND Points >= {0}",
        points, purchaseId, accountId);
    QueryResult result = LoginDatabase.PQuery("SELECT 1 FROM account_shop_points WHERE AccountID = {} AND LastPurchase = {}", accountId, purchaseId);
    return result != nullptr;
}

void Earn(Player* player, uint32 points, std::string_view reason, std::string_view text)
{
    Config const& config = Cfg();
    if (!config.Enabled || !config.Earn || !points || player->GetSession()->IsBot() || player->GetLevel() < config.EarnMinLevel)
        return;

    uint32 const accountId = player->GetSession()->GetAccountId();
    int64 const today = Today();
    {
        std::lock_guard<std::mutex> guard(_lock);
        Day& day = _earned[accountId];
        if (day.Start != today)
        {
            day.Start = today;
            day.Points = LoggedToday(accountId, "earned: %");
        }
        points = Rules::Capped(points, day.Points, config.EarnDailyCap);
        day.Points += points;
    }
    if (!points)
        return;

    Add(accountId, points, Trinity::StringFormat("earned: {}", reason));
    if (config.EarnMessage)
        ChatHandler(player->GetSession()).SendSysMessage(Trinity::StringFormat("{}: +{} for {}.", config.PointsName, points, text));
}
}
