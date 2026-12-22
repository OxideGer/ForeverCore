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

#include "OwnRotation.h"
#include "../Rules/SpellNeeds.h"

#include "LazyKeyGame.h"

#include "CellImpl.h"
#include "Creature.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Group.h"
#include "Item.h"
#include "Map.h"
#include "Pet.h"
#include "Player.h"
#include "Spell.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"

#include <algorithm>

namespace SelfBot::OwnRotation
{
namespace
{
    constexpr uint32 kRefusedMs = 3000;
    constexpr float  kHealRange = 40.0f;
    constexpr float  kNear      = 8.0f;
    constexpr int64  kForever   = 100000;      // seconds left of an aura without an end

    int64 Pct(int64 value, int64 max) { return max > 0 ? value * 100 / max : 100; }

    SpellInfo const* InfoOf(uint32 spell) { return sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE); }

    int64 FoesNear(Player const* player, Unit const* centre)
    {
        std::list<Unit*> near;
        Trinity::AnyUnfriendlyUnitInObjectRangeCheck check(centre, player, kNear);
        Trinity::UnitListSearcher<Trinity::AnyUnfriendlyUnitInObjectRangeCheck> searcher(centre, near, check);
        Cell::VisitAllObjects(centre, searcher, kNear);
        return std::ranges::count_if(near, [&](Unit const* unit)
        {
            return unit != centre && unit->IsAlive() && unit->IsInCombat() && !unit->IsTotem() && player->IsValidAttackTarget(unit);
        });
    }

    int64 SecondsLeft(Aura const* aura)
    {
        return !aura ? 0 : aura->GetDuration() < 0 ? kForever : (aura->GetDuration() + 999) / 1000;
    }

    int32 CastTimeLeft(Unit const* unit)
    {
        int32 left = 0;
        for (CurrentSpellTypes type : { CURRENT_GENERIC_SPELL, CURRENT_CHANNELED_SPELL })
            if (Spell const* spell = unit->GetCurrentSpell(type))
                left = std::max(left, spell->GetTimer());
        return left;
    }

    // The switches a spell needs that LazyKey's lists do not hold, by what it does.
    uint32 NeedsByEffect(SpellInfo const* info)
    {
        if (info->HasEffect(SPELL_EFFECT_INTERRUPT_CAST))
            return Interrupt;
        if (info->HasEffect(SPELL_EFFECT_ATTACK_ME) || info->HasAura(SPELL_AURA_MOD_TAUNT))
            return SelfBot::Combat | SelfBot::Taunt;
        if (info->HasEffect(SPELL_EFFECT_SUMMON_PET))
            return PetControl;
        if (info->IsPositive())
        {
            if (info->HasEffect(SPELL_EFFECT_HEAL) || info->HasAura(SPELL_AURA_PERIODIC_HEAL))
                return SelfBot::Heal;
            if (info->GetRecoveryTime() >= 60 * IN_MILLISECONDS)
                return Cooldowns;
            return info->GetMaxDuration() < 0 || info->GetMaxDuration() >= 5 * MINUTE * IN_MILLISECONDS ? uint32(AutoBuff) : uint32(Combat);
        }
        if (info->IsAffectingArea())
            return Combat | Aoe;
        return info->HasAura(SPELL_AURA_PERIODIC_DAMAGE) ? uint32(Combat | DotManagement) : uint32(Combat);
    }

    // `rank` = the highest known rank of the spell. The lists hold rank 1 ids.
    uint32 NeedsFor(Player const* player, uint32 rank, bool tank)
    {
        static std::vector<uint32> const warlock = { 172, 348, 603, 687, 688, 691, 697, 706, 712, 980, 1454, 1949, 5484, 5782, 6789, 18265, 18788, 19028, 1316697 };
        for (uint32 id : player->GetClass() == CLASS_WARLOCK ? warlock : LazyKey::Spells(player->GetClass()))
            if (LazyKeyModule::HighestKnownRank(player, id) == rank)
                return NeedsOf(id, tank);
        return NeedsByEffect(InfoOf(rank));
    }

    // The most hurt member in reach, the player included.
    Player* NeedsHeal(Player* player, Orders const& orders)
    {
        Player* worst = nullptr;
        auto const consider = [&](Player* member)
        {
            if (!member || !member->IsInWorld() || !member->IsAlive() || member->GetMap() != player->GetMap() || !orders.mayHeal || !orders.mayHeal(member))
                return;
            if (member != player && (!player->IsWithinDistInMap(member, kHealRange) || !player->IsWithinLOSInMap(member) || !player->IsValidAssistTarget(member)))
                return;
            if (!worst || member->GetHealthPct() < worst->GetHealthPct())
                worst = member;
        };
        consider(player);
        if (Group const* group = player->GetGroup())
            for (GroupReference const& ref : group->GetMembers())
                if (ref.GetSource() != player)
                    consider(ref.GetSource());
        return worst;
    }

    bool IsBoss(Unit const* target)
    {
        Creature const* creature = target->ToCreature();
        return creature && (creature->IsDungeonBoss() || creature->isWorldBoss());
    }
}

