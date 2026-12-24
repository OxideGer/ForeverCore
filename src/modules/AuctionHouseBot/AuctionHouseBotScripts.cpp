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

#include "AuctionHouseBot.h"
#include "AuctionHouseBotPlatform.h"
#include "AuctionHouseBotVanilla.h"
#include "AuctionHouseMgr.h"
#include "Config.h"
#include "ScriptMgr.h"
#include <algorithm>

class auction_house_bot_world : public WorldScript
{
public:
    auction_house_bot_world() : WorldScript("auction_house_bot_world") { }

    void OnConfigLoad(bool reload) override
    {
        _interval = uint32(std::max(sConfigMgr->GetIntDefault("AuctionHouseBot.Update.Interval", 20, true), 1)) * IN_MILLISECONDS;
        if (reload)
            AuctionBotPlatform::LoadConfig();
    }

    void OnWorldInitialized() override
    {
        sAuctionBot->Initialize();
        AuctionBotPlatform::Load();
    }

    void OnUpdate(uint32 diff) override
    {
        _timer += diff;
        if (_timer < _interval)
            return;
        _timer = 0;
        sAuctionBot->Update();
    }

private:
    uint32 _interval = 20 * IN_MILLISECONDS;
    uint32 _timer = 0;
};

class auction_house_bot_auctions : public AuctionHouseScript
{
public:
    auction_house_bot_auctions() : AuctionHouseScript("auction_house_bot_auctions") { }

    void OnAuctionAdd(AuctionHouseObject* /*ah*/, AuctionPosting* auction) override { AuctionBotPlatform::NoteOwner(auction->Owner); }
    bool IsAuctionBotCharacter(ObjectGuid character) override { return sAuctionBotConfig->IsBotChar(character); }
    uint64 GetAuctionMarketPrice(ItemTemplate const* item) override { return AuctionBotVanilla::MarketUnitPrice(item); }
};

void AddSC_ahbot_commandscript();

void AddSC_auction_house_bot()
{
    new auction_house_bot_world();
    new auction_house_bot_auctions();
    AddSC_ahbot_commandscript();
}
