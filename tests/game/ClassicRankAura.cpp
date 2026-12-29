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

#include "tc_catch2.h"
#include "ClassicRankAura.h"
#include "DB2Structure.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include <memory>
#include <vector>

namespace
{
    // One spell of the 1.60 client: its name, family, word 0 of the class mask, level, and its (effect, aura) pairs. A timed spell.
    struct RankedSpell
    {
        std::vector<std::pair<SpellEffects, AuraType>> Layout;
        SpellNameEntry Name{};
        SpellMiscEntry Misc{};
        SpellClassOptionsEntry ClassOptions{};
        SpellDurationEntry Duration{};
        SpellEffectEntry Effects[3]{};
        std::unique_ptr<SpellInfo> Info;

        RankedSpell(uint32 id, char const* name, uint32 family, uint32 mask0, uint32 level, std::vector<std::pair<SpellEffects, AuraType>> layout)
            : Layout(std::move(layout))
        {
            Name.ID = id;
            for (std::size_t i = 0; i < TOTAL_LOCALES; ++i)
                Name.Name.Str[i] = name;
            ClassOptions.SpellClassSet = family;
            ClassOptions.SpellClassMask = flag128(mask0, 0, 0, 0);
            SpellInfoLoadHelper load;
            load.Misc = &Misc;
            load.ClassOptions = &ClassOptions;
            for (std::size_t i = 0; i < Layout.size(); ++i)
            {
                Effects[i].EffectIndex = int32(i);
                Effects[i].Effect = Layout[i].first;
                Effects[i].EffectAura = Layout[i].second;
                Effects[i].ImplicitTarget[0] = TARGET_UNIT_TARGET_ENEMY;
                load.Effects[i] = &Effects[i];
            }
            Info = std::make_unique<SpellInfo>(&Name, DIFFICULTY_NONE, load);
            Duration.Duration = 18000;
            Duration.MaxDuration = 18000;
            Info->DurationEntry = &Duration;
            Info->SpellLevel = level;
        }

        operator SpellInfo const*() const { return Info.get(); }
    };

    std::pair<SpellEffects, AuraType> const Dot = { SPELL_EFFECT_APPLY_AURA, SPELL_AURA_PERIODIC_DAMAGE };
    std::pair<SpellEffects, AuraType> const Hot = { SPELL_EFFECT_APPLY_AURA, SPELL_AURA_PERIODIC_HEAL };
    std::pair<SpellEffects, AuraType> const Root = { SPELL_EFFECT_APPLY_AURA, SPELL_AURA_MOD_ROOT };
    std::pair<SpellEffects, AuraType> const Dummy = { SPELL_EFFECT_APPLY_AURA, SPELL_AURA_DUMMY };
    std::pair<SpellEffects, AuraType> const Damage = { SPELL_EFFECT_SCHOOL_DAMAGE, SPELL_AURA_NONE };
}

TEST_CASE("Ranks of a damage over time spell are one per caster, a lower one does not land", "[ClassicRankAura]")
{
    RankedSpell pain1(589, "Shadow Word: Pain", SPELLFAMILY_PRIEST, 0x8000, 4, { Dot });
    RankedSpell pain8(10894, "Shadow Word: Pain", SPELLFAMILY_PRIEST, 0x8000, 58, { Dot });
    RankedSpell fire(14914, "Holy Fire", SPELLFAMILY_PRIEST, 0x100000, 20, { Damage, Dot });

    CHECK(ClassicRankAura::LooksLikeRankPair(pain1, pain8, LOCALE_enUS));
    CHECK_FALSE(ClassicRankAura::LooksLikeRankPair(pain1, pain1, LOCALE_enUS));
    CHECK_FALSE(ClassicRankAura::LooksLikeRankPair(pain1, fire, LOCALE_enUS));

    CHECK(ClassicRankAura::IsLowerPeriodicRank(pain1, pain8, LOCALE_enUS));
    CHECK_FALSE(ClassicRankAura::IsLowerPeriodicRank(pain8, pain1, LOCALE_enUS));
    CHECK_FALSE(ClassicRankAura::IsLowerPeriodicRank(pain1, fire, LOCALE_enUS));
}

TEST_CASE("Only a spell that does nothing but its periodic is refused at the cast", "[ClassicRankAura]")
{
    RankedSpell pain(589, "Shadow Word: Pain", SPELLFAMILY_PRIEST, 0x8000, 4, { Dot });
    RankedSpell flameShock(8050, "Flame Shock", SPELLFAMILY_SHAMAN, 0x10000000, 10, { Damage, Dot, Dummy });
    RankedSpell roots(339, "Entangling Roots", SPELLFAMILY_DRUID, 0x200, 8, { Root, Dot });

    CHECK(ClassicRankAura::IsOnlyPeriodic(pain));
    // its damage lands whatever is up
    CHECK_FALSE(ClassicRankAura::IsOnlyPeriodic(flameShock));
    CHECK(ClassicRankAura::IsPlainPeriodicAura(flameShock));
    // the root lands from any rank
    CHECK_FALSE(ClassicRankAura::IsPlainPeriodicAura(roots));
}

TEST_CASE("Two Riptide ranks stay on one target", "[ClassicRankAura]")
{
    RankedSpell riptide1(408521, "Riptide", SPELLFAMILY_SHAMAN, 0, 40, { Hot, Dummy });
    RankedSpell riptide3(1239243, "Riptide", SPELLFAMILY_SHAMAN, 0, 60, { Hot, Dummy });

    CHECK(ClassicRankAura::RanksCoexist(riptide1));
    CHECK(ClassicRankAura::RanksCoexist(riptide3));
    CHECK_FALSE(ClassicRankAura::IsLowerPeriodicRank(riptide1, riptide3, LOCALE_enUS));
}
