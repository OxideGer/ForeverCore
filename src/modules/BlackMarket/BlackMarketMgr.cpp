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

#include "BlackMarketMgr.h"
#include "AccountMgr.h"
#include "BlackMarketPackets.h"
#include "CharacterCache.h"
#include "Config.h"
#include "Containers.h"
#include "Creature.h"
#include "DB2Stores.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Mail.h"
#include "Map.h"
#include "MapManager.h"
#include "MapUtils.h"
#include "PhasingHandler.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "RBAC.h"
#include "Random.h"
#include "RealmList.h"
#include "ScriptMgr.h"
#include "StringConvert.h"
#include "StringFormat.h"
#include "TemporarySummon.h"
#include "Timer.h"
#include "Util.h"
#include "World.h"
#include "WorldSession.h"

namespace BlackMarket
{
namespace
{
    constexpr uint32 UpdateInterval = 2 * IN_MILLISECONDS;
    constexpr uint32 DefaultAuctioneer = 142062;        // Madam Gosu, Black Market Liaison
    constexpr uint32 FallbackDisplay = 7172;            // a goblin every client has
    // Booty Bay, Gadgetzan and Everlook, next to the auctioneers there
    constexpr char const* DefaultSpawns = "0 -14423.5 519.6 5.0 5.2; 1 -7236.1 -3808.9 -1.1 0.02; 1 6768.9 -4676.9 723.9 0.91";

    uint32 Number(char const* key, int32 standard, int32 low, int32 high)
    {
        int32 const value = sConfigMgr->GetIntDefault(key, standard);
        if (value < low || value > high)
            TC_LOG_ERROR("server.loading", "Black Market: {} = {} is outside {} to {}, the nearest value is used.", key, value, low, high);
        return uint32(std::clamp(value, low, high));
    }

    std::unordered_set<uint32> Numbers(char const* key, char const* standard)
    {
        std::unordered_set<uint32> values;
        std::string const text = sConfigMgr->GetStringDefault(key, standard);
        for (std::string_view token : Trinity::Tokenize(text, ',', false))
        {
            while (!token.empty() && token.front() == ' ')
                token.remove_prefix(1);
            while (!token.empty() && token.back() == ' ')
                token.remove_suffix(1);
            if (Optional<uint32> value = Trinity::StringTo<uint32>(token))
                values.insert(*value);
            else if (!token.empty())
                TC_LOG_ERROR("server.loading", "Black Market: {}: '{}' is not a number, skipped.", key, token);
        }
        return values;
    }

    std::vector<WorldLocation> Locations(char const* key, char const* standard)
    {
        std::vector<WorldLocation> locations;
        std::string const text = sConfigMgr->GetStringDefault(key, standard);
        for (std::string_view place : Trinity::Tokenize(text, ';', false))
        {
            std::vector<float> values;
            for (std::string_view token : Trinity::Tokenize(place, ' ', false))
                if (Optional<float> value = Trinity::StringTo<float>(token))
                    values.push_back(*value);
            if (values.empty())
                continue;
            if (values.size() != 5 || !Trinity::IsValidMapCoord(values[1], values[2], values[3], values[4]))
            {
                TC_LOG_ERROR("server.loading", "Black Market: {}: '{}' is not 'map x y z orientation', skipped.", key, place);
                continue;
            }
            locations.emplace_back(uint32(values[0]), values[1], values[2], values[3], values[4]);
        }
        return locations;
    }

    std::string MoneyText(uint64 copper)
    {
        uint64 const rest = copper % GOLD;
        return rest ? Trinity::StringFormat("{} gold {} silver", copper / GOLD, rest / SILVER) : Trinity::StringFormat("{} gold", copper / GOLD);
    }

    // The client builds the texts of these mails itself: item:0:answer:market id:count, body seller:bid.
    enum MailAnswer { Outbid = 0, Won = 1 };

    MailDraft MakeMail(Auction const& auction, MailAnswer answer)
    {
        return MailDraft(Trinity::StringFormat("{}:0:{}:{}:{}", auction.What.Item.ItemID, uint32(answer), auction.What.MarketId, auction.What.Quantity),
            Trinity::StringFormat("{}:{}", auction.What.SellerNpc, auction.CurrentBid));
    }

