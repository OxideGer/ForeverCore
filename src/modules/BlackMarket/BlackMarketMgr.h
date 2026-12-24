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

#ifndef BLACK_MARKET_MGR_H
#define BLACK_MARKET_MGR_H

#include "BlackMarketRules.h"
#include "DatabaseEnvFwd.h"
#include "ItemPacketsCommon.h"
#include "ObjectGuid.h"
#include "Optional.h"
#include "Position.h"
#include <map>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

class Creature;
class Player;
struct ItemTemplate;

namespace BlackMarket
{
    struct Config
    {
        bool Enable = false;
        uint32 MaxAuctions = 12;
        uint32 DeliveryHours = 24;
        uint32 MinLevel = 1;
        uint32 IncrementPercent = 5;
        uint32 ExtensionMinutes = 30;
        uint64 MaxBid = 0;                      // copper
        bool ChatList = false;
        bool ChatCommands = true;

        bool AnnounceDelivery = true;
        bool AnnounceSale = true;
        bool AnnounceWinner = false;

        bool Stock = true;                      // generated stock
        uint32 QualityMask = 0;
        bool Weapons = true, Armor = true, Recipes = true, Mounts = true, Pets = true, Bags = true;
        bool BindOnPickup = true;
        uint32 MinItemLevel = 0, MaxItemLevel = 0, MaxRequiredLevel = 0;
        uint32 MinHours = 12, MaxHours = 48;
        float PriceMultiplier = 1.f;
        bool MarketPrices = true;
        uint64 MountPrice = 0, PetPrice = 0;    // copper
        std::unordered_set<uint32> Include, Exclude;

        bool SpawnAuctioneers = true;
        uint32 AuctioneerEntry = 0;
        uint32 AuctioneerDisplay = 0;
        std::vector<WorldLocation> Spawns;
    };

    // What is for sale: a row of blackmarket_template or an item of the generated stock.
    struct Offer
    {
        int32 MarketId = 0;
        int32 SellerNpc = 0;
        int32 Quantity = 1;
        uint64 StartingBid = 0;
        uint32 Duration = 0;                    // seconds
        float Chance = 0.f;
        WorldPackets::Item::ItemInstance Item;
    };

    struct Auction
    {
        Offer What;
        uint64 CurrentBid = 0;
        int32 Bids = 0;
        ObjectGuid::LowType Bidder = 0;
        time_t End = 0;
    };

    // Everything here runs on the world thread.
    class Mgr
    {
    public:
        static Mgr& Instance();

        void LoadConfig(bool reload);
        void Load();                            // offers and running auctions
        void Update(uint32 diff);

        bool IsOpen() const { return _loaded && _config.Enable; }
        Config const& Cfg() const { return _config; }
        std::map<int32, Auction> const& Auctions() const { return _auctions; }

        Rules::BidResult Bid(Player* player, int32 marketId, uint64 copper);
        // Why a player may not trade here, empty if he may.
        std::string_view Refusal(Player const* player) const;

        // Fills up to MaxAuctions; returns the number of new auctions.
        uint32 Deliver(bool announce);
        // Ends an auction now: `sell` gives it to the high bidder, otherwise he gets his gold back.
        bool End(int32 marketId, bool sell);
        // A row of blackmarket_template for a GM's item, put up at once. Returns its market id or 0.
        int32 AddOffer(uint32 itemId, uint32 count, uint64 startingBid, uint32 hours);
        void ReloadOffers();

        time_t NextDelivery() const { return _nextDelivery; }
        std::size_t StockSize() const { return _stock.size(); }
        std::size_t TemplateCount() const { return _templates.size(); }
        std::string Describe(Auction const& auction, Player const* viewer) const;

    private:
        void LoadTemplates();
        void BuildStock();
        bool FitsStock(ItemTemplate const& item) const;
        Optional<Offer> FindOffer(int32 marketId) const;
        Optional<Offer> GeneratedOffer(uint32 itemId) const;
        void Open(Offer offer, CharacterDatabaseTransaction trans);
        void Finish(Auction& auction, bool sell, CharacterDatabaseTransaction trans);
        void Refund(Auction const& auction, CharacterDatabaseTransaction trans) const;
        void EndCompleted();
        void SpawnAuctioneers();
        void RemoveAuctioneers();

        Config _config;
        bool _loaded = false;
        std::unordered_map<int32, Offer> _templates;
        std::vector<uint32> _stock;
        std::unordered_set<uint32> _lootItems;
        std::map<int32, Auction> _auctions;
        std::vector<ObjectGuid> _auctioneers;   // one for each spawn, empty while it is not in the world
        time_t _nextDelivery = 0;
        uint32 _updateTimer = 0;
    };
}

#define sBlackMarket BlackMarket::Mgr::Instance()

#endif
