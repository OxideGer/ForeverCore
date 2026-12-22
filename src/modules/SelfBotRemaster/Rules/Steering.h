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

// Who steers. Whoever plays the character always wins: after a movement key the module neither walks nor turns it for a while. And since
// the server ignores the keys while a walk of the module runs, every walk is followed by a gap in which a held key gets through.
#pragma once

#include <cstdint>

namespace SelfBot
{

struct Hands
{
    static constexpr uint32_t kPlayerMs = 1500;     // after a movement key the module keeps still
    static constexpr uint32_t kGapMs    = 300;      // between two walks

    uint32_t playerMs = 0;      // a movement key was last held
    uint32_t walkMs   = 0;      // the module's walk was last seen running

    constexpr void Start(uint32_t now) { playerMs = walkMs = now; }

    // Every tick, also while the module may not act.
    constexpr void See(uint32_t now, bool playerMoves, bool walking)
    {
        if (playerMoves) playerMs = now;
        if (walking) walkMs = now;
    }

    // The difference is signed: the clock may wrap.
    constexpr bool PlayerSteers(uint32_t now) const { return int32_t(now - playerMs) < int32_t(kPlayerMs); }
    constexpr bool MayTurn(uint32_t now) const { return !PlayerSteers(now); }
    constexpr bool MayWalk(uint32_t now) const { return !PlayerSteers(now) && int32_t(now - walkMs) >= int32_t(kGapMs); }
};

} // namespace SelfBot
