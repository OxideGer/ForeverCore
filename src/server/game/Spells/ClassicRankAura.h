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

#ifndef TRINITY_CLASSIC_RANK_AURA_H
#define TRINITY_CLASSIC_RANK_AURA_H

#include "SpellInfo.h"
#include <algorithm>
#include <cstring>

// Classic 1.60: two ranks of one spell put on the same target by the same caster.
//
// Most class spells have no rank chain in the client data (SkillLineAbility.SupercedesSpell is empty for 1,100 of 1,600 ranks), so
// SpellInfo::IsRankOf does not tell that two spells are ranks of each other: Blessing of Sacrifice 6940 / 20729 stacked on one target, and so
// did the harmful ones (a priest could keep all eight ranks of Shadow Word: Pain up on one enemy).
//
// WoW Forever: a caster keeps one rank of a damage or healing over time effect on a target. A rank at or above the one up takes its place; a
// lower one does not land while the higher one is up, and a spell that does nothing else is refused with "a more powerful spell is already
// active" (wowsims/forever, MIT, docs/spell_data/auras-and-dots.md; docs/evidence EV-0274: a Regrowth rank 9 replaced the druid's rank 5
// 82 times, and a rank 5 cast under a rank 9 landed its heal and no aura 23 of 23 times). Riptide is the one exception (EV-0281).
namespace ClassicRankAura
{
    // Ranks of one spell that both stay on the target
    inline bool RanksCoexist(SpellInfo const* spellInfo)
    {
        switch (spellInfo->Id)
        {
            case 408521: case 1239242: case 1239243: // Riptide
                return true;
            default:
                return false;
        }
    }

    // Only a rank-like pair counts: same name, same family and class mask, the same effect/aura layout in every effect, both timed and not
    // passive, neither enchant-proc, and neither triggers the other. Talent + proc pairs and multi-part buffs differ in one of those.
    inline bool LooksLikeRankPair(SpellInfo const* left, SpellInfo const* right, LocaleConstant locale)
    {
        if (left->Id == right->Id || left->ChainEntry || right->ChainEntry || !left->SpellName || !right->SpellName)
            return false;
        if (left->IsPositive() != right->IsPositive() || left->IsPassive() || right->IsPassive() || left->GetDuration() <= 0 || right->GetDuration() <= 0)
            return false;
        // a new channel ends the one running by itself
        if (!left->IsPositive() && (left->IsChanneled() || right->IsChanneled()))
            return false;
        if (left->HasAttribute(SPELL_ATTR0_CU_ENCHANT_PROC) || right->HasAttribute(SPELL_ATTR0_CU_ENCHANT_PROC))
            return false;
        if (left->SpellFamilyName == SPELLFAMILY_GENERIC || left->SpellFamilyName != right->SpellFamilyName || (left->SpellFamilyFlags ^ right->SpellFamilyFlags))
            return false;
        if (strcmp((*left->SpellName)[locale], (*right->SpellName)[locale]) != 0)
            return false;

        // Ranks may differ in their number of effects (Mark of the Wild 1126 has one, 5234 eight): compare the effects both have. GetEffect
        // past the other spell's last effect asserts (235 crash 01:35, a druid bot's 5234 on a target holding 1126).
        SpellInfo const* fewer = left->GetEffects().size() <= right->GetEffects().size() ? left : right;
        SpellInfo const* more = fewer == left ? right : left;
        for (SpellEffectInfo const& a : fewer->GetEffects())
        {
            SpellEffectInfo const& b = more->GetEffect(a.EffectIndex);
            if (a.Effect != b.Effect || a.ApplyAuraName != b.ApplyAuraName || a.TriggerSpell == more->Id || b.TriggerSpell == fewer->Id)
                return false;
        }
        return true;
    }

    inline bool IsPeriodicDamageOrHeal(SpellEffectInfo const& spellEffectInfo)
    {
        switch (spellEffectInfo.ApplyAuraName)
        {
            case SPELL_AURA_PERIODIC_DAMAGE:
            case SPELL_AURA_PERIODIC_HEAL:
            case SPELL_AURA_PERIODIC_LEECH:
                return spellEffectInfo.IsUnitOwnedAuraEffect();
            default:
                return false;
        }
    }

    // A damage or healing over time spell whose aura does nothing beside it (a dummy effect counts as nothing). Entangling Roots and Insect
    // Swarm carry a second aura that lands from any rank, so they are not one.
    inline bool IsPlainPeriodicAura(SpellInfo const* spellInfo)
    {
        bool periodic = false;
        for (SpellEffectInfo const& spellEffectInfo : spellInfo->GetEffects())
        {
            if (!spellEffectInfo.IsUnitOwnedAuraEffect())
                continue;
            if (IsPeriodicDamageOrHeal(spellEffectInfo))
                periodic = true;
            else if (spellEffectInfo.ApplyAuraName != SPELL_AURA_DUMMY)
                return false;
        }
        return periodic && !spellInfo->IsChanneled() && !spellInfo->IsPassive();
    }

    // ... and the spell has no other effect either, so a rank that cannot land does nothing at all
    inline bool IsOnlyPeriodic(SpellInfo const* spellInfo)
    {
        return IsPlainPeriodicAura(spellInfo) && std::ranges::all_of(spellInfo->GetEffects(), [](SpellEffectInfo const& spellEffectInfo)
        {
            return !spellEffectInfo.IsEffect() || spellEffectInfo.IsUnitOwnedAuraEffect() || spellEffectInfo.IsEffect(SPELL_EFFECT_DUMMY);
        });
    }

    // spellInfo is a lower rank of the damage or healing over time spell existing
    inline bool IsLowerPeriodicRank(SpellInfo const* spellInfo, SpellInfo const* existing, LocaleConstant locale)
    {
        if (spellInfo->SpellLevel >= existing->SpellLevel || RanksCoexist(spellInfo) || !IsPlainPeriodicAura(spellInfo))
            return false;
        return spellInfo->IsDifferentRankOf(existing) || LooksLikeRankPair(spellInfo, existing, locale);
    }
}

#endif
