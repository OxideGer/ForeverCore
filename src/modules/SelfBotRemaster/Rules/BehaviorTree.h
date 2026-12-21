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

// SelfBot Remaster: a small behaviour tree. A node answers whether it acted; a selector stops at the first one that did.
#pragma once

#include <functional>
#include <string_view>
#include <utility>
#include <vector>

namespace SelfBot {

template <class Ctx>
struct Branch
{
    std::string_view goal;                      // shown to the player while this branch acts
    std::function<bool(Ctx&)> when;             // empty = always
    std::function<bool(Ctx&)> act;              // true = this tick is used up
};

// Runs the branches in order; the goal of the one that acted, empty when none did.
template <class Ctx>
std::string_view RunFirst(std::vector<Branch<Ctx>> const& branches, Ctx& ctx)
{
    for (Branch<Ctx> const& b : branches)
        if ((!b.when || b.when(ctx)) && b.act(ctx))
            return b.goal;
    return {};
}

} // namespace SelfBot
