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

#include "AuctionHouseBotPlatform.h"
#include "AuctionHouseBot.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "StringFormat.h"
#include "Util.h"
#include "WorldSession.h"
#include <unordered_set>

namespace AuctionBotPlatform
{
namespace
{
#ifdef AHBOT_WITH_PLAYERBOT_V2
    constexpr bool PlayerbotV2Built = true;
#else
    constexpr bool PlayerbotV2Built = false;
#endif
#ifdef AHBOT_WITH_TORTOISEBOTS
    constexpr bool TortoiseBuilt = true;
#else
    constexpr bool TortoiseBuilt = false;
#endif

    Platform _active = Platform::None;
    bool _buyFromBots = true;
    bool _countBotListings = false;
    bool _loaded = false;
    std::unordered_set<ObjectGuid> _bots;   // bot characters that have sold something; world thread
}

void LoadConfig()
{
    std::string setting = sConfigMgr->GetStringDefault("AuctionHouseBot.Platform", "auto", true);
    strToLower(setting);
    if (setting != "auto" && setting != "none" && setting != "playerbotv2" && setting != "tortoisebots")
    {
        TC_LOG_ERROR("server.loading", "AuctionHouseBot.Platform = \"{}\" is not known, auto is used.", setting);
        setting = "auto";
    }
    _active = Resolve(setting, PlayerbotV2Built, sConfigMgr->GetBoolDefault("Playerbot.Enable", true, true),
        TortoiseBuilt, sConfigMgr->GetBoolDefault("TortoiseBots.Enable", true, true));
    if (_active == Platform::None && (setting == "playerbotv2" || setting == "tortoisebots"))
        TC_LOG_ERROR("server.loading", "AuctionHouseBot.Platform = \"{}\", but this server is built without it.", setting);

    _buyFromBots = sConfigMgr->GetBoolDefault("AuctionHouseBot.Buyer.BotListings", true, true);
    _countBotListings = sConfigMgr->GetBoolDefault("AuctionHouseBot.Seller.CountBotListings", false, true);
}

void Load()
{
    LoadConfig();
    if (_active != Platform::None)
    {
        CharacterDatabase.DirectExecute("CREATE TABLE IF NOT EXISTS `auctionhousebot_bot_seller` (`guid` bigint unsigned NOT NULL, PRIMARY KEY (`guid`)) "
            "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Bot characters that have put up auctions'");
        // only those that still have an auction matter
        CharacterDatabase.DirectExecute("DELETE FROM `auctionhousebot_bot_seller` WHERE `guid` NOT IN (SELECT `owner` FROM `auctionhouse`)");
        if (QueryResult result = CharacterDatabase.Query("SELECT `guid` FROM `auctionhousebot_bot_seller`"))
            do
                _bots.insert(ObjectGuid::Create<HighGuid::Player>((*result)[0].GetUInt64()));
            while (result->NextRow());
    }
    _loaded = true;
    TC_LOG_INFO("server.loading", ">> Auction House Bot: {}", Describe());
}

Platform Active()
{
    return _active;
}

void NoteOwner(ObjectGuid owner)
{
    // before Load the houses are only read from the database, and nobody is online
    if (!_loaded || _active == Platform::None || owner.IsEmpty() || _bots.contains(owner))
        return;
    Player* player = ObjectAccessor::FindConnectedPlayer(owner);
    if (!player || !player->GetSession()->IsBot())
        return;
    _bots.insert(owner);
    CharacterDatabase.PExecute("INSERT IGNORE INTO `auctionhousebot_bot_seller` (`guid`) VALUES ({})", owner.GetCounter());
}

bool IsPlatformBot(ObjectGuid character)
{
    return _bots.contains(character);
}

bool BuyFromBots()
{
    return _buyFromBots;
}

bool CountBotListings()
{
    return _countBotListings;
}

std::string Describe()
{
    bool const seller = sAuctionBotConfig->GetConfig(CONFIG_AHBOT_SELLER_ENABLED);
    bool const buyer = sAuctionBotConfig->GetConfig(CONFIG_AHBOT_BUYER_ENABLED);
    std::string text = Trinity::StringFormat("seller {}, buyer {}, bot platform: {}", seller ? "on" : "off", buyer ? "on" : "off", Name(_active));
    // TortoiseBots has an auction seller of its own that stands back while this one works
    if (_active == Platform::TortoiseBots)
        text += seller || buyer ? " (its own auction seller stands back)" : " (its own auction seller may stock the houses)";
    return text;
}
}
