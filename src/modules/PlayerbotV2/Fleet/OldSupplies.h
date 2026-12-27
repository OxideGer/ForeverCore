// SPDX-License-Identifier: GPL-2.0-or-later
// OldSupplies - a bot that can make a better potion, elixir, flask or bandage of the same kind puts the old ones up at the auction house
// when an auctioneer is near. Numbers and comparison: Bot/SelfCareRules.h. Playerbot.SelfCare.SellOldSupplies: 0 off (default), 1 at the
// auction house, 2 also to a vendor near when there is no auctioneer. World thread only.

#pragma once

#include "Define.h"

namespace Playerbot::V2::OldSupplies {

void Tick(uint32 now_ms);
// The bot is on its way to sell, or at it.
bool Busy(uint64 bot_low);

} // namespace Playerbot::V2::OldSupplies
