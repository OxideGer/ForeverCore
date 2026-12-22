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

// A player's guardian kept the health of the level it was created at (UNIT_MOD_HEALTH, set by Creature::UpdateLevelDependantStats) on top of
// the health Guardian::InitStatsForLevel gives it.

#include "tc_catch2.h"
#include "Creature.h"
#include "DB2Structure.h"
#include "TemporarySummon.h"

namespace
{
    // InitStatsForLevel tells a player's side by guid, so a detached unit with a player guid stands in for the player.
    struct DetachedOwner : Creature
    {
        explicit DetachedOwner(ObjectGuid guid) : Creature(false)
        {
            _Create(guid);
            SetLevel(10, false);
        }
    };

    struct DetachedGuardian : Guardian
    {
        CreatureTemplate Template{};

        DetachedGuardian(SummonPropertiesEntry const* properties, Unit* owner) : Guardian(properties, owner, false)
        {
            _Create(ObjectGuid::Create<HighGuid::Creature>(0, 15352, 21));
            SetEntry(15352);                                // Earth Elemental: 100 + 120 x level health, nothing read from its owner
            Template.Entry = 15352;
            Template.unit_class = CLASS_WARRIOR;
            m_creatureInfo = &Template;
            m_creatureDifficulty = Template.GetDifficulty(DIFFICULTY_NONE);
        }
    };
}

TEST_CASE("A player's guardian does not keep the health it was created with", "[GuardianCreateHealth]")
{
    SummonPropertiesEntry properties{};
    properties.Title = int32(SummonTitle::Guardian);

    DetachedOwner player(ObjectGuid::Create<HighGuid::Player>(7));
    DetachedGuardian guardian(&properties, &player);
    REQUIRE_FALSE(guardian.IsPet());

    guardian.SetStatFlatModifier(UNIT_MOD_HEALTH, BASE_VALUE, 500.0f);  // as Creature::UpdateLevelDependantStats leaves it
    guardian.InitStatsForLevel(10);
    CHECK(guardian.GetCreateHealth() == 1300);
    CHECK(guardian.GetMaxHealth() == 1300);
    CHECK(guardian.GetHealth() == 1300);

    // engineering items set the level a second time (Spell::SummonGuardian)
    guardian.InitStatsForLevel(20);
    CHECK(guardian.GetMaxHealth() == 2500);
}
