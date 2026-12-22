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

// WorldObject::GetCharmerOrOwnerOrOwnGUID had its condition the wrong way round: no guid at all for a unit without an owner (every free
// player) and the unit's own guid for one with an owner (every pet), so Unit::IsCharmedOwnedByPlayerOrPlayer was false for both.

#include "tc_catch2.h"
#include "Creature.h"

namespace
{
    // The functions under test read guids only, so a detached unit stands in for a player, a pet or a creature by its guid.
    struct DetachedUnit : Creature
    {
        explicit DetachedUnit(ObjectGuid guid) : Creature(false) { _Create(guid); }

        void SetOwner(ObjectGuid guid)
        {
            SetUpdateFieldValue(m_values.ModifyValue(&Unit::m_unitData).ModifyValue(&UF::UnitData::SummonedBy), guid);
        }

        void SetCharmer(ObjectGuid guid)
        {
            SetUpdateFieldValue(m_values.ModifyValue(&Unit::m_unitData).ModifyValue(&UF::UnitData::CharmedBy), guid);
        }
    };

    ObjectGuid PlayerGuid() { return ObjectGuid::Create<HighGuid::Player>(7); }
    ObjectGuid OtherPlayerGuid() { return ObjectGuid::Create<HighGuid::Player>(8); }
    ObjectGuid CreatureGuid() { return ObjectGuid::Create<HighGuid::Creature>(0, 1, 11); }
    ObjectGuid OtherCreatureGuid() { return ObjectGuid::Create<HighGuid::Creature>(0, 2, 12); }
    ObjectGuid PetGuid() { return ObjectGuid::Create<HighGuid::Pet>(0, 3, 13); }
}

TEST_CASE("A unit without charmer or owner answers with its own guid", "[CharmerOrOwnerOrOwnGuid]")
{
    DetachedUnit player(PlayerGuid());
    CHECK(player.GetCharmerOrOwnerOrOwnGUID() == PlayerGuid());
    CHECK(player.IsCharmedOwnedByPlayerOrPlayer());

    DetachedUnit creature(CreatureGuid());
    CHECK(creature.GetCharmerOrOwnerOrOwnGUID() == CreatureGuid());
    CHECK_FALSE(creature.IsCharmedOwnedByPlayerOrPlayer());
}

TEST_CASE("An owned unit answers with its owner", "[CharmerOrOwnerOrOwnGuid]")
{
    DetachedUnit pet(PetGuid());
    pet.SetOwner(PlayerGuid());
    CHECK(pet.GetCharmerOrOwnerOrOwnGUID() == PlayerGuid());
    CHECK(pet.IsCharmedOwnedByPlayerOrPlayer());

    DetachedUnit creaturePet(PetGuid());
    creaturePet.SetOwner(CreatureGuid());
    CHECK(creaturePet.GetCharmerOrOwnerOrOwnGUID() == CreatureGuid());
    CHECK_FALSE(creaturePet.IsCharmedOwnedByPlayerOrPlayer());
}

TEST_CASE("A charmed unit answers with its charmer, before any owner", "[CharmerOrOwnerOrOwnGuid]")
{
    DetachedUnit creature(CreatureGuid());
    creature.SetCharmer(PlayerGuid());
    CHECK(creature.GetCharmerOrOwnerOrOwnGUID() == PlayerGuid());
    CHECK(creature.IsCharmedOwnedByPlayerOrPlayer());

    DetachedUnit pet(PetGuid());
    pet.SetOwner(PlayerGuid());
    pet.SetCharmer(OtherPlayerGuid());
    CHECK(pet.GetCharmerOrOwnerOrOwnGUID() == OtherPlayerGuid());

    // a player under a creature's mind control fights on the creature's side
    DetachedUnit player(PlayerGuid());
    player.SetCharmer(OtherCreatureGuid());
    CHECK(player.GetCharmerOrOwnerOrOwnGUID() == OtherCreatureGuid());
    CHECK_FALSE(player.IsCharmedOwnedByPlayerOrPlayer());
}
