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

#ifndef SHOP_CORE_H
#define SHOP_CORE_H

#include "Define.h"
#include "ObjectGuid.h"
#include <string_view>

class Player;
struct ShopProduct;

// The parts of the in-game Store that a shop module (ShopScript) uses too. TokenHandler.cpp, world thread.
namespace ShopCore
{
    // Why the product can not be applied to the character, empty when it can. player is null at the character screen.
    TC_GAME_API std::string_view CheckProduct(ShopProduct const& product, Player const* player);
    // Items are mailed to target, boost tokens go to the account, everything else is applied to player.
    TC_GAME_API void Deliver(ShopProduct const& product, Player* player, ObjectGuid target, uint32 accountId);

    // Why the character can not move to that realm, empty when it can.
    TC_GAME_API std::string_view CheckCharacterTransfer(uint32 accountId, ObjectGuid character, uint32 destinationRealmAddress);
    // Sends the character on its way. False, and nothing changed, when it can not be written out.
    TC_GAME_API bool BeginCharacterTransfer(uint32 accountId, ObjectGuid character, uint32 destinationRealmAddress);
}

#endif
