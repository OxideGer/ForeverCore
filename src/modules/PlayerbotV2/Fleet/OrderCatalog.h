// OrderCatalog - what a player can pick from for a guild order, instead of shift-clicking an item: per profession the items its recipes
// make and the materials they need (for the gathering professions: what they gather), and every item by name. Read only; the order's own
// checks (GuildOrders) still decide. World thread only.

#pragma once

#include "Common.h"

#include <cstdint>
#include <string>
#include <vector>

struct ItemTemplate;
class Player;

namespace Playerbot::V2::OrderCatalog {

enum class Kind : std::uint8_t { Made, Material };

struct Row
{
    ItemTemplate const* item = nullptr;
    std::string name;
    std::uint32_t skill = 0;      // skill it takes to learn the recipe (materials: of the first recipe that needs it), 0 = none
    bool known = false;           // `bot` knows a recipe for it now
    bool trainer = false;         // a profession trainer teaches it (bots learn those by themselves with AutoLearn)
};

// Builds the lists (one short read of the world database). Called at the start, so that no player waits for it.
void Load();

// `skill` 0: every item whose name holds `text` (exact name first). Else that profession's list, narrowed by `text`.
// `tier` 1..4 keeps one rank of it (GuildOrder::TierOf), 0 all. Lowest skill first. `bot` may be nullptr.
std::vector<Row> Find(std::uint32_t skill, Kind kind, std::uint32_t tier, std::string const& text, LocaleConstant locale, Player const* bot);

} // namespace Playerbot::V2::OrderCatalog
