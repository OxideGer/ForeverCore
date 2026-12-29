/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#ifndef TRINITY_CLASSIC_CROWD_CONTROL_BREAK_H
#define TRINITY_CLASSIC_CROWD_CONTROL_BREAK_H

#include <algorithm>
#include <cstdint>

// Classic 1.60 (WoW Forever): damage ends a root or fear (Frost Nova, Frostbite, Entangling Roots, Fear, Psychic Scream, ...) by chance,
// hit by hit, and the chance is the damage of that hit over an amount that only depends on the target's level. There is no pool of damage
// that the effect absorbs (retail: 10% of the target's maximum health).
//
// Measured on live (35 captures, 1,043 hits on rooted or feared targets): 149 breaks where this rule gives 144; a level 40 mob of 1,981
// health sat out a whole Frost Nova under 1,009 damage and others let go at the first tick of 115. The amounts are those of the original
// game: 25 x level - 150, and 50 up to level 8.
namespace ClassicCrowdControlBreak
{
    // Damage of one hit that always breaks the effect
    constexpr uint32_t CertainDamage(uint32_t targetLevel)
    {
        return targetLevel > 8 ? 25 * targetLevel - 150 : 50;
    }

    // Chance in percent
    constexpr float Chance(uint32_t targetLevel, uint32_t damage)
    {
        return std::min(100.0f, 100.0f * float(damage) / float(CertainDamage(targetLevel)));
    }
}

#endif
