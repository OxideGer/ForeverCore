// SPDX-License-Identifier: GPL-2.0-or-later
// BotWardrobe - a companion's fixed look (transmog) over the PBC add-on channel: one item look per slot, chosen while the companion is
// created or later in the bot window.
//
//   LOOK_CAPS_REQ                               ->  LOOK_CAPS_RESP <on 0/1>|<slots a,b,...>
//   LOOK_FIND_REQ <class>|<slot>|<page>|<text>  ->  LOOK_FIND_RESP <state>|<class>|<slot>|<page>|<pages>|<found>|<rec>...
//            rec  <entry>,<quality>,<required level>,<inventory type>,<name (last, may hold commas)>
//   LOOK_GET_REQ <bot>                          ->  LOOK_GET_RESP <bot>|<state>|<class>|<slot:entry;...>
//   LOOK_SET <bot>|<token>|<slot:entry;...>     ->  LOOK_SET_RESP <bot>|<token>|<answer>|<slot:entry;... as stored>
//            entry 0 takes the look of that slot away.
//
// Only the look changes, never the worn item: it goes into the bot's own transmog outfit, which the game reads at every change of gear.
// So it stays when the bot gets better armor and never leaves with an item that is sold or handed over. No level, no cost and no known
// appearance is asked for; the class must be able to wear the item (Bot/WardrobeRules.h). Your own
// characters played as bots (alt bots) take part with Playerbot.Remote.Wardrobe.AltBots.Enable (default 0, answer "own" without it): their
// look only lies over what others see (the viewed outfit, which is never saved), so the outfits the player made stay as they are and are
// worn again when the player plays the character (Playerbot.Remote.Wardrobe.AltBots.OwnOutfitWhenPlayed = 0: the look stays then too, until
// the player puts on or changes an outfit). Stored in playerbot_v2_bot_look (migration 0085), so it also holds for a companion that is not logged in.
// Switch: Playerbot.Remote.Wardrobe.Enable (default 0). World thread only.

#pragma once

#include "AddonRemote.h"

class Player;

namespace Playerbot::V2::BotWardrobe {

bool Handles(std::string const& mtype);
void Dispatch(WorldSession* sess, uint32 seq, std::string const& mtype, std::vector<std::string> const& fields,
              AddonRemote::Wire const& wire);
void OnSessionLogout(uint32 account);

// A bot logged in: puts its stored look on.
void OnBotLogin(Player* bot);

// A player logged in: with OwnOutfitWhenPlayed = 0 the look chosen for this character as a bot stays on.
void OnPlayerLogin(Player* player);

} // namespace Playerbot::V2::BotWardrobe
