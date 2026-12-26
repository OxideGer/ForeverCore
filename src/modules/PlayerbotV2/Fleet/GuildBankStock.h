// SPDX-License-Identifier: GPL-2.0-or-later
// GuildBankStock - what lies in a guild's bank and what each rank may do there, read from the database (the core keeps both to itself).
// The guild writes every change of its bank at once, so the copy is as old as the last Refresh. Used by the guild orders: goods put into
// the bank instead of the mail, and materials taken from it. World thread only.

#pragma once

#include "Define.h"

#include <vector>

class Player;

namespace Playerbot::V2::GuildBankStock {

constexpr uint8 kSlots = 98;   // GUILD_BANK_MAX_SLOTS

struct Stack { uint8 tab = 0, slot = 0; uint32 item = 0, count = 0; };

// Reads the bank of the bot's guild in the background. At most once in 20 s per guild unless `now`.
void Refresh(Player const* bot, bool now = false);
void Tick();
// The bank was read at least once.
bool Known(Player const* bot);

// Stacks of `item` in tabs the bot's rank may take from.
std::vector<Stack> Takeable(Player const* bot, uint32 item);
uint32 CountOf(Player const* bot, uint32 item);
// A tab the bot's rank may put things into with `need` free slots; -1 = none.
int TabFor(Player const* bot, uint32 need);
// The guild bought a tab at all.
bool HasTab(Player const* bot);

} // namespace Playerbot::V2::GuildBankStock
