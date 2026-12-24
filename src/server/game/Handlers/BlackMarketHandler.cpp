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

// The Black Market itself is an optional module (BlackMarketScript). Without it the core answers that it is closed.

#include "WorldSession.h"
#include "BlackMarketPackets.h"
#include "NPCPackets.h"
#include "ScriptMgr.h"

void WorldSession::HandleBlackMarketOpen(WorldPackets::BlackMarket::BlackMarketOpen& blackMarketOpen)
{
    if (sScriptMgr->OnBlackMarketOpen(this, blackMarketOpen))
        return;

    WorldPackets::NPC::NPCInteractionOpenResult npcInteraction;
    npcInteraction.Npc = blackMarketOpen.Guid;
    npcInteraction.InteractionType = PlayerInteractionType::BlackMarketAuctioneer;
    npcInteraction.Success = false;
    SendPacket(npcInteraction.Write());
}

void WorldSession::HandleBlackMarketRequestItems(WorldPackets::BlackMarket::BlackMarketRequestItems& blackMarketRequestItems)
{
    sScriptMgr->OnBlackMarketRequestItems(this, blackMarketRequestItems);
}

void WorldSession::HandleBlackMarketBidOnItem(WorldPackets::BlackMarket::BlackMarketBidOnItem& blackMarketBidOnItem)
{
    sScriptMgr->OnBlackMarketBid(this, blackMarketBidOnItem);
}
