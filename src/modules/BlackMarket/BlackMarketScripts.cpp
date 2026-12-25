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
#include "../ForeverCoreHub/HubCommand.h"
#include "BlackMarketPackets.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "Creature.h"
#include "GameTime.h"
#include "ItemTemplate.h"
#include "Mail.h"
#include "NPCPackets.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "WorldSession.h"

using namespace Trinity::ChatCommands;

namespace
{
    std::string_view BidText(BlackMarket::Rules::BidResult result)
    {
        using enum BlackMarket::Rules::BidResult;
        switch (result)
        {
            case Ok: return "your bid stands. If someone outbids you, the gold comes back by mail";
            case ItemNotFound: return "there is no such auction";
            case AlreadyBid: return "you already have the highest bid";
            case HigherBid: return "that bid is too low, or above the limit";
            case NotEnoughMoney: return "you do not have that much gold";
            case Restricted: return "you can not trade here";
            default: return "that did not work, try again";
        }
    }

    void SendList(ChatHandler& handler, Player const* viewer)
    {
        if (sBlackMarket.Auctions().empty())
            handler.SendSysMessage("Black Market: nothing for sale right now.");
        for (auto const& [marketId, auction] : sBlackMarket.Auctions())
            handler.SendSysMessage(sBlackMarket.Describe(auction, viewer));
    }
}

class black_market_world : public WorldScript
{
public:
    black_market_world() : WorldScript("black_market_world") { }

    void OnConfigLoad(bool reload) override { sBlackMarket.LoadConfig(reload); }
    void OnWorldInitialized() override { sBlackMarket.Load(); }
    void OnUpdate(uint32 diff) override { sBlackMarket.Update(diff); }
};

class black_market_window : public BlackMarketScript
{
public:
    black_market_window() : BlackMarketScript("black_market_window") { }

    bool OnBlackMarketOpen(WorldSession* session, WorldPackets::BlackMarket::BlackMarketOpen const& packet) override
    {
        Player* player = session->GetPlayer();
        if (!player->GetNPCIfCanInteractWith(packet.Guid, UNIT_NPC_FLAG_BLACK_MARKET, UNIT_NPC_FLAG_2_BLACK_MARKET_VIEW))
            return false;

        if (player->HasUnitState(UNIT_STATE_DIED))      // feign death
            player->RemoveAurasByType(SPELL_AURA_FEIGN_DEATH);

        ChatHandler chat(session);
        std::string_view const refusal = sBlackMarket.Refusal(player);
        if (!refusal.empty())
            chat.SendSysMessage(Trinity::StringFormat("Black Market: {}.", refusal));

        WorldPackets::NPC::NPCInteractionOpenResult result;
        result.Npc = packet.Guid;
        result.InteractionType = PlayerInteractionType::BlackMarketAuctioneer;
        result.Success = refusal.empty();
        session->SendPacket(result.Write());

        if (refusal.empty() && sBlackMarket.Cfg().ChatList)
        {
            SendList(chat, player);
            if (sBlackMarket.Cfg().ChatCommands)
                chat.SendSysMessage("Target the auctioneer and type .blackmarket bid <number> <gold>.");
        }
        return true;
    }

    bool OnBlackMarketRequestItems(WorldSession* session, WorldPackets::BlackMarket::BlackMarketRequestItems const& packet) override
    {
        Player* player = session->GetPlayer();
        if (!sBlackMarket.Refusal(player).empty()
            || !player->GetNPCIfCanInteractWith(packet.Guid, UNIT_NPC_FLAG_BLACK_MARKET, UNIT_NPC_FLAG_2_BLACK_MARKET_VIEW))
            return true;

        namespace Rules = BlackMarket::Rules;
        time_t const now = GameTime::GetGameTime();
        WorldPackets::BlackMarket::BlackMarketRequestItemsResult result;
        result.LastUpdateID = now;
        result.Items.reserve(sBlackMarket.Auctions().size());
        for (auto const& [marketId, auction] : sBlackMarket.Auctions())
        {
            WorldPackets::BlackMarket::BlackMarketItem& item = result.Items.emplace_back();
            item.MarketID = marketId;
            item.SellerNPC = auction.What.SellerNpc;
            item.Item = auction.What.Item;
            item.Quantity = auction.What.Quantity;
            item.MinBid = Rules::LowestBid(auction.CurrentBid, auction.What.StartingBid, sBlackMarket.Cfg().IncrementPercent);
            item.MinIncrement = auction.CurrentBid ? Rules::MinIncrement(auction.CurrentBid, sBlackMarket.Cfg().IncrementPercent) : 1;
            item.CurrentBid = auction.CurrentBid;
            item.SecondsRemaining = Rules::SecondsLeft(now, auction.End);
            item.NumBids = auction.Bids;
            item.HighBid = auction.Bidder == player->GetGUID().GetCounter();
        }
        session->SendPacket(result.Write());
        return true;
    }

