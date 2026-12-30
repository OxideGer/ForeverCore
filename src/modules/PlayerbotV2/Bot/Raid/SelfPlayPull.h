// The game side of SelfPlay.h's pull: the main tank holds a "pull" until the raid is ready. World thread.

#pragma once

#include <cstdint>
#include <string>

class Player;
class Unit;

namespace Playerbot::Raid::SelfPlay {

// The main tank <tank> got the leader's pull on <target>. True: it waits, and <say> is what it answers. False: pull now.
bool HoldPull(Player* sender, Player* tank, Unit* target, std::string& say);
// Starts the held pulls whose raid is ready, drops the ones that are over.
void TickPulls(uint32_t now_ms);

} // namespace Playerbot::Raid::SelfPlay
