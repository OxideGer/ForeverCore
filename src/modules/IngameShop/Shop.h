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

#ifndef SHOP_H
#define SHOP_H

#include "Define.h"
#include "ObjectGuid.h"
#include "Optional.h"
#include "ShopRules.h"
#include <string>
#include <string_view>
#include <vector>

class Player;
enum class ShopAction : uint8;
struct ShopProduct;
class WorldSession;

namespace WorldPackets::BattlePay
{
    class ConfirmPurchaseResponse;
    class StartPurchase;
    class StartVasPurchase;
}

// The in-game shop. While it is switched on it takes the place of the core's (ShopScript): offer, prices and purchase are decided here.
// The products (ObjectMgr::LoadShop) and their delivery (ShopCore) are the core's. World thread, except Points::Earn.
namespace Shop
{
    constexpr std::size_t MaxAction = 11;       // ShopAction

    // Gold a player sells for points (characters.shop_gold_listing)
    struct GoldListing
    {
        uint32 ID = 0;
        uint32 SellerAccount = 0;
        uint32 Gold = 0;
        uint32 Price = 0;
    };

    struct Config
    {
        bool Enabled = false;
        uint32 GoldMarketFee = 10;              // Classic.Shop.GoldMarketFee
        std::string PointsName;

        bool Allow[MaxAction] = { };
        bool AllowGoldMarket = true;

        uint32 SalePercent = 0;
        std::string SaleDays;

        bool Earn = false;
        uint32 EarnDailyCap = 0;
        uint32 EarnMinLevel = 1;
        bool EarnMessage = true;
        uint32 EarnLogin = 0;
        uint32 EarnPlaytime = 0, EarnPlaytimeMinutes = 60;
        uint32 EarnLevel = 0, EarnMaxLevel = 0;
        uint32 EarnDungeonBoss = 0, EarnRaidBoss = 0, EarnWorldBoss = 0;
        uint32 EarnAchievement = 0;

        bool Vouchers = true;
        bool Gifts = false;
        uint32 GiftDailyMax = 0;
        bool PlayerCommands = true;
        uint32 LogDays = 90;
    };

    Config const& Cfg();
    void LoadConfig();

    // --- catalog (ShopCatalog.cpp)
    void PrepareTables();
    void LoadOffers();                          // world.shop_product_rule
    Rules::Offer OfferOf(uint32 productId);
    bool Has(ShopProduct const& product, ShopAction action);
    // Allowed by the settings and within its time.
    bool IsForSale(ShopProduct const& product);
    // The product with the discounts of the moment.
    ShopProduct Priced(ShopProduct product);
    // What a player can buy under this id right now, also a Gold Market listing.
    Optional<ShopProduct> ForSale(uint32 productId);
    std::vector<GoldListing> GoldListings();
    Optional<GoldListing> ListingOf(uint32 productId);
    ShopProduct MakeListingProduct(GoldListing const& listing);
    constexpr uint32 GoldMarketGroupID = 0x40000000;

    // --- points (ShopPoints.cpp)
    namespace Points
    {
        uint32 Get(uint32 accountId);
        // Adds points and writes the reason into the account's history.
        void Add(uint32 accountId, uint32 points, std::string_view reason);
        // Takes the points only if they are all there; true when they were taken.
        bool Spend(uint32 accountId, uint32 points, uint64 purchaseId);
        void Log(uint32 accountId, int32 points, std::string_view reason);
        uint32 LoggedToday(uint32 accountId, std::string_view reasonLike);

        // A reward from playing, under the daily cap. Any thread.
        void Earn(Player* player, uint32 points, std::string_view reason, std::string_view text);
        int64 Today();      // when the server's day began
    }

    // --- the Store window (ShopPurchase.cpp)
    void SendProductList(WorldSession* session);
    void StartPurchase(WorldSession* session, WorldPackets::BattlePay::StartPurchase const& packet);
    void StartServicePurchase(WorldSession* session, WorldPackets::BattlePay::StartVasPurchase const& packet);
    void ConfirmPurchase(WorldSession* session, WorldPackets::BattlePay::ConfirmPurchaseResponse const& packet);
}

#endif
