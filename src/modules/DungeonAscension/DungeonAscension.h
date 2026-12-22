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

// Dungeon Ascension: what other modules may ask. An extension links to dungeon-ascension and is built only together with it.

#ifndef DUNGEON_ASCENSION_H
#define DUNGEON_ASCENSION_H

#include "AscensionRules.h"
#include "Define.h"
#include "Optional.h"

class Map;

namespace Ascension
{
    struct RunInfo
    {
        Tier Difficulty = Tier::Casual;
        uint32 Members = 0;
        bool Active = false;    // between the first fight and the last boss or a wipe
    };

    // The state of this dungeon copy. Empty while the module is switched off, and for maps it does not manage (raids, the open
    // world). Safe from any map thread. When a last boss dies the run is still active while its loot is made.
    Optional<RunInfo> GetRunInfo(Map const* map);
}

#endif
