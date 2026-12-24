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
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "Random.h"
#include "RealmList.h"
#include "ShopCore.h"
#include "StringConvert.h"
#include "StringFormat.h"
#include "TokenPackets.h"
#include "WorldSession.h"
#include <unordered_map>

namespace Shop
{
namespace
{
constexpr int32 StatusPending = 9;      // waiting for confirmation: C_StoreSecure.PurchaseProductConfirm (70338 0x19cfc70) requires it
constexpr int32 StatusFinished = 6;     // HasPurchaseInProgress (70291 0x1af9ed0) treats 6 as done
constexpr int32 ResultError = 1;

// A purchase that waits for the player's confirmation.
struct Pending
{
    uint64 PurchaseID = 0;
    uint32 ProductID = 0;
    uint32 Price = 0;                   // what the player was shown
    uint32 ServerToken = 0;
    ObjectGuid Target;
    int64 TimeCreated = 0;
    uint32 TransferRealmAddress = 0;    // realm transfer (character service window): destination realm
};

std::unordered_map<uint32 /*account*/, Pending> _pending;

// The client shows fixed point / 10000 in its currency format.
constexpr uint64 FixedPoint(uint32 points) { return uint64(points) * 10000; }

void Tell(WorldSession* session, std::string_view text)
{
    if (session->GetPlayer())
        ChatHandler(session).SendSysMessage(Trinity::StringFormat("Shop: {}", text));
}

WorldPackets::BattlePay::Purchase MakePurchase(Pending const& pending, int32 status, int32 result, uint32 points)
{
    WorldPackets::BattlePay::Purchase purchase;
    purchase.PurchaseID = pending.PurchaseID;
    purchase.Status = status;
    purchase.ResultCode = result;
    purchase.ProductID = pending.ProductID;
    purchase.BasePrice = FixedPoint(pending.Price);
    purchase.UserPrice = FixedPoint(pending.Price);
    purchase.TimeCreated = pending.TimeCreated;
    purchase.WalletName = Trinity::StringFormat("{}: {}", Cfg().PointsName, points);
    return purchase;
}

void AddProduct(WorldPackets::BattlePay::ProductListResponse& response, ShopProduct const& product, int32 ordering, LocaleConstant locale)
{
    WorldPackets::BattlePay::DisplayInfo display;
    display.FileDataID = product.IconFileDataID;
    display.Name1 = product.Name;
    display.Name3 = product.Description;

    WorldPackets::BattlePay::Product& data = response.Products.emplace_back();
    data.ProductID = product.ID;
    data.CurrentPriceFixedPoint = FixedPoint(product.Price);
    data.NormalPriceFixedPoint = FixedPoint(std::max(product.NormalPrice, product.Price));
    // 0x1/0x2 visible/buyable in one client context, 0x4/0x8 in the other (entry info builder 70291 0x2fb9520)
    data.Flags = 0x1 | 0x2 | 0x4 | 0x8;
    data.Display = display;
    // product Type -> character service (70338 0x2E378F0): 15 = CharacterTransfer, Buy Now opens the character / realm window
    if (Has(product, ShopAction::RealmTransfer))
        data.Type = 15;

    for (ShopProductAction const& action : product.Actions)
    {
        if (action.Action != ShopAction::Item)
            continue;

        WorldPackets::BattlePay::Deliverable& deliverable = response.Deliverables.emplace_back();
        deliverable.DeliverableID = uint32(response.Deliverables.size());
        deliverable.ItemID = action.Param1;
        deliverable.Quantity = action.Param2;
        if (ItemTemplate const* proto = sObjectMgr->GetItemTemplate(action.Param1))
            deliverable.Name = proto->GetName(locale);
        if (deliverable.Name.size() > 255)
            deliverable.Name.resize(255);
        data.DeliverableIDs.push_back(deliverable.DeliverableID);
    }

    WorldPackets::BattlePay::ShopEntry& entry = response.Entries.emplace_back();
    entry.EntryID = product.ID;
    entry.GroupID = product.GroupID;
    entry.ProductID = product.ID;
    entry.Ordering = ordering;
    entry.Display = display;
}

std::string_view CheckOffer(ShopProduct const& product, WorldSession* session, ObjectGuid target)
{
    Rules::Offer const offer = OfferOf(product.ID);
    if (offer.MinLevel)
    {
        QueryResult level = session->GetPlayer() ? nullptr : CharacterDatabase.PQuery("SELECT level FROM characters WHERE guid = {}", target.GetCounter());
        uint32 const have = session->GetPlayer() ? session->GetPlayer()->GetLevel() : level ? (*level)[0].GetUInt8() : 0;
        if (have < offer.MinLevel)
            return "the character's level is too low for this";
    }
    if (offer.LimitPerAccount || offer.LimitPerDay)
        if (QueryResult result = LoginDatabase.PQuery("SELECT COUNT(*), CAST(IFNULL(SUM(Time >= FROM_UNIXTIME({})), 0) AS UNSIGNED) FROM shop_purchase_log WHERE AccountID = {} AND ProductID = {}",
            Points::Today(), session->GetAccountId(), product.ID))
            if (!Rules::WithinLimits(offer, uint32((*result)[0].GetUInt64()), uint32((*result)[1].GetUInt64())))
                return "you have already bought as many of these as you can";
    return {};
}

// Everything but the points. Asked before the confirmation and again when it comes.
std::string_view Check(ShopProduct const& product, WorldSession* session, ObjectGuid target, uint32 transferRealmAddress)
{
    if (target.IsEmpty() || !session->IsLegitCharacterForAccount(target))
        return "no character selected";
    if (Has(product, ShopAction::RealmTransfer) != (transferRealmAddress != 0))
        return "pick the character and the realm in the transfer window";
    if (std::string_view error = CheckOffer(product, session, target); !error.empty())
        return error;
    if (transferRealmAddress)
        return ShopCore::CheckCharacterTransfer(session->GetAccountId(), target, transferRealmAddress);
    return ShopCore::CheckProduct(product, session->GetPlayer());
}

void Start(WorldSession* session, uint32 clientToken, uint32 productId, ObjectGuid target, uint32 transferRealmAddress)
{
    static uint64 nextPurchaseId = uint64(GameTime::GetGameTime()) << 16;

    uint32 const accountId = session->GetAccountId();
    uint32 const points = Points::Get(accountId);
    Optional<ShopProduct> product = ForSale(productId);

    std::string_view error;
    if (!product)
        error = "the product is not available";
    else if (points < product->Price)
        error = "not enough shop points";
    else if (Optional<GoldListing> listing = ListingOf(productId); listing && listing->SellerAccount == accountId)
        error = "this is your own listing";
    else
        error = Check(*product, session, target, transferRealmAddress);

    WorldPackets::BattlePay::StartPurchaseResponse response;
    response.ClientToken = clientToken;
    if (!error.empty())
    {
        TC_LOG_DEBUG("network", "Shop: account {} could not buy product {}: {} (points {})", accountId, productId, error, points);
        Tell(session, Trinity::StringFormat("{} (you have {} points, the price is {}).", error, points, product ? product->Price : 0));
        // purchase id 0: the client raises the purchase error; any other id makes it wait for a confirmation ("Connecting to Shop")
        response.PurchaseResult = ResultError;
        response.PurchaseID = 0;
        session->SendPacket(response.Write());
        return;
    }

    Pending& pending = _pending[accountId];
    pending = { .PurchaseID = ++nextPurchaseId, .ProductID = product->ID, .Price = product->Price, .ServerToken = urand(1, std::numeric_limits<int32>::max()),
        .Target = target, .TimeCreated = GameTime::GetGameTime(), .TransferRealmAddress = transferRealmAddress };

    response.PurchaseID = pending.PurchaseID;
    session->SendPacket(response.Write());

    WorldPackets::BattlePay::PurchaseUpdate update;
    update.Purchases.push_back(MakePurchase(pending, StatusPending, 0, points));
    session->SendPacket(update.Write());

    WorldPackets::BattlePay::ConfirmPurchase confirm;
    confirm.PurchaseID = pending.PurchaseID;
    confirm.ServerToken = pending.ServerToken;
    session->SendPacket(confirm.Write());
}

// The listing is gone once bought; the seller's account gets the price minus the fee.
void SettleListing(GoldListing const& listing, uint32 buyerAccount)
{
    CharacterDatabase.DirectPExecute("DELETE FROM shop_gold_listing WHERE ID = {}", listing.ID);
    // fee percent from auth.shop_config (support site GM part), else the config
    uint32 percent = Cfg().GoldMarketFee;
    if (QueryResult result = LoginDatabase.Query("SELECT Value FROM shop_config WHERE Name = 'GoldMarketFee'"))
        percent = Trinity::StringTo<uint32>((*result)[0].GetStringView()).value_or(percent);
    uint32 const fee = Rules::Fee(listing.Price, percent);
    if (listing.SellerAccount && listing.Price > fee)
        Points::Add(listing.SellerAccount, listing.Price - fee, "gold market sale");
    TC_LOG_INFO("entities.player", "Shop: Gold Market listing {} ({} gold, {} points, fee {}) of account {} sold to account {}",
        listing.ID, listing.Gold, listing.Price, fee, listing.SellerAccount, buyerAccount);
}

// Takes the points and delivers. Returns why not, empty when it is done.
std::string_view Complete(WorldSession* session, Pending const& pending, ShopProduct const& product, Optional<GoldListing> const& listing)
{
    uint32 const accountId = session->GetAccountId();
    if (product.Price > pending.Price)
        return "the price has changed meanwhile";
    if (std::string_view error = Check(product, session, pending.Target, pending.TransferRealmAddress); !error.empty())
        return error;
    if (!Points::Spend(accountId, pending.Price, pending.PurchaseID))
        return "not enough shop points";
    if (pending.TransferRealmAddress && !ShopCore::BeginCharacterTransfer(accountId, pending.Target, pending.TransferRealmAddress))
    {
        Points::Add(accountId, pending.Price, "refund");
        return "the character could not be transferred, your points are back";
    }

    if (listing)
        SettleListing(*listing, accountId);
    if (pending.Price)
        Points::Log(accountId, -int32(pending.Price), Trinity::StringFormat("product {}", product.ID));
    // at once, so the limits of the next purchase see it
    LoginDatabase.DirectPExecute("INSERT INTO shop_purchase_log (AccountID, ProductID, Price, CharacterGUID) VALUES ({}, {}, {}, {})",
        accountId, product.ID, pending.Price, pending.Target.GetCounter());

    ShopCore::Deliver(product, session->GetPlayer(), pending.Target, accountId);
    // the points are gone for good, so what they bought must be too
    if (product.InGameOnly && session->GetPlayer())
        session->GetPlayer()->SaveToDB();
    if (Has(product, ShopAction::BoostToken))
        session->SendShopDistributionList();      // the new boost button on the character screen
    TC_LOG_INFO("entities.player", "Shop: account {} bought product {} ({}) for {} points for {}", accountId, product.ID, product.Name, pending.Price, pending.Target.ToString());
    return {};
}
}

// Also sent after a purchase, so a sold Gold Market listing leaves the open Store at once.
void SendProductList(WorldSession* session)
{
    WorldPackets::BattlePay::ProductListResponse response;
    response.CurrencyID = 1;

    for (auto const& [id, group] : sObjectMgr->GetShopGroups())
    {
        // no empty tabs
        if (std::ranges::none_of(sObjectMgr->GetShopProducts(), [&](auto const& entry) { return entry.second.GroupID == group.ID && IsForSale(entry.second); }))
            continue;
        WorldPackets::BattlePay::ProductGroup& data = response.Groups.emplace_back();
        data.GroupID = group.ID;
        data.IconFileDataID = group.IconFileDataID;
        data.Ordering = group.Ordering;
        data.Name = group.Name;
    }
    for (auto const& [id, product] : sObjectMgr->GetShopProducts())
        if (IsForSale(product))
            AddProduct(response, Priced(product), product.Ordering, session->GetSessionDbcLocale());

    if (std::vector<GoldListing> const listings = GoldListings(); !listings.empty())
    {
        WorldPackets::BattlePay::ProductGroup& data = response.Groups.emplace_back();
        data.GroupID = GoldMarketGroupID;
        data.IconFileDataID = 133784;
        data.Ordering = 1000;
        data.Name = "Gold Market";

        int32 ordering = 0;
        for (GoldListing const& listing : listings)
            AddProduct(response, MakeListingProduct(listing), ++ordering, session->GetSessionDbcLocale());
    }

    session->SendPacket(response.Write());
}

// Buy Now: answer with a purchase id, the purchase itself (the confirmation reads product, price and wallet name from it) and the
// confirmation request. Points are checked here and taken in ConfirmPurchase.
void StartPurchase(WorldSession* session, WorldPackets::BattlePay::StartPurchase const& packet)
{
    // the client sends no target (also at character select): in game the player, at character select the last played character
    ObjectGuid target = session->GetPlayer() ? session->GetPlayer()->GetGUID() : packet.TargetCharacter;
    if (target.IsEmpty())
        if (QueryResult result = CharacterDatabase.PQuery("SELECT guid FROM characters WHERE account = {} AND deleteDate IS NULL ORDER BY logout_time DESC LIMIT 1", session->GetAccountId()))
            target = ObjectGuid::Create<HighGuid::Player>((*result)[0].GetUInt64());

    Start(session, packet.ClientToken, packet.ProductID, target, 0);
}

// The character service window (product Type 15, realm transfer): the same steps, for the picked character and realm.
void StartServicePurchase(WorldSession* session, WorldPackets::BattlePay::StartVasPurchase const& packet)
{
    TC_LOG_INFO("network", "Shop: account {} asks for product {} for {} to realm address {:X}", session->GetAccountId(), packet.ProductID,
        packet.Character.ToString(), packet.DestinationRealmAddress);
    Start(session, packet.ClientToken, packet.ProductID, packet.Character, packet.DestinationRealmAddress);
}

void ConfirmPurchase(WorldSession* session, WorldPackets::BattlePay::ConfirmPurchaseResponse const& packet)
{
    auto itr = _pending.find(session->GetAccountId());
    if (itr == _pending.end() || itr->second.ServerToken != packet.ServerToken)
        return;
    Pending const pending = itr->second;
    _pending.erase(itr);

    Optional<GoldListing> const listing = ListingOf(pending.ProductID);
    Optional<ShopProduct> const product = ForSale(pending.ProductID);
    std::string_view error;
    if (packet.ConfirmPurchase)
        // sold out meanwhile (a Gold Market listing someone else bought, the end of an offer)
        error = product ? Complete(session, pending, *product, listing) : "this offer is no longer available";

    uint32 const points = Points::Get(session->GetAccountId());
    if (!error.empty())
        Tell(session, Trinity::StringFormat("{}.", error));
    else if (packet.ConfirmPurchase)
        Tell(session, Trinity::StringFormat("thank you for buying {}. You have {} points left.", product->Name, points));

    WorldPackets::BattlePay::PurchaseUpdate update;
    update.Purchases.push_back(MakePurchase(pending, StatusFinished, error.empty() ? 0 : ResultError, points));
    session->SendPacket(update.Write());

    if (listing || !product)
        SendProductList(session);

    // realm transfer done: the character service window's "complete" screen (one per purchase), and the character list without it
    if (pending.TransferRealmAddress && packet.ConfirmPurchase && error.empty())
    {
        WorldPackets::BattlePay::VasPurchaseComplete complete;
        complete.ProductID = pending.ProductID;
        complete.Character = pending.Target;
        complete.DestinationRealmAddress = pending.TransferRealmAddress;
        if (QueryResult realm = LoginDatabase.PQuery("SELECT name FROM realmlist WHERE id = {}", Battlenet::RealmHandle(pending.TransferRealmAddress).Realm))
            complete.RealmName = (*realm)[0].GetString();
        session->SendPacket(complete.Write());
    }
}
}
