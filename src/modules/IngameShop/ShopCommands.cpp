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
#include "CharacterCache.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "RBAC.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "Util.h"
#include "WorldSession.h"
#include <unordered_map>

using namespace Trinity::ChatCommands;

// More for the core's .shop command: for players mine, history, redeem and gift; for game masters voucher, vouchers and stats.
namespace
{
    constexpr uint32 MaxWrongCodes = 5;
    constexpr time_t WrongCodesPause = 10 * MINUTE;

    struct WrongCodes
    {
        uint32 Count = 0;
        time_t Last = 0;
    };
    std::unordered_map<uint32 /*account*/, WrongCodes> _wrongCodes;

    std::string RandomCode()
    {
        // without the letters and digits that look alike
        constexpr std::string_view signs = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
        std::string code;
        for (uint32 i = 0; i < 12; ++i)
        {
            if (i && i % 4 == 0)
                code += '-';
            code += signs[urand(0, uint32(signs.size() - 1))];
        }
        return code;
    }
}

class ingame_shop_commands : public CommandScript
{
public:
    ingame_shop_commands() : CommandScript("ingame_shop_commands") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable shopTable =
        {
            { "mine",     HandleMine,     rbac::RBAC_PERM_JOIN_NORMAL_BG,  Console::No },
            { "history",  HandleHistory,  rbac::RBAC_PERM_JOIN_NORMAL_BG,  Console::No },
            { "redeem",   HandleRedeem,   rbac::RBAC_PERM_JOIN_NORMAL_BG,  Console::No },
            { "gift",     HandleGift,     rbac::RBAC_PERM_JOIN_NORMAL_BG,  Console::No },
            { "voucher",  HandleVoucher,  rbac::RBAC_PERM_COMMAND_RELOAD,  Console::Yes },
            { "vouchers", HandleVouchers, rbac::RBAC_PERM_COMMAND_RELOAD,  Console::Yes },
            { "stats",    HandleStats,    rbac::RBAC_PERM_COMMAND_RELOAD,  Console::Yes },
        };
        static ChatCommandTable commandTable =
        {
            { "shop", shopTable },
        };
        return commandTable;
    }

