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


// One press of the lazy key: `.lazy [dps|tank|heal]` casts the next spell of the player's rotation on the target.
#pragma once

#include "Define.h"
#include <functional>
#include <string>

class Player;
class Unit;

namespace LazyKeyModule
{
// What a caller other than the key may ask of a press (SelfBotRemaster). The defaults are the plain key.
struct PressOptions
{
    std::string role;                               // dps, tank, heal; empty = the spec's
    Unit* target = nullptr;                         // with ownTarget: fight this one (nullptr = nobody) instead of the selection
    bool ownTarget = false;
    int tree = 0;                                   // talent tree 1-3 to play when the talents name no build, 0 = by the talents
    std::function<bool(uint32)> allow;              // may this spell (rank 1 id) be used? empty = every spell
    std::function<bool(Player const*)> mayHeal;     // may this member be healed? empty = everyone
    bool autoAttack = true;
    bool pet = true;                                // the pet joins the fight
    bool face = true;                               // turn the character to the target
    bool trinkets = true;
    bool interrupt = true;
    int32 interruptLastMs = 0;                      // interrupt only in the last ms of a cast, 0 = at once
    bool fitHealRank = false;                       // the smallest rank that fills the missing health
    bool dotsOnly = false;                          // warlock: damage over time only
};

// Every class but the warlock (LazyKeyPress.cpp, the rules in LazyKeyRules.h). `role` is "dps", "tank" or "heal" to override the role of
// the player's spec, empty for the spec's. Returns the text to show the player when the press failed in a way worth telling (empty when
// it cast, or when nothing was ready and the next press will try again).
std::string LazyKeyPress(Player* player, std::string const& role);
std::string LazyKeyPress(Player* player, PressOptions const& options);

// The warlock (LazyLockPress.cpp, the rules in LazyLockRules.h). Same return value.
std::string LazyLockPress(Player* player);
std::string LazyLockPress(Player* player, PressOptions const& options);
}