    MailSender Sender(Auction const& auction)
    {
        return MailSender(MAIL_BLACKMARKET, auction.What.SellerNpc, MAIL_STATIONERY_AUCTION);
    }

    void Announce(std::string const& text)
    {
        sWorld->SendServerMessage(SERVER_MSG_STRING, text);
    }
}

Mgr& Mgr::Instance()
{
    static Mgr instance;
    return instance;
}

void Mgr::LoadConfig(bool reload)
{
    Config config;
    config.Enable = sConfigMgr->GetBoolDefault("BlackMarket.Enable", false);
    config.MaxAuctions = Number("BlackMarket.MaxAuctions", 12, 1, 100);
    config.DeliveryHours = Number("BlackMarket.UpdatePeriod", 24, 1, 24 * 30);
    config.MinLevel = Number("BlackMarket.MinLevel", 1, 1, 255);
    config.IncrementPercent = Number("BlackMarket.BidIncrement", 5, 0, 100);
    config.ExtensionMinutes = Number("BlackMarket.BidExtension", 30, 0, 24 * 60);
    config.MaxBid = uint64(Number("BlackMarket.MaxBid", 999999, 1, 9999999)) * GOLD;
    config.ChatList = sConfigMgr->GetBoolDefault("BlackMarket.ChatList", false);
    config.ChatCommands = sConfigMgr->GetBoolDefault("BlackMarket.ChatCommands", true);

    config.AnnounceDelivery = sConfigMgr->GetBoolDefault("BlackMarket.Announce.Delivery", true);
    config.AnnounceSale = sConfigMgr->GetBoolDefault("BlackMarket.Announce.Sale", true);
    config.AnnounceWinner = sConfigMgr->GetBoolDefault("BlackMarket.Announce.Winner", false);

    config.Stock = sConfigMgr->GetBoolDefault("BlackMarket.Stock.Enable", true);
    for (uint32 quality : Numbers("BlackMarket.Stock.Quality", "4"))
        if (quality < MAX_ITEM_QUALITY)
            config.QualityMask |= 1 << quality;
    config.Weapons = sConfigMgr->GetBoolDefault("BlackMarket.Stock.Weapons", true);
    config.Armor = sConfigMgr->GetBoolDefault("BlackMarket.Stock.Armor", true);
    config.Recipes = sConfigMgr->GetBoolDefault("BlackMarket.Stock.Recipes", true);
    config.Mounts = sConfigMgr->GetBoolDefault("BlackMarket.Stock.Mounts", true);
    config.Pets = sConfigMgr->GetBoolDefault("BlackMarket.Stock.Pets", true);
    config.Bags = sConfigMgr->GetBoolDefault("BlackMarket.Stock.Bags", true);
    config.BindOnPickup = sConfigMgr->GetBoolDefault("BlackMarket.Stock.BindOnPickup", true);
    config.MinItemLevel = Number("BlackMarket.Stock.MinItemLevel", 40, 0, 1000);
    config.MaxItemLevel = Number("BlackMarket.Stock.MaxItemLevel", 66, 0, 1000);
    config.MaxRequiredLevel = Number("BlackMarket.Stock.MaxRequiredLevel", 60, 1, 255);
    config.MinHours = Number("BlackMarket.Stock.MinDuration", 12, 1, 24 * 30);
    config.MaxHours = std::max(config.MinHours, Number("BlackMarket.Stock.MaxDuration", 48, 1, 24 * 30));
    config.PriceMultiplier = std::clamp(sConfigMgr->GetFloatDefault("BlackMarket.Stock.PriceMultiplier", 1.0f), 0.01f, 1000.f);
    config.MarketPrices = sConfigMgr->GetBoolDefault("BlackMarket.Stock.MarketPrices", true);
    config.MountPrice = uint64(Number("BlackMarket.Stock.MountPrice", 1000, 1, 9999999)) * GOLD;
    config.PetPrice = uint64(Number("BlackMarket.Stock.PetPrice", 100, 1, 9999999)) * GOLD;
    config.Include = Numbers("BlackMarket.Stock.Include", "");
    config.Exclude = Numbers("BlackMarket.Stock.Exclude", "");

    config.SpawnAuctioneers = sConfigMgr->GetBoolDefault("BlackMarket.Auctioneer.Spawn", true);
    config.AuctioneerEntry = Number("BlackMarket.Auctioneer.Entry", DefaultAuctioneer, 1, std::numeric_limits<int32>::max());
    config.AuctioneerDisplay = Number("BlackMarket.Auctioneer.DisplayId", 0, 0, std::numeric_limits<int32>::max());
    config.Spawns = Locations("BlackMarket.Auctioneer.Locations", DefaultSpawns);

    _config = std::move(config);
    if (!reload)
        return;

    // .reload config: the auctioneers come back with the new settings on the next update
    RemoveAuctioneers();
    if (_config.Enable && !_loaded)
        Load();
    else if (_loaded)
        BuildStock();
}

void Mgr::Load()
{
    if (!_config.Enable)
        return;

    uint32 const start = getMSTime();
    LoadTemplates();

    // items a player can really get: on a corpse, in a chest, as a catch
    _lootItems.clear();
    if (QueryResult result = WorldDatabase.Query("SELECT Item FROM creature_loot_template WHERE ItemType = 0 UNION SELECT Item FROM gameobject_loot_template WHERE ItemType = 0 "
        "UNION SELECT Item FROM reference_loot_template WHERE ItemType = 0 UNION SELECT Item FROM fishing_loot_template WHERE ItemType = 0"))
        do
            _lootItems.insert(uint32((*result)[0].GetUInt64()));
        while (result->NextRow());
    BuildStock();

    // Auctions that ended while the server was off are kept here: the next update hands them to their winners.
    _auctions.clear();
    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
    if (QueryResult result = CharacterDatabase.Query("SELECT marketId, currentBid, time, numBids, bidder FROM blackmarket_auctions"))
    {
        do
        {
            Field* fields = result->Fetch();
            Auction auction;
            auction.What.MarketId = fields[0].GetInt32();
            auction.CurrentBid = fields[1].GetUInt64();
            auction.End = time_t(fields[2].GetInt64());
            auction.Bids = fields[3].GetInt32();
            auction.Bidder = fields[4].GetUInt64();
            if (Optional<Offer> offer = FindOffer(auction.What.MarketId))
            {
                auction.What = std::move(*offer);
                _auctions.emplace(auction.What.MarketId, std::move(auction));
                continue;
            }
            TC_LOG_ERROR("sql.sql", "Black Market: auction {} has no offer any more, it is removed{}.", auction.What.MarketId,
                auction.Bidder ? " and the bidder gets the gold back" : "");
            auction.What.SellerNpc = int32(_config.AuctioneerEntry);
            Refund(auction, trans);
            trans->PAppend("DELETE FROM blackmarket_auctions WHERE marketId = {}", auction.What.MarketId);
        } while (result->NextRow());
    }
    CharacterDatabase.CommitTransaction(trans);

    _loaded = true;
    time_t const now = GameTime::GetGameTime();
    // a restart neither brings a delivery nor puts it off; an empty market gets one at once
    _nextDelivery = now;
    if (!_auctions.empty())
        if (QueryResult result = CharacterDatabase.Query("SELECT Value FROM world_variable WHERE Id = 'BlackMarketNextDelivery'"))
            _nextDelivery = std::min<time_t>((*result)[0].GetInt32(), now + time_t(_config.DeliveryHours) * HOUR);
    TC_LOG_INFO("server.loading", ">> Black Market: {} auctions, {} own offers and {} items of stock loaded in {} ms", _auctions.size(), _templates.size(),
        _stock.size(), GetMSTimeDiffToNow(start));
}

void Mgr::LoadTemplates()
{
    _templates.clear();
    QueryResult result = WorldDatabase.Query("SELECT marketId, sellerNpc, itemEntry, quantity, minBid, duration, chance, bonusListIDs FROM blackmarket_template");
    if (!result)
        return;

    do
    {
        Field* fields = result->Fetch();
        Offer offer;
        offer.MarketId = fields[0].GetInt32();
        offer.SellerNpc = fields[1].GetInt32();
        offer.Item.ItemID = fields[2].GetUInt32();
        offer.Quantity = std::max(fields[3].GetInt32(), 1);
        offer.StartingBid = fields[4].GetUInt64();
        offer.Duration = uint32(std::max(fields[5].GetInt32(), int32(HOUR)));
        offer.Chance = fields[6].GetFloat();
        std::vector<int32> bonuses;
        for (std::string_view token : Trinity::Tokenize(fields[7].GetStringView(), ' ', false))
            if (Optional<int32> bonus = Trinity::StringTo<int32>(token))
                bonuses.push_back(*bonus);
        if (!bonuses.empty())
            offer.Item.ItemBonus.emplace().BonusListIDs = std::move(bonuses);

        if (offer.MarketId <= 0 || Rules::IsGenerated(offer.MarketId))
            TC_LOG_ERROR("sql.sql", "Table `blackmarket_template`: marketId {} must be 1 to {}, skipped.", offer.MarketId, Rules::GeneratedBase);
        else if (!sObjectMgr->GetCreatureTemplate(offer.SellerNpc))
            TC_LOG_ERROR("sql.sql", "Table `blackmarket_template`: {} has the unknown seller {}, skipped.", offer.MarketId, offer.SellerNpc);
        else if (!sObjectMgr->GetItemTemplate(offer.Item.ItemID))
            TC_LOG_ERROR("sql.sql", "Table `blackmarket_template`: {} has the unknown item {}, skipped.", offer.MarketId, offer.Item.ItemID);
        else
            _templates[offer.MarketId] = std::move(offer);
    } while (result->NextRow());
}

void Mgr::ReloadOffers()
{
    LoadTemplates();
    BuildStock();
}

bool Mgr::FitsStock(ItemTemplate const& item) const
{
    if (_config.Exclude.contains(item.GetId()))
        return false;
    if (_config.Include.contains(item.GetId()))
        return true;
    if (!(_config.QualityMask & (1 << item.GetQuality())) || !_lootItems.contains(item.GetId()))
        return false;
    if (item.GetBaseRequiredLevel() > int32(_config.MaxRequiredLevel) || item.GetStartQuest() || item.GetDuration() || item.HasFlag(ITEM_FLAG_HAS_LOOT))
        return false;
    if (item.GetBonding() == BIND_QUEST || (item.GetBonding() == BIND_ON_ACQUIRE && !_config.BindOnPickup))
        return false;

    bool const rightLevel = item.GetBaseItemLevel() >= _config.MinItemLevel && item.GetBaseItemLevel() <= _config.MaxItemLevel;
    switch (item.GetClass())
    {
        case ITEM_CLASS_WEAPON:
            return _config.Weapons && rightLevel;
        case ITEM_CLASS_ARMOR:
            return _config.Armor && rightLevel;
        case ITEM_CLASS_RECIPE:
            return _config.Recipes;
        case ITEM_CLASS_CONTAINER:
            return _config.Bags;
        case ITEM_CLASS_MISCELLANEOUS:
            return (item.GetSubClass() == ITEM_SUBCLASS_MISCELLANEOUS_MOUNT && _config.Mounts)
                || (item.GetSubClass() == ITEM_SUBCLASS_MISCELLANEOUS_COMPANION_PET && _config.Pets);
        default:
            return false;
    }
}

void Mgr::BuildStock()
{
    _stock.clear();
    if (!_config.Stock)
        return;
    for (auto const& [itemId, item] : sObjectMgr->GetItemTemplateStore())
        if (FitsStock(item))
            _stock.push_back(itemId);
}

Optional<Offer> Mgr::GeneratedOffer(uint32 itemId) const
{
    ItemTemplate const* item = sObjectMgr->GetItemTemplate(itemId);
    if (!item)
        return {};

    Offer offer;
    offer.MarketId = Rules::GeneratedId(itemId);
    offer.SellerNpc = int32(_config.AuctioneerEntry);
    offer.Item.ItemID = itemId;
    offer.Duration = urand(_config.MinHours, _config.MaxHours) * HOUR;
    if (item->GetClass() == ITEM_CLASS_MISCELLANEOUS && item->GetSubClass() == ITEM_SUBCLASS_MISCELLANEOUS_MOUNT)
        offer.StartingBid = _config.MountPrice;
    else if (item->GetClass() == ITEM_CLASS_MISCELLANEOUS && item->GetSubClass() == ITEM_SUBCLASS_MISCELLANEOUS_COMPANION_PET)
        offer.StartingBid = _config.PetPrice;
    else
        offer.StartingBid = Rules::StartingBid(Rules::PriceLevel(item->GetBaseItemLevel(), item->GetClass() == ITEM_CLASS_RECIPE, item->GetRequiredSkillRank()), item->GetQuality(),
            _config.MarketPrices ? sScriptMgr->GetAuctionMarketPrice(item) : 0, _config.PriceMultiplier);
    offer.StartingBid = std::min(offer.StartingBid, _config.MaxBid);
    return offer;
}

Optional<Offer> Mgr::FindOffer(int32 marketId) const
{
    if (Rules::IsGenerated(marketId))
        return GeneratedOffer(Rules::GeneratedItem(marketId));
    if (Offer const* offer = Trinity::Containers::MapGetValuePtr(_templates, marketId))
        return *offer;
    return {};
}

void Mgr::Open(Offer offer, CharacterDatabaseTransaction trans)
{
    Auction auction;
    auction.End = GameTime::GetGameTime() + time_t(offer.Duration);
    auction.What = std::move(offer);
    int32 const marketId = auction.What.MarketId;
    trans->PAppend("REPLACE INTO blackmarket_auctions (marketId, currentBid, time, numBids, bidder) VALUES ({}, 0, {}, 0, 0)", marketId, int64(auction.End));
    _auctions[marketId] = std::move(auction);
}

uint32 Mgr::Deliver(bool announce)
{
    uint32 const wanted = Rules::DeliverySize(uint32(_auctions.size()), _config.MaxAuctions);
    if (!wanted)
        return 0;

    // the server owner's own offers first, by their chance; the generated stock fills what is left
    std::vector<Offer> delivery;
    for (auto const& [marketId, offer] : _templates)
        if (!_auctions.contains(marketId) && offer.Chance > 0.f && roll_chance(offer.Chance))
            delivery.push_back(offer);
    Trinity::Containers::RandomResize(delivery, wanted);

    if (delivery.size() < wanted && !_stock.empty())
    {
        std::vector<uint32> candidates;
        for (uint32 itemId : _stock)
            if (!_auctions.contains(Rules::GeneratedId(itemId)))
                candidates.push_back(itemId);
        Trinity::Containers::RandomResize(candidates, wanted - delivery.size());
        for (uint32 itemId : candidates)
            if (Optional<Offer> offer = GeneratedOffer(itemId))
                delivery.push_back(std::move(*offer));
    }

    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
    for (Offer& offer : delivery)
        Open(std::move(offer), trans);
    CharacterDatabase.CommitTransaction(trans);

    if (!delivery.empty())
    {
        TC_LOG_INFO("entities.player", "Black Market: {} new auctions, {} in all", delivery.size(), _auctions.size());
        if (announce)
            Announce(Trinity::StringFormat("Booty Bay Backroom: the Black Market has new goods, {} auctions are open.", _auctions.size()));
    }
    return uint32(delivery.size());
}

int32 Mgr::AddOffer(uint32 itemId, uint32 count, uint64 startingBid, uint32 hours)
{
    if (!IsOpen() || !sObjectMgr->GetItemTemplate(itemId))
        return 0;

    int32 marketId = 1;
    if (QueryResult result = WorldDatabase.PQuery("SELECT IFNULL(MAX(marketId), 0) + 1 FROM blackmarket_template WHERE marketId < {}", Rules::GeneratedBase))
        marketId = int32((*result)[0].GetInt64());
    if (marketId <= 0 || Rules::IsGenerated(marketId))
        return 0;

    Offer offer;
    offer.MarketId = marketId;
    offer.SellerNpc = int32(_config.AuctioneerEntry);
    offer.Quantity = int32(count);
    offer.StartingBid = startingBid;
    offer.Duration = hours * HOUR;
    offer.Item.ItemID = itemId;
    // chance 0: the row only keeps this auction over a restart, no delivery picks it again
    WorldDatabase.DirectPExecute("INSERT INTO blackmarket_template (marketId, sellerNpc, itemEntry, quantity, minBid, duration, chance) VALUES ({}, {}, {}, {}, {}, {}, 0)",
        marketId, offer.SellerNpc, itemId, offer.Quantity, startingBid, offer.Duration);
    _templates[marketId] = offer;

    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
    Open(std::move(offer), trans);
    CharacterDatabase.CommitTransaction(trans);
    return marketId;
}

std::string_view Mgr::Refusal(Player const* player) const
{
    if (!IsOpen())
        return "the Black Market is closed";
    if (player->GetSession()->IsBot())
        return "bots can not trade here";
    if (player->GetLevel() < _config.MinLevel)
        return "you are too young for this kind of business";
    return {};
}

Rules::BidResult Mgr::Bid(Player* player, int32 marketId, uint64 copper)
{
    if (!Refusal(player).empty())
        return Rules::BidResult::Restricted;

    Auction* auction = Trinity::Containers::MapGetValuePtr(_auctions, marketId);
    if (!auction)
        return Rules::BidResult::ItemNotFound;

    time_t const now = GameTime::GetGameTime();
    Rules::BidResult const result = Rules::Check({ .Bid = copper, .CurrentBid = auction->CurrentBid, .StartingBid = auction->What.StartingBid,
        .MaxBid = _config.MaxBid, .Money = player->GetMoney(), .IncrementPercent = _config.IncrementPercent,
        .IsHighBidder = auction->Bidder == player->GetGUID().GetCounter(), .Ended = auction->End <= now });
    if (result != Rules::BidResult::Ok)
        return result;

    // The gold leaves the character, the bid is stored and the outbid player is paid in one transaction: a crash can neither lose nor
    // double anything.
    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
    Refund(*auction, trans);
    auction->CurrentBid = copper;
    auction->Bidder = player->GetGUID().GetCounter();
    ++auction->Bids;
    auction->End = Rules::EndAfterBid(now, auction->End, int64(_config.ExtensionMinutes) * MINUTE);
    player->ModifyMoney(-int64(copper));
    player->SaveSoon();
    player->SaveInventoryAndGoldToDB(trans);
    trans->PAppend("UPDATE blackmarket_auctions SET currentBid = {}, time = {}, numBids = {}, bidder = {} WHERE marketId = {}",
        auction->CurrentBid, int64(auction->End), auction->Bids, auction->Bidder, marketId);
    CharacterDatabase.CommitTransaction(trans);

    TC_LOG_INFO("entities.player", "Black Market: {} ({}) bids {} copper on auction {} (item {})", player->GetName(), player->GetGUID().ToString(), copper,
        marketId, auction->What.Item.ItemID);
    return result;
}

void Mgr::Refund(Auction const& auction, CharacterDatabaseTransaction trans) const
{
    if (!auction.Bidder || !auction.CurrentBid)
        return;
    ObjectGuid const guid = ObjectGuid::Create<HighGuid::Player>(auction.Bidder);
    if (!sCharacterCache->HasCharacterCacheEntry(guid))     // the character was deleted
        return;

    Player* bidder = ObjectAccessor::FindConnectedPlayer(guid);
    if (bidder)
    {
        WorldPackets::BlackMarket::BlackMarketOutbid packet;
        packet.MarketID = auction.What.MarketId;
        packet.Item = auction.What.Item;
        bidder->SendDirectMessage(packet.Write());
    }
    MakeMail(auction, Outbid).AddMoney(auction.CurrentBid)
        .SendMailTo(trans, MailReceiver(bidder, auction.Bidder), Sender(auction), MAIL_CHECK_MASK_COPIED);
}

void Mgr::Finish(Auction& auction, bool sell, CharacterDatabaseTransaction trans)
{
    trans->PAppend("DELETE FROM blackmarket_auctions WHERE marketId = {}", auction.What.MarketId);
    if (!auction.Bidder)
        return;

    ObjectGuid const guid = ObjectGuid::Create<HighGuid::Player>(auction.Bidder);
    std::string name;
    if (!sCharacterCache->GetCharacterNameByGuid(guid, name))
    {
        TC_LOG_WARN("entities.player", "Black Market: the winner {} of auction {} does not exist any more", guid.ToString(), auction.What.MarketId);
        return;
    }

    // a count above the stack size comes in several stacks
    std::vector<Item*> items;
    ItemTemplate const* proto = sObjectMgr->GetItemTemplate(auction.What.Item.ItemID);
    if (sell && proto)
    {
        uint32 const stack = std::max<uint32>(proto->GetMaxStackSize(), 1);
        for (uint32 left = uint32(auction.What.Quantity); left && items.size() < MAX_MAIL_ITEMS;)
        {
            uint32 const count = std::min(left, stack);
            Item* item = Item::CreateItem(auction.What.Item.ItemID, count, ItemContext::Black_Market);
            if (!item)
                break;
            if (auction.What.Item.ItemBonus)
                for (int32 bonus : auction.What.Item.ItemBonus->BonusListIDs)
                    item->AddBonuses(bonus);
            item->SetOwnerGUID(guid);
            item->SaveToDB(trans);
            items.push_back(item);
            left -= count;
        }
    }
    if (items.empty())
    {
        if (sell)
            TC_LOG_ERROR("entities.player", "Black Market: item {} of auction {} could not be made, {} gets the gold back", auction.What.Item.ItemID,
                auction.What.MarketId, name);
        Refund(auction, trans);
        return;
    }

    Player* winner = ObjectAccessor::FindConnectedPlayer(guid);
    if (winner)
    {
        WorldPackets::BlackMarket::BlackMarketWon packet;
        packet.MarketID = auction.What.MarketId;
        packet.Item.Initialize(items.front());
        winner->SendDirectMessage(packet.Write());
    }

    uint32 const accountId = sCharacterCache->GetCharacterAccountIdByGuid(guid);
    if (winner ? winner->GetSession()->HasPermission(rbac::RBAC_PERM_LOG_GM_TRADE)
        : AccountMgr::HasPermission(accountId, rbac::RBAC_PERM_LOG_GM_TRADE, sRealmList->GetCurrentRealmId().Realm))
        sLog->OutCommand(accountId, "GM {} (Account: {}) won item in blackmarket auction: {} (Entry: {} Count: {}) and payed gold : {}.",
            name, accountId, proto->GetDefaultLocaleName(), proto->GetId(), auction.What.Quantity, auction.CurrentBid / GOLD);

    MailDraft mail = MakeMail(auction, Won);
    for (Item* item : items)
        mail.AddItem(item);
    mail.SendMailTo(trans, MailReceiver(winner, auction.Bidder), Sender(auction), MAIL_CHECK_MASK_COPIED);

    TC_LOG_INFO("entities.player", "Black Market: auction {} (item {} x{}) sold to {} for {} copper after {} bids", auction.What.MarketId,
        auction.What.Item.ItemID, auction.What.Quantity, name, auction.CurrentBid, auction.Bids);
    if (_config.AnnounceSale)
        Announce(Trinity::StringFormat("Booty Bay Backroom: {} was sold{} for {}.", proto->GetDefaultLocaleName(),
            _config.AnnounceWinner ? " to " + name : std::string(), MoneyText(auction.CurrentBid)));
}

bool Mgr::End(int32 marketId, bool sell)
{
    auto itr = _auctions.find(marketId);
    if (itr == _auctions.end())
        return false;
    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
    Finish(itr->second, sell, trans);
    CharacterDatabase.CommitTransaction(trans);
    _auctions.erase(itr);
    return true;
}

void Mgr::EndCompleted()
{
    time_t const now = GameTime::GetGameTime();
    std::vector<int32> ended;
    for (auto const& [marketId, auction] : _auctions)
        if (auction.End <= now)
            ended.push_back(marketId);
    for (int32 marketId : ended)
        End(marketId, true);
}

void Mgr::Update(uint32 diff)
{
    _updateTimer += diff;
    if (_updateTimer < UpdateInterval)
        return;
    _updateTimer = 0;

    // Switched off with .reload config: nothing new starts, but nobody loses what he has bid for.
    if (!_loaded)
        return;
    EndCompleted();
    if (!_config.Enable)
        return;

    time_t const now = GameTime::GetGameTime();
    if (now >= _nextDelivery)
    {
        _nextDelivery = now + time_t(_config.DeliveryHours) * HOUR;
        CharacterDatabase.PExecute("REPLACE INTO world_variable (Id, Value) VALUES ('BlackMarketNextDelivery', {})", int32(_nextDelivery));
        Deliver(_config.AnnounceDelivery);
    }
    SpawnAuctioneers();
}

// The auctioneers are no database spawns: they stand where the settings say while their part of the map is loaded.
void Mgr::SpawnAuctioneers()
{
    CreatureTemplate const* auctioneerTemplate = sObjectMgr->GetCreatureTemplate(_config.AuctioneerEntry);
    if (!_config.SpawnAuctioneers || !auctioneerTemplate)
        return;

    // The core drops models the client does not have, and without one it creates no creature at all.
    if (!auctioneerTemplate->GetFirstValidModel())
        const_cast<CreatureTemplate*>(auctioneerTemplate)->Models.emplace_back(FallbackDisplay, 1.0f, 1.0f);

    _auctioneers.resize(_config.Spawns.size());
    for (std::size_t i = 0; i < _config.Spawns.size(); ++i)
    {
        WorldLocation place = _config.Spawns[i];
        Map* map = sMapMgr->FindMap(place.GetMapId(), 0);
        if (!map || !map->IsGridLoaded(place) || (!_auctioneers[i].IsEmpty() && map->GetCreature(_auctioneers[i])))
            continue;
        // on the ground, however roughly the height was written down
        float const ground = map->GetHeight(PhasingHandler::GetEmptyPhaseShift(), place.GetPositionX(), place.GetPositionY(), place.GetPositionZ() + 1.0f);
        if (ground > INVALID_HEIGHT)
            place.m_positionZ = ground;
        TempSummon* auctioneer = map->SummonCreature(_config.AuctioneerEntry, place);
        if (!auctioneer)
        {
            TC_LOG_ERROR("server.loading", "Black Market: creature {} cannot be created, no auctioneers. Check BlackMarket.Auctioneer.Entry.", _config.AuctioneerEntry);
            _config.SpawnAuctioneers = false;
            return;
        }
        auctioneer->SetTempSummonType(TEMPSUMMON_MANUAL_DESPAWN);
        auctioneer->SetNpcFlag(UNIT_NPC_FLAG_BLACK_MARKET);
        auctioneer->SetReactState(REACT_PASSIVE);
        if (sCreatureDisplayInfoStore.LookupEntry(_config.AuctioneerDisplay))
            auctioneer->SetDisplayId(_config.AuctioneerDisplay, true);
        _auctioneers[i] = auctioneer->GetGUID();
    }
}

void Mgr::RemoveAuctioneers()
{
    for (ObjectGuid const& guid : _auctioneers)
        if (!guid.IsEmpty())
            if (Map* map = sMapMgr->FindMap(guid.GetMapId(), 0))
                if (Creature* creature = map->GetCreature(guid))
                    creature->DespawnOrUnsummon();
    _auctioneers.clear();
}

std::string Mgr::Describe(Auction const& auction, Player const* viewer) const
{
    ItemTemplate const* item = sObjectMgr->GetItemTemplate(auction.What.Item.ItemID);
    uint32 const minutes = Rules::SecondsLeft(GameTime::GetGameTime(), auction.End) / MINUTE;
    std::string text = Trinity::StringFormat("[{}] {} x{}: next bid {}", auction.What.MarketId,
        item ? item->GetName(viewer ? viewer->GetSession()->GetSessionDbcLocale() : DEFAULT_LOCALE) : "?", auction.What.Quantity,
        MoneyText(Rules::LowestBid(auction.CurrentBid, auction.What.StartingBid, _config.IncrementPercent)));
    text += Trinity::StringFormat(", {} bids, {} h {} min left", auction.Bids, minutes / 60, minutes % 60);
    if (viewer && auction.Bidder == viewer->GetGUID().GetCounter())
        text += ", you lead";
    return text;
}
}