    bool OnBlackMarketBid(WorldSession* session, WorldPackets::BlackMarket::BlackMarketBidOnItem const& packet) override
    {
        // no bids at a creature that only shows the auctions
        if (!session->GetPlayer()->GetNPCIfCanInteractWith(packet.Guid, UNIT_NPC_FLAG_BLACK_MARKET, UNIT_NPC_FLAG_2_NONE))
            return true;

        WorldPackets::BlackMarket::BlackMarketBidOnItemResult result;
        result.MarketID = packet.MarketID;
        result.Item = packet.Item;
        result.Result = int32(sBlackMarket.Bid(session->GetPlayer(), packet.MarketID, packet.BidAmount));
        session->SendPacket(result.Write());
        return true;
    }
};

class black_market_commands : public CommandScript
{
public:
    black_market_commands() : CommandScript("black_market_commands") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable blackMarketTable =
        {
            { "list",    HandleList,    rbac::RBAC_PERM_JOIN_NORMAL_BG, Console::Yes },
            { "bid",     HandleBid,     rbac::RBAC_PERM_JOIN_NORMAL_BG, Console::No },
            { "status",  HandleStatus,  rbac::RBAC_PERM_COMMAND_RELOAD, Console::Yes },
            { "deliver", HandleDeliver, rbac::RBAC_PERM_COMMAND_RELOAD, Console::Yes },
            { "add",     HandleAdd,     rbac::RBAC_PERM_COMMAND_RELOAD, Console::Yes },
            { "sell",    HandleSell,    rbac::RBAC_PERM_COMMAND_RELOAD, Console::Yes },
            { "cancel",  HandleCancel,  rbac::RBAC_PERM_COMMAND_RELOAD, Console::Yes },
            { "reload",  HandleReload,  rbac::RBAC_PERM_COMMAND_RELOAD, Console::Yes },
        };
        static ChatCommandTable commandTable =
        {
            { "blackmarket", blackMarketTable },
        };
        return commandTable;
    }

    // Players trade at an auctioneer, game masters and the console from anywhere.
    static std::string_view PlayerRefusal(ChatHandler* handler)
    {
        if (!sBlackMarket.IsOpen())
            return "the Black Market is closed";
        Player* player = handler->GetPlayer();
        if (!player || player->GetSession()->HasPermission(rbac::RBAC_PERM_COMMAND_RELOAD))
            return {};
        if (!sBlackMarket.Cfg().ChatCommands)
            return "talk to an auctioneer";
        if (!player->GetNPCIfCanInteractWith(player->GetTarget(), UNIT_NPC_FLAG_BLACK_MARKET, UNIT_NPC_FLAG_2_BLACK_MARKET_VIEW))
            return "target an auctioneer of the Black Market and stand next to him";
        return sBlackMarket.Refusal(player);
    }

private:
    static bool Fail(ChatHandler* handler, std::string_view text)
    {
        handler->SendSysMessage(Trinity::StringFormat("Black Market: {}.", text));
        handler->SetSentErrorMessage(true);
        return false;
    }

    // .blackmarket list
    static bool HandleList(ChatHandler* handler)
    {
        if (std::string_view refusal = PlayerRefusal(handler); !refusal.empty())
            return Fail(handler, refusal);
        SendList(*handler, handler->GetPlayer());
        return true;
    }

    // .blackmarket bid <number> <gold>
    static bool HandleBid(ChatHandler* handler, int32 marketId, uint32 gold)
    {
        if (std::string_view refusal = PlayerRefusal(handler); !refusal.empty())
            return Fail(handler, refusal);
        BlackMarket::Rules::BidResult const result = sBlackMarket.Bid(handler->GetPlayer(), marketId, uint64(gold) * GOLD);
        if (result != BlackMarket::Rules::BidResult::Ok)
            return Fail(handler, BidText(result));
        handler->SendSysMessage(Trinity::StringFormat("Black Market: {}.", BidText(result)));
        return true;
    }

    // .blackmarket status
    static bool HandleStatus(ChatHandler* handler)
    {
        if (!sBlackMarket.IsOpen())
            return Fail(handler, "closed (BlackMarket.Enable = 0)");
        time_t const minutes = std::max<time_t>(sBlackMarket.NextDelivery() - GameTime::GetGameTime(), 0) / MINUTE;
        handler->SendSysMessage(Trinity::StringFormat("Black Market: {} of {} auctions, {} own offers, {} items of stock, next delivery in {} h {} min.",
            sBlackMarket.Auctions().size(), sBlackMarket.Cfg().MaxAuctions, sBlackMarket.TemplateCount(), sBlackMarket.StockSize(), minutes / 60, minutes % 60));
        return true;
    }

    // .blackmarket deliver: fill up now
    static bool HandleDeliver(ChatHandler* handler)
    {
        if (!sBlackMarket.IsOpen())
            return Fail(handler, "closed (BlackMarket.Enable = 0)");
        handler->SendSysMessage(Trinity::StringFormat("Black Market: {} new auctions.", sBlackMarket.Deliver(sBlackMarket.Cfg().AnnounceDelivery)));
        return true;
    }

    // .blackmarket add <item> <starting bid in gold> [count] [hours]
    static bool HandleAdd(ChatHandler* handler, ItemTemplate const* item, uint32 gold, Optional<uint32> count, Optional<uint32> hours)
    {
        if (!sBlackMarket.IsOpen())
            return Fail(handler, "closed (BlackMarket.Enable = 0)");
        uint64 const bid = uint64(gold) * GOLD;
        uint32 const maxCount = std::max<uint32>(item->GetMaxStackSize(), 1) * MAX_MAIL_ITEMS;
        if (!gold || bid > sBlackMarket.Cfg().MaxBid || !count.value_or(1) || count.value_or(1) > maxCount || !hours.value_or(24) || hours.value_or(24) > 24 * 30)
            return Fail(handler, Trinity::StringFormat("the bid must be 1 to {} gold, the count 1 to {}, the time 1 to 720 hours",
                sBlackMarket.Cfg().MaxBid / GOLD, maxCount));
        int32 const marketId = sBlackMarket.AddOffer(item->GetId(), count.value_or(1), bid, hours.value_or(24));
        if (!marketId)
            return Fail(handler, "the auction could not be opened");
        handler->SendSysMessage(Trinity::StringFormat("Black Market: auction {} is open.", marketId));
        return true;
    }

    // .blackmarket sell <number>: end it now, the high bidder gets the item
    static bool HandleSell(ChatHandler* handler, int32 marketId)
    {
        if (!sBlackMarket.End(marketId, true))
            return Fail(handler, "there is no such auction");
        handler->SendSysMessage(Trinity::StringFormat("Black Market: auction {} has ended.", marketId));
        return true;
    }

    // .blackmarket cancel <number>: end it now, the high bidder gets the gold back
    static bool HandleCancel(ChatHandler* handler, int32 marketId)
    {
        if (!sBlackMarket.End(marketId, false))
            return Fail(handler, "there is no such auction");
        handler->SendSysMessage(Trinity::StringFormat("Black Market: auction {} is cancelled.", marketId));
        return true;
    }

    // .blackmarket reload: read blackmarket_template again (running auctions stay as they are)
    static bool HandleReload(ChatHandler* handler)
    {
        if (!sBlackMarket.IsOpen())
            return Fail(handler, "closed (BlackMarket.Enable = 0)");
        sBlackMarket.ReloadOffers();
        handler->SendSysMessage(Trinity::StringFormat("Black Market: {} own offers, {} items of stock.", sBlackMarket.TemplateCount(), sBlackMarket.StockSize()));
        return true;
    }
};