bool SpellAllowed(uint32 spell)
{
    SpellInfo const* info = InfoOf(spell);
    if (!info || info->IsPassive() || info->HasAttribute(SPELL_ATTR0_IS_TRADESKILL))
        return false;
    for (SpellEffects effect : { SPELL_EFFECT_INSTAKILL, SPELL_EFFECT_TELEPORT_UNITS, SPELL_EFFECT_TELEPORT_TO_RETURN_POINT,
        SPELL_EFFECT_TELEPORT_WITH_SPELL_VISUAL_KIT_LOADING_SCREEN, SPELL_EFFECT_TELEPORT_GRAVEYARD, SPELL_EFFECT_TELEPORT_TO_LFG_DUNGEON,
        SPELL_EFFECT_CREATE_ITEM, SPELL_EFFECT_CREATE_LOOT, SPELL_EFFECT_OPEN_LOCK, SPELL_EFFECT_TRADE_SKILL, SPELL_EFFECT_TRANS_DOOR,
        SPELL_EFFECT_ENCHANT_ITEM, SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC, SPELL_EFFECT_SUMMON_OBJECT_WILD, SPELL_EFFECT_SUMMON_OBJECT_SLOT1,
        SPELL_EFFECT_DUEL, SPELL_EFFECT_SUMMON_PLAYER, SPELL_EFFECT_DISENCHANT, SPELL_EFFECT_SKILL, SPELL_EFFECT_RESURRECT })
        if (info->HasEffect(effect))
            return false;
    return true;
}

uint32 UnknownLines(Player const* player, Rotation const& rotation)
{
    return uint32(std::ranges::count_if(rotation.lines, [&](Line const& line)
    {
        return !player->HasSpell(LazyKeyModule::HighestKnownRank(player, line.spell));
    }));
}

