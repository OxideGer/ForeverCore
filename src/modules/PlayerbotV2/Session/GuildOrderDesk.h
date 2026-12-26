// SPDX-License-Identifier: GPL-2.0-or-later
// GuildOrderDesk - guild orders over the PBC add-on channel (the panel's Orders page). The orders themselves: Fleet/GuildOrders.
//
//   ORDER_CAPS_REQ                  ->  ORDER_CAPS_RESP <version>|<state ok/off>|<max count>|<guild name>|<may invite 0/1>|<version of the item lists: 2>
//   ORDER_LIST_REQ <page>           ->  ORDER_LIST_RESP <state>|<page>|<pages>|<rec>...
//            rec  O,<bot>,<name>,<item>,<have>,<want>,<state work/mail/wait/back>,<left the group 0/1>,<spot>,<spots>,<seconds>,<zone>
//                 C,<bot>,<name>,<class>,<level>,<in your guild 0/1>,<in your group 0/1>      a bot that would take an order
//   ORDER_NEW <token>|<bot>|<item entry>|<count>
//                                   ->  ORDER_NEW_RESP <token>|<answer>     ok = handed to the bot; it whispers what comes of it
//   ORDER_CANCEL <token>|<bot>      ->  ORDER_CANCEL_RESP <token>|<answer>
//   ORDER_LOG_REQ <page>            ->  ORDER_LOG_RESP <state>|<page>|<pages>|<rec>...       newest first
//            rec  L,<unix time>,<bot>,<name>,<event>,<item>,<have>,<want>,<detail>
//            events  taken resumed left spot progress died mailed failed cancelled called returned lost joined
//   ORDER_ITEMS_REQ <bot, 0 = none>|<skill line, 0 = every item by name>|<made/mat>|<page>|<page size, at most 30>|<text>|<rank>
//                                   ->  ORDER_ITEMS_RESP <state>|<page>|<pages>|<found>|<rec>...       see Fleet/OrderCatalog
//            rank 1 Apprentice .. 4 Artisan, 0 = all; the list runs from the lowest skill to the highest
//            rec  <item>,<quality>,<skill>,<1 the bot knows the recipe + 2 a trainer teaches it>,<level to use it>,<name>
//   ORDER_RECRUIT <token>|<name>    ->  ORDER_RECRUIT_RESP <token>|<answer>|<name>    the bot leaves its guild and joins yours
//            answers besides the usual: nobot noguild rank member faction owned master stuck full
//   EVENT_PUSH info|<bot>|order|<event>:<item>:<have>:<want>        with every new line of the log
//
// Switch: Playerbot.GuildOrders.Enable (default 0), and Playerbot.Remote.Enable like every page of the panel.

#pragma once

#include "AddonRemote.h"

#include <string>
#include <vector>

namespace Playerbot::V2::GuildOrderDesk {

bool Handles(std::string const& mtype);
void Dispatch(WorldSession* sess, uint32 seq, std::string const& mtype, std::vector<std::string> const& fields,
              AddonRemote::Wire const& wire);
void OnSessionLogout(uint32 account);

} // namespace Playerbot::V2::GuildOrderDesk
