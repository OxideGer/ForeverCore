// SPDX-License-Identifier: GPL-2.0-or-later
// GoLoot - "Go Loot" of the ForeverBots Panel: the bots of a player's group run to the corpses around the player, each to its own, and
// take what the group's loot rules let them take. Once, or again and again until the player logs out ("Go Loot on").
//
// The loot rules stay the game's: round robin, need / greed rolls and master loot work as for a player who opens the corpse, gold is
// shared, and a quest drop there is one of for the group stays with a player who still needs it. Nobody is sent while someone of the
// group fights, no bot that was told to stay, and none to a corpse with an idle enemy beside it.
// Switch: Playerbot.Remote.GoLoot.Enable (default 0). Pure rules: Bot/GoLootRules.h.
//
// Start, Stop and Tick: world thread. Target and Done: any thread (the loot rule of the bot).

#pragma once

#include "Define.h"
#include "ObjectGuid.h"

class Player;

namespace Playerbot::V2::GoLoot {

struct Info
{
    bool   on = false;       // "Go Loot on"
    uint32 running = 0;      // bots on their way to a corpse
    uint32 corpses = 0;      // corpses with something for a bot at the last look
};

bool Enabled();

// Sends the bots of `player`'s group now; `stay_on` keeps it on until logout. Answer: "" or the reason word (nogroup, combat, nothing).
char const* Start(Player* player, bool stay_on);
void Stop(ObjectGuid player);
Info Get(ObjectGuid player);

void Tick(uint32 now_ms);

// The corpse the bot runs to; empty when it has none.
ObjectGuid Target(uint64 bot_low);
// The bot looked into it (or cannot reach it): it is not sent there again in this run.
void Done(uint64 bot_low, ObjectGuid corpse, char const* how);

} // namespace Playerbot::V2::GoLoot