// The Black Market in the tab "Economy" of the add-on ForeverCore Hub: "hello", "state" and "run bid <number> <gold>". The auctions are
// shown and sold under the same rules as with the chat commands, so BlackMarket.ChatCommands = 0 closes this way too.
class black_market_hub : public PlayerScript
{
public:
    black_market_hub() : PlayerScript("black_market_hub") { }

    void OnAddonMessageSent(Player* player, uint32 /*type*/, std::string const& prefix, std::string const& text, Player* receiver) override
    {
        Hub::Request request;
        if (receiver != player || prefix != Hub::Prefix || !sBlackMarket.IsOpen() || !sBlackMarket.Cfg().ChatCommands
            || !Hub::ParseRequest(text, Module, request) || !player->GetSession()->HasPermission(rbac::RBAC_PERM_JOIN_NORMAL_BG))
            return;

        if (request.Words == "hello")
            return Hub::Tell(player, Module, "hello", request.Id, "1");
        if (request.Words.starts_with("run bid "))
            Hub::RunCommand(player, Module, request.Id, "blackmarket " + request.Words.substr(4));
        SendState(player, request.Id);
    }

private:
    static constexpr std::string_view Module = "blackmarket";
    static constexpr std::size_t MaxLots = 60;          // one message each

    static void SendState(Player* player, std::string const& id)
    {
        namespace Rules = BlackMarket::Rules;
        time_t const now = GameTime::GetGameTime();
        ChatHandler handler(player->GetSession());
        std::string_view const refusal = black_market_commands::PlayerRefusal(&handler);
        Hub::Tell(player, Module, "state", id, Trinity::StringFormat("trade={} count={} delivery={}", refusal.empty() ? 1 : 0,
            sBlackMarket.Auctions().size(), std::max<time_t>(sBlackMarket.NextDelivery() - now, 0)));
        if (!refusal.empty())
            return Hub::Tell(player, Module, "why", id, refusal);

        std::size_t sent = 0;
        for (auto const& [marketId, auction] : sBlackMarket.Auctions())
        {
            if (++sent > MaxLots)
                break;
            Hub::Tell(player, Module, "lot", id, Trinity::StringFormat("id={} item={} count={} next={} bids={} left={} lead={}", marketId,
                auction.What.Item.ItemID, auction.What.Quantity,
                Rules::LowestBid(auction.CurrentBid, auction.What.StartingBid, sBlackMarket.Cfg().IncrementPercent), auction.Bids,
                Rules::SecondsLeft(now, auction.End), auction.Bidder == player->GetGUID().GetCounter() ? 1 : 0));
        }
        Hub::Tell(player, Module, "end", id, "");
    }
};

void AddSC_black_market()
{
    new black_market_world();
    new black_market_window();
    new black_market_commands();
    new black_market_hub();
}
