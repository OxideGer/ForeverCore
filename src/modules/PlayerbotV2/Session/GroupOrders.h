// SPDX-License-Identifier: GPL-2.0-or-later
// GroupOrders - "All Bots" over the PBC add-on channel (ForeverBots Remote, group inventory).
//
// "All Bots" are the asking player's own bots that are logged in as bots and are in his current party or raid (all subgroups);
// never players, his own character or other players' bots. His other characters played as bots (alts) count for the list, SELL_ALL
// and GET_ITEMS; GEAR_SHARE and QUEST_SHARE leave them out.
//
//   GROUP_CAPS_REQ                    ->  GROUP_CAPS_RESP <version>|<state>|<bots>|<actions a,b,..>|<quest loot 0/1>|<max ids>
//   GROUP_INV_REQ <page>              ->  GROUP_INV_RESP <state>|<page>|<pages>|<bots>|<rec>...
//            rec  B,<bot>,<name>,<class>,<level>,<free bag slots>
//                 I,<entry>,<quality>,<ilvl>,<total>,<holders>,<sellable>,<reasons a:b>,<bot:count:sellable;...>,<givable>
//   GROUP_PLAN <request>|<action>|<page>|<args...>
//                                     ->  GROUP_PLAN_RESP <request>|<state>|<action>|<plan id>|<valid ms>|<bots>|<page>|<pages>|<rec>..
//            rec  L,<line>,<bot>,<item guid>,<entry>,<count>,<stack>,<container>,<slot>,<target bot>,<value>,<flags>,<run 0/1>,
//                   <reason>,<variant>
//            actions  SELL_ONE <bot>|<item guid>|<container>|<slot>|<count>      SELL_ALL <entry,entry,...> (at most 32)
//                     DELETE_ONE (as SELL_ONE)                                  DELETE_ITEMS <entry[:count],...> (gone for good)
//                     GEAR_SHARE                                                QUEST_SHARE
//                     GET_ITEMS <entry[:count],...>|<trade/mail/bank>  (to you, or the guild bank; no count = all; at most 32 items)
//                     DISENCHANT_ALL <enchanter>  (what nobody would wear goes to him; he takes it apart once everything is there)
//            flags  1 better than grey, 2 soulbound, 4 binds when equipped, 8 rare or better. The same request id reads the same plan (pages).
//   GROUP_RUN <token>|<plan id>       ->  GROUP_RUN_RESP <token>|<answer>|<plan id>|<tasks>
//   GROUP_STATUS <plan id, 0 = last>|<page>
//                                     ->  GROUP_STATUS_RESP <state>|<plan id>|<action>|<job>|<page>|<pages>|<rec>...
//            rec  T,<task>,<bot>,<partner>,<state>,<entry>,<planned>,<done>,<copper>,<reason>
//   GROUP_CANCEL <token>|<plan id, 0 = all yours>  ->  GROUP_CANCEL_RESP <token>|<answer>|<stopped>
//   GROUP_LOOT <token>|<once/on/off/state>  ->  GROUP_LOOT_RESP <token>|<answer>|<on 0/1>|<bots running>|<corpses>    Fleet/GoLoot.h
//            answers besides the usual: nogroup combat nothing
//   GROUP_FISH <token>|<on/off/state>|<how many, 0 = until told>  ->  GROUP_FISH_RESP <token>|<answer>|<on 0/1>|<bots>|<caught>|<wanted>
//            Fleet/FishJobs.h; answers besides the usual: nogroup combat nowater nopole noskill
//   EVENT_PUSH info|0|fish|<why>:<caught>:<wanted>     done, away, nobots, nothing
//   EVENT_PUSH info|<bot>|group|<plan>:<task>:<state>:<done>:<reason>      and  <plan>:end  when a run is over
//
// A plan changes nothing and runs once within 60 seconds; the run checks every item again (guid, entry, place, count). Selling is the
// game's own vendor sale (money to the bot that sold); handing over is a trade between the two bots that only this plan arms.
//
// Switches (playerbot.conf): Playerbot.Remote.Sales.Enable (+ .Single.Enable, .All.Enable), Playerbot.Remote.GearShare.Enable
// (+ .Auto.Enable), Playerbot.Remote.QuestShare.Enable (+ .Auto.Enable), Playerbot.Remote.QuestLoot.Enable,
// Playerbot.Remote.GetItems.Enable, Playerbot.Enchanter.Collect. All default 0.

#pragma once

#include "AddonRemote.h"

#include <map>
#include <string>
#include <vector>

class Player;

namespace Playerbot::V2::GroupOrders {

bool Handles(std::string const& mtype);
void Dispatch(WorldSession* sess, uint32 seq, std::string const& mtype, std::vector<std::string> const& fields,
              AddonRemote::Wire const& wire);
void Tick(uint32 now_ms);
void OnSessionLogout(uint32 account);

// The bot is busy with a group order (sale or hand-over) now.
bool Busy(uint64 bot_low);
// The bot brings `items` (entry -> count) from its bags to `to` and opens a trade. False: one of them is busy, or nothing is there.
bool HandOver(Player* to, Player* bot, std::map<uint32, uint32> const& items);

} // namespace Playerbot::V2::GroupOrders
