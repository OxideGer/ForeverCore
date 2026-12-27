// SPDX-License-Identifier: GPL-2.0-or-later
// SelfCare - what the bots of a player do by themselves while nobody fights or walks: bandages out of the cloth they carry, bandages for
// a wounded member of the group when no healer is near, and cooking what is in the bags (with a campfire of their own when none burns).
// Switches, all default 0: Playerbot.SelfCare.FirstAid, Playerbot.SelfCare.Cooking. World thread only.

#pragma once

#include "Define.h"

#include <vector>

class Player;

namespace Playerbot::V2::SelfCare {

// The bots of real players (companions and own characters played as bots) that are online.
std::vector<Player*> PlayersBots();

// A player's own character played as a bot. Its account tells, not its owner: a summoned alt has an owner like a companion.
bool OwnCharacter(Player const* bot);
// Standing still with free hands, no fight, no trade, no order or other job.
bool Idle(Player* bot);

void Tick(uint32 now_ms);

} // namespace Playerbot::V2::SelfCare
