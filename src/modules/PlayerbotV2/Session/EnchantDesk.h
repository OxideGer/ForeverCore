// SPDX-License-Identifier: GPL-2.0-or-later
// EnchantDesk - a bot with Enchanting works for its player, over a trade window (panel "Enchanting"):
//   enchant      the bot walks up and opens a trade; the player lays the piece in the slot that is not traded; the bot puts the chosen
//                enchant on it with its own materials once the player accepts.
//   disenchant   the bot opens a trade; the player gives the pieces; the bot takes them apart and brings the materials back.
// And the pieces no bot and not the player can use, from the bags of the group's bots (GroupOrders DISENCHANT hands them over, a bot
// elsewhere mails them at a mailbox), are taken apart by the enchanter.
// The player can ask for that himself too: GroupOrders DISENCHANT_ALL <enchanter> (a preview first, his own characters played as bots
// included). The enchanter begins when it has everything, and keeps the materials.
//
// Messages (PBC addon channel, one frame each):
//   ENCH_CAPS_REQ                      ->  ENCH_CAPS_RESP <state>|<service 0/1>|<1 auto + 2 collect>|<rec>...     rec  <bot>,<name>,<class>,<skill>,<max>
//   ENCH_LIST_REQ <bot>|<page>         ->  ENCH_LIST_RESP <answer>|<page>|<pages>|<rec>...              rec  <spell>,<ready 0/1>,<item:need:have;...>
//   ENCH_START <token>|<bot>|<spell>   ->  ENCH_START_RESP <token>|<answer>|<detail>                    spell 0 = disenchant
//   ENCH_STOP <token>|<bot>            ->  ENCH_STOP_RESP <token>|<answer>
//   EVENT_PUSH info|<bot>|enchant|<word>[:<n>]     coming open wrong done took apart back left nobuy kept stuck
// Answers besides the usual: noenchanter, unknown, reagents, far, trading, money (for the vendor).
// BuyReagents: a part of ENCH_LIST that is missing and that a vendor near the bot sells ends in ":1"; ENCH_START then answers ok with the
// detail "shop": the bot buys what is missing (a RemoteSupply run) and comes afterwards. It buys nothing when a part would stay missing.
// Switches, default 0: Playerbot.Enchanter.Service, .BuyReagents, .AutoDisenchant (+ .MaxQuality), .Collect.

#pragma once

#include "AddonRemote.h"
#include "ObjectGuid.h"

#include <set>
#include <string>
#include <vector>

class Item;
class Player;

namespace Playerbot::V2::EnchantDesk {

bool Handles(std::string const& mtype);
void Dispatch(WorldSession* sess, uint32 seq, std::string const& mtype, std::vector<std::string> const& fields, AddonRemote::Wire const& wire);
void Tick(uint32 now_ms);
void OnSessionLogout(uint32 account);

bool AutoOn();
bool CollectOn();
// The bot can take pieces apart: Enchanting and the spell, which everybody learns together with the profession. A bot whose Enchanting
// was set up without a trainer lacks it and gets it here.
bool CanDisenchant(Player* bot);
// The bot works for a player right now.
bool Busy(uint64 bot_low);
// The bot takes these pieces out of its bags apart, one after the other, tells `player` and keeps the materials.
void TakeApart(Player* bot, ObjectGuid player, std::set<uint64> pieces);
// This piece, held by a bot, goes to the enchanter: nobody in `users` would wear it.
bool Spare(Item* it, std::vector<Player*> const& users, uint32 enchanter_skill, bool handed);
// `item` was handed to the enchanter to be taken apart.
void Mark(uint64 bot_low, uint64 item_low);

} // namespace Playerbot::V2::EnchantDesk
