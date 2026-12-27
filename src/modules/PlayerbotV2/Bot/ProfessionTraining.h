// ProfessionTraining - the pure part of "a bot learns its profession's recipes and ranks by itself" (Playerbot.Professions.AutoLearn): the
// rank spells of the twelve Classic professions and when the next rank is due. No engine types, tested in
// tests/game/ClassicCraftPlan.cpp. The game side is Fleet/ProfessionTrainer.cpp.

#pragma once

#include <array>
#include <cstdint>

namespace Playerbot::V2::ProfessionTraining {

constexpr std::uint32_t kRanks = 4;             // Apprentice, Journeyman, Expert, Artisan
constexpr std::uint32_t kRankPoints = 75;       // the skill cap goes up by this with each rank

struct Profession
{
    std::uint16_t skill = 0;
    std::array<std::uint32_t, kRanks> ranks{};  // the rank spells, Apprentice first
};

// Expert Cooking, First Aid and Fishing come from books and the Artisan ranks of two of them from quests: no trainer sells those.
inline constexpr Profession kProfessions[] = {
    { 129, { 3273, 3274, 7924, 10846 } },   // First Aid
    { 164, { 2018, 3100, 3538, 9785 } },    // Blacksmithing
    { 165, { 2108, 3104, 3811, 10662 } },   // Leatherworking
    { 171, { 2259, 3101, 3464, 11611 } },   // Alchemy
    { 182, { 2366, 2368, 3570, 11993 } },   // Herbalism
    { 185, { 2550, 3102, 3413, 18260 } },   // Cooking
    { 186, { 2575, 2576, 3564, 10248 } },   // Mining
    { 197, { 3908, 3909, 3910, 12180 } },   // Tailoring
    { 202, { 4036, 4037, 4038, 12656 } },   // Engineering
    { 333, { 7411, 7412, 7413, 13920 } },   // Enchanting
    { 356, { 7620, 7731, 7732, 18248 } },   // Fishing
    { 393, { 8613, 8617, 8618, 10768 } },   // Skinning
};

constexpr Profession const* Find(std::uint32_t skill)
{
    for (Profession const& p : kProfessions)
        if (p.skill == skill)
            return &p;
    return nullptr;
}

// First Aid has a line of its own for the bandages in this client (2942, below 129): its trainers and recipes name that one, while value and
// cap that count are those of 129 (Player::SetSkill). Every other profession uses its main line only.
constexpr std::uint32_t MainLine(std::uint32_t skill)
{
    return skill == 2942 ? 129u : skill;
}

// Bandages no trainer teaches: Linen comes with the profession, the others from the book or the quest that also gives the rank, and a bot
// is given the rank without them (DueRank).
struct Bandage { std::uint32_t spell = 0, skill = 0; };
inline constexpr Bandage kBandages[] = { { 3275, 1 }, { 7929, 180 }, { 10840, 210 }, { 10841, 240 }, { 18629, 260 }, { 18630, 290 } };

// The rank (1 = Apprentice .. 4 = Artisan) a rank spell stands for, 0 for any other spell.
constexpr std::uint32_t RankOf(Profession const& p, std::uint32_t spell)
{
    for (std::uint32_t i = 0; i < kRanks; ++i)
        if (spell && p.ranks[i] == spell)
            return i + 1;
    return 0;
}

// The character level a rank asks for at the trainers: 10, 20, 35.
constexpr std::uint32_t LevelFor(std::uint32_t rank)
{
    return rank <= 1 ? 1u : rank == 2 ? 10u : rank == 3 ? 20u : 35u;
}

// The rank the bot takes now: the one after its present cap, once its skill has reached that cap and its level allows it. 0 = none.
constexpr std::uint32_t DueRank(std::uint32_t value, std::uint32_t cap, std::uint32_t level)
{
    if (cap < kRankPoints || value < cap)
        return 0;
    std::uint32_t const next = cap / kRankPoints + 1;
    return next <= kRanks && level >= LevelFor(next) ? next : 0;
}

} // namespace Playerbot::V2::ProfessionTraining
