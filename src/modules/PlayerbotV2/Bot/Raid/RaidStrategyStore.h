// RaidStrategyStore - the saved strategies (RaidStrategy.h) of every account, in memory and in the tables of migration 0086.

#pragma once

#include "RaidStrategy.h"

#include <cstdint>
#include <memory>

namespace Playerbot::Raid::Strategy {

// Read once at module start (Services.cpp).
void LoadFromDb();

// The strategy the account plays for this boss and its number; null and 0 when it plays none. Any thread.
std::shared_ptr<Strategy const> ActiveOf(uint32_t account, uint32_t boss, uint8_t* slot = nullptr);
// Strategy <slot> of the account, empty when it never was saved.
Strategy Saved(uint32_t account, uint32_t boss, uint8_t slot);
// Which strategies hold something, for the answer to "strategy <boss>".
std::vector<uint8_t> SavedSlots(uint32_t account, uint32_t boss);

// Both write to memory and to the database.
void Save(uint32_t account, uint32_t boss, uint8_t slot, Strategy const& s);
void SetActive(uint32_t account, uint32_t boss, uint8_t slot);     // 0 = none

} // namespace Playerbot::Raid::Strategy
