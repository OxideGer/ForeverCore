// ProfessionTrainer - bots learn what the profession trainers teach without walking to one: every recipe their skill, level and class
// allow, and the next rank (Journeyman, Expert, Artisan) when their skill stands at its cap. Free of charge.
// Off unless Playerbot.Professions.AutoLearn = 1. Pure rules: Bot/ProfessionTraining.h. World thread only.

#pragma once

#include <cstdint>
#include <unordered_map>

class Player;

namespace Playerbot::V2::ProfessionTrainer {

bool Enabled();

// Looks at every bot about every ten seconds and teaches those whose professions or level changed. Call about once a second.
void Tick();

// Teaches `bot` everything that is due now. Returns how many recipes and ranks it learned.
std::uint32_t Teach(Player* bot);

// Every recipe spell the profession trainers standing in the world teach, with the lowest skill one of them asks for.
std::unordered_map<std::uint32_t, std::uint32_t> TaughtSpells();

} // namespace Playerbot::V2::ProfessionTrainer
