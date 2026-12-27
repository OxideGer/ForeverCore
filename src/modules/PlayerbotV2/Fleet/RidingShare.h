// SPDX-License-Identifier: GPL-2.0-or-later
// RidingShare - a player who learned Riding (the race's quest "Your First Riding ...", or a trainer) shares it: the player's bots and own
// characters played as bots learn the same rank, whatever their level, and get the mount of their own race.
// Switch: Playerbot.Riding.ShareWithBots (default 0; without it a bot rides from level 40 and 60). World thread only.

#pragma once

#include "Define.h"

class Player;

namespace Playerbot::V2::RidingShare {

bool Enabled();

// The riding skill a bot that belongs to a player keeps although its level gives less: what it holds now. 0 = the level decides.
uint16 KeptSkill(Player const* bot);

// Every few seconds: the bots of each player who rides. Call about once a second.
void Tick(uint32 now_ms);

} // namespace Playerbot::V2::RidingShare
