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

#ifndef AUCTION_HOUSE_BOT_PLATFORM_H
#define AUCTION_HOUSE_BOT_PLATFORM_H

#include "Define.h"
#include "ObjectGuid.h"
#include <string>
#include <string_view>

// The bots that play on this server. The auction bot needs none; when there are some, their own auctions can be told from those of
// real players, whichever platform runs them.
namespace AuctionBotPlatform
{
    enum class Platform : uint8
    {
        None,
        PlayerbotV2,
        TortoiseBots
    };

    // What runs, from what is built and switched on. `setting` is AuctionHouseBot.Platform: auto, none, playerbotv2 or tortoisebots;
    // a platform that is not built is never the answer.
    constexpr Platform Resolve(std::string_view setting, bool playerbotV2Built, bool playerbotV2On, bool tortoiseBuilt, bool tortoiseOn)
    {
        if (setting == "none")
            return Platform::None;
        if (setting == "playerbotv2")
            return playerbotV2Built ? Platform::PlayerbotV2 : Platform::None;
        if (setting == "tortoisebots")
            return tortoiseBuilt ? Platform::TortoiseBots : Platform::None;
        if (playerbotV2Built && playerbotV2On)
            return Platform::PlayerbotV2;
        if (tortoiseBuilt && tortoiseOn)
            return Platform::TortoiseBots;
        return Platform::None;
    }

    constexpr std::string_view Name(Platform platform)
    {
        switch (platform)
        {
            case Platform::PlayerbotV2: return "PlayerbotV2";
            case Platform::TortoiseBots: return "TortoiseBots";
            default: return "none";
        }
    }

    void Load();            // once at the start: settings and the known bot characters
    void LoadConfig();
    Platform Active();

    // An auction was added: remembers its owner when a bot put it up.
    void NoteOwner(ObjectGuid owner);
    // A character that the bot platform plays. Stays known after a restart, before the bot is back online.
    bool IsPlatformBot(ObjectGuid character);

    // AuctionHouseBot.Buyer.BotListings: also buy what bots sell
    bool BuyFromBots();
    // AuctionHouseBot.Seller.CountBotListings: what bots sell counts as stock
    bool CountBotListings();

    // For the log and .ahbot status
    std::string Describe();
}

#endif
