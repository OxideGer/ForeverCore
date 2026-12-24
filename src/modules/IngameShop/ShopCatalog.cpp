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
#include "Config.h"
#include "MapUtils.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "StringFormat.h"
#include "Util.h"
#include <unordered_map>

namespace Shop
{
namespace
{
    constexpr uint32 GoldMarketProductBase = 0x40000000;    // product id = base + listing id
    constexpr uint32 GoldMarketMaxListings = 500;

    Config _config;
    std::unordered_map<uint32, Rules::Offer> _offers;

    uint32 Number(char const* key, int32 standard, int32 low, int32 high)
    {
        int32 const value = sConfigMgr->GetIntDefault(key, standard, true);
        if (value < low || value > high)
            TC_LOG_ERROR("server.loading", "Shop: {} = {} is outside {} to {}, the nearest value is used.", key, value, low, high);
        return uint32(std::clamp(value, low, high));
    }

    bool Switch(char const* key, bool standard)
    {
        return sConfigMgr->GetBoolDefault(key, standard, true);
    }
}

bool Has(ShopProduct const& product, ShopAction action)
{
    return std::ranges::any_of(product.Actions, [action](ShopProductAction const& candidate) { return candidate.Action == action; });
}

Config const& Cfg()
{
    return _config;
}

// Without a copy of the module's file every setting has its default: no warnings for missing ones.
void LoadConfig()
{
    Config config;
    config.Enabled = Switch("IngameShop.Enable", false);
    config.GoldMarketFee = Number("Classic.Shop.GoldMarketFee", 10, 0, 100);
    config.PointsName = sConfigMgr->GetStringDefault("IngameShop.PointsName", "Shop points", true);
    if (config.PointsName.size() > 100)     // 7 bit length of the wallet name in the packet, with the amount
        config.PointsName.resize(100);

    config.Allow[AsUnderlyingType(ShopAction::Item)] = Switch("IngameShop.Allow.Items", true);
    config.Allow[AsUnderlyingType(ShopAction::Gold)] = Switch("IngameShop.Allow.Gold", true);
    config.Allow[AsUnderlyingType(ShopAction::Spell)] = Switch("IngameShop.Allow.Spells", true);
    config.Allow[AsUnderlyingType(ShopAction::Service)] = Switch("IngameShop.Allow.Services", true);
    config.Allow[AsUnderlyingType(ShopAction::Profession)] = Switch("IngameShop.Allow.Professions", true);
    config.Allow[AsUnderlyingType(ShopAction::Level)] = Switch("IngameShop.Allow.Levels", true);
    config.Allow[AsUnderlyingType(ShopAction::Title)] = Switch("IngameShop.Allow.Titles", true);
    config.Allow[AsUnderlyingType(ShopAction::Reputation)] = Switch("IngameShop.Allow.Reputation", true);
    config.Allow[AsUnderlyingType(ShopAction::RealmTransfer)] = Switch("IngameShop.Allow.RealmTransfers", true);
    config.Allow[AsUnderlyingType(ShopAction::BoostToken)] = Switch("IngameShop.Allow.Boosts", true);
    config.AllowGoldMarket = Switch("IngameShop.Allow.GoldMarket", true);

    config.SalePercent = Number("IngameShop.Sale.Percent", 0, 0, 99);
    config.SaleDays = sConfigMgr->GetStringDefault("IngameShop.Sale.Days", "", true);

    config.Earn = Switch("IngameShop.Earn.Enabled", false);
    config.EarnDailyCap = Number("IngameShop.Earn.DailyCap", 10, 0, 1000000);
    config.EarnMinLevel = Number("IngameShop.Earn.MinLevel", 10, 1, 255);
    config.EarnMessage = Switch("IngameShop.Earn.Message", true);
    config.EarnLogin = Number("IngameShop.Earn.DailyLogin", 1, 0, 1000000);
    config.EarnPlaytime = Number("IngameShop.Earn.Playtime", 1, 0, 1000000);
    config.EarnPlaytimeMinutes = Number("IngameShop.Earn.PlaytimeMinutes", 60, 1, 24 * 60);
    config.EarnLevel = Number("IngameShop.Earn.LevelUp", 0, 0, 1000000);
    config.EarnMaxLevel = Number("IngameShop.Earn.MaxLevel", 10, 0, 1000000);
    config.EarnDungeonBoss = Number("IngameShop.Earn.DungeonBoss", 0, 0, 1000000);
    config.EarnRaidBoss = Number("IngameShop.Earn.RaidBoss", 1, 0, 1000000);
    config.EarnWorldBoss = Number("IngameShop.Earn.WorldBoss", 2, 0, 1000000);
    config.EarnAchievement = Number("IngameShop.Earn.Achievement", 0, 0, 1000000);

    config.Vouchers = Switch("IngameShop.Vouchers", true);
    config.Gifts = Switch("IngameShop.Gifts", false);
    config.GiftDailyMax = Number("IngameShop.Gifts.DailyMax", 50, 0, 1000000);
    config.PlayerCommands = Switch("IngameShop.PlayerCommands", true);
    config.LogDays = Number("IngameShop.HistoryDays", 90, 2, 3650);
    _config = std::move(config);
}

// The module makes what the core's own updates do not have.
void PrepareTables()
{
    WorldDatabase.DirectExecute("CREATE TABLE IF NOT EXISTS `shop_product_rule` ("
        "`ProductID` int unsigned NOT NULL, "
        "`StartTime` datetime DEFAULT NULL COMMENT 'for sale from, NULL = always', "
        "`EndTime` datetime DEFAULT NULL COMMENT 'for sale until, NULL = always', "
        "`Discount` tinyint unsigned NOT NULL DEFAULT 0 COMMENT 'percent', "
        "`LimitPerAccount` int unsigned NOT NULL DEFAULT 0, "
        "`LimitPerDay` int unsigned NOT NULL DEFAULT 0 COMMENT 'per account', "
        "`MinLevel` tinyint unsigned NOT NULL DEFAULT 0, "
        "PRIMARY KEY (`ProductID`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Shop: times, discounts and limits of products'");
    LoginDatabase.DirectExecute("CREATE TABLE IF NOT EXISTS `shop_points_log` ("
        "`ID` bigint unsigned NOT NULL AUTO_INCREMENT, "
        "`AccountID` int unsigned NOT NULL, "
        "`Points` int NOT NULL, "
        "`Reason` varchar(64) NOT NULL DEFAULT '', "
        "`Time` int unsigned NOT NULL COMMENT 'unix time', "
        "PRIMARY KEY (`ID`), KEY `idx_account` (`AccountID`,`Time`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Shop: where points came from and went'");
    LoginDatabase.DirectExecute("CREATE TABLE IF NOT EXISTS `shop_voucher` ("
        "`Code` varchar(32) NOT NULL, "
        "`Points` int unsigned NOT NULL, "
        "`UsesLeft` int unsigned NOT NULL DEFAULT 1, "
        "`Expires` int unsigned NOT NULL DEFAULT 0 COMMENT 'unix time, 0 = never', "
        "PRIMARY KEY (`Code`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Shop: voucher codes'");
    LoginDatabase.DirectExecute("CREATE TABLE IF NOT EXISTS `shop_voucher_use` ("
        "`Code` varchar(32) NOT NULL, "
        "`AccountID` int unsigned NOT NULL, "
        "`Time` int unsigned NOT NULL, "
        "PRIMARY KEY (`Code`,`AccountID`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Shop: who used which voucher'");
    // lets Points::Spend see whether its own payment went through
    if (!LoginDatabase.Query("SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'account_shop_points' AND COLUMN_NAME = 'LastPurchase'"))
        LoginDatabase.DirectExecute("ALTER TABLE `account_shop_points` ADD COLUMN `LastPurchase` bigint unsigned NOT NULL DEFAULT 0");
    LoginDatabase.DirectPExecute("DELETE FROM shop_points_log WHERE Time < {}", uint32(GameTime::GetGameTime() - time_t(_config.LogDays) * DAY));
}

void LoadOffers()
{
    _offers.clear();
    if (QueryResult result = WorldDatabase.Query("SELECT ProductID, IFNULL(UNIX_TIMESTAMP(StartTime), 0), IFNULL(UNIX_TIMESTAMP(EndTime), 0), Discount, LimitPerAccount, "
        "LimitPerDay, MinLevel FROM shop_product_rule"))
    {
        do
        {
            Field* fields = result->Fetch();
            uint32 const productId = fields[0].GetUInt32();
            if (!sObjectMgr->GetShopProduct(productId))
                TC_LOG_ERROR("sql.sql", "Table `shop_product_rule`: there is no product {} for sale.", productId);
            _offers[productId] = { .Start = int64(fields[1].GetUInt64()), .End = int64(fields[2].GetUInt64()), .Discount = fields[3].GetUInt8(),
                .LimitPerAccount = fields[4].GetUInt32(), .LimitPerDay = fields[5].GetUInt32(), .MinLevel = fields[6].GetUInt8() };
        } while (result->NextRow());
    }
    TC_LOG_INFO("server.loading", ">> In-Game Shop: takes the core shop's place with {} products, {} of them with their own rules",
        sObjectMgr->GetShopProducts().size(), _offers.size());
}

Rules::Offer OfferOf(uint32 productId)
{
    Rules::Offer const* offer = Trinity::Containers::MapGetValuePtr(_offers, productId);
    return offer ? *offer : Rules::Offer();
}

// Nothing is sold that would deliver nothing, or that the server owner has switched off (IngameShop.Allow.*), not even in a bundle.
bool IsForSale(ShopProduct const& product)
{
    return !product.Actions.empty()
        && std::ranges::all_of(product.Actions, [](ShopProductAction const& action) { return _config.Allow[AsUnderlyingType(action.Action)]; })
        && Rules::OnSale(OfferOf(product.ID), GameTime::GetGameTime());
}

// The better one of the product's own discount and the shop-wide sale; the price before it is shown crossed out.
ShopProduct Priced(ShopProduct product)
{
    time_t const time = GameTime::GetGameTime();
    tm now;
    localtime_r(&time, &now);
    uint32 discount = OfferOf(product.ID).Discount;
    if (_config.SalePercent && Rules::OnWeekday(_config.SaleDays, uint32(now.tm_wday)))
        discount = std::max(discount, _config.SalePercent);
    if (discount)
    {
        product.NormalPrice = std::max(product.NormalPrice, product.Price);
        product.Price = Rules::Discounted(product.Price, discount);
    }
    return product;
}

ShopProduct MakeListingProduct(GoldListing const& listing)
{
    ShopProduct product;
    product.ID = GoldMarketProductBase + listing.ID;
    product.GroupID = GoldMarketGroupID;
    product.Name = Trinity::StringFormat("{} Gold", listing.Gold);
    product.Description = "Gold offered by another player, for this character.";
    product.IconFileDataID = 133784;    // inv_misc_coin_01
    product.Price = listing.Price;
    product.Actions.push_back({ .Action = ShopAction::Gold, .Param1 = int32(std::min<uint64>(uint64(listing.Gold) * GOLD, std::numeric_limits<int32>::max())) });
    product.InGameOnly = true;
    return product;
}

// Most gold first.
std::vector<GoldListing> GoldListings()
{
    std::vector<GoldListing> listings;
    if (!_config.AllowGoldMarket)
        return listings;
    if (QueryResult result = CharacterDatabase.PQuery("SELECT ID, SellerAccount, Gold, Price FROM shop_gold_listing ORDER BY Gold DESC, Price ASC, ID ASC LIMIT {}", GoldMarketMaxListings))
    {
        do
        {
            Field* fields = result->Fetch();
            listings.push_back({ .ID = fields[0].GetUInt32(), .SellerAccount = fields[1].GetUInt32(), .Gold = fields[2].GetUInt32(), .Price = fields[3].GetUInt32() });
        } while (result->NextRow());
    }
    return listings;
}

Optional<GoldListing> ListingOf(uint32 productId)
{
    if (productId <= GoldMarketProductBase || !_config.AllowGoldMarket)
        return {};
    QueryResult result = CharacterDatabase.PQuery("SELECT ID, SellerAccount, Gold, Price FROM shop_gold_listing WHERE ID = {}", productId - GoldMarketProductBase);
    if (!result)
        return {};
    Field* fields = result->Fetch();
    return GoldListing{ .ID = fields[0].GetUInt32(), .SellerAccount = fields[1].GetUInt32(), .Gold = fields[2].GetUInt32(), .Price = fields[3].GetUInt32() };
}

Optional<ShopProduct> ForSale(uint32 productId)
{
    if (ShopProduct const* product = sObjectMgr->GetShopProduct(productId))
        return IsForSale(*product) ? Priced(*product) : Optional<ShopProduct>();
    if (Optional<GoldListing> listing = ListingOf(productId))
        return MakeListingProduct(*listing);
    return {};
}
}
