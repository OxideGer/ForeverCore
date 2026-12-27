// SPDX-License-Identifier: GPL-2.0-or-later
// FishJobs - bots that fish because somebody asked: "Fish here" of the ForeverBots Panel (the group's bots at the water round the player,
// until a number of fish is caught) and guild orders for a fish (Fleet/GuildOrders). The rule idle:fish_job (AmbientRules.cpp) walks the
// bot to its place, puts the pole in its hand, fishes, and puts the weapon back when the job is over.
// Switches: Playerbot.Remote.FishHere.Enable, Playerbot.GuildOrders.Fish (both default 0). Pure rules: Bot/FishRules.h.
//
// Get and Has: any thread. Everything else: world thread.

#pragma once

#include "Define.h"
#include "ObjectGuid.h"

#include <vector>

class Player;

namespace Playerbot::V2::FishJobs {

struct Job { uint32 map = 0; float x = 0.f, y = 0.f, z = 0.f; };

bool Get(uint64 bot_low, Job& out);
bool Has(uint64 bot_low);
void Set(uint64 bot_low, Job const& job);
void Clear(uint64 bot_low);

// ---- The water --------------------------------------------------------------------------------------------------------------------
// Dry places with water to cast into, within `reach` yards of (x,y,z), nearest first, at least `apart` yards from each other. The
// grid there must be loaded. `p` gives the map, the phase and the Fishing cast.
std::vector<Job> Shores(Player* p, float x, float y, float z, float reach, std::size_t most, float apart = 2.5f);
// Where a guild order for `item` can fish on the bot's map: rough places at the water (Shores finds the exact one once the bot is
// there), nearest first. Empty: the bot cannot fish, no water it is skilled for gives the item.
struct Water { float x = 0.f, y = 0.f, z = 0.f; };
std::vector<Water> WatersFor(Player* bot, uint32 item, std::size_t most);
// Some water gives this item (whatever the bot's skill).
bool IsFish(uint32 item);
bool HasPole(Player const* p);

// ---- "Fish here" ------------------------------------------------------------------------------------------------------------------
struct Info { bool on = false; uint32 bots = 0, caught = 0, want = 0; };
bool HereEnabled();
// Answer: "" or the reason word (nogroup, combat, nowater, nopole, noskill). `want` 0 = until told otherwise.
char const* Start(Player* player, uint32 want);
void Stop(ObjectGuid player, char const* why);
Info State(ObjectGuid player);
void Tick(uint32 now_ms);
// Called when a player's fishing ends by itself, for the panel: done, away, nobots, nothing.
void OnOver(void (*sink)(ObjectGuid player, char const* why, uint32 caught, uint32 want));

} // namespace Playerbot::V2::FishJobs