private:
    static bool Fail(ChatHandler* handler, std::string_view text)
    {
        handler->SendSysMessage(Trinity::StringFormat("ERROR {}", text));
        handler->SetSentErrorMessage(true);
        return false;
    }

    static bool Closed(ChatHandler* handler, bool forPlayers)
    {
        if (Shop::Cfg().Enabled && (!forPlayers || Shop::Cfg().PlayerCommands))
            return false;
        Fail(handler, "the shop is closed");
        return true;
    }

    // .shop mine: points and how to earn more
    static bool HandleMine(ChatHandler* handler)
    {
        if (Closed(handler, true))
            return false;
        Shop::Config const& config = Shop::Cfg();
        uint32 const accountId = handler->GetSession()->GetAccountId();
        handler->SendSysMessage(Trinity::StringFormat("{}: {}", config.PointsName, Shop::Points::Get(accountId)));
        if (!config.Earn)
            return true;

        auto line = [handler](uint32 points, std::string_view what)
        {
            if (points)
                handler->SendSysMessage(Trinity::StringFormat("  +{} {}", points, what));
        };
        handler->SendSysMessage(config.EarnDailyCap
            ? Trinity::StringFormat("Earned today: {} of {}. You get points from level {} on:", Shop::Points::LoggedToday(accountId, "earned: %"), config.EarnDailyCap, config.EarnMinLevel)
            : Trinity::StringFormat("Earned today: {}. You get points from level {} on:", Shop::Points::LoggedToday(accountId, "earned: %"), config.EarnMinLevel));
        line(config.EarnLogin, "for playing, once a day");
        line(config.EarnPlaytime, Trinity::StringFormat("for every {} minutes in the game", config.EarnPlaytimeMinutes));
        line(config.EarnLevel, "for a level");
        line(config.EarnMaxLevel, "for the maximum level");
        line(config.EarnDungeonBoss, "for a dungeon boss");
        line(config.EarnRaidBoss, "for a raid boss");
        line(config.EarnWorldBoss, "for a world boss");
        line(config.EarnAchievement, "for an achievement");
        return true;
    }

    // .shop history: the last ten entries
    static bool HandleHistory(ChatHandler* handler)
    {
        if (Closed(handler, true))
            return false;
        QueryResult result = LoginDatabase.PQuery("SELECT Points, Reason, FROM_UNIXTIME(Time, '%Y-%m-%d %H:%i') FROM shop_points_log WHERE AccountID = {} ORDER BY ID DESC LIMIT 10",
            handler->GetSession()->GetAccountId());
        if (!result)
        {
            handler->SendSysMessage("Shop: nothing yet.");
            return true;
        }
        do
        {
            Field* fields = result->Fetch();
            handler->SendSysMessage(Trinity::StringFormat("{}  {:+}  {}", fields[2].GetString(), fields[0].GetInt32(), fields[1].GetString()));
        } while (result->NextRow());
        return true;
    }

    // .shop redeem <code>
    static bool HandleRedeem(ChatHandler* handler, std::string text)
    {
        if (Closed(handler, true))
            return false;
        if (!Shop::Cfg().Vouchers)
            return Fail(handler, "this server has no vouchers");

        // nobody finds a code by trying
        uint32 const accountId = handler->GetSession()->GetAccountId();
        time_t const now = GameTime::GetGameTime();
        WrongCodes& wrong = _wrongCodes[accountId];
        if (now - wrong.Last > WrongCodesPause)
            wrong.Count = 0;
        if (wrong.Count >= MaxWrongCodes)
            return Fail(handler, "too many wrong codes, wait ten minutes");

        std::string const code = Shop::Rules::VoucherCode(text);     // letters, digits and dashes only: safe in the queries below
        QueryResult voucher = code.empty() ? nullptr
            : LoginDatabase.PQuery("SELECT Points FROM shop_voucher WHERE Code = '{}' AND UsesLeft > 0 AND (Expires = 0 OR Expires > {})", code, uint32(now));
        if (!voucher)
        {
            ++wrong.Count;
            wrong.Last = now;
            return Fail(handler, "this code is not valid");
        }
        if (LoginDatabase.PQuery("SELECT 1 FROM shop_voucher_use WHERE Code = '{}' AND AccountID = {}", code, accountId))
            return Fail(handler, "you have already used this code");

        uint32 const points = (*voucher)[0].GetUInt32();
        LoginDatabase.DirectPExecute("INSERT INTO shop_voucher_use (Code, AccountID, Time) VALUES ('{}', {}, {})", code, accountId, uint32(now));
        LoginDatabase.DirectPExecute("UPDATE shop_voucher SET UsesLeft = UsesLeft - 1 WHERE Code = '{}' AND UsesLeft > 0", code);
        Shop::Points::Add(accountId, points, "voucher");
        TC_LOG_INFO("entities.player", "Shop: account {} redeemed voucher {} for {} points", accountId, code, points);
        handler->SendSysMessage(Trinity::StringFormat("Shop: {} points for your code. Have fun!", points));
        return true;
    }

    // .shop gift <character> <points>
    static bool HandleGift(ChatHandler* handler, PlayerIdentifier target, uint32 points)
    {
        if (Closed(handler, true))
            return false;
        Shop::Config const& config = Shop::Cfg();
        if (!config.Gifts)
            return Fail(handler, "points can not be given away on this server");

        uint32 const accountId = handler->GetSession()->GetAccountId();
        uint32 const receiver = sCharacterCache->GetCharacterAccountIdByGuid(target.GetGUID());
        if (!points)
            return Fail(handler, "how many points?");
        if (!receiver || receiver == accountId)
            return Fail(handler, "that is not a character of another player");
        if (config.GiftDailyMax && uint64(Shop::Points::LoggedToday(accountId, "gift sent")) + points > config.GiftDailyMax)
            return Fail(handler, Trinity::StringFormat("you can give away {} points a day", config.GiftDailyMax));

        // no product has such a number, see ShopPurchase.cpp
        static uint64 nextGift = (uint64(GameTime::GetGameTime()) << 16) | (UI64LIT(1) << 63);
        if (!Shop::Points::Spend(accountId, points, ++nextGift))
            return Fail(handler, "you do not have that many points");
        Shop::Points::Log(accountId, -int32(points), "gift sent");
        Shop::Points::Add(receiver, points, "gift received");
        TC_LOG_INFO("entities.player", "Shop: account {} gave {} points to account {} ({})", accountId, points, receiver, target.GetName());
        handler->SendSysMessage(Trinity::StringFormat("Shop: you gave {} points to {}.", points, target.GetName()));
        if (Player* player = target.GetConnectedPlayer())
            ChatHandler(player->GetSession()).SendSysMessage(Trinity::StringFormat("Shop: {} gave you {} points!", handler->GetSession()->GetPlayerName(), points));
        return true;
    }

    // .shop voucher <points> [uses] [days] [code]
    static bool HandleVoucher(ChatHandler* handler, uint32 points, Optional<uint32> uses, Optional<uint32> days, Optional<std::string> text)
    {
        if (Closed(handler, false))
            return false;
        std::string const code = Shop::Rules::VoucherCode(text ? *text : RandomCode());
        if (!points || points > 1000000 || !uses.value_or(1) || days.value_or(0) > 3650 || code.empty())
            return Fail(handler, "usage: .shop voucher <points> [uses] [days, 0 = for ever] [code of 4 to 32 letters, digits and dashes]");
        if (LoginDatabase.PQuery("SELECT 1 FROM shop_voucher WHERE Code = '{}'", code))
            return Fail(handler, "this code exists already");
        LoginDatabase.DirectPExecute("INSERT INTO shop_voucher (Code, Points, UsesLeft, Expires) VALUES ('{}', {}, {}, {})", code, points, uses.value_or(1),
            days.value_or(0) ? uint32(GameTime::GetGameTime() + time_t(*days) * DAY) : 0);
        handler->SendSysMessage(Trinity::StringFormat("OK {}", code));
        return true;
    }

    // .shop vouchers
    static bool HandleVouchers(ChatHandler* handler)
    {
        if (Closed(handler, false))
            return false;
        QueryResult result = LoginDatabase.PQuery("SELECT Code, Points, UsesLeft, IF(Expires, FROM_UNIXTIME(Expires, '%Y-%m-%d'), 'never') FROM shop_voucher "
            "WHERE UsesLeft > 0 AND (Expires = 0 OR Expires > {}) ORDER BY Code LIMIT 50", uint32(GameTime::GetGameTime()));
        if (!result)
        {
            handler->SendSysMessage("OK no vouchers");
            return true;
        }
        do
        {
            Field* fields = result->Fetch();
            handler->SendSysMessage(Trinity::StringFormat("{}: {} points, {} uses left, ends: {}", fields[0].GetString(), fields[1].GetUInt32(), fields[2].GetUInt32(), fields[3].GetString()));
        } while (result->NextRow());
        return true;
    }

    // .shop stats: the last 30 days
    static bool HandleStats(ChatHandler* handler)
    {
        if (Closed(handler, false))
            return false;
        if (QueryResult result = LoginDatabase.PQuery("SELECT CAST(IFNULL(SUM(IF(Points > 0, Points, 0)), 0) AS UNSIGNED), CAST(IFNULL(SUM(IF(Points < 0, -Points, 0)), 0) AS UNSIGNED) "
            "FROM shop_points_log WHERE Reason NOT LIKE 'gift%' AND Time >= {}", uint32(GameTime::GetGameTime() - 30 * DAY)))
            handler->SendSysMessage(Trinity::StringFormat("OK the last 30 days: {} points handed out, {} spent", (*result)[0].GetUInt64(), (*result)[1].GetUInt64()));
        if (QueryResult result = LoginDatabase.Query("SELECT ProductID, COUNT(*) AS Sold, CAST(SUM(Price) AS UNSIGNED) FROM shop_purchase_log WHERE Time >= NOW() - INTERVAL 30 DAY "
            "GROUP BY ProductID ORDER BY Sold DESC LIMIT 10"))
        {
            do
            {
                Field* fields = result->Fetch();
                ShopProduct const* product = sObjectMgr->GetShopProduct(fields[0].GetUInt32());
                handler->SendSysMessage(Trinity::StringFormat("  {} ({}): {} sold for {} points", product ? product->Name : fields[0].GetUInt32() >= Shop::GoldMarketGroupID ? "Gold Market" : "?",
                    fields[0].GetUInt32(), fields[1].GetUInt64(), fields[2].GetUInt64()));
            } while (result->NextRow());
        }
        return true;
    }
};

void AddSC_ingame_shop_commands()
{
    new ingame_shop_commands();
}
