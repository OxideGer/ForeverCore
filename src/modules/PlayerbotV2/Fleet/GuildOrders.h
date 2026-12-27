// GuildOrders - "order <item> [x20]" whispered by a player to a world bot of their own guild or group: the bot gets the item (its bags, herb and
// ore nodes it can pick on its continent, a recipe it can make with what it carries, or the creatures that drop it) and mails the count
// to the player. With Playerbot.GuildOrders.CraftParts = 1 it also gets and makes the parts of a recipe (Bot/CraftPlan.h), and as the
// last resort buys them at the auction house (Playerbot.GuildOrders.AuctionMaxGold). "order list"
// and "order cancel" too. Pure rules: Bot/GuildOrder.h. Off unless Playerbot.GuildOrders.Enable = 1.
//
// Threads: Submit() may be called from a chat handler on a map thread: it only queues the text. Tick() runs on the world thread and does
// everything else (checks, the node search, mail, whispers). Holds() and FarmSpot() are read by rules and the API on any thread, under
// the store's mutex.

#pragma once

#include "ObjectGuid.h"

#include <cstdint>
#include <string>
#include <vector>

class Player;

namespace Playerbot::V2::GuildOrders {

// True when `text` is an order word ("order ...") and guild orders are on. The caller then hands it to Submit and stops looking.
bool IsOrderText(std::string const& text);

void Submit(ObjectGuid player, ObjectGuid bot, std::string const& text);

// Call about once a second from the world update.
void Tick(std::uint32_t now_ms);

// The bot keeps this item for an order: never sold, posted or thrown away. Any thread.
bool Holds(std::uint64_t bot_low, std::uint32_t item_entry);

// The spot the bot farms for its order on map `map_id`. False when it has no farm order there. Any thread.
bool FarmSpot(std::uint64_t bot_low, std::uint32_t map_id, float& x, float& y, float& z);

// The same with the map it is on, wherever the bot is.
bool Goal(std::uint64_t bot_low, std::uint32_t& map, float& x, float& y, float& z);

// The bot works an order (also while its mail goes out). Any thread.
bool HasOrder(std::uint64_t bot_low);

// The order knows a spawn that is up and Goal() is that spawn (Playerbot.GuildOrders.KnowSpawns): the bot goes right to it. Any thread.
bool Seeking(std::uint64_t bot_low);

// The present step of the order is done standing at its spot (buying, making, taking mail): how close, 0 = it roams there. Any thread.
float StandWithin(std::uint64_t bot_low);

// The count is there and the bot is on its way to a mailbox. Any thread.
bool ToMailbox(std::uint64_t bot_low);

// The node entries (gameobject template ids) that give the bot's order item. Any thread; empty when none.
bool IsOrderNode(std::uint64_t bot_low, std::uint32_t go_entry);

// The bot hunts this creature for its order (a drop no node gives). Any thread.
bool IsOrderMob(std::uint64_t bot_low, std::uint32_t creature_entry);

std::uint32_t Pending();

// The bot left the player's group for an order, or is on its way back from one: it is not let go like a companion that was
// removed from the group. Any thread.
bool IsAway(std::uint64_t bot_low);

// ---- For the panel (Session/GuildOrderDesk), world thread only -------------------------------------------------------------------
bool Enabled();
std::uint32_t MaxCount();
bool GuildBank();                    // orders may go into the guild bank and take their materials from it

struct View
{
    std::uint64_t bot = 0;
    std::string bot_name;
    std::uint32_t item = 0, have = 0, want = 0;
    char const* state = "";          // work, tomail (walks to a mailbox), mail, wait (bot or player offline), back
    bool away = false;
    std::uint32_t spot = 0, spots = 0, seconds = 0;
    std::string zone;
};
std::vector<View> OrdersOf(ObjectGuid player);

// Ends the player's order of that bot; a bot that went off for it comes back. False when there is none.
bool Cancel(ObjectGuid player, std::uint64_t bot_low);

// One line of the order log: taken, left, spot, fetch, buy, make, auction, pickup (the steps of a recipe: item and counts are the
// part's), fish, frombank, tobank (on the way to the vault), banked, nobank (the bank did not take it), progress, died, tomail (on the way to a mailbox), mailed, failed, cancelled, called, returned, lost, joined.
struct LogRow
{
    std::uint64_t at = 0;            // unix time
    std::uint64_t bot = 0;
    std::string bot_name, event;
    std::uint32_t item = 0, have = 0, want = 0;
    std::string detail;
};
std::vector<LogRow> LogOf(ObjectGuid player);   // newest first
void AddLog(ObjectGuid player, std::uint64_t bot, std::string const& bot_name, std::string const& event, std::uint32_t item,
            std::uint32_t have, std::uint32_t want, std::string const& detail);
// Called for every new log line of a player who is online.
void OnLog(void (*sink)(ObjectGuid player, LogRow const& row));

// Takes a bot into the player's guild; one in another guild leaves that first. nullptr = done or on its way, else the reason word
// (GuildOrder::RecruitRefusal); a guild master says so by whisper. `answer_invite`: the game's own invite follows (guild invite by
// name), the bot only leaves its guild now and accepts it when it is there.
char const* TakeIntoGuild(Player* player, Player* bot, bool answer_invite);

// Something the bot carries for the player, made on another way (a craft order): it walks to a mailbox with it and mails it there.
// False when it cannot (orders off, busy with an order, no mailbox on its map). World thread only.
bool Deliver(Player* bot, ObjectGuid player, std::string const& player_name, std::uint32_t item, std::uint32_t count);

// A mail with the item went out (Api mail_send_item): the order counts what was really sent. Any thread.
void OnMailSent(std::uint64_t bot_low, ObjectGuid receiver, std::uint32_t item_entry, std::uint32_t count);

// Test helpers for the dev commands (.playerbot orderfor / orders / orderpick), world thread only.
std::string Describe(std::uint64_t bot_low);           // one line on the bot's order, "no order" when none
std::vector<std::uint64_t> OrderBots();                // bots with an order
// An online world bot that can gather `item` (skill, a patch on its continent, free) and an online member of its guild to order it.
bool PickTestPair(std::uint32_t item, std::string& bot_name, std::string& requester_name, std::string& why);

} // namespace Playerbot::V2::GuildOrders