bool Play(Player* player, Rotation const& rotation, Memory& memory, Orders const& orders, uint32 now)
{
    Unit* const target = orders.target && orders.target->IsAlive() && player->IsValidAttackTarget(orders.target) ? orders.target : nullptr;
    auto const has = [&](uint32 bits) { return (orders.features & bits) == bits; };

    if (target)
    {
        // The swing, Auto Shot and the pet cost no global cooldown and need no line. Never out of stealth: the opener starts the fight.
        if (has(Combat | AutoAttack) && !player->HasStealthAura())
        {
            if ((orders.startMelee || player->IsWithinMeleeRange(target)) && player->GetVictim() != target)
                LazyKeyModule::StartMeleeAttack(player, target, orders.face);
            if (player->GetClass() == CLASS_HUNTER && !player->IsWithinMeleeRange(target) && !player->isMoving()
                && !player->GetCurrentSpell(CURRENT_AUTOREPEAT_SPELL) && !player->IsNonMeleeSpellCast(false, false, true))
            {
                LazyKeyModule::CastOptions how;
                how.face = orders.face;
                LazyKeyModule::CastSpell(player, LazyKey::Id::AutoShot, target, how);
            }
        }
        if (Pet* pet = player->GetPet(); pet && has(PetControl) && pet->IsAlive() && pet->GetVictim() != target)
            LazyKeyModule::SendPetToAttack(player, target);
    }
    if (player->IsNonMeleeSpellCast(false, false, true))
        return true;

    Player* const healee = NeedsHeal(player, orders);
    Spell const* const nextSwing = player->GetCurrentSpell(CURRENT_MELEE_SPELL);
    int64 foesAtTarget = -1, foesAtMe = -1;     // a search of the map each: only when a line asks

    for (Line const& line : rotation.lines)
    {
        if (auto it = memory.refused.find(line.spell); it != memory.refused.end() && int32(now - it->second) < 0)
            continue;
        uint32 const rank = LazyKeyModule::HighestKnownRank(player, line.spell);
        if (!player->HasSpell(rank) || !LazyKeyModule::IsReady(player, line.spell) || (nextSwing && nextSwing->GetSpellInfo()->Id == rank))
            continue;
        if ((line.on == On::Target && !target) || (line.on == On::Friend && !healee))
            continue;

        auto [needs, isNew] = memory.needs.try_emplace(line.spell, 0);
        if (isNew)
            needs->second = NeedsFor(player, rank, orders.tank);
        if (!has(needs->second))
            continue;
        // An interrupt without a cast to interrupt is wasted.
        if (needs->second == uint32(Interrupt) && (!target || !target->IsNonMeleeSpellCast(false, false, true)
            || (orders.interruptLastMs > 0 && CastTimeLeft(target) > orders.interruptLastMs)))
            continue;

        auto const asks = [&](Fact fact) { return std::ranges::any_of(line.conditions, [&](Condition const& c) { return c.fact == fact; }); };
        if (needs->second == uint32(SelfBot::Heal) && line.on == On::Self && !has(HealSelf))
            continue;
        // What a line means when it does not say so itself: a heal is for somebody hurt, a buff, form or stance that is up is not cast again
        // (a form would be left), and neither is a damage over time that still runs.
        if (line.on == On::Friend && !asks(Fact::FriendHealth) && healee->GetHealthPct() >= 90.0f)
            continue;
        if (line.on == On::Self && !asks(Fact::BuffLeft) && player->HasAura(rank))
            continue;
        if (line.on == On::Target && (needs->second & DotManagement) && !asks(Fact::AuraLeft) && !asks(Fact::Stacks)
            && (target->HasAura(rank, player->GetGUID()) || LazyKeyModule::CastRecentlyOn(player, line.spell, target)))
            continue;

        Unit* const auraOn = line.on == On::Friend ? static_cast<Unit*>(healee) : target;
        auto const value = [&](Fact fact, uint32 number) -> int64
        {
            switch (fact)
            {
                case Fact::Health:       return Pct(player->GetHealth(), player->GetMaxHealth());
                case Fact::Mana:         return Pct(player->GetPower(POWER_MANA), player->GetMaxPower(POWER_MANA));
                case Fact::Rage:         return LazyKeyModule::DisplayPower(player, POWER_RAGE);
                case Fact::Energy:       return LazyKeyModule::DisplayPower(player, POWER_ENERGY);
                case Fact::Combo:        return player->GetPower(POWER_COMBO_POINTS);
                case Fact::TargetHealth: return target ? Pct(target->GetHealth(), target->GetMaxHealth()) : 100;
                case Fact::FriendHealth: return healee ? Pct(healee->GetHealth(), healee->GetMaxHealth()) : 100;
                case Fact::AuraLeft:
                    if (!auraOn)
                        return 0;
                    if (Aura const* aura = auraOn->GetAura(rank, player->GetGUID()))
                        return SecondsLeft(aura);
                    // Just cast, and still on its way: not a second time.
                    return LazyKeyModule::CastRecentlyOn(player, line.spell, auraOn) ? kForever : 0;
                case Fact::BuffLeft:     return SecondsLeft(player->GetAura(rank));
                case Fact::Stacks:
                {
                    AuraApplication const* app = auraOn ? auraOn->GetAuraApplicationOfRankedSpell(rank) : nullptr;
                    return app ? std::max<int64>(1, app->GetBase()->GetStackAmount()) : 0;
                }
                case Fact::FoesAtTarget:
                    if (foesAtTarget < 0)
                        foesAtTarget = target ? 1 + FoesNear(player, target) : 0;
                    return foesAtTarget;
                case Fact::FoesAtMe:
                    if (foesAtMe < 0)
                        foesAtMe = FoesNear(player, player);
                    return foesAtMe;
                case Fact::Distance:     return target ? int64(player->GetDistance(target)) : 1000;
                case Fact::Moving:       return player->isMoving();
                case Fact::Boss:         return target && IsBoss(target);
                case Fact::Grouped:      return player->GetGroup() != nullptr;
                case Fact::InCombat:     return player->IsInCombat();
                case Fact::TargetCasts:  return target && target->IsNonMeleeSpellCast(false, false, true);
                case Fact::TargetOnMe:   return target && target->GetVictim() == player;
                case Fact::Behind:       return target && target->isInBackInMap(player, kNear);
                case Fact::HasPet:       return player->GetPet() && player->GetPet()->IsAlive();
                case Fact::IHave:        return player->HasAura(number) || player->HasAura(LazyKeyModule::HighestKnownRank(player, number));
                case Fact::ILack:        return !player->HasAura(number) && !player->HasAura(LazyKeyModule::HighestKnownRank(player, number));
                case Fact::TargetHas:    return target && target->GetAuraApplicationOfRankedSpell(LazyKeyModule::HighestKnownRank(player, number));
                case Fact::TargetLacks:  return target && !target->GetAuraApplicationOfRankedSpell(LazyKeyModule::HighestKnownRank(player, number));
            }
            return 0;
        };
        if (!Holds(line, value))
            continue;

        SpellInfo const* const info = InfoOf(rank);
        Unit* castAt = line.on == On::Target ? target : line.on == On::Friend ? static_cast<Unit*>(healee) : nullptr;
        // On yourself: a spell that needs a unit goes on the player, a finisher that still names the enemy (Slice and Dice) on the target.
        if (line.on == On::Self && info->NeedsExplicitUnitTarget())
            castAt = (info->GetExplicitTargetMask() & TARGET_FLAG_UNIT_ENEMY) && target ? target : player;
        LazyKeyModule::CastOptions how;
        how.face = orders.face;
        if (orders.fitHealRank && line.on == On::Friend)
            how.rank = LazyKeyModule::FittingHealRank(player, line.spell, healee);

        switch (LazyKeyModule::CastSpell(player, line.spell, castAt, how))
        {
            case LazyKeyModule::CastOutcome::Cast:
                // Without a global cooldown the next lines still have their turn. The wand would be stopped by them.
                if (info->StartRecoveryCategory || (info->IsAutoRepeatRangedSpell() && rank != LazyKey::Id::AutoShot) || player->IsNonMeleeSpellCast(false, false, true))
                    return true;
                break;
            case LazyKeyModule::CastOutcome::Refused:
                memory.refused[line.spell] = now + kRefusedMs;
                break;
            default:            // out of range, moving, no mana: the next line may do better
                break;
        }
    }
    return false;
}
}
